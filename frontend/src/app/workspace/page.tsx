'use client';

import { useCallback, useEffect, useMemo, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { ArrowUp, RefreshCw, SearchX, X } from 'lucide-react';
import toast from 'react-hot-toast';
import {
  FilterBar,
  type PhaseFilter,
  type StatusFilter,
} from '@/components/workspace/FilterBar';
import { HallOfCraftsmanshipTab } from '@/components/workspace/HallOfCraftsmanshipTab';
import { ProjectAuditPanel } from '@/components/workspace/ProjectAuditPanel';
import { ProjectSpecsChecklist } from '@/components/workspace/ProjectSpecsChecklist';
import {
  ProjectStepCard,
  type ProjectSubTab,
} from '@/components/workspace/ProjectStepCard';
import { ResumeBanner } from '@/components/workspace/ResumeBanner';
import { StepCard } from '@/components/workspace/StepCard';
import { TopicNotesPanel } from '@/components/workspace/TopicNotesPanel';
import { WorkspaceHeader } from '@/components/workspace/WorkspaceHeader';
import { WorkspaceSkeleton } from '@/components/workspace/WorkspaceSkeleton';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import {
  ApiClientError,
  curriculumApi,
  progressApi,
  projectsApi,
  telemetryApi,
} from '@/lib/apiClient';
import type {
  CurriculumResponse,
  CurriculumStep,
  CurriculumTopicMeta,
  HallOfCraftsmanshipEntry,
  NextIncompleteTarget,
  ProjectAuditHistoryEntry,
  TopicNotesResponse,
  WorkspaceHeaderSetting,
} from '@/types/buildora';

const FALLBACK_HEADER: WorkspaceHeaderSetting = {
  kicker: 'STRUCTURED CURRICULUM PATHWAY',
  title: 'Workspace',
  quote: '"Someone will smile because of something you built from scratch..."',
  description:
    'A structured pathway for web architecture. Track your progress across core steps, graded project choices with interactive checklists, GitHub repository AI evaluations, and capstone applications.',
};

function recomputeCurriculumResponse(steps: CurriculumStep[]): CurriculumResponse {
  let totalItems = 0;
  let completedItems = 0;
  let nextIncompleteTopic: NextIncompleteTarget | null = null;

  const normalizedSteps = steps.map((step): CurriculumStep => {
    if (step.isProject) {
      const stepCompleted = step.latestAudit ? 1 : 0;
      totalItems += step.total;
      completedItems += stepCompleted;
      if (!nextIncompleteTopic && stepCompleted < step.total) {
        nextIncompleteTopic = {
          kind: 'project',
          stepId: step.id,
          stepTitle: step.title,
          title: 'Submit GitHub Repository for AI Code Audit',
        };
      }
      return { ...step, completed: stepCompleted };
    }

    let stepTotal = 0;
    let stepCompleted = 0;

    const nextChapters = step.chapters.map((chapter) => {
      const chCompleted = chapter.topics.filter((t) => t.done).length;
      if (!nextIncompleteTopic) {
        const firstUndone = chapter.topics.find((t) => !t.done);
        if (firstUndone) {
          nextIncompleteTopic = {
            kind: 'topic',
            stepId: step.id,
            stepTitle: step.title,
            chapterId: chapter.id,
            chapterTitle: chapter.title,
            topicId: firstUndone.id,
            title: firstUndone.title,
          };
        }
      }
      stepTotal += chapter.topics.length;
      stepCompleted += chCompleted;
      return {
        ...chapter,
        total: chapter.topics.length,
        completed: chCompleted,
      };
    });

    totalItems += stepTotal;
    completedItems += stepCompleted;
    return {
      ...step,
      total: stepTotal,
      completed: stepCompleted,
      chapters: nextChapters,
    };
  });

  return {
    steps: normalizedSteps,
    summary: {
      total: totalItems,
      completed: completedItems,
      progressPercentage:
        totalItems > 0 ? Math.round((completedItems / totalItems) * 100) : 0,
    },
    nextIncompleteTopic,
  };
}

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
  const [openTopicNoteIds, setOpenTopicNoteIds] = useState<Set<string>>(() => new Set());
  const [notesByTopic, setNotesByTopic] = useState<Record<string, TopicNotesResponse>>({});
  const [projectActiveTabs, setProjectActiveTabs] = useState<Record<string, ProjectSubTab>>({});
  const [savingVariantStepId, setSavingVariantStepId] = useState<string | null>(null);
  const [auditingStepId, setAuditingStepId] = useState<string | null>(null);
  const [savingLearningsStepId, setSavingLearningsStepId] = useState<string | null>(null);
  const [togglingShowcaseStepId, setTogglingShowcaseStepId] = useState<string | null>(null);
  const [hallEntriesByStep, setHallEntriesByStep] = useState<
    Record<string, HallOfCraftsmanshipEntry[]>
  >({});
  const [hallRefreshKeys, setHallRefreshKeys] = useState<Record<string, number>>({});
  const [auditHistoryByStep, setAuditHistoryByStep] = useState<
    Record<string, ProjectAuditHistoryEntry[]>
  >({});
  const [auditHistoryRefreshKeys, setAuditHistoryRefreshKeys] = useState<Record<string, number>>({});
  const [highlightedId, setHighlightedId] = useState<string | null>(null);
  const [jumpHistory, setJumpHistory] = useState<Record<string, { topicId: string; title: string }>>({});

  const handleNotesUpdated = useCallback((topicId: string, loadedNotes: TopicNotesResponse) => {
    setNotesByTopic((prev) => ({
      ...prev,
      [topicId]: loadedNotes,
    }));
  }, []);

  const handleHallEntriesLoaded = useCallback(
    (stepId: string, entries: HallOfCraftsmanshipEntry[]) => {
      setHallEntriesByStep((prev) => ({
        ...prev,
        [stepId]: entries,
      }));
    },
    []
  );

  const handleAuditHistoryLoaded = useCallback(
    (stepId: string, audits: ProjectAuditHistoryEntry[]) => {
      setAuditHistoryByStep((prev) => ({
        ...prev,
        [stepId]: audits,
      }));
    },
    []
  );

  const [activePhase, setActivePhase] = useState<PhaseFilter>('all');
  const [searchQuery, setSearchQuery] = useState<string>('');
  const [activeFilter, setActiveFilter] = useState<StatusFilter>('all');
  const [showBackToTop, setShowBackToTop] = useState<boolean>(false);

  useEffect(() => {
    const onScroll = () => {
      setShowBackToTop(window.scrollY > 520);
    };
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => window.removeEventListener('scroll', onScroll);
  }, []);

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

        const requestedStepId =
          typeof window !== 'undefined'
            ? new URLSearchParams(window.location.search).get('step')?.trim() || null
            : null;
        const hasRequestedStep =
          requestedStepId !== null &&
          curriculumRes.steps.some((step) => step.id === requestedStepId);

        if (hasRequestedStep && requestedStepId) {
          setActivePhase('all');
          setActiveFilter('all');
          setSearchQuery('');
          setExpandedStepIds((prev) => new Set([...prev, requestedStepId]));
          setHighlightedId(requestedStepId);
          window.setTimeout(() => {
            const element = document.getElementById(`workspace-step-${requestedStepId}`);
            if (element) {
              element.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
          }, 100);
        } else {
          // Open the first incomplete step (or first step) cleanly on initial arrival
          setExpandedStepIds((prev) => {
            if (prev.size > 0) return prev;
            const initialId =
              curriculumRes.nextIncompleteTopic?.stepId ?? curriculumRes.steps[0]?.id;
            return initialId ? new Set([initialId]) : new Set();
          });
        }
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

  const toggleExpandNotes = (topicId: string) => {
    setOpenTopicNoteIds((prev) => {
      const next = new Set(prev);
      if (next.has(topicId)) {
        next.delete(topicId);
      } else {
        next.add(topicId);
      }
      return next;
    });
  };

  const findTopicLocation = useCallback(
    (topicId: string) => {
      if (!curriculum) return null;
      for (const step of curriculum.steps) {
        if (step.isProject) continue;
        for (const chapter of step.chapters) {
          const topic = chapter.topics.find((item) => item.id === topicId);
          if (topic) {
            return { step, chapter, topic };
          }
        }
      }
      return null;
    },
    [curriculum]
  );

  const handleNavigateToTopic = useCallback(
    (targetTopicId: string, fromTopicId?: string) => {
      const location = findTopicLocation(targetTopicId);
      if (!location) {
        toast.error('Linked topic was not found in the current syllabus.');
        return;
      }

      if (fromTopicId && fromTopicId !== targetTopicId) {
        const origin = findTopicLocation(fromTopicId);
        if (origin) {
          setJumpHistory((prev) => ({
            ...prev,
            [targetTopicId]: { topicId: origin.topic.id, title: origin.topic.title },
          }));
        }
      }

      setActivePhase('all');
      setActiveFilter('all');
      setSearchQuery('');
      setExpandedStepIds((prev) => new Set([...prev, location.step.id]));
      setExpandedChapterIds((prev) => new Set([...prev, location.chapter.id]));
      setOpenTopicNoteIds((prev) => new Set([...prev, targetTopicId]));
      setHighlightedId(targetTopicId);

      window.setTimeout(() => {
        const el = document.getElementById(`workspace-topic-${targetTopicId}`);
        if (el) {
          el.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
      }, 120);
    },
    [findTopicLocation]
  );

  const applyTopicMutation = (
    current: CurriculumResponse,
    targetTopicId: string,
    updater: (topic: CurriculumTopicMeta) => CurriculumTopicMeta
  ): { next: CurriculumResponse; updatedTopic: CurriculumTopicMeta | null } => {
    let updatedTopic: CurriculumTopicMeta | null = null;
    const mutatedSteps = current.steps.map((step): CurriculumStep => {
      if (step.isProject) return step;
      return {
        ...step,
        chapters: step.chapters.map((chapter) => ({
          ...chapter,
          topics: chapter.topics.map((topic) => {
            if (topic.id !== targetTopicId) return topic;
            updatedTopic = updater(topic);
            return updatedTopic;
          }),
        })),
      };
    });

    return {
      updatedTopic,
      next: recomputeCurriculumResponse(mutatedSteps),
    };
  };

  const handleToggleTopicDone = async (topicId: string) => {
    if (!curriculum) return;
    const previous = curriculum;
    const { next, updatedTopic } = applyTopicMutation(previous, topicId, (topic) => ({
      ...topic,
      done: !topic.done,
    }));
    if (!updatedTopic) return;

    setCurriculum(next);

    try {
      await progressApi.updateTopicProgress(
        topicId,
        { completed: updatedTopic.done },
        { getToken }
      );
      toast.success(
        updatedTopic.done ? 'Topic marked as completed.' : 'Topic marked as incomplete.'
      );
    } catch (err) {
      setCurriculum(previous);
      toast.error(
        err instanceof Error ? err.message : 'Unable to save topic progress.'
      );
    }
  };

  const handleToggleTopicBookmark = async (topicId: string) => {
    if (!curriculum) return;
    const previous = curriculum;
    const { next, updatedTopic } = applyTopicMutation(previous, topicId, (topic) => ({
      ...topic,
      starred: !topic.starred,
    }));
    if (!updatedTopic) return;

    setCurriculum(next);

    try {
      await progressApi.updateTopicProgress(
        topicId,
        { bookmarked: updatedTopic.starred },
        { getToken }
      );
      toast.success(updatedTopic.starred ? 'Topic bookmarked.' : 'Bookmark removed.');
    } catch (err) {
      setCurriculum(previous);
      toast.error(
        err instanceof Error ? err.message : 'Unable to save bookmark.'
      );
    }
  };

  const handleSelectProjectVariant = async (stepId: string, variantId: string) => {
    if (!curriculum || savingVariantStepId) return;
    const previous = curriculum;

    setCurriculum({
      ...previous,
      steps: previous.steps.map((step) =>
        step.id === stepId && step.isProject
          ? { ...step, selectedVariantId: variantId }
          : step
      ),
    });
    setSavingVariantStepId(stepId);

    try {
      await progressApi.updateProjectState(
        stepId,
        { selectedVariantId: variantId },
        { getToken }
      );
      toast.success('Project implementation track saved.');
    } catch (err) {
      setCurriculum(previous);
      toast.error(
        err instanceof Error ? err.message : 'Unable to save project track.'
      );
    } finally {
      setSavingVariantStepId(null);
    }
  };

  const handleToggleSpecCheck = async (stepId: string, specId: string) => {
    if (!curriculum) return;
    const previous = curriculum;
    let nextCheckedValue: boolean | null = null;

    const nextSteps = previous.steps.map((step) => {
      if (step.id !== stepId || !step.isProject) return step;
      return {
        ...step,
        choices: step.choices.map((choice) => ({
          ...choice,
          expectations: choice.expectations.map((spec) => {
            if (spec.id !== specId) return spec;
            nextCheckedValue = !spec.checked;
            return { ...spec, checked: !spec.checked };
          }),
        })),
      };
    });

    if (nextCheckedValue === null) return;
    setCurriculum({ ...previous, steps: nextSteps });

    try {
      await progressApi.updateSpecCheck(specId, nextCheckedValue, { getToken });
    } catch (err) {
      setCurriculum(previous);
      toast.error(
        err instanceof Error ? err.message : 'Unable to save expectation checklist state.'
      );
    }
  };

  const handleSaveProjectState = async (
    stepId: string,
    payload: { repoUrl?: string; learnings?: string }
  ) => {
    if (!curriculum) return;
    if (payload.learnings !== undefined) {
      setSavingLearningsStepId(stepId);
    }

    try {
      const updated = await progressApi.updateProjectState(stepId, payload, { getToken });
      setCurriculum((prev) => {
        if (!prev) return prev;
        return {
          ...prev,
          steps: prev.steps.map((step) =>
            step.id === stepId && step.isProject
              ? {
                  ...step,
                  repoUrl: updated.repoUrl,
                  projectLearnings: updated.projectLearnings,
                }
              : step
          ),
        };
      });
      if (payload.learnings !== undefined) {
        toast.success('Project learnings saved.');
      }
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to save project details.'
      );
    } finally {
      if (payload.learnings !== undefined) {
        setSavingLearningsStepId(null);
      }
    }
  };

  const handleRunProjectAudit = async (
    stepId: string,
    repoUrl: string,
    variantId?: string
  ) => {
    if (!curriculum || auditingStepId) return;
    setAuditingStepId(stepId);

    try {
      const audit = await projectsApi.auditProjectRepo(
        stepId,
        { repoUrl, variantId },
        { getToken }
      );

      setCurriculum((prev) => {
        if (!prev) return prev;
        const nextSteps = prev.steps.map((step) =>
          step.id === stepId && step.isProject
            ? {
                ...step,
                repoUrl: audit.repoUrl,
                latestAudit: audit,
                auditCount: (step.auditCount ?? (step.latestAudit ? 1 : 0)) + 1,
                scoreTrail: [
                  ...(step.scoreTrail ?? (step.latestAudit ? [step.latestAudit.overallScore] : [])),
                  audit.overallScore,
                ],
              }
            : step
        );
        return recomputeCurriculumResponse(nextSteps);
      });

      setAuditHistoryRefreshKeys((prev) => ({
        ...prev,
        [stepId]: (prev[stepId] ?? 0) + 1,
      }));

      setHallRefreshKeys((prev) => ({
        ...prev,
        [stepId]: (prev[stepId] ?? 0) + 1,
      }));
      toast.success(`AI Code Audit completed: ${audit.overallScore}/100`);
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to complete AI repository audit.'
      );
    } finally {
      setAuditingStepId(null);
    }
  };

  const handleToggleShowcase = async (stepId: string, currentShowcased: boolean) => {
    if (!curriculum || togglingShowcaseStepId) return;
    setTogglingShowcaseStepId(stepId);

    try {
      const res = await projectsApi.toggleProjectShowcase(stepId, !currentShowcased, {
        getToken,
      });

      setCurriculum((prev) => {
        if (!prev) return prev;
        return {
          ...prev,
          steps: prev.steps.map((step) =>
            step.id === stepId && step.isProject && step.latestAudit
              ? {
                  ...step,
                  latestAudit: {
                    ...step.latestAudit,
                    isShowcased: res.isShowcased,
                  },
                }
              : step
          ),
        };
      });

      setHallRefreshKeys((prev) => ({
        ...prev,
        [stepId]: (prev[stepId] ?? 0) + 1,
      }));

      setAuditHistoryByStep((prev) => {
        const existing = prev[stepId];
        if (!existing || existing.length === 0) return prev;
        return {
          ...prev,
          [stepId]: existing.map((entry, idx) =>
            idx === 0 ? { ...entry, isShowcased: res.isShowcased } : entry
          ),
        };
      });

      toast.success(
        res.isShowcased
          ? 'Repository published to Hall of Craftsmanship.'
          : 'Repository removed from Hall of Craftsmanship.'
      );
    } catch (err) {
      toast.error(
        err instanceof Error
          ? err.message
          : 'Unable to update Hall of Craftsmanship status.'
      );
    } finally {
      setTogglingShowcaseStepId(null);
    }
  };

  const handleJumpToNextUp = (target: NextIncompleteTarget) => {
    setActivePhase('all');
    setActiveFilter('all');
    setSearchQuery('');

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

  const steps = curriculum?.steps ?? [];

  const filteredSteps = useMemo<CurriculumStep[]>(() => {
    const q = searchQuery.trim().toLowerCase();

    return steps
      .map((step): CurriculumStep | null => {
        if (activePhase !== 'all' && step.phase !== activePhase) return null;
        if (activeFilter === 'lectures' && step.isProject) return null;
        if (activeFilter === 'projects' && !step.isProject) return null;
        if (activeFilter === 'completed' && !(step.total > 0 && step.completed >= step.total)) {
          return null;
        }

        if (step.isProject) {
          if (activeFilter === 'starred') return null;
          if (!q) return step;
          const matchesTitle = step.title.toLowerCase().includes(q);
          const matchesChoice = step.choices.some((choice) =>
            choice.title.toLowerCase().includes(q)
          );
          return matchesTitle || matchesChoice ? step : null;
        }

        const matchingChapters = step.chapters
          .map((chapter) => {
            const matchingTopics = chapter.topics.filter((topic) => {
              if (activeFilter === 'starred' && !topic.starred) return false;
              if (!q) return true;
              return (
                topic.title.toLowerCase().includes(q) ||
                chapter.title.toLowerCase().includes(q) ||
                step.title.toLowerCase().includes(q)
              );
            });
            return matchingTopics.length > 0 ? { ...chapter, topics: matchingTopics } : null;
          })
          .filter((chapter): chapter is NonNullable<typeof chapter> => chapter !== null);

        if (matchingChapters.length === 0) return null;
        return { ...step, chapters: matchingChapters };
      })
      .filter((step): step is CurriculumStep => step !== null);
  }, [steps, activePhase, activeFilter, searchQuery]);

  const areAllVisibleExpanded =
    filteredSteps.length > 0 && filteredSteps.every((step) => expandedStepIds.has(step.id));

  const handleToggleExpandCollapseAll = () => {
    if (areAllVisibleExpanded) {
      setExpandedStepIds((prev) => {
        const next = new Set(prev);
        filteredSteps.forEach((step) => next.delete(step.id));
        return next;
      });
      return;
    }

    const visibleStepIds = new Set<string>();
    const visibleChapterIds = new Set<string>();
    filteredSteps.forEach((step) => {
      visibleStepIds.add(step.id);
      if (!step.isProject) {
        step.chapters.forEach((chapter) => visibleChapterIds.add(chapter.id));
      }
    });

    setExpandedStepIds((prev) => new Set([...prev, ...visibleStepIds]));
    setExpandedChapterIds((prev) => new Set([...prev, ...visibleChapterIds]));
  };

  const handleResetFilters = () => {
    setActivePhase('all');
    setSearchQuery('');
    setActiveFilter('all');
  };

  if (loading && !curriculum) {
    return <WorkspaceSkeleton />;
  }

  if (errorMessage && !curriculum) {
    return (
      <div className="max-w-[1200px] mx-auto px-4 sm:px-6 py-10 sm:py-16">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-6 sm:p-8 text-center space-y-4">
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
  const hasActiveFilters =
    activePhase !== 'all' || activeFilter !== 'all' || searchQuery.trim().length > 0;

  return (
    <div className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-12">
      <WorkspaceHeader header={headerSetting} summary={summary} />

      <ResumeBanner
        target={curriculum?.nextIncompleteTopic ?? null}
        onJump={handleJumpToNextUp}
      />

      <FilterBar
        activePhase={activePhase}
        onPhaseChange={setActivePhase}
        searchQuery={searchQuery}
        onSearchChange={setSearchQuery}
        activeFilter={activeFilter}
        onFilterChange={setActiveFilter}
        totalStepCount={steps.length}
        areAllVisibleExpanded={areAllVisibleExpanded}
        onToggleExpandCollapseAll={handleToggleExpandCollapseAll}
      />

      {steps.length > 0 && (
        <div className="flex flex-wrap items-center justify-between gap-2 mb-4 px-1 text-[11px]">
          <span className="font-mono text-text-muted">
            Showing {filteredSteps.length} of {steps.length}{' '}
            {steps.length === 1 ? 'step' : 'steps'}
          </span>

          {hasActiveFilters && (
            <div className="flex flex-wrap items-center gap-1.5">
              {activePhase !== 'all' && (
                <button
                  type="button"
                  onClick={() => setActivePhase('all')}
                  aria-label={`Remove Phase ${activePhase} filter`}
                  className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold cursor-pointer"
                >
                  <span>Phase {activePhase}</span>
                  <X className="w-3 h-3" />
                </button>
              )}
              {activeFilter !== 'all' && (
                <button
                  type="button"
                  onClick={() => setActiveFilter('all')}
                  aria-label={`Remove ${activeFilter} filter`}
                  className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] uppercase tracking-wider text-accent-gold cursor-pointer"
                >
                  <span>{activeFilter}</span>
                  <X className="w-3 h-3" />
                </button>
              )}
              {searchQuery.trim() && (
                <button
                  type="button"
                  onClick={() => setSearchQuery('')}
                  aria-label="Clear search query filter"
                  className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold cursor-pointer max-w-[200px]"
                >
                  <span className="truncate">&ldquo;{searchQuery.trim()}&rdquo;</span>
                  <X className="w-3 h-3 shrink-0" />
                </button>
              )}
              <button
                type="button"
                onClick={handleResetFilters}
                className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-surface text-[10px] uppercase tracking-wider text-text-muted hover:text-accent-gold transition-colors cursor-pointer"
              >
                <X className="w-3 h-3" />
                <span>Reset Filters</span>
              </button>
            </div>
          )}
        </div>
      )}

      {/* Ordered Curriculum Pathway Steps */}
      {filteredSteps.length === 0 ? (
        <div className="bg-bg-surface border border-border-subtle p-12 text-center rounded-sm space-y-3">
          <div className="w-10 h-10 mx-auto rounded-sm bg-bg-elevated border border-border-subtle flex items-center justify-center text-text-muted">
            <SearchX className="w-5 h-5" />
          </div>
          <p className="text-sm font-serif text-text-primary">
            No Matching Curriculum Modules
          </p>
          <p className="text-xs text-text-muted max-w-md mx-auto">
            {searchQuery.trim()
              ? `No steps or topics matched "${searchQuery.trim()}" under your active phase/status filters.`
              : 'No steps or topics match your current phase or status filter.'}
          </p>
          <button
            type="button"
            onClick={handleResetFilters}
            className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-4 py-2 text-[10px] uppercase tracking-wider rounded-sm transition-colors cursor-pointer"
          >
            Reset Filters
          </button>
        </div>
      ) : (
        <div className="space-y-4">
          {filteredSteps.map((step) => (
            <StepCard
              key={step.id}
              step={step}
              isExpanded={expandedStepIds.has(step.id)}
              expandedChapterIds={expandedChapterIds}
              openTopicNoteIds={openTopicNoteIds}
              highlightedId={highlightedId}
              onToggleStep={toggleStep}
              onToggleChapter={toggleChapter}
              onToggleExpandNotes={toggleExpandNotes}
              onToggleTopicDone={(topicId) => void handleToggleTopicDone(topicId)}
              onToggleTopicBookmark={(topicId) => void handleToggleTopicBookmark(topicId)}
              renderTopicNotes={(topic) => {
                const backOrigin = jumpHistory[topic.id];
                return (
                  <TopicNotesPanel
                    topicId={topic.id}
                    cachedNotes={notesByTopic[topic.id]}
                    backTargetTitle={backOrigin?.title ?? null}
                    onGoBack={
                      backOrigin
                        ? () => handleNavigateToTopic(backOrigin.topicId)
                        : undefined
                    }
                    onNavigateTopic={handleNavigateToTopic}
                    onNotesUpdated={handleNotesUpdated}
                  />
                );
              }}
              renderProjectPanel={(projectStep) => (
                <ProjectStepCard
                  step={projectStep}
                  activeTab={projectActiveTabs[projectStep.id] ?? 'build'}
                  onTabChange={(tab) =>
                    setProjectActiveTabs((prev) => ({
                      ...prev,
                      [projectStep.id]: tab,
                    }))
                  }
                  onSelectVariant={(variantId) =>
                    void handleSelectProjectVariant(projectStep.id, variantId)
                  }
                  isSavingVariant={savingVariantStepId === projectStep.id}
                  hallCount={hallEntriesByStep[projectStep.id]?.length}
                  renderSpecsSection={(projStep, selectedVariant) => (
                    <ProjectSpecsChecklist
                      selectedVariant={selectedVariant}
                      platformGuidance={projStep.platformGuidance}
                      onToggleSpec={(specId) =>
                        void handleToggleSpecCheck(projStep.id, specId)
                      }
                    />
                  )}
                  renderAuditSection={(projStep, selectedVariant) => (
                    <ProjectAuditPanel
                      step={projStep}
                      selectedVariant={selectedVariant}
                      isAuditing={auditingStepId === projStep.id}
                      isSavingLearnings={savingLearningsStepId === projStep.id}
                      isTogglingShowcase={togglingShowcaseStepId === projStep.id}
                      cachedAuditHistory={auditHistoryByStep[projStep.id]}
                      auditHistoryRefreshKey={auditHistoryRefreshKeys[projStep.id] ?? 0}
                      onAuditHistoryLoaded={handleAuditHistoryLoaded}
                      onRunAudit={(repoUrl, variantId) =>
                        handleRunProjectAudit(projStep.id, repoUrl, variantId)
                      }
                      onSaveProjectState={(payload) =>
                        handleSaveProjectState(projStep.id, payload)
                      }
                      onToggleShowcase={() =>
                        void handleToggleShowcase(
                          projStep.id,
                          Boolean(projStep.latestAudit?.isShowcased)
                        )
                      }
                    />
                  )}
                  renderHallSection={(projStep) => (
                    <HallOfCraftsmanshipTab
                      stepId={projStep.id}
                      cachedEntries={hallEntriesByStep[projStep.id]}
                      refreshKey={hallRefreshKeys[projStep.id] ?? 0}
                      onEntriesLoaded={handleHallEntriesLoaded}
                    />
                  )}
                />
              )}
            />
          ))}
        </div>
      )}

      {/* Floating Back to Top Button */}
      {showBackToTop && (
        <button
          type="button"
          onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })}
          aria-label="Back to top"
          title="Back to Top"
          className="fixed bottom-4 right-4 sm:bottom-6 sm:right-6 z-40 p-3 rounded-sm bg-bg-surface border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] shadow-xl transition-all cursor-pointer"
        >
          <ArrowUp className="w-4 h-4" />
        </button>
      )}
    </div>
  );
}
