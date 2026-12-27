'use client';

import { useEffect, useState } from 'react';
import {
  BookOpen,
  CheckSquare,
  Circle,
  Eye,
  FileCode2,
  GitBranch,
  X,
} from 'lucide-react';
import { MarkdownNoteRenderer } from '@/components/workspace/MarkdownNoteRenderer';
import { FormattedNoteText } from '@/components/workspace/TopicNotesPanel';
import type { AdminCurriculumStep, Difficulty } from '@/types/buildora';

interface StudentPreviewModalProps {
  step: AdminCurriculumStep | null;
  onClose: () => void;
}

const PREVIEW_DIFFICULTY_STYLES: Record<Difficulty, string> = {
  Beginner: 'bg-status-emerald/15 border border-status-emerald/40 text-status-emerald',
  Intermediate: 'bg-status-amber/15 border border-status-amber/40 text-status-amber',
  Advanced: 'bg-status-rose/15 border border-status-rose/40 text-status-rose',
};

/**
 * Live Admin-to-Student read-only preview modal (`max-w-3xl`) rendering either a
 * Project Milestone (3 variant cards, interactive track spec inspection, and Platform Guidance)
 * or a Lecture Step (chapters, topics, difficulty badges) matching `/workspace`.
 */
export function StudentPreviewModal({ step, onClose }: StudentPreviewModalProps) {
  const [selectedChoiceId, setSelectedChoiceId] = useState<string | null>(null);
  const [expandedTopicId, setExpandedTopicId] = useState<string | null>(null);

  useEffect(() => {
    if (!step) return;
    if (step.isProject) {
      setSelectedChoiceId(step.choices[0]?.id ?? null);
    } else {
      setSelectedChoiceId(null);
    }
    setExpandedTopicId(null);
  }, [step]);

  useEffect(() => {
    if (!step) return;
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        event.preventDefault();
        onClose();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [step, onClose]);

  if (!step) return null;

  const selectedVariant = step.isProject
    ? step.choices.find((choice) => choice.id === selectedChoiceId) ??
      step.choices[0] ??
      null
    : null;

  return (
    <div
      className="fixed inset-0 z-50 bg-[#0A0A0B]/85 flex items-center justify-center p-4"
      onClick={onClose}
      role="dialog"
      aria-modal="true"
      aria-labelledby="student-preview-modal-title"
    >
      <div
        className="w-full max-w-3xl bg-bg-surface border border-border-gold p-6 sm:p-7 rounded-sm shadow-2xl space-y-5 max-h-[85vh] overflow-y-auto"
        onClick={(event) => event.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-start justify-between border-b border-border-subtle pb-4 gap-4">
          <div className="min-w-0">
            <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-mono inline-flex items-center gap-1.5">
              <Eye className="w-3.5 h-3.5" />
              <span>Student View Live Preview</span>
            </span>
            <div className="flex flex-wrap items-center gap-2.5 mt-1.5">
              <h3
                id="student-preview-modal-title"
                className="font-serif text-xl sm:text-2xl text-text-primary leading-snug"
              >
                {step.title}
              </h3>
              {step.isProject && (
                <span className="text-[9px] uppercase tracking-widest text-accent-gold bg-accent-gold-tint px-2.5 py-0.5 rounded border border-border-gold font-semibold inline-flex items-center gap-1.5">
                  <GitBranch className="w-3 h-3" /> Project Milestone
                </span>
              )}
            </div>
          </div>

          <button
            type="button"
            onClick={onClose}
            aria-label="Close Student Preview"
            className="p-1.5 text-text-muted hover:text-text-primary transition-colors cursor-pointer shrink-0"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Body */}
        {step.isProject ? (
          <div className="space-y-5">
            {/* 3 Implementation Variant Cards matching ProjectStepCard */}
            <div className="space-y-2.5">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <span className="text-[11px] uppercase tracking-wider text-text-secondary font-medium">
                  Select Implementation Variant
                </span>
                <span className="text-[11px] font-mono text-text-muted">
                  Click any track to inspect specifications
                </span>
              </div>

              <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                {step.choices.map((variant) => {
                  const isSelected = selectedVariant?.id === variant.id;
                  return (
                    <button
                      key={variant.id}
                      type="button"
                      onClick={() => setSelectedChoiceId(variant.id)}
                      className={`text-left p-4 rounded-sm border transition-all flex flex-col justify-between gap-3 cursor-pointer ${
                        isSelected
                          ? 'bg-accent-gold-tint/60 border-accent-gold shadow-sm'
                          : 'bg-bg-elevated/80 border-border-subtle hover:border-border-gold'
                      }`}
                    >
                      <div className="space-y-2">
                        <div className="flex items-center justify-between gap-2">
                          <span
                            className={`text-[10px] uppercase tracking-wider px-2 py-0.5 rounded font-semibold ${PREVIEW_DIFFICULTY_STYLES[variant.difficulty]}`}
                          >
                            {variant.difficulty}
                          </span>
                          <span className="text-[10px] font-mono text-text-muted">
                            {variant.expectations.length} specs
                          </span>
                        </div>
                        <div className="font-serif text-base text-text-primary leading-snug">
                          {variant.title}
                        </div>
                      </div>

                      {isSelected && (
                        <div className="text-[10px] uppercase tracking-widest text-accent-gold font-mono">
                          Selected Track
                        </div>
                      )}
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Variant Checklist Preview matching ProjectSpecsChecklist */}
            {selectedVariant && (
              <div className="bg-bg-elevated/70 border border-border-subtle rounded-sm p-4 space-y-3">
                <div className="flex items-center justify-between gap-2">
                  <span className="text-[11px] uppercase tracking-wider text-text-primary font-semibold inline-flex items-center gap-1.5">
                    <CheckSquare className="w-3.5 h-3.5 text-accent-gold" />
                    <span>
                      Architectural Specifications ({selectedVariant.expectations.length})
                    </span>
                  </span>
                  <span className="text-[10px] font-mono text-text-muted">
                    0/{selectedVariant.expectations.length} Specs Checked
                  </span>
                </div>

                {selectedVariant.expectations.length === 0 ? (
                  <p className="text-xs text-text-muted italic">
                    No architectural specifications defined for this variant yet.
                  </p>
                ) : (
                  <ul className="space-y-2">
                    {selectedVariant.expectations.map((spec) => (
                      <li
                        key={spec.id}
                        className="flex items-start gap-2.5 text-xs sm:text-sm text-text-secondary bg-bg-surface/80 border border-border-subtle/70 rounded-sm px-3 py-2"
                      >
                        <Circle className="w-3.5 h-3.5 text-text-muted mt-0.5 shrink-0" />
                        <span className="leading-relaxed">
                          <FormattedNoteText text={spec.label} />
                        </span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            )}

            {/* Attached Platform Reference Note matching ProjectSpecsChecklist guidance */}
            {step.platformNotes.trim() && (
              <div className="p-4 bg-accent-gold-tint/50 border border-border-gold rounded-sm space-y-2">
                <div className="text-[10px] uppercase tracking-wider text-accent-gold font-mono font-semibold inline-flex items-center gap-1.5">
                  <FileCode2 className="w-3.5 h-3.5" />
                  <span>Attached Platform Reference Note</span>
                </div>
                <div className="text-xs sm:text-sm text-text-secondary leading-relaxed">
                  <FormattedNoteText text={step.platformNotes} />
                </div>
              </div>
            )}
          </div>
        ) : (
          <div className="space-y-4">
            {step.chapters.length === 0 ? (
              <div className="bg-bg-elevated/60 border border-dashed border-border-subtle rounded-sm p-6 text-center text-xs sm:text-sm text-text-muted">
                No lectures have been added to this curriculum step yet.
              </div>
            ) : (
              step.chapters.map((chapter) => (
                <div
                  key={chapter.id}
                  className="bg-bg-elevated/70 border border-border-subtle rounded-sm overflow-hidden"
                >
                  <div className="px-4 py-3 border-b border-border-subtle/80 flex items-center justify-between gap-3 bg-bg-surface/60">
                    <div className="text-sm font-medium text-text-primary flex items-center gap-2">
                      <BookOpen className="w-3.5 h-3.5 text-accent-gold shrink-0" />
                      <span>{chapter.title}</span>
                    </div>
                    <span className="text-[10px] font-mono text-text-muted shrink-0">
                      0/{chapter.topics.length} done
                    </span>
                  </div>

                  {chapter.topics.length === 0 ? (
                    <div className="px-4 py-3 text-xs text-text-muted italic">
                      No topics added to this lecture yet.
                    </div>
                  ) : (
                    <div className="divide-y divide-border-subtle/50">
                      {chapter.topics.map((topic) => {
                        const isTopicOpen = expandedTopicId === topic.id;
                        return (
                          <div key={topic.id}>
                            <button
                              type="button"
                              onClick={() =>
                                setExpandedTopicId((prev) =>
                                  prev === topic.id ? null : topic.id
                                )
                              }
                              className="w-full text-left px-4 py-3 flex items-center justify-between gap-3 hover:bg-bg-surface/40 transition-colors cursor-pointer"
                            >
                              <div className="flex items-center gap-3 min-w-0">
                                <Circle className="w-4 h-4 text-text-muted shrink-0" />
                                <span className="text-xs sm:text-sm text-text-primary truncate">
                                  {topic.title}
                                </span>
                              </div>

                              <div className="flex items-center gap-2 shrink-0">
                                {topic.platformNotes.trim() && (
                                  <span
                                    title="Official Platform Notes attached"
                                    className="text-[10px] font-mono text-accent-gold hidden sm:inline-flex items-center gap-1"
                                  >
                                    <FileCode2 className="w-3 h-3" />
                                    <span>{isTopicOpen ? 'Hide' : 'Notes'}</span>
                                  </span>
                                )}
                                <span
                                  className={`text-[10px] uppercase tracking-wider px-2 py-0.5 rounded font-semibold ${PREVIEW_DIFFICULTY_STYLES[topic.difficulty]}`}
                                >
                                  {topic.difficulty}
                                </span>
                              </div>
                            </button>

                            {isTopicOpen && topic.platformNotes.trim() && (
                              <div className="px-4 py-4 bg-bg-surface/80 border-t border-border-gold/60">
                                {topic.contentFormat === 'markdown' ? (
                                  <MarkdownNoteRenderer markdown={topic.platformNotes} />
                                ) : (
                                  <div className="text-xs sm:text-sm text-text-secondary leading-relaxed">
                                    <FormattedNoteText text={topic.platformNotes} />
                                  </div>
                                )}
                              </div>
                            )}
                          </div>
                        );
                      })}
                    </div>
                  )}
                </div>
              ))
            )}
          </div>
        )}

        {/* Footer */}
        <div className="pt-4 border-t border-border-subtle flex justify-end">
          <button
            type="button"
            onClick={onClose}
            className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-6 py-2.5 text-xs uppercase tracking-wider rounded-sm transition-all cursor-pointer"
          >
            Close Student Preview
          </button>
        </div>
      </div>
    </div>
  );
}
