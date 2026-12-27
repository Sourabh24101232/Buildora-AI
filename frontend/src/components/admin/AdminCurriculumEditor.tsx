'use client';

import { useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { Check, Edit3, ListOrdered, Plus, X } from 'lucide-react';
import toast from 'react-hot-toast';
import { AdminChapterCard } from '@/components/admin/AdminChapterCard';
import { AdminProjectEditor } from '@/components/admin/AdminProjectEditor';
import { AdminStepCard } from '@/components/admin/AdminStepCard';
import { AdminTopicRow } from '@/components/admin/AdminTopicRow';
import {
  ConfirmDeleteModal,
  type DeleteConfirmTarget,
} from '@/components/admin/ConfirmDeleteModal';
import { StudentPreviewModal } from '@/components/admin/StudentPreviewModal';
import { adminApi } from '@/lib/apiClient';
import type {
  AdminCurriculumStep,
  Difficulty,
  NoteContentFormat,
  NoteSourceStatus,
  WorkspaceHeaderSetting,
} from '@/types/buildora';

interface AdminCurriculumEditorProps {
  steps: AdminCurriculumStep[];
  workspaceHeader: WorkspaceHeaderSetting;
  dirtyStepIds: Set<string>;
  escapeSignal: number;
  onStepsChange: (nextSteps: AdminCurriculumStep[]) => void;
  onRefreshCurriculum: () => Promise<void>;
  onWorkspaceHeaderSaved: (nextHeader: WorkspaceHeaderSetting) => void;
  onMarkStepDirty: (stepId: string) => void;
  onClearStepDirty: (stepId: string) => void;
  onClearAllDirty?: () => void;
  onPreviewStudentStep?: (step: AdminCurriculumStep) => void;
}

/**
 * Admin Workspace Live-Mirror Curriculum Tree with unified Header editor, + Step/Lecture
 * insertion popovers, 6-dot drag-and-drop reordering, Auto-Renumber Steps, and Delete modal.
 */
export function AdminCurriculumEditor({
  steps,
  workspaceHeader,
  dirtyStepIds,
  escapeSignal,
  onStepsChange,
  onRefreshCurriculum,
  onWorkspaceHeaderSaved,
  onMarkStepDirty,
  onClearStepDirty,
  onClearAllDirty,
  onPreviewStudentStep,
}: AdminCurriculumEditorProps) {
  const { getToken } = useAuth();

  const [editingHeader, setEditingHeader] = useState<boolean>(false);
  const [headerDraft, setHeaderDraft] = useState<WorkspaceHeaderSetting>(workspaceHeader);
  const [savingHeader, setSavingHeader] = useState<boolean>(false);

  const [insertStepMenuPos, setInsertStepMenuPos] = useState<number | null>(null);
  const [mutating, setMutating] = useState<boolean>(false);

  const [openStepIds, setOpenStepIds] = useState<Set<string>>(() =>
    steps[0] ? new Set([steps[0].id]) : new Set()
  );
  const [openChapterIds, setOpenChapterIds] = useState<Set<string>>(() => new Set());
  const [deleteTarget, setDeleteTarget] = useState<DeleteConfirmTarget | null>(null);
  const [deleting, setDeleting] = useState<boolean>(false);

  const [draggedStepIdx, setDraggedStepIdx] = useState<number | null>(null);
  const [draggedChapterInfo, setDraggedChapterInfo] = useState<{
    stepId: string;
    chIdx: number;
  } | null>(null);
  const [activeNoteTopicId, setActiveNoteTopicId] = useState<string | null>(null);
  const [savingNoteTopicId, setSavingNoteTopicId] = useState<string | null>(null);
  const [previewStudentStep, setPreviewStudentStep] =
    useState<AdminCurriculumStep | null>(null);

  useEffect(() => {
    setHeaderDraft(workspaceHeader);
  }, [workspaceHeader]);

  useEffect(() => {
    if (escapeSignal === 0) return;
    setInsertStepMenuPos(null);
    setDeleteTarget(null);
    setEditingHeader(false);
    setActiveNoteTopicId(null);
    setPreviewStudentStep(null);
  }, [escapeSignal]);

  const toggleStep = (stepId: string) => {
    setOpenStepIds((prev) => {
      const next = new Set(prev);
      if (next.has(stepId)) next.delete(stepId);
      else next.add(stepId);
      return next;
    });
  };

  const toggleChapter = (chapterId: string) => {
    setOpenChapterIds((prev) => {
      const next = new Set(prev);
      if (next.has(chapterId)) next.delete(chapterId);
      else next.add(chapterId);
      return next;
    });
  };

  const handleSaveHeaderBox = async () => {
    if (savingHeader) return;
    setSavingHeader(true);
    try {
      const payload: WorkspaceHeaderSetting = {
        kicker: workspaceHeader.kicker,
        title: headerDraft.title.trim() || workspaceHeader.title,
        quote: headerDraft.quote.trim() || workspaceHeader.quote,
        description: headerDraft.description.trim() || workspaceHeader.description,
      };
      await adminApi.updateSiteSettings(
        { key: 'workspace_header', value: payload },
        { getToken }
      );
      onWorkspaceHeaderSaved(payload);
      setEditingHeader(false);
      toast.success('Workspace header saved to PostgreSQL.');
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to save workspace header.'
      );
    } finally {
      setSavingHeader(false);
    }
  };

  const resolvePhaseForInsertAt = (insertAt: number): number => {
    if (steps.length === 0) return 1;
    if (insertAt <= 0) return steps[0]?.phase ?? 1;
    return steps[Math.min(insertAt - 1, steps.length - 1)]?.phase ?? 1;
  };

  const handleInsertStepAt = async (insertAt: number, isProject: boolean) => {
    if (mutating) return;
    setMutating(true);
    setInsertStepMenuPos(null);

    try {
      const phase = resolvePhaseForInsertAt(insertAt);
      const res = await adminApi.createStep({ isProject, insertAt, phase }, { getToken });
      await onRefreshCurriculum();
      setOpenStepIds((prev) => new Set([...prev, res.step.id]));
      toast.success(
        isProject ? 'Inserted new Project Step.' : 'Inserted new Lecture Step.'
      );
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to insert curriculum step.'
      );
    } finally {
      setMutating(false);
    }
  };

  const handleInsertChapterAt = async (stepId: string, insertAt: number) => {
    if (mutating) return;
    setMutating(true);
    try {
      const res = await adminApi.createChapter(stepId, { insertAt }, { getToken });
      await onRefreshCurriculum();
      setOpenStepIds((prev) => new Set([...prev, stepId]));
      setOpenChapterIds((prev) => new Set([...prev, res.chapter.id]));
      toast.success('Inserted new Lecture module.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to insert lecture.');
    } finally {
      setMutating(false);
    }
  };

  const handleAddTopicToChapter = async (stepId: string, chapterId: string) => {
    if (mutating) return;
    setMutating(true);
    try {
      await adminApi.createTopic(chapterId, {}, { getToken });
      await onRefreshCurriculum();
      setOpenStepIds((prev) => new Set([...prev, stepId]));
      setOpenChapterIds((prev) => new Set([...prev, chapterId]));
      toast.success('Added new subtopic.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to add subtopic.');
    } finally {
      setMutating(false);
    }
  };

  const handleUpdateStepTitle = (stepId: string, nextTitle: string) => {
    onStepsChange(
      steps.map((step) => (step.id === stepId ? { ...step, title: nextTitle } : step))
    );
    onMarkStepDirty(stepId);
  };

  const handleSaveStep = async (step: AdminCurriculumStep) => {
    if (mutating) return;
    setMutating(true);
    try {
      await adminApi.reorderCurriculum(
        {
          stepIds: steps.map((s) => s.id),
          ...(!step.isProject
            ? {
                stepId: step.id,
                chapterIds: step.chapters.map((ch) => ch.id),
              }
            : {}),
        },
        { getToken }
      );
      await adminApi.updateStep(
        step.id,
        {
          title: step.title,
          phase: step.phase,
          platformNotes: step.isProject ? step.platformNotes : undefined,
        },
        { getToken }
      );
      onClearStepDirty(step.id);
      toast.success(`Saved "${step.title}" to PostgreSQL.`);
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to save step.');
    } finally {
      setMutating(false);
    }
  };

  const handleStepDrop = (targetIdx: number) => {
    if (draggedStepIdx === null || draggedStepIdx === targetIdx) {
      setDraggedStepIdx(null);
      return;
    }
    const nextSteps = [...steps];
    const [moved] = nextSteps.splice(draggedStepIdx, 1);
    nextSteps.splice(targetIdx, 0, moved);
    onStepsChange(nextSteps);
    onMarkStepDirty(moved.id);
    setDraggedStepIdx(null);
    toast.success(`Reordered "${moved.title}". Click Save or Auto-Renumber to sync.`);
  };

  const handleChapterDrop = (stepId: string, targetChIdx: number) => {
    if (
      !draggedChapterInfo ||
      draggedChapterInfo.stepId !== stepId ||
      draggedChapterInfo.chIdx === targetChIdx
    ) {
      setDraggedChapterInfo(null);
      return;
    }

    const nextSteps = steps.map((step) => {
      if (step.id !== stepId || step.isProject) return step;
      const nextChapters = [...step.chapters];
      const [movedChapter] = nextChapters.splice(draggedChapterInfo.chIdx, 1);
      nextChapters.splice(targetChIdx, 0, movedChapter);
      return { ...step, chapters: nextChapters };
    });

    onStepsChange(nextSteps);
    onMarkStepDirty(stepId);
    setDraggedChapterInfo(null);
    toast.success('Reordered lectures. Click Save or Auto-Renumber to sync.');
  };

  const handleAutoRenumber = async () => {
    if (mutating) return;
    setMutating(true);
    try {
      if (steps.length > 0) {
        await adminApi.reorderCurriculum(
          { stepIds: steps.map((s) => s.id) },
          { getToken }
        );
        for (const step of steps) {
          if (!step.isProject && step.chapters.length > 0) {
            await adminApi.reorderCurriculum(
              { stepId: step.id, chapterIds: step.chapters.map((ch) => ch.id) },
              { getToken }
            );
          }
        }
      }
      const res = await adminApi.renumberSteps({ getToken });
      await onRefreshCurriculum();
      onClearAllDirty?.();
      toast.success(
        `Re-indexed ${res.renumberedSteps} Steps & ${res.renumberedChapters} Lectures cleanly!`
      );
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to auto-renumber steps.'
      );
    } finally {
      setMutating(false);
    }
  };

  const handleUpdateChapterTitle = async (
    stepId: string,
    chapterId: string,
    nextTitle: string
  ) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && !step.isProject
          ? {
              ...step,
              chapters: step.chapters.map((ch) =>
                ch.id === chapterId ? { ...ch, title: nextTitle } : ch
              ),
            }
          : step
      )
    );
    try {
      await adminApi.updateChapter(chapterId, { title: nextTitle }, { getToken });
      toast.success('Lecture title updated.');
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to update lecture title.'
      );
      await onRefreshCurriculum();
    }
  };

  const handleConfirmDelete = async () => {
    if (!deleteTarget || deleting) return;
    setDeleting(true);
    try {
      if (deleteTarget.type === 'step') {
        await adminApi.deleteStep(deleteTarget.id, { getToken });
        onClearStepDirty(deleteTarget.id);
      } else if (deleteTarget.type === 'chapter') {
        await adminApi.deleteChapter(deleteTarget.id, { getToken });
      } else if (deleteTarget.type === 'topic') {
        await adminApi.deleteTopic(deleteTarget.id, { getToken });
        if (activeNoteTopicId === deleteTarget.id) {
          setActiveNoteTopicId(null);
        }
      } else if (deleteTarget.type === 'spec') {
        await adminApi.deleteSpec(deleteTarget.id, { getToken });
      }
      await onRefreshCurriculum();
      toast.success(`Deleted "${deleteTarget.label}".`);
      setDeleteTarget(null);
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Deletion failed.');
    } finally {
      setDeleting(false);
    }
  };

  const handleUpdateTopicField = async (
    stepId: string,
    chapterId: string,
    topicId: string,
    field: 'title' | 'difficulty',
    nextValue: string
  ) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && !step.isProject
          ? {
              ...step,
              chapters: step.chapters.map((ch) =>
                ch.id === chapterId
                  ? {
                      ...ch,
                      topics: ch.topics.map((t) =>
                        t.id === topicId ? { ...t, [field]: nextValue } : t
                      ),
                    }
                  : ch
              ),
            }
          : step
      )
    );

    try {
      await adminApi.updateTopic(
        topicId,
        field === 'title'
          ? { title: nextValue }
          : { difficulty: nextValue as Difficulty },
        { getToken }
      );
      toast.success(
        field === 'title' ? 'Topic title updated.' : `Difficulty set to ${nextValue}.`
      );
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to update topic.');
      await onRefreshCurriculum();
    }
  };

  const handleTopicDraftPatch = (
    stepId: string,
    chapterId: string,
    topicId: string,
    patch: Partial<{
      platformNotes: string;
      contentFormat: NoteContentFormat;
      aiSummary: string;
      sourceStatus: NoteSourceStatus;
    }>
  ) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && !step.isProject
          ? {
              ...step,
              chapters: step.chapters.map((ch) =>
                ch.id === chapterId
                  ? {
                      ...ch,
                      topics: ch.topics.map((t) =>
                        t.id === topicId ? { ...t, ...patch } : t
                      ),
                    }
                  : ch
              ),
            }
          : step
      )
    );
    onMarkStepDirty(stepId);
  };

  const handleSaveTopicNotes = async (
    stepId: string,
    topic: {
      id: string;
      platformNotes: string;
      contentFormat?: NoteContentFormat;
      aiSummary?: string;
      sourceStatus?: NoteSourceStatus;
    }
  ) => {
    if (savingNoteTopicId) return;
    setSavingNoteTopicId(topic.id);
    try {
      await adminApi.updateTopic(
        topic.id,
        {
          platformNotes: topic.platformNotes,
          contentFormat: topic.contentFormat ?? 'plain',
          aiSummary: topic.aiSummary ?? '',
          sourceStatus: topic.sourceStatus ?? 'draft',
        },
        { getToken }
      );
      onClearStepDirty(stepId);
      setActiveNoteTopicId(null);
      toast.success('Official Platform Notes synced to PostgreSQL.');
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to sync platform notes.'
      );
    } finally {
      setSavingNoteTopicId(null);
    }
  };

  const handleUpdateVariantTitle = async (
    stepId: string,
    variantId: string,
    nextTitle: string
  ) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && step.isProject
          ? {
              ...step,
              choices: step.choices.map((c) =>
                c.id === variantId ? { ...c, title: nextTitle } : c
              ),
            }
          : step
      )
    );

    try {
      await adminApi.updateVariant(variantId, { title: nextTitle }, { getToken });
      toast.success('Project variant title updated.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to update variant.');
      await onRefreshCurriculum();
    }
  };

  const handleAddSpec = async (variantId: string) => {
    if (mutating) return;
    setMutating(true);
    try {
      await adminApi.createSpec(variantId, {}, { getToken });
      await onRefreshCurriculum();
      toast.success('Added new project expectation spec.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to add spec.');
    } finally {
      setMutating(false);
    }
  };

  const handleUpdateSpecLabel = async (
    stepId: string,
    variantId: string,
    specId: string,
    nextLabel: string
  ) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && step.isProject
          ? {
              ...step,
              choices: step.choices.map((c) =>
                c.id === variantId
                  ? {
                      ...c,
                      expectations: c.expectations.map((sp) =>
                        sp.id === specId ? { ...sp, label: nextLabel } : sp
                      ),
                    }
                  : c
              ),
            }
          : step
      )
    );

    try {
      await adminApi.updateSpec(specId, { label: nextLabel }, { getToken });
      toast.success('Project spec updated.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to update spec.');
      await onRefreshCurriculum();
    }
  };

  const handleProjectPlatformNotesChange = (stepId: string, nextNotes: string) => {
    onStepsChange(
      steps.map((step) =>
        step.id === stepId && step.isProject
          ? { ...step, platformNotes: nextNotes }
          : step
      )
    );
    onMarkStepDirty(stepId);
  };

  const totalMilestones = steps.reduce(
    (acc, step) =>
      acc +
      (step.isProject
        ? 1
        : step.chapters.reduce((chAcc, ch) => chAcc + ch.topics.length, 0)),
    0
  );

  return (
    <div className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-12">
      {/* Unified Workspace Header Box Editor */}
      <section className="bg-bg-surface border border-border-subtle shadow-sm p-5 sm:p-8 flex flex-col md:flex-row justify-between items-center gap-6 sm:gap-8 mb-6 sm:mb-8 rounded-sm">
        <div className="flex-1 w-full">
          <div className="flex items-center justify-between gap-2 mb-2">
            <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold">
              {workspaceHeader.kicker} · Admin Editor
            </span>

            {!editingHeader && (
              <button
                type="button"
                onClick={() => {
                  setHeaderDraft(workspaceHeader);
                  setEditingHeader(true);
                }}
                title="Edit Workspace Header Box"
                aria-label="Edit Workspace Header Box"
                className="p-1.5 rounded-sm bg-accent-gold-tint border border-border-gold text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] transition-all cursor-pointer"
              >
                <Edit3 className="w-3.5 h-3.5" />
              </button>
            )}
          </div>

          {editingHeader ? (
            <div className="bg-bg-elevated border border-border-gold p-4 rounded-sm space-y-3 mt-2">
              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Heading
                </label>
                <input
                  type="text"
                  value={headerDraft.title}
                  onChange={(event) =>
                    setHeaderDraft((prev) => ({ ...prev, title: event.target.value }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-1.5 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Subheading Quote
                </label>
                <input
                  type="text"
                  value={headerDraft.quote}
                  onChange={(event) =>
                    setHeaderDraft((prev) => ({ ...prev, quote: event.target.value }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-1.5 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-[10px] uppercase tracking-wider text-text-muted mb-1">
                  Description
                </label>
                <textarea
                  rows={2}
                  value={headerDraft.description}
                  onChange={(event) =>
                    setHeaderDraft((prev) => ({
                      ...prev,
                      description: event.target.value,
                    }))
                  }
                  className="w-full bg-bg-surface border border-border-subtle px-3 py-1.5 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none"
                />
              </div>

              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  disabled={savingHeader}
                  onClick={() => void handleSaveHeaderBox()}
                  className="px-3.5 py-1.5 bg-status-emerald hover:opacity-90 text-[#0A0A0B] font-semibold text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 disabled:opacity-60 cursor-pointer"
                >
                  <Check className="w-3.5 h-3.5" />
                  <span>{savingHeader ? 'Saving...' : 'Save Box'}</span>
                </button>
                <button
                  type="button"
                  disabled={savingHeader}
                  onClick={() => setEditingHeader(false)}
                  className="px-3.5 py-1.5 bg-bg-surface border border-border-subtle text-text-secondary hover:text-text-primary text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1 cursor-pointer"
                >
                  <X className="w-3.5 h-3.5" />
                  <span>Cancel</span>
                </button>
              </div>
            </div>
          ) : (
            <>
              <h1 className="font-serif text-3xl text-text-primary mb-2 font-semibold">
                {workspaceHeader.title}
              </h1>
              <p className="font-serif italic text-base text-accent-gold mb-4">
                {workspaceHeader.quote}
              </p>
              <p className="text-xs sm:text-sm font-light text-text-muted leading-relaxed max-w-2xl">
                {workspaceHeader.description}
              </p>
            </>
          )}
        </div>

        {/* Live Student Ring Preview */}
        <div className="relative w-32 h-32 shrink-0 flex items-center justify-center">
          <svg className="w-full h-full -rotate-90" viewBox="0 0 100 100">
            <circle
              cx="50"
              cy="50"
              r="45"
              fill="none"
              stroke="var(--border-subtle)"
              strokeWidth="8"
            />
            <circle
              cx="50"
              cy="50"
              r="45"
              fill="none"
              stroke="var(--accent-gold)"
              strokeWidth="8"
              strokeDasharray="283"
              strokeDashoffset="283"
            />
          </svg>
          <div className="absolute inset-0 flex flex-col items-center justify-center">
            <span className="text-2xl font-serif text-text-primary font-semibold leading-none pb-1">
              0
            </span>
            <span className="text-[11px] font-mono text-text-muted border-t border-border-subtle w-12 text-center pt-1 leading-none">
              {totalMilestones}
            </span>
          </div>
        </div>
      </section>

      {/* Auto-Renumber Steps & + Insert Step Above Step 1 */}
      <div className="flex flex-wrap items-center justify-between mb-3 gap-2 sm:gap-3">
        <button
          type="button"
          disabled={mutating}
          onClick={() => void handleAutoRenumber()}
          title="Automatically re-index Step 1..N and Lec 1..N prefixes"
          className="border border-border-subtle hover:border-border-gold bg-bg-surface text-text-primary px-3 py-1.5 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 transition-colors disabled:opacity-60 cursor-pointer"
        >
          <ListOrdered className="w-3.5 h-3.5 text-accent-gold" />
          <span>Auto-Renumber Steps</span>
        </button>

        {insertStepMenuPos === 0 ? (
          <div className="inline-flex flex-wrap items-center gap-2 bg-bg-surface border border-border-gold px-2.5 sm:px-3 py-1 rounded-sm shadow-md">
            <button
              type="button"
              disabled={mutating}
              onClick={() => void handleInsertStepAt(0, false)}
              className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 cursor-pointer"
            >
              <Plus className="w-3 h-3 text-accent-gold" /> Lecture Step
            </button>
            <button
              type="button"
              disabled={mutating}
              onClick={() => void handleInsertStepAt(0, true)}
              className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 cursor-pointer"
            >
              <Plus className="w-3 h-3" /> Project Step
            </button>
            <button
              type="button"
              onClick={() => setInsertStepMenuPos(null)}
              aria-label="Close insert popover"
              className="p-1 text-text-muted hover:text-status-rose cursor-pointer"
            >
              <X className="w-3.5 h-3.5" />
            </button>
          </div>
        ) : (
          <button
            type="button"
            disabled={mutating}
            onClick={() => setInsertStepMenuPos(0)}
            title="Insert New Step Before Step 1"
            aria-label="Insert New Step Before Step 1"
            className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
          >
            <Plus className="w-4 h-4" />
          </button>
        )}
      </div>

      {/* Curriculum Step Tree */}
      <div className="space-y-4">
        {steps.map((step, stepIndex) => (
          <AdminStepCard
            key={step.id}
            step={step}
            stepIndex={stepIndex}
            isExpanded={openStepIds.has(step.id)}
            isDirty={dirtyStepIds.has(step.id)}
            isDragging={draggedStepIdx === stepIndex}
            isInsertPopoverOpen={insertStepMenuPos === stepIndex + 1}
            mutating={mutating}
            onToggleExpand={() => toggleStep(step.id)}
            onUpdateStepTitle={(val) => handleUpdateStepTitle(step.id, val)}
            onSaveStep={() => void handleSaveStep(step)}
            onRequestDeleteStep={() =>
              setDeleteTarget({
                id: step.id,
                type: 'step',
                label: step.title,
              })
            }
            onPreviewStudentStep={() => {
              setPreviewStudentStep(step);
              onPreviewStudentStep?.(step);
            }}
            onOpenInsertPopover={() => setInsertStepMenuPos(stepIndex + 1)}
            onCloseInsertPopover={() => setInsertStepMenuPos(null)}
            onInsertStepAfter={(isProject) =>
              void handleInsertStepAt(stepIndex + 1, isProject)
            }
            onDragStart={() => setDraggedStepIdx(stepIndex)}
            onDrop={() => handleStepDrop(stepIndex)}
            onDragEnd={() => setDraggedStepIdx(null)}
          >
            {step.isProject ? (
              <AdminProjectEditor
                step={step}
                mutating={mutating}
                onUpdateVariantTitle={(variantId, val) =>
                  void handleUpdateVariantTitle(step.id, variantId, val)
                }
                onAddSpec={(variantId) => void handleAddSpec(variantId)}
                onUpdateSpecLabel={(variantId, specId, val) =>
                  void handleUpdateSpecLabel(step.id, variantId, specId, val)
                }
                onRequestDeleteSpec={(variantId, spec) =>
                  setDeleteTarget({
                    id: spec.id,
                    type: 'spec',
                    label: spec.label,
                    parentId: variantId,
                  })
                }
                onPlatformNotesChange={(nextNotes) =>
                  handleProjectPlatformNotesChange(step.id, nextNotes)
                }
              />
            ) : (
              <div className="space-y-3">
                {/* + Icon Above First Lecture */}
                <div className="flex justify-end">
                  <button
                    type="button"
                    disabled={mutating}
                    onClick={() => void handleInsertChapterAt(step.id, 0)}
                    title="Insert New Lecture Before First Lecture"
                    aria-label="Insert New Lecture Before First Lecture"
                    className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
                  >
                    <Plus className="w-3.5 h-3.5" />
                  </button>
                </div>

                {step.chapters.map((chapter, chIdx) => (
                  <AdminChapterCard
                    key={chapter.id}
                    stepId={step.id}
                    chapter={chapter}
                    chapterIndex={chIdx}
                    isExpanded={openChapterIds.has(chapter.id)}
                    isDragging={
                      draggedChapterInfo?.stepId === step.id &&
                      draggedChapterInfo.chIdx === chIdx
                    }
                    mutating={mutating}
                    onToggleExpand={() => toggleChapter(chapter.id)}
                    onUpdateTitle={(val) =>
                      void handleUpdateChapterTitle(step.id, chapter.id, val)
                    }
                    onAddTopic={() => void handleAddTopicToChapter(step.id, chapter.id)}
                    onRequestDeleteChapter={() =>
                      setDeleteTarget({
                        id: chapter.id,
                        type: 'chapter',
                        label: chapter.title,
                        parentId: step.id,
                      })
                    }
                    onInsertChapterAfter={() =>
                      void handleInsertChapterAt(step.id, chIdx + 1)
                    }
                    onRequestDeleteTopic={(topic) =>
                      setDeleteTarget({
                        id: topic.id,
                        type: 'topic',
                        label: topic.title,
                        parentId: chapter.id,
                      })
                    }
                    onDragStart={() =>
                      setDraggedChapterInfo({ stepId: step.id, chIdx })
                    }
                    onDrop={() => handleChapterDrop(step.id, chIdx)}
                    onDragEnd={() => setDraggedChapterInfo(null)}
                    renderTopicRow={(topic, chapterId) => (
                      <AdminTopicRow
                        key={topic.id}
                        topic={topic}
                        isNotesOpen={activeNoteTopicId === topic.id}
                        isSavingNote={savingNoteTopicId === topic.id}
                        onToggleNotes={() =>
                          setActiveNoteTopicId((prev) =>
                            prev === topic.id ? null : topic.id
                          )
                        }
                        onCloseNotes={() => setActiveNoteTopicId(null)}
                        onUpdateTitle={(val) =>
                          void handleUpdateTopicField(
                            step.id,
                            chapterId,
                            topic.id,
                            'title',
                            val
                          )
                        }
                        onUpdateDifficulty={(diff) =>
                          void handleUpdateTopicField(
                            step.id,
                            chapterId,
                            topic.id,
                            'difficulty',
                            diff
                          )
                        }
                        onPlatformNotesChange={(nextNotes) =>
                          handleTopicDraftPatch(step.id, chapterId, topic.id, {
                            platformNotes: nextNotes,
                          })
                        }
                        onContentFormatChange={(nextFormat) =>
                          handleTopicDraftPatch(step.id, chapterId, topic.id, {
                            contentFormat: nextFormat,
                          })
                        }
                        onAiSummaryChange={(nextSummary) =>
                          handleTopicDraftPatch(step.id, chapterId, topic.id, {
                            aiSummary: nextSummary,
                          })
                        }
                        onSourceStatusChange={(nextStatus) =>
                          handleTopicDraftPatch(step.id, chapterId, topic.id, {
                            sourceStatus: nextStatus,
                          })
                        }
                        onSavePlatformNotes={() =>
                          void handleSaveTopicNotes(step.id, topic)
                        }
                        onRequestDelete={() =>
                          setDeleteTarget({
                            id: topic.id,
                            type: 'topic',
                            label: topic.title,
                            parentId: chapterId,
                          })
                        }
                      />
                    )}
                  />
                ))}
              </div>
            )}
          </AdminStepCard>
        ))}
      </div>

      <ConfirmDeleteModal
        target={deleteTarget}
        isDeleting={deleting}
        onCancel={() => setDeleteTarget(null)}
        onConfirm={handleConfirmDelete}
      />

      <StudentPreviewModal
        step={
          previewStudentStep
            ? steps.find((item) => item.id === previewStudentStep.id) ??
              previewStudentStep
            : null
        }
        onClose={() => setPreviewStudentStep(null)}
      />
    </div>
  );
}
