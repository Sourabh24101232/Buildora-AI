'use client';

import type { DragEvent, ReactNode } from 'react';
import { ChevronDown, GripVertical, Plus, Trash2 } from 'lucide-react';
import { EditableText } from '@/components/admin/EditableText';
import type { AdminCurriculumChapter, AdminCurriculumTopic } from '@/types/buildora';

interface AdminChapterCardProps {
  stepId: string;
  chapter: AdminCurriculumChapter;
  chapterIndex: number;
  isExpanded: boolean;
  isDragging?: boolean;
  mutating?: boolean;
  onToggleExpand: () => void;
  onUpdateTitle: (nextTitle: string) => void;
  onAddTopic: () => void;
  onRequestDeleteChapter: () => void;
  onInsertChapterAfter: () => void;
  onRequestDeleteTopic: (topic: AdminCurriculumTopic) => void;
  onDragStart: () => void;
  onDrop: () => void;
  onDragEnd: () => void;
  renderTopicRow?: (topic: AdminCurriculumTopic, chapterId: string) => ReactNode;
}

/**
 * Nested Admin Lecture/Chapter accordion card featuring a six-dot drag handle (⋮⋮),
 * inline EditableText title, + Topic button, rose delete icon, and bottom-right + Lecture button.
 */
export function AdminChapterCard({
  chapter,
  isExpanded,
  isDragging = false,
  mutating = false,
  onToggleExpand,
  onUpdateTitle,
  onAddTopic,
  onRequestDeleteChapter,
  onInsertChapterAfter,
  onRequestDeleteTopic,
  onDragStart,
  onDrop,
  onDragEnd,
  renderTopicRow,
}: AdminChapterCardProps) {
  const handleDragStart = (event: DragEvent<HTMLDivElement>) => {
    event.stopPropagation();
    event.dataTransfer.effectAllowed = 'move';
    onDragStart();
  };

  const handleDragOver = (event: DragEvent<HTMLDivElement>) => {
    event.preventDefault();
    event.stopPropagation();
  };

  const handleDrop = (event: DragEvent<HTMLDivElement>) => {
    event.preventDefault();
    event.stopPropagation();
    onDrop();
  };

  return (
    <div
      draggable
      onDragStart={handleDragStart}
      onDragOver={handleDragOver}
      onDrop={handleDrop}
      onDragEnd={onDragEnd}
      className={`space-y-2 transition-opacity ${isDragging ? 'opacity-50' : ''}`}
    >
      <div className="bg-bg-surface border border-border-subtle rounded-sm overflow-hidden">
        <div
          role="button"
          tabIndex={0}
          onClick={onToggleExpand}
          onKeyDown={(event) => {
            if (event.key === 'Enter' || event.key === ' ') {
              event.preventDefault();
              onToggleExpand();
            }
          }}
          aria-expanded={isExpanded}
          className="w-full flex flex-col sm:flex-row sm:items-center justify-between p-3.5 sm:p-4 hover:bg-bg-elevated/40 transition-colors text-left cursor-pointer gap-2.5 sm:gap-3"
        >
          <div className="flex items-center gap-2.5 sm:gap-3 flex-wrap min-w-0 w-full sm:w-auto">
            <span
              onClick={(event) => event.stopPropagation()}
              title="Drag to reorder lecture"
              aria-label={`Drag ${chapter.title}`}
              className="text-text-muted hover:text-accent-gold cursor-grab active:cursor-grabbing shrink-0"
            >
              <GripVertical className="w-4 h-4" />
            </span>

            <span className="text-sm font-medium text-text-primary min-w-0 flex-1">
              <EditableText value={chapter.title} onSave={onUpdateTitle} />
            </span>
          </div>

          <div
            className="flex items-center gap-2.5 self-end sm:self-center shrink-0"
            onClick={(event) => event.stopPropagation()}
          >
            <button
              type="button"
              disabled={mutating}
              onClick={onAddTopic}
              title="Add Subtopic to this Lecture"
              className="bg-accent-gold-tint border border-border-gold text-accent-gold px-2.5 py-1 text-[9px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 hover:bg-accent-gold hover:text-[#0A0A0B] transition-colors cursor-pointer"
            >
              <Plus className="w-3 h-3" /> Topic
            </button>

            <button
              type="button"
              onClick={onRequestDeleteChapter}
              title="Delete Lecture"
              aria-label={`Delete ${chapter.title}`}
              className="p-1.5 rounded-sm text-status-rose hover:bg-rose-600 hover:text-white transition-colors cursor-pointer"
            >
              <Trash2 className="w-3.5 h-3.5" />
            </button>

            <button
              type="button"
              onClick={onToggleExpand}
              aria-label={isExpanded ? 'Collapse lecture' : 'Expand lecture'}
              className="p-1 text-text-muted cursor-pointer"
            >
              <ChevronDown
                className={`w-4 h-4 transition-transform duration-200 ${
                  isExpanded ? 'rotate-180' : ''
                }`}
              />
            </button>
          </div>
        </div>

        {isExpanded && (
          <div className="border-t border-border-subtle divide-y divide-border-subtle">
            {chapter.topics.length === 0 ? (
              <div className="p-6 text-center">
                <p className="text-xs text-text-muted border border-dashed border-border-subtle py-4 px-6 rounded-sm">
                  No topics in this lecture yet. Click{' '}
                  <strong className="text-accent-gold">+ Topic</strong> above to add one.
                </p>
              </div>
            ) : (
              chapter.topics.map((topic) =>
                renderTopicRow ? (
                  renderTopicRow(topic, chapter.id)
                ) : (
                  <div
                    key={topic.id}
                    className="p-3.5 px-4 flex items-center justify-between gap-3 text-xs sm:text-sm"
                  >
                    <span className="text-text-primary">{topic.title}</span>
                    <div className="flex items-center gap-2 shrink-0">
                      <span className="font-mono text-[10px] uppercase tracking-wider text-text-muted">
                        {topic.difficulty}
                      </span>
                      <button
                        type="button"
                        onClick={() => onRequestDeleteTopic(topic)}
                        title="Delete Topic"
                        aria-label={`Delete ${topic.title}`}
                        className="p-1 rounded-sm text-status-rose hover:bg-rose-600 hover:text-white transition-colors cursor-pointer"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>
                )
              )
            )}
          </div>
        )}
      </div>

      {/* Bottom-Right + After Each Lecture Card */}
      <div className="flex justify-end">
        <button
          type="button"
          disabled={mutating}
          onClick={onInsertChapterAfter}
          title={`Insert New Lecture After "${chapter.title}"`}
          aria-label={`Insert lecture after ${chapter.title}`}
          className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
        >
          <Plus className="w-3.5 h-3.5" />
        </button>
      </div>
    </div>
  );
}
