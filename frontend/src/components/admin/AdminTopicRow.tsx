'use client';

import type { KeyboardEvent } from 'react';
import { BookMarked, Save, Trash2, X } from 'lucide-react';
import { EditableText } from '@/components/admin/EditableText';
import type { AdminCurriculumTopic, Difficulty } from '@/types/buildora';

interface AdminTopicRowProps {
  topic: AdminCurriculumTopic;
  isNotesOpen: boolean;
  isSavingNote?: boolean;
  onToggleNotes: () => void;
  onCloseNotes: () => void;
  onUpdateTitle: (nextTitle: string) => void;
  onUpdateDifficulty: (nextDifficulty: Difficulty) => void;
  onPlatformNotesChange: (nextNotes: string) => void;
  onSavePlatformNotes: () => void;
  onRequestDelete: () => void;
}

const DIFFICULTY_SELECT_STYLES: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border-status-emerald/45 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border-status-amber/45 text-status-amber',
  Advanced: 'bg-status-rose/15 border-status-rose/45 text-status-rose',
};

/**
 * Editable Admin lecture topic row featuring inline EditableText title, color-coded
 * Difficulty dropdown, delete button, and click-to-expand inline Official Platform Notes panel.
 */
export function AdminTopicRow({
  topic,
  isNotesOpen,
  isSavingNote = false,
  onToggleNotes,
  onCloseNotes,
  onUpdateTitle,
  onUpdateDifficulty,
  onPlatformNotesChange,
  onSavePlatformNotes,
  onRequestDelete,
}: AdminTopicRowProps) {
  const handleRowKeyDown = (event: KeyboardEvent<HTMLDivElement>) => {
    if (event.key === 'Enter' || event.key === ' ') {
      event.preventDefault();
      onToggleNotes();
    }
  };

  return (
    <div>
      <div
        role="button"
        tabIndex={0}
        onClick={onToggleNotes}
        onKeyDown={handleRowKeyDown}
        aria-expanded={isNotesOpen}
        title="Click topic to view & edit Official Platform Notes"
        className={`flex flex-col sm:flex-row sm:items-center justify-between p-4 hover:bg-bg-elevated/50 cursor-pointer transition-colors gap-3 ${
          isNotesOpen ? 'bg-bg-elevated/60' : ''
        }`}
      >
        <div className="flex items-center gap-3 flex-1 min-w-0 text-sm text-text-primary font-light">
          <EditableText value={topic.title} onSave={onUpdateTitle} />
        </div>

        <div
          onClick={(event) => event.stopPropagation()}
          className="flex items-center gap-3 self-end sm:self-center shrink-0"
        >
          <select
            value={topic.difficulty}
            onChange={(event) =>
              onUpdateDifficulty(event.target.value as Difficulty)
            }
            aria-label={`Difficulty for ${topic.title}`}
            title="Change Difficulty Tag"
            className={`text-[10px] uppercase tracking-wider px-2.5 py-1 rounded border font-semibold cursor-pointer focus:outline-none ${
              DIFFICULTY_SELECT_STYLES[topic.difficulty]
            }`}
          >
            <option value="Beginner" className="bg-bg-surface text-status-emerald">
              Beginner
            </option>
            <option value="Intermediate" className="bg-bg-surface text-status-amber">
              Intermediate
            </option>
            <option value="Advanced" className="bg-bg-surface text-status-rose">
              Advanced
            </option>
          </select>

          <button
            type="button"
            onClick={onRequestDelete}
            title="Remove Subtopic"
            aria-label={`Delete ${topic.title}`}
            className="p-1.5 rounded-sm text-text-muted hover:text-status-rose hover:bg-rose-950/30 transition-colors cursor-pointer"
          >
            <Trash2 className="w-3.5 h-3.5" />
          </button>
        </div>
      </div>

      {/* Inline Official Platform Notes Panel */}
      {isNotesOpen && (
        <div
          onClick={(event) => event.stopPropagation()}
          className="p-5 bg-bg-elevated border-t border-border-gold space-y-3"
        >
          <div className="flex items-center justify-between gap-2">
            <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold flex items-center gap-1.5 min-w-0 truncate">
              <BookMarked className="w-3.5 h-3.5 shrink-0" />
              <span className="truncate">Official Platform Notes — {topic.title}</span>
            </span>

            <button
              type="button"
              onClick={onCloseNotes}
              className="text-[10px] uppercase tracking-wider text-text-muted hover:text-text-primary inline-flex items-center gap-1 shrink-0 cursor-pointer"
            >
              <X className="w-3.5 h-3.5" />
              <span>Close</span>
            </button>
          </div>

          <textarea
            rows={4}
            autoFocus
            placeholder="Enter official platform reference notes, key definitions, and architectural standards shown to students..."
            value={topic.platformNotes}
            onChange={(event) => onPlatformNotesChange(event.target.value)}
            aria-label={`Official Platform Notes for ${topic.title}`}
            className="w-full bg-bg-surface border border-border-subtle p-3 text-xs sm:text-[13px] text-text-primary focus:border-border-gold focus:outline-none rounded-sm leading-relaxed"
          />

          <div className="flex justify-end">
            <button
              type="button"
              disabled={isSavingNote}
              onClick={onSavePlatformNotes}
              className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-4 py-1.5 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 disabled:opacity-60 transition-colors cursor-pointer"
            >
              <Save className="w-3 h-3" />
              <span>{isSavingNote ? 'Syncing Note...' : 'Save & Sync Note'}</span>
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
