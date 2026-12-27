'use client';

import { Fragment, useCallback, useEffect, useState, type ReactNode } from 'react';
import { useAuth } from '@clerk/nextjs';
import { ArrowLeft, BookOpenText, Edit3, RefreshCw, RotateCcw, Save } from 'lucide-react';
import toast from 'react-hot-toast';
import { AskBuildoraDrawer } from '@/components/workspace/AskBuildoraDrawer';
import { MarkdownNoteRenderer } from '@/components/workspace/MarkdownNoteRenderer';
import { notesApi } from '@/lib/apiClient';
import type { TopicNotesResponse } from '@/types/buildora';

/** Strips raw HTML angle brackets so no literal tag delimiters appear in UI copy. */
export function stripHtmlAngleBrackets(value: string): string {
  if (!value) return '';
  return String(value).replace(/<\/?([a-zA-Z0-9-]+)>/g, '$1');
}

/** Renders topic notes or specs with JetBrains Mono inline code badges and zero raw HTML brackets. */
export function FormattedNoteText({ text }: { text: string }) {
  if (!text) return null;
  const cleaned = stripHtmlAngleBrackets(text);
  const parts = cleaned.split(/(`[^`]+`)/g);

  return (
    <span className="whitespace-pre-wrap break-words">
      {parts.map((part, index) => {
        if (part.startsWith('`') && part.endsWith('`') && part.length > 2) {
          const codeToken = stripHtmlAngleBrackets(part.slice(1, -1));
          return (
            <code
              key={index}
              className="px-1.5 py-0.5 mx-0.5 rounded font-mono text-[12px] bg-bg-surface border border-border-subtle text-accent-gold break-all sm:break-words"
            >
              {codeToken}
            </code>
          );
        }
        return <Fragment key={index}>{part}</Fragment>;
      })}
    </span>
  );
}

interface TopicNotesPanelProps {
  topicId: string;
  cachedNotes?: TopicNotesResponse;
  backTargetTitle?: string | null;
  onGoBack?: () => void;
  onNavigateTopic?: (targetTopicId: string, fromTopicId: string) => void;
  onOpenReader?: (notes: TopicNotesResponse) => void;
  onNotesUpdated: (topicId: string, notes: TopicNotesResponse) => void;
  renderAiSection?: (notes: TopicNotesResponse) => ReactNode;
}

/**
 * Single-view lazy-loaded topic notes panel switching cleanly between Platform Notes
 * and Personal Notes with Markdown rendering, internal topic links, Full Reader Drawer,
 * and Edit/Save/Reset persistence.
 */
export function TopicNotesPanel({
  topicId,
  cachedNotes,
  backTargetTitle,
  onGoBack,
  onNavigateTopic,
  onOpenReader,
  onNotesUpdated,
  renderAiSection,
}: TopicNotesPanelProps) {
  const { getToken } = useAuth();
  const [notes, setNotes] = useState<TopicNotesResponse | null>(cachedNotes ?? null);
  const [loading, setLoading] = useState<boolean>(!cachedNotes);
  const [loadError, setLoadError] = useState<string | null>(null);

  const [viewMode, setViewMode] = useState<'platform' | 'personal'>('platform');
  const [isEditing, setIsEditing] = useState<boolean>(false);
  const [draft, setDraft] = useState<string>(cachedNotes?.personalNotes ?? '');
  const [saving, setSaving] = useState<boolean>(false);
  const [resetting, setResetting] = useState<boolean>(false);

  const fetchNotes = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setLoadError(null);
      try {
        const res = await notesApi.getTopicNotes(topicId, { getToken, signal });
        setNotes(res);
        setDraft(res.personalNotes);
        onNotesUpdated(topicId, res);
      } catch (err) {
        if (signal?.aborted) return;
        const message = err instanceof Error ? err.message : 'Unable to load topic notes.';
        setLoadError(message);
        toast.error(message);
      } finally {
        if (!signal?.aborted) {
          setLoading(false);
        }
      }
    },
    [getToken, onNotesUpdated, topicId]
  );

  useEffect(() => {
    if (cachedNotes) {
      setNotes(cachedNotes);
      setLoading(false);
      return;
    }
    const controller = new AbortController();
    void fetchNotes(controller.signal);
    return () => controller.abort();
  }, [cachedNotes, fetchNotes]);

  const handleToggleMode = () => {
    setViewMode((prev) => {
      const next = prev === 'platform' ? 'personal' : 'platform';
      if (next === 'platform') {
        setIsEditing(false);
      }
      return next;
    });
  };

  const handleStartEdit = () => {
    setDraft(notes?.personalNotes ?? notes?.platformNotes ?? '');
    setIsEditing(true);
  };

  const handleSavePersonal = async () => {
    if (!notes || saving) return;
    setSaving(true);
    try {
      const updated = await notesApi.saveTopicPersonalNotes(topicId, draft, { getToken });
      setNotes(updated);
      setDraft(updated.personalNotes);
      onNotesUpdated(topicId, updated);
      setIsEditing(false);
      toast.success('Personal notes saved.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to save personal notes.');
    } finally {
      setSaving(false);
    }
  };

  const handleResetPersonal = async () => {
    if (!notes || resetting) return;
    setResetting(true);
    try {
      const resetRes = await notesApi.resetTopicPersonalNotes(topicId, { getToken });
      setNotes(resetRes);
      setDraft(resetRes.personalNotes);
      onNotesUpdated(topicId, resetRes);
      setIsEditing(false);
      toast.success('Personal notes reset to Platform defaults.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to reset personal notes.');
    } finally {
      setResetting(false);
    }
  };

  if (loading) {
    return (
      <div className="p-5 bg-bg-elevated border-t border-border-gold space-y-3 animate-pulse">
        <div className="flex justify-between items-center">
          <div className="h-5 w-28 bg-bg-surface rounded-sm" />
          <div className="h-5 w-32 bg-bg-surface rounded-sm" />
        </div>
        <div className="h-4 w-full bg-bg-surface rounded-sm" />
        <div className="h-4 w-5/6 bg-bg-surface rounded-sm" />
      </div>
    );
  }

  if (loadError || !notes) {
    return (
      <div className="p-5 bg-bg-elevated border-t border-border-gold flex flex-wrap items-center justify-between gap-3">
        <span className="text-xs text-status-rose">
          {loadError || 'Unable to load topic notes.'}
        </span>
        <button
          type="button"
          onClick={() => void fetchNotes()}
          className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle bg-bg-surface text-[10px] uppercase tracking-wider text-text-primary hover:border-border-gold cursor-pointer"
        >
          <RefreshCw className="w-3 h-3" />
          <span>Retry</span>
        </button>
      </div>
    );
  }

  return (
    <div className="p-3.5 sm:p-5 bg-bg-elevated border-t border-border-gold space-y-4">
      {/* Top Action Row: Full Reader / Back / Edit/Reset & Top-Right Platform|Personal Switch */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-2">
          {viewMode === 'platform' && onOpenReader && (
            <button
              type="button"
              onClick={() => onOpenReader(notes)}
              title="Open Full Reader Drawer with Table of Contents"
              className="px-2.5 py-1.5 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider font-semibold cursor-pointer"
            >
              <BookOpenText className="w-3.5 h-3.5" />
              <span>Full Reader</span>
            </button>
          )}

          {backTargetTitle && onGoBack && (
            <button
              type="button"
              onClick={onGoBack}
              className="px-2.5 py-1.5 rounded-sm border border-border-subtle bg-bg-surface text-text-secondary hover:text-accent-gold hover:border-border-gold transition-all inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider cursor-pointer"
            >
              <ArrowLeft className="w-3 h-3" />
              <span className="max-w-[200px] truncate">Back: {backTargetTitle}</span>
            </button>
          )}

          {viewMode === 'personal' && !isEditing && (
            <>
              <button
                type="button"
                onClick={handleStartEdit}
                title="Edit Personal Notes"
                className="px-2.5 py-1.5 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider font-semibold cursor-pointer"
              >
                <Edit3 className="w-3.5 h-3.5" />
                <span>Edit</span>
              </button>

              <button
                type="button"
                disabled={resetting}
                onClick={() => void handleResetPersonal()}
                title="Reset Personal Notes to Platform Notes"
                className="px-2.5 py-1.5 rounded-sm border border-border-subtle bg-bg-surface text-text-muted hover:text-text-primary hover:border-border-gold disabled:opacity-50 transition-all inline-flex items-center gap-1.5 text-[10px] uppercase tracking-wider cursor-pointer"
              >
                <RotateCcw className="w-3 h-3" />
                <span>{resetting ? 'Resetting...' : 'Reset'}</span>
              </button>
            </>
          )}
        </div>

        {/* Compact Top-Right Platform | Personal Pill Toggle */}
        <div className="flex items-center gap-2.5 ml-auto">
          <span
            className={`text-[10px] uppercase tracking-wider transition-colors ${
              viewMode === 'platform'
                ? 'text-accent-gold font-semibold'
                : 'text-text-muted'
            }`}
          >
            Platform
          </span>

          <button
            type="button"
            role="switch"
            aria-checked={viewMode === 'personal'}
            aria-label="Toggle between Platform Notes and Personal Notes"
            title="Toggle between Platform Notes and Personal Notes"
            onClick={handleToggleMode}
            className={`relative inline-flex h-5 w-9 items-center rounded-full border transition-colors cursor-pointer ${
              viewMode === 'personal'
                ? 'bg-accent-gold border-accent-gold'
                : 'bg-bg-surface border-border-subtle'
            }`}
          >
            <span
              className={`inline-block h-3.5 w-3.5 transform rounded-full transition-transform ${
                viewMode === 'personal'
                  ? 'translate-x-4 bg-[#0A0A0B]'
                  : 'translate-x-1 bg-accent-gold'
              }`}
            />
          </button>

          <span
            className={`text-[10px] uppercase tracking-wider transition-colors ${
              viewMode === 'personal'
                ? 'text-accent-gold font-semibold'
                : 'text-text-muted'
            }`}
          >
            Personal
          </span>
        </div>
      </div>

      {/* Single-View Notes Body */}
      {viewMode === 'platform' ? (
        notes.contentFormat === 'markdown' ? (
          <div className="p-1">
            <MarkdownNoteRenderer
              markdown={notes.platformNotes}
              idPrefix={`inline-${notes.topicId}-`}
              onNavigateTopic={(targetId) => onNavigateTopic?.(targetId, notes.topicId)}
            />
          </div>
        ) : (
          <div className="text-[14.5px] leading-[1.7] text-text-secondary p-1">
            <FormattedNoteText text={notes.platformNotes} />
          </div>
        )
      ) : isEditing ? (
        <div className="space-y-2.5">
          <textarea
            rows={8}
            autoFocus
            value={draft}
            onChange={(event) => setDraft(event.target.value)}
            aria-label={`Personal notes editor for ${notes.title}`}
            className="w-full bg-bg-surface border border-border-gold p-3 text-[14px] text-text-primary focus:outline-none rounded-sm leading-relaxed font-mono"
          />
          <div className="flex justify-end gap-2">
            <button
              type="button"
              disabled={saving}
              onClick={() => void handleSavePersonal()}
              className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-3.5 py-1.5 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 disabled:opacity-60 transition-colors cursor-pointer"
            >
              <Save className="w-3 h-3" />
              <span>{saving ? 'Saving...' : 'Save Notes'}</span>
            </button>
            <button
              type="button"
              disabled={saving}
              onClick={() => {
                setIsEditing(false);
                setDraft(notes.personalNotes);
              }}
              className="px-3.5 py-1.5 bg-bg-surface border border-border-subtle hover:border-border-gold text-text-secondary hover:text-text-primary text-[10px] uppercase tracking-wider rounded-sm transition-colors cursor-pointer"
            >
              Cancel
            </button>
          </div>
        </div>
      ) : notes.contentFormat === 'markdown' ? (
        <div className="p-1">
          <MarkdownNoteRenderer
            markdown={notes.personalNotes}
            idPrefix={`personal-${notes.topicId}-`}
            onNavigateTopic={(targetId) => onNavigateTopic?.(targetId, notes.topicId)}
          />
        </div>
      ) : (
        <div className="text-[14.5px] leading-[1.7] text-text-secondary p-1">
          <FormattedNoteText text={notes.personalNotes} />
        </div>
      )}

      {/* Inline Ask Buildora AI Contextual Mentor Drawer */}
      {renderAiSection ? (
        renderAiSection(notes)
      ) : (
        <AskBuildoraDrawer
          topicId={notes.topicId}
          topicTitle={notes.title}
          formatAnswer={(text) => <FormattedNoteText text={text} />}
        />
      )}
    </div>
  );
}
