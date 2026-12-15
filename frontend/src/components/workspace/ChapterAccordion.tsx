'use client';

import type { ReactNode } from 'react';
import { ChevronDown } from 'lucide-react';
import { LectureRow } from '@/components/workspace/LectureRow';
import type { CurriculumChapter, CurriculumTopicMeta } from '@/types/buildora';

interface ChapterAccordionProps {
  chapter: CurriculumChapter;
  isExpanded: boolean;
  openTopicNoteIds: Set<string>;
  highlightedTopicId: string | null;
  onToggleChapter: (chapterId: string) => void;
  onToggleExpandNotes: (topicId: string) => void;
  onToggleTopicDone: (topicId: string) => void;
  onToggleTopicBookmark: (topicId: string) => void;
  renderTopicNotes?: (topic: CurriculumTopicMeta) => ReactNode;
}

/**
 * Level 2 lecture/chapter accordion rendering nested LectureRow topics and chapter progress.
 */
export function ChapterAccordion({
  chapter,
  isExpanded,
  openTopicNoteIds,
  highlightedTopicId,
  onToggleChapter,
  onToggleExpandNotes,
  onToggleTopicDone,
  onToggleTopicBookmark,
  renderTopicNotes,
}: ChapterAccordionProps) {
  return (
    <div className="bg-bg-surface border border-border-subtle rounded-sm overflow-hidden transition-colors">
      <button
        type="button"
        onClick={() => onToggleChapter(chapter.id)}
        aria-expanded={isExpanded}
        className="w-full flex items-center justify-between gap-3 sm:gap-4 p-3.5 sm:p-4 hover:bg-bg-elevated/60 transition-colors text-left cursor-pointer"
      >
        <span className="text-sm font-medium text-text-primary min-w-0">{chapter.title}</span>

        <div className="flex items-center gap-3 shrink-0">
          <span className="text-xs font-mono text-text-muted">
            {chapter.completed} / {chapter.total}
          </span>
          <ChevronDown
            className={`w-4 h-4 text-text-muted transition-transform duration-200 ${
              isExpanded ? 'rotate-180' : ''
            }`}
          />
        </div>
      </button>

      {isExpanded && (
        <div className="border-t border-border-subtle divide-y divide-border-subtle">
          {chapter.topics.map((topic) => (
            <LectureRow
              key={topic.id}
              topic={topic}
              isNotesExpanded={openTopicNoteIds.has(topic.id)}
              isHighlighted={highlightedTopicId === topic.id}
              onToggleExpandNotes={onToggleExpandNotes}
              onToggleDone={onToggleTopicDone}
              onToggleBookmark={onToggleTopicBookmark}
              notesSlot={renderTopicNotes ? renderTopicNotes(topic) : undefined}
            />
          ))}
        </div>
      )}
    </div>
  );
}
