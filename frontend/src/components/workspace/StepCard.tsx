'use client';

import type { ReactNode } from 'react';
import { Check, ChevronDown, Layers3 } from 'lucide-react';
import { ChapterAccordion } from '@/components/workspace/ChapterAccordion';
import type { CurriculumStep, CurriculumTopicMeta, ProjectStep } from '@/types/buildora';

interface StepCardProps {
  step: CurriculumStep;
  isExpanded: boolean;
  expandedChapterIds: Set<string>;
  openTopicNoteIds: Set<string>;
  highlightedId: string | null;
  onToggleStep: (stepId: string) => void;
  onToggleChapter: (chapterId: string) => void;
  onToggleExpandNotes: (topicId: string) => void;
  onToggleTopicDone: (topicId: string) => void;
  onToggleTopicBookmark: (topicId: string) => void;
  renderTopicNotes?: (topic: CurriculumTopicMeta) => ReactNode;
  renderProjectPanel?: (step: ProjectStep) => ReactNode;
}

/**
 * Level 1 curriculum step accordion card with 4px accent top border, clean green check icon
 * on completion (without "Step Mastered" text), and nested ChapterAccordions or project slot.
 */
export function StepCard({
  step,
  isExpanded,
  expandedChapterIds,
  openTopicNoteIds,
  highlightedId,
  onToggleStep,
  onToggleChapter,
  onToggleExpandNotes,
  onToggleTopicDone,
  onToggleTopicBookmark,
  renderTopicNotes,
  renderProjectPanel,
}: StepCardProps) {
  const isCompleted = step.total > 0 && step.completed >= step.total;
  const isHighScoringProject =
    step.isProject &&
    step.latestAudit !== null &&
    step.latestAudit.overallScore >= 90;
  const isHighlighted = highlightedId === step.id;

  const borderClass = isHighScoringProject
    ? 'border-status-emerald/50 shadow-[0_0_25px_rgba(16,185,129,0.08)]'
    : isCompleted
      ? 'border-status-emerald/40'
      : step.isProject
        ? 'border-border-gold'
        : 'border-border-subtle';

  return (
    <article
      id={`workspace-step-${step.id}`}
      className={`bg-bg-surface border ${borderClass} ${
        isHighlighted ? 'ring-1 ring-accent-gold/40' : ''
      } shadow-sm rounded-sm overflow-hidden transition-all`}
    >
      <button
        type="button"
        onClick={() => onToggleStep(step.id)}
        aria-expanded={isExpanded}
        className={`w-full flex flex-col sm:flex-row sm:items-center justify-between p-5 gap-3 border-t-4 ${
          step.isProject ? 'border-t-accent-gold' : 'border-t-text-muted'
        } hover:bg-bg-elevated/50 transition-colors text-left cursor-pointer`}
      >
        <div className="flex items-center gap-3 flex-wrap min-w-0">
          <span className="font-serif text-lg text-text-primary font-medium">
            {step.title}
          </span>

          {step.isProject && (
            <span className="text-[9px] uppercase tracking-widest text-accent-gold bg-accent-gold-tint px-2.5 py-0.5 rounded border border-border-gold font-semibold inline-flex items-center gap-1.5 shrink-0">
              <Layers3 className="w-3 h-3" /> Project Milestone
            </span>
          )}

          {isCompleted && (
            <span
              className="w-5 h-5 rounded-full bg-status-emerald/15 border border-status-emerald/50 text-status-emerald inline-flex items-center justify-center shrink-0"
              title="Completed"
              aria-label="Step completed"
            >
              <Check className="w-3 h-3 stroke-[2.5]" />
            </span>
          )}
        </div>

        <div className="flex items-center gap-4 self-end sm:self-center shrink-0">
          <span className="text-xs font-mono text-text-muted">
            {step.completed} / {step.total}
          </span>
          <ChevronDown
            className={`w-5 h-5 text-text-muted transition-transform duration-300 ${
              isExpanded ? 'rotate-180' : ''
            }`}
          />
        </div>
      </button>

      {isExpanded && (
        <div className="border-t border-border-subtle bg-bg-elevated/40 p-4 sm:p-6 space-y-6">
          {step.isProject ? (
            renderProjectPanel ? (
              renderProjectPanel(step)
            ) : (
              <div className="bg-bg-surface border border-border-subtle rounded-sm p-5 text-xs text-text-secondary">
                {step.choices.length} project implementation tracks configured (interactive specs
                and AI audit panels wired in Stage 6, Steps 37–40).
              </div>
            )
          ) : (
            <div className="space-y-3">
              {step.chapters.map((chapter) => (
                <ChapterAccordion
                  key={chapter.id}
                  chapter={chapter}
                  isExpanded={expandedChapterIds.has(chapter.id)}
                  openTopicNoteIds={openTopicNoteIds}
                  highlightedTopicId={highlightedId}
                  onToggleChapter={onToggleChapter}
                  onToggleExpandNotes={onToggleExpandNotes}
                  onToggleTopicDone={onToggleTopicDone}
                  onToggleTopicBookmark={onToggleTopicBookmark}
                  renderTopicNotes={renderTopicNotes}
                />
              ))}
            </div>
          )}
        </div>
      )}
    </article>
  );
}
