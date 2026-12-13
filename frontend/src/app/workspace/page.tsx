'use client';

import { useCallback, useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { Check, ChevronDown, ChevronRight, RefreshCw } from 'lucide-react';
import toast from 'react-hot-toast';
import { ResumeBanner } from '@/components/workspace/ResumeBanner';
import { WorkspaceHeader } from '@/components/workspace/WorkspaceHeader';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import { ApiClientError, curriculumApi, telemetryApi } from '@/lib/apiClient';
import type {
  CurriculumResponse,
  NextIncompleteTarget,
  WorkspaceHeaderSetting,
} from '@/types/buildora';

const FALLBACK_HEADER: WorkspaceHeaderSetting = {
  kicker: 'STRUCTURED CURRICULUM PATHWAY',
  title: 'Workspace',
  quote: '"Someone will smile because of something you built from scratch..."',
  description:
    'A structured pathway for web architecture. Track your progress across core steps, graded project choices with interactive checklists, GitHub repository AI evaluations, and capstone applications.',
};

/**
 * Protected Student Curriculum Workspace (/workspace).
 * Loads dynamic metadata from GET /api/curriculum and GET /api/site-settings.
 */
export default function WorkspacePage() {
  useTelemetryHeartbeat();

  const { isLoaded, getToken } = useAuth();
  const [curriculum, setCurriculum] = useState<CurriculumResponse | null>(null);
  const [headerSetting, setHeaderSetting] = useState<WorkspaceHeaderSetting>(FALLBACK_HEADER);
  const [loading, setLoading] = useState<boolean>(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const [expandedStepIds, setExpandedStepIds] = useState<Set<string>>(() => new Set());
  const [expandedChapterIds, setExpandedChapterIds] = useState<Set<string>>(() => new Set());
  const [highlightedId, setHighlightedId] = useState<string | null>(null);

  const loadWorkspace = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setErrorMessage(null);
      try {
        const [curriculumRes, settingsRes] = await Promise.all([
          curriculumApi.getCurriculum({ getToken, signal }),
          telemetryApi.getSiteSettings(signal).catch(() => null),
        ]);

        setCurriculum(curriculumRes);
        if (settingsRes?.workspace_header) {
          setHeaderSetting(settingsRes.workspace_header);
        }

        // Open the first incomplete step (or first step) cleanly on initial arrival
        setExpandedStepIds((prev) => {
          if (prev.size > 0) return prev;
          const initialId =
            curriculumRes.nextIncompleteTopic?.stepId ?? curriculumRes.steps[0]?.id;
          return initialId ? new Set([initialId]) : new Set();
        });
      } catch (err) {
        if (err instanceof ApiClientError && err.code === 'NETWORK_ERROR' && signal?.aborted) {
          return;
        }
        const message =
          err instanceof Error ? err.message : 'Failed to load curriculum workspace.';
        setErrorMessage(message);
        toast.error(message);
      } finally {
        setLoading(false);
      }
    },
    [getToken]
  );

  useEffect(() => {
    if (!isLoaded) return;
    const controller = new AbortController();
    void loadWorkspace(controller.signal);
    return () => controller.abort();
  }, [isLoaded, loadWorkspace]);

  const toggleStep = (stepId: string) => {
    setExpandedStepIds((prev) => {
      const next = new Set(prev);
      if (next.has(stepId)) {
        next.delete(stepId);
      } else {
        next.add(stepId);
      }
      return next;
    });
  };

  const toggleChapter = (chapterId: string) => {
    setExpandedChapterIds((prev) => {
      const next = new Set(prev);
      if (next.has(chapterId)) {
        next.delete(chapterId);
      } else {
        next.add(chapterId);
      }
      return next;
    });
  };

  const handleJumpToNextUp = (target: NextIncompleteTarget) => {
    setExpandedStepIds((prev) => new Set([...prev, target.stepId]));
    if (target.kind === 'topic' && target.chapterId) {
      const chId = target.chapterId;
      setExpandedChapterIds((prev) => new Set([...prev, chId]));
    }

    const domId =
      target.kind === 'topic' && target.topicId
        ? `workspace-topic-${target.topicId}`
        : `workspace-step-${target.stepId}`;

    setHighlightedId(target.topicId ?? target.stepId);

    window.setTimeout(() => {
      const element = document.getElementById(domId);
      if (element) {
        element.scrollIntoView({ behavior: 'smooth', block: 'center' });
      }
    }, 80);
  };

  if (loading && !curriculum) {
    return (
      <div className="max-w-[1200px] mx-auto px-6 py-12 space-y-6">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-8 animate-pulse flex flex-col md:flex-row justify-between items-center gap-8">
          <div className="flex-1 w-full space-y-3">
            <div className="h-3 w-44 bg-bg-elevated rounded-sm" />
            <div className="h-8 w-56 bg-bg-elevated rounded-sm" />
            <div className="h-4 w-72 bg-bg-elevated rounded-sm" />
            <div className="h-3 w-full max-w-xl bg-bg-elevated rounded-sm" />
          </div>
          <div className="w-32 h-32 rounded-full bg-bg-elevated shrink-0" />
        </div>
        <div className="h-16 bg-bg-surface border border-border-subtle rounded-sm animate-pulse" />
        <div className="space-y-4">
          {[1, 2, 3].map((item) => (
            <div
              key={item}
              className="h-20 bg-bg-surface border border-border-subtle rounded-sm animate-pulse"
            />
          ))}
        </div>
      </div>
    );
  }

  if (errorMessage && !curriculum) {
    return (
      <div className="max-w-[1200px] mx-auto px-6 py-16">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-8 text-center space-y-4">
          <p className="font-serif text-xl text-text-primary">Unable to Load Workspace</p>
          <p className="text-sm text-text-secondary max-w-md mx-auto">{errorMessage}</p>
          <button
            type="button"
            onClick={() => void loadWorkspace()}
            className="inline-flex items-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer"
          >
            <RefreshCw className="w-3.5 h-3.5" />
            <span>Retry Connection</span>
          </button>
        </div>
      </div>
    );
  }

  const summary = curriculum?.summary ?? { total: 0, completed: 0, progressPercentage: 0 };
  const steps = curriculum?.steps ?? [];

  return (
    <div className="max-w-[1200px] mx-auto px-6 py-12">
      <WorkspaceHeader header={headerSetting} summary={summary} />

      <ResumeBanner
        target={curriculum?.nextIncompleteTopic ?? null}
        onJump={handleJumpToNextUp}
      />

      {/* Ordered Curriculum Pathway Steps (expanded interactively in Steps 33–39) */}
      <div className="space-y-4">
        {steps.map((step) => {
          const isOpen = expandedStepIds.has(step.id);
          const isCompleted = step.total > 0 && step.completed >= step.total;
          const isHighlighted = highlightedId === step.id;

          return (
            <article
              key={step.id}
              id={`workspace-step-${step.id}`}
              className={`bg-bg-surface border rounded-sm transition-all border-t-4 ${
                step.isProject ? 'border-t-accent-gold' : 'border-t-text-muted'
              } ${
                isHighlighted
                  ? 'border-border-gold ring-1 ring-accent-gold/30'
                  : 'border-border-subtle'
              }`}
            >
              <button
                type="button"
                onClick={() => toggleStep(step.id)}
                className="w-full px-6 py-5 flex items-center justify-between gap-4 text-left cursor-pointer"
                aria-expanded={isOpen}
              >
                <div className="flex items-center gap-3 min-w-0">
                  <span className="font-mono text-[10px] uppercase tracking-widest px-2 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle text-text-muted shrink-0">
                    Phase {step.phase}
                  </span>
                  <h2 className="text-base sm:text-lg font-semibold text-text-primary truncate">
                    {step.title}
                  </h2>
                  {step.isProject && (
                    <span className="text-[10px] uppercase tracking-wider px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold font-semibold shrink-0">
                      Project Milestone
                    </span>
                  )}
                  {isCompleted && (
                    <Check
                      className="w-4 h-4 text-status-emerald shrink-0"
                      aria-label="Step completed"
                    />
                  )}
                </div>

                <div className="flex items-center gap-3 shrink-0">
                  <span className="font-mono text-xs text-text-muted">
                    {step.completed} / {step.total}
                  </span>
                  {isOpen ? (
                    <ChevronDown className="w-4 h-4 text-text-muted" />
                  ) : (
                    <ChevronRight className="w-4 h-4 text-text-muted" />
                  )}
                </div>
              </button>

              {isOpen && (
                <div className="border-t border-border-subtle px-6 py-4 space-y-3 bg-bg-elevated/40">
                  {step.isProject ? (
                    <p className="text-xs text-text-secondary">
                      {step.choices.length} implementation tracks ready in Step 37+.
                    </p>
                  ) : (
                    step.chapters.map((chapter) => {
                      const chapterOpen = expandedChapterIds.has(chapter.id);
                      return (
                        <div
                          key={chapter.id}
                          className="border border-border-subtle rounded-sm bg-bg-surface"
                        >
                          <button
                            type="button"
                            onClick={() => toggleChapter(chapter.id)}
                            className="w-full px-4 py-3 flex items-center justify-between gap-3 text-left cursor-pointer"
                            aria-expanded={chapterOpen}
                          >
                            <span className="text-xs sm:text-sm font-medium text-text-primary">
                              {chapter.title}
                            </span>
                            <div className="flex items-center gap-2 shrink-0">
                              <span className="font-mono text-[11px] text-text-muted">
                                {chapter.completed} / {chapter.total}
                              </span>
                              {chapterOpen ? (
                                <ChevronDown className="w-3.5 h-3.5 text-text-muted" />
                              ) : (
                                <ChevronRight className="w-3.5 h-3.5 text-text-muted" />
                              )}
                            </div>
                          </button>

                          {chapterOpen && (
                            <ul className="border-t border-border-subtle divide-y divide-border-subtle">
                              {chapter.topics.map((topic) => (
                                <li
                                  key={topic.id}
                                  id={`workspace-topic-${topic.id}`}
                                  className={`px-4 py-3 flex items-center justify-between gap-3 text-xs sm:text-sm transition-colors ${
                                    highlightedId === topic.id
                                      ? 'bg-accent-gold-tint'
                                      : ''
                                  }`}
                                >
                                  <span className="text-text-primary font-medium">
                                    {topic.title}
                                  </span>
                                  <span className="font-mono text-[10px] uppercase tracking-wider text-text-muted shrink-0">
                                    {topic.difficulty}
                                  </span>
                                </li>
                              ))}
                            </ul>
                          )}
                        </div>
                      );
                    })
                  )}
                </div>
              )}
            </article>
          );
        })}
      </div>
    </div>
  );
}
