'use client';

import { useEffect, useId, useMemo, useRef, useState } from 'react';
import { ArrowLeft, BookOpenText, Clock, List, X } from 'lucide-react';
import { MarkdownNoteRenderer } from '@/components/workspace/MarkdownNoteRenderer';
import { estimateReadingMinutes, extractMarkdownToc } from '@/lib/markdownUtils';
import type { Difficulty, TopicNotesResponse } from '@/types/buildora';

interface NoteReaderDrawerProps {
  isOpen: boolean;
  notes: TopicNotesResponse | null;
  loading?: boolean;
  difficulty?: Difficulty;
  canGoBack?: boolean;
  backTitle?: string;
  onGoBack?: () => void;
  onClose: () => void;
  onNavigateTopic: (topicId: string) => void;
}

const DIFFICULTY_BADGE: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border-status-emerald/40 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border-status-amber/40 text-status-amber',
  Advanced: 'bg-status-rose/15 border-status-rose/40 text-status-rose',
};

/**
 * Full-height right-side Reader Drawer built on the native `<dialog>` element
 * (`showModal()`) with sticky Table of Contents, scroll-spy, and in-drawer topic jumping.
 */
export function NoteReaderDrawer({
  isOpen,
  notes,
  loading = false,
  difficulty,
  canGoBack = false,
  backTitle,
  onGoBack,
  onClose,
  onNavigateTopic,
}: NoteReaderDrawerProps) {
  const dialogRef = useRef<HTMLDialogElement | null>(null);
  const contentScrollRef = useRef<HTMLDivElement | null>(null);
  const titleId = useId();
  const idPrefix = useMemo(
    () => `reader-${notes?.topicId ?? 'topic'}-`,
    [notes?.topicId]
  );

  const [activeHeadingId, setActiveHeadingId] = useState<string>('');
  const [mobileTocOpen, setMobileTocOpen] = useState<boolean>(false);

  const markdownBody = notes?.platformNotes ?? '';
  const isMarkdown = notes?.contentFormat === 'markdown';
  const tocItems = useMemo(
    () => (isMarkdown ? extractMarkdownToc(markdownBody) : []),
    [isMarkdown, markdownBody]
  );
  const readingMinutes = useMemo(
    () => estimateReadingMinutes(markdownBody),
    [markdownBody]
  );

  // Open/close native modal <dialog> cleanly without manually locking html/body overflow
  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog) return;

    if (isOpen) {
      if (!dialog.open) {
        dialog.showModal();
      }
      contentScrollRef.current?.scrollTo({ top: 0 });
      setMobileTocOpen(false);
    } else if (dialog.open) {
      dialog.close();
    }
  }, [isOpen, notes?.topicId]);

  // Progressive enhancement light-dismiss fallback when `closedby` is unsupported (e.g. Safari)
  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog) return;
    if ('closedBy' in HTMLDialogElement.prototype) return;

    const isOutside = (event: PointerEvent) => {
      const rect = dialog.getBoundingClientRect();
      return (
        event.clientX < rect.left ||
        event.clientX > rect.right ||
        event.clientY < rect.top ||
        event.clientY > rect.bottom
      );
    };

    let pressedOutside = false;
    const handlePointerDown = (event: PointerEvent) => {
      pressedOutside = isOutside(event);
    };
    const handlePointerUp = (event: PointerEvent) => {
      if (pressedOutside && isOutside(event)) {
        dialog.close();
      }
    };

    dialog.addEventListener('pointerdown', handlePointerDown);
    dialog.addEventListener('pointerup', handlePointerUp);
    return () => {
      dialog.removeEventListener('pointerdown', handlePointerDown);
      dialog.removeEventListener('pointerup', handlePointerUp);
    };
  }, []);

  // Scroll-spy active heading inside drawer
  useEffect(() => {
    if (!isOpen || !isMarkdown || tocItems.length === 0) {
      setActiveHeadingId('');
      return;
    }

    const scrollRoot = contentScrollRef.current;
    if (!scrollRoot) return;

    setActiveHeadingId(`${idPrefix}${tocItems[0].id}`);

    const elements = tocItems
      .map((item) => document.getElementById(`${idPrefix}${item.id}`))
      .filter((el): el is HTMLElement => el !== null);

    if (elements.length === 0) return;

    const observer = new IntersectionObserver(
      (entries) => {
        const visible = entries
          .filter((entry) => entry.isIntersecting)
          .sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top);
        if (visible[0]?.target?.id) {
          setActiveHeadingId(visible[0].target.id);
        }
      },
      {
        root: scrollRoot,
        rootMargin: '-10% 0px -70% 0px',
        threshold: 0,
      }
    );

    elements.forEach((el) => observer.observe(el));
    return () => observer.disconnect();
  }, [idPrefix, isMarkdown, isOpen, tocItems]);

  const handleJumpHeading = (slug: string) => {
    const target = document.getElementById(`${idPrefix}${slug}`);
    if (target) {
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      setActiveHeadingId(`${idPrefix}${slug}`);
    }
    setMobileTocOpen(false);
  };

  return (
    <dialog
      ref={dialogRef}
      aria-labelledby={titleId}
      onClose={onClose}
      {...({ closedby: 'any' } as Record<string, string>)}
      className="buildora-reader-dialog m-0 ml-auto h-dvh max-h-dvh w-full max-w-5xl bg-bg-surface text-text-primary border-l border-border-gold shadow-2xl p-0"
    >
      <div className="flex flex-col h-full">
        {/* Sticky Top Header */}
        <header className="flex items-start justify-between gap-4 px-5 py-4 border-b border-border-subtle bg-bg-elevated shrink-0">
          <div className="min-w-0 space-y-1.5">
            <div className="flex flex-wrap items-center gap-2">
              {canGoBack && onGoBack && (
                <button
                  type="button"
                  onClick={onGoBack}
                  className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-bg-surface border border-border-subtle hover:border-border-gold text-[10px] uppercase tracking-wider text-accent-gold transition-colors cursor-pointer"
                >
                  <ArrowLeft className="w-3 h-3" />
                  <span className="max-w-[180px] truncate">
                    {backTitle ? `Back: ${backTitle}` : 'Back'}
                  </span>
                </button>
              )}

              <span className="text-[10px] uppercase tracking-[0.2em] text-accent-gold font-mono inline-flex items-center gap-1.5">
                <BookOpenText className="w-3.5 h-3.5" />
                <span>Full Reader</span>
              </span>

              {difficulty && (
                <span
                  className={`text-[10px] uppercase tracking-wider px-2 py-0.5 rounded border font-semibold ${DIFFICULTY_BADGE[difficulty]}`}
                >
                  {difficulty}
                </span>
              )}

              {notes && (
                <span className="text-[10px] font-mono text-text-muted inline-flex items-center gap-1">
                  <Clock className="w-3 h-3" />
                  <span>{readingMinutes} min read</span>
                </span>
              )}
            </div>

            <h1
              id={titleId}
              className="font-serif text-xl sm:text-2xl text-text-primary leading-snug"
            >
              {notes?.title || 'Loading Topic...'}
            </h1>
          </div>

          <div className="flex items-center gap-2 shrink-0">
            {tocItems.length > 0 && (
              <button
                type="button"
                onClick={() => setMobileTocOpen((prev) => !prev)}
                aria-expanded={mobileTocOpen}
                className="lg:hidden inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-sm border border-border-subtle bg-bg-surface text-[10px] uppercase tracking-wider text-text-secondary hover:border-border-gold cursor-pointer"
              >
                <List className="w-3.5 h-3.5 text-accent-gold" />
                <span>Contents</span>
              </button>
            )}

            <button
              type="button"
              onClick={() => dialogRef.current?.close()}
              aria-label="Close full reader"
              className="p-2 rounded-sm border border-border-subtle bg-bg-surface text-text-muted hover:text-text-primary hover:border-border-gold transition-colors cursor-pointer"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </header>

        {/* Mobile Collapsible ToC */}
        {mobileTocOpen && tocItems.length > 0 && (
          <nav
            aria-label="Table of Contents"
            className="lg:hidden px-5 py-3 bg-bg-elevated/90 border-b border-border-subtle max-h-56 overflow-y-auto shrink-0"
          >
            <ul className="space-y-1">
              {tocItems.map((item) => {
                const fullId = `${idPrefix}${item.id}`;
                const isActive = activeHeadingId === fullId;
                return (
                  <li key={item.id}>
                    <button
                      type="button"
                      onClick={() => handleJumpHeading(item.id)}
                      className={`w-full text-left py-1 text-xs transition-colors cursor-pointer ${
                        item.level === 3 ? 'pl-4' : 'pl-1 font-medium'
                      } ${
                        isActive
                          ? 'text-accent-gold'
                          : 'text-text-secondary hover:text-text-primary'
                      }`}
                    >
                      {item.text}
                    </button>
                  </li>
                );
              })}
            </ul>
          </nav>
        )}

        {/* Body Split: Desktop Sticky ToC + Scrollable Article */}
        <div className="flex flex-1 min-h-0">
          {tocItems.length > 0 && (
            <aside className="hidden lg:flex lg:flex-col w-64 shrink-0 border-r border-border-subtle bg-bg-primary/40 overflow-y-auto p-5">
              <div className="text-[10px] uppercase tracking-[0.2em] text-text-muted font-mono mb-3 flex items-center gap-1.5">
                <List className="w-3.5 h-3.5 text-accent-gold" />
                <span>On This Page</span>
              </div>
              <nav aria-label="Table of Contents" className="space-y-1">
                {tocItems.map((item) => {
                  const fullId = `${idPrefix}${item.id}`;
                  const isActive = activeHeadingId === fullId;
                  return (
                    <button
                      key={item.id}
                      type="button"
                      onClick={() => handleJumpHeading(item.id)}
                      className={`w-full text-left py-1.5 px-2 rounded-sm text-xs leading-snug transition-colors cursor-pointer border-l-2 ${
                        item.level === 3 ? 'pl-4 text-[11.5px]' : 'font-medium'
                      } ${
                        isActive
                          ? 'border-accent-gold bg-accent-gold-tint/60 text-accent-gold'
                          : 'border-transparent text-text-secondary hover:text-text-primary hover:bg-bg-elevated/60'
                      }`}
                    >
                      {item.text}
                    </button>
                  );
                })}
              </nav>
            </aside>
          )}

          <div
            ref={contentScrollRef}
            className="flex-1 min-w-0 overflow-y-auto px-5 sm:px-8 py-6"
          >
            {loading ? (
              <div className="space-y-3 animate-pulse">
                <div className="h-6 w-2/3 bg-bg-elevated rounded-sm" />
                <div className="h-4 w-full bg-bg-elevated rounded-sm" />
                <div className="h-4 w-11/12 bg-bg-elevated rounded-sm" />
                <div className="h-24 w-full bg-bg-elevated rounded-sm mt-4" />
              </div>
            ) : !notes ? (
              <p className="text-sm text-text-muted">Select a topic to read its complete notes.</p>
            ) : isMarkdown ? (
              <article className="max-w-3xl">
                <MarkdownNoteRenderer
                  markdown={notes.platformNotes}
                  idPrefix={idPrefix}
                  onNavigateTopic={onNavigateTopic}
                />
              </article>
            ) : (
              <article className="max-w-3xl text-[15px] leading-[1.8] text-text-secondary whitespace-pre-wrap">
                {notes.platformNotes}
              </article>
            )}
          </div>
        </div>
      </div>
    </dialog>
  );
}
