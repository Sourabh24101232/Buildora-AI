'use client';

import type { KeyboardEvent, MouseEvent, ReactNode } from 'react';
import { BookOpen, CheckCircle2, Circle, Star } from 'lucide-react';
import type { CurriculumTopicMeta, Difficulty } from '@/types/buildora';

interface LectureRowProps {
  topic: CurriculumTopicMeta;
  isNotesExpanded: boolean;
  isHighlighted?: boolean;
  onToggleExpandNotes: (topicId: string) => void;
  onToggleDone: (topicId: string) => void;
  onToggleBookmark: (topicId: string) => void;
  notesSlot?: ReactNode;
}

const DIFFICULTY_STYLES: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border-status-emerald/40 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border-status-amber/40 text-status-amber',
  Advanced: 'bg-status-rose/15 border-status-rose/40 text-status-rose',
};

/**
 * Level 3 lecture topic row supporting completion toggle (no strikethrough),
 * bookmarking, difficulty pill, and expandable single-view notes slot.
 */
export function LectureRow({
  topic,
  isNotesExpanded,
  isHighlighted = false,
  onToggleExpandNotes,
  onToggleDone,
  onToggleBookmark,
  notesSlot,
}: LectureRowProps) {
  const handleRowKeyDown = (event: KeyboardEvent<HTMLDivElement>) => {
    if (event.key === 'Enter' || event.key === ' ') {
      event.preventDefault();
      onToggleExpandNotes(topic.id);
    }
  };

  const handleDoneClick = (event: MouseEvent<HTMLButtonElement>) => {
    event.stopPropagation();
    onToggleDone(topic.id);
  };

  const handleStarClick = (event: MouseEvent<HTMLButtonElement>) => {
    event.stopPropagation();
    onToggleBookmark(topic.id);
  };

  return (
    <div id={`workspace-topic-${topic.id}`}>
      <div
        role="button"
        tabIndex={0}
        onClick={() => onToggleExpandNotes(topic.id)}
        onKeyDown={handleRowKeyDown}
        aria-expanded={isNotesExpanded}
        className={`flex flex-col sm:flex-row sm:items-center justify-between p-3.5 sm:p-4 hover:bg-bg-elevated/70 cursor-pointer transition-colors gap-2.5 sm:gap-3 ${
          isNotesExpanded ? 'bg-bg-elevated/60' : ''
        } ${isHighlighted ? 'ring-1 ring-inset ring-accent-gold/50 bg-accent-gold-tint/40' : ''}`}
      >
        <div className="flex items-center gap-3.5 flex-1 min-w-0">
          <button
            type="button"
            onClick={handleDoneClick}
            title={topic.done ? 'Mark as incomplete' : 'Mark as completed'}
            aria-label={
              topic.done ? `Mark ${topic.title} incomplete` : `Mark ${topic.title} completed`
            }
            className="shrink-0 transition-transform active:scale-90 cursor-pointer"
          >
            {topic.done ? (
              <CheckCircle2 className="w-5 h-5 text-accent-gold" />
            ) : (
              <Circle className="w-5 h-5 text-text-muted hover:text-accent-gold transition-colors" />
            )}
          </button>

          {/* Clean legible typography with zero strikethrough on completed topics */}
          <span
            className={`text-sm transition-colors ${
              topic.done ? 'text-text-primary font-normal' : 'text-text-secondary font-light'
            }`}
          >
            {topic.title}
          </span>
        </div>

        <div className="flex items-center flex-wrap gap-2.5 sm:gap-3 self-end sm:self-center shrink-0">
          <span className="text-[10px] text-accent-gold uppercase tracking-wider flex items-center gap-1 opacity-85">
            <BookOpen className="w-3.5 h-3.5" />
            <span className="hidden sm:inline">{isNotesExpanded ? 'Hide Notes' : 'Notes'}</span>
          </span>

          <span
            className={`text-[10px] uppercase tracking-wider px-2.5 py-1 rounded border font-semibold ${
              DIFFICULTY_STYLES[topic.difficulty]
            }`}
          >
            {topic.difficulty}
          </span>

          <button
            type="button"
            onClick={handleStarClick}
            title={topic.starred ? 'Remove Bookmark' : 'Bookmark Topic'}
            aria-label={topic.starred ? `Unbookmark ${topic.title}` : `Bookmark ${topic.title}`}
            className="p-1 transition-transform active:scale-90 cursor-pointer"
          >
            <Star
              className={`w-4 h-4 transition-colors ${
                topic.starred
                  ? 'fill-accent-gold text-accent-gold'
                  : 'text-text-muted hover:text-accent-gold'
              }`}
            />
          </button>
        </div>
      </div>

      {isNotesExpanded && (
        <div onClick={(event) => event.stopPropagation()}>
          {notesSlot ?? (
            <div className="p-4 bg-bg-elevated border-t border-border-gold text-xs text-text-muted">
              Loading lazy topic notes panel (wired in Step 35)...
            </div>
          )}
        </div>
      )}
    </div>
  );
}
