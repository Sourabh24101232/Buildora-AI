'use client';

import { useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import {
  Check,
  ChevronDown,
  Edit3,
  Layers3,
  Plus,
  Trash2,
  X,
} from 'lucide-react';
import toast from 'react-hot-toast';
import {
  ConfirmDeleteModal,
  type DeleteConfirmTarget,
} from '@/components/admin/ConfirmDeleteModal';
import { EditableText } from '@/components/admin/EditableText';
import { adminApi } from '@/lib/apiClient';
import type {
  AdminCurriculumStep,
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
}

/**
 * Admin Workspace Live-Mirror Curriculum Tree featuring the unified Workspace Header box editor,
 * top/bottom `+ Lecture Step | + Project Step` popovers, nested `+ Lecture` / `+ Topic` controls,
 * and rose 1-click deletion modals backed directly by PostgreSQL.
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

  useEffect(() => {
    setHeaderDraft(workspaceHeader);
  }, [workspaceHeader]);

  useEffect(() => {
    if (escapeSignal === 0) return;
    setInsertStepMenuPos(null);
    setDeleteTarget(null);
    setEditingHeader(false);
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

  const totalMilestones = steps.reduce(
    (acc, step) =>
      acc +
      (step.isProject
        ? 1
        : step.chapters.reduce((chAcc, ch) => chAcc + ch.topics.length, 0)),
    0
  );

  return (
    <div className="max-w-[1200px] mx-auto px-6 py-12">
      {/* Unified Workspace Header Box Editor */}
      <section className="bg-bg-surface border border-border-subtle shadow-sm p-8 flex flex-col md:flex-row justify-between items-center gap-8 mb-8 rounded-sm">
        <div className="flex-1 w-full">
          <div className="flex items-center justify-between gap-2 mb-2">
            <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold">
              {workspaceHeader.kicker} — Admin Editor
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

      {/* + Insert Step Above Step 1 */}
      <div className="flex items-center justify-between mb-3">
        <span className="text-[10px] font-mono uppercase tracking-wider text-text-muted">
          {steps.length} Curriculum Steps
        </span>

        {insertStepMenuPos === 0 ? (
          <div className="inline-flex items-center gap-2 bg-bg-surface border border-border-gold px-3 py-1 rounded-sm shadow-md">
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
        {steps.map((step, stepIndex) => {
          const isOpen = openStepIds.has(step.id);
          const isDirty = dirtyStepIds.has(step.id);

          return (
            <div key={step.id} className="space-y-2">
              <article
                className={`bg-bg-surface border ${
                  step.isProject ? 'border-border-gold' : 'border-border-subtle'
                } shadow-sm rounded-sm overflow-hidden transition-all`}
              >
                <div
                  role="button"
                  tabIndex={0}
                  onClick={() => toggleStep(step.id)}
                  onKeyDown={(event) => {
                    if (event.key === 'Enter' || event.key === ' ') {
                      event.preventDefault();
                      toggleStep(step.id);
                    }
                  }}
                  aria-expanded={isOpen}
                  className={`w-full flex flex-col sm:flex-row sm:items-center justify-between p-5 gap-3 border-t-4 ${
                    step.isProject ? 'border-t-accent-gold' : 'border-t-text-muted'
                  } hover:bg-bg-elevated/40 transition-colors text-left cursor-pointer`}
                >
                  <div className="flex items-center gap-3 flex-wrap min-w-0">
                    <span className="font-serif text-lg text-text-primary font-medium">
                      <EditableText
                        value={step.title}
                        onSave={(val) => handleUpdateStepTitle(step.id, val)}
                      />
                    </span>

                    {step.isProject && (
                      <span className="text-[9px] uppercase tracking-widest text-accent-gold bg-accent-gold-tint px-2.5 py-0.5 rounded border border-border-gold font-semibold inline-flex items-center gap-1.5">
                        <Layers3 className="w-3 h-3" /> Project Milestone
                      </span>
                    )}

                    {isDirty && (
                      <span className="text-[9px] uppercase tracking-wider px-2 py-0.5 rounded bg-status-amber/15 border border-status-amber/40 text-status-amber font-mono">
                        Unsaved
                      </span>
                    )}
                  </div>

                  <div
                    className="flex items-center gap-2.5 self-end sm:self-center shrink-0"
                    onClick={(event) => event.stopPropagation()}
                  >
                    {isDirty && (
                      <button
                        type="button"
                        disabled={mutating}
                        onClick={() => void handleSaveStep(step)}
                        className="px-2.5 py-1 rounded-sm bg-status-emerald hover:opacity-90 text-[#0A0A0B] text-[10px] uppercase tracking-wider font-semibold cursor-pointer"
                      >
                        Save
                      </button>
                    )}

                    <button
                      type="button"
                      onClick={() =>
                        setDeleteTarget({
                          id: step.id,
                          type: 'step',
                          label: step.title,
                        })
                      }
                      title="Delete Step"
                      aria-label={`Delete ${step.title}`}
                      className="p-1.5 rounded-sm text-status-rose hover:bg-rose-600 hover:text-white transition-colors cursor-pointer"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>

                    <button
                      type="button"
                      onClick={() => toggleStep(step.id)}
                      aria-label={isOpen ? 'Collapse step' : 'Expand step'}
                      className="p-1 text-text-muted cursor-pointer"
                    >
                      <ChevronDown
                        className={`w-5 h-5 transition-transform duration-200 ${
                          isOpen ? 'rotate-180' : ''
                        }`}
                      />
                    </button>
                  </div>
                </div>

                {isOpen && (
                  <div className="border-t border-border-subtle bg-bg-elevated/40 p-4 sm:p-6 space-y-4">
                    {step.isProject ? (
                      <p className="text-xs text-text-secondary">
                        Project step editor with inline 3-variant specs &amp; reference
                        notes attaches in Steps 49–50 ({step.choices.length} tracks loaded).
                      </p>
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

                        {step.chapters.map((chapter, chIdx) => {
                          const chOpen = openChapterIds.has(chapter.id);
                          return (
                            <div key={chapter.id} className="space-y-2">
                              <div className="bg-bg-surface border border-border-subtle rounded-sm overflow-hidden">
                                <div
                                  role="button"
                                  tabIndex={0}
                                  onClick={() => toggleChapter(chapter.id)}
                                  onKeyDown={(event) => {
                                    if (event.key === 'Enter' || event.key === ' ') {
                                      event.preventDefault();
                                      toggleChapter(chapter.id);
                                    }
                                  }}
                                  aria-expanded={chOpen}
                                  className="w-full flex items-center justify-between p-4 hover:bg-bg-elevated/40 transition-colors text-left cursor-pointer gap-3"
                                >
                                  <span className="text-sm font-medium text-text-primary min-w-0">
                                    <EditableText
                                      value={chapter.title}
                                      onSave={(val) =>
                                        void handleUpdateChapterTitle(
                                          step.id,
                                          chapter.id,
                                          val
                                        )
                                      }
                                    />
                                  </span>

                                  <div
                                    className="flex items-center gap-2.5 shrink-0"
                                    onClick={(event) => event.stopPropagation()}
                                  >
                                    <button
                                      type="button"
                                      disabled={mutating}
                                      onClick={() =>
                                        void handleAddTopicToChapter(step.id, chapter.id)
                                      }
                                      title="Add Subtopic to this Lecture"
                                      className="bg-accent-gold-tint border border-border-gold text-accent-gold px-2.5 py-1 text-[9px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 hover:bg-accent-gold hover:text-[#0A0A0B] transition-colors cursor-pointer"
                                    >
                                      <Plus className="w-3 h-3" /> Topic
                                    </button>

                                    <button
                                      type="button"
                                      onClick={() =>
                                        setDeleteTarget({
                                          id: chapter.id,
                                          type: 'chapter',
                                          label: chapter.title,
                                          parentId: step.id,
                                        })
                                      }
                                      title="Delete Lecture"
                                      aria-label={`Delete ${chapter.title}`}
                                      className="p-1.5 rounded-sm text-status-rose hover:bg-rose-600 hover:text-white transition-colors cursor-pointer"
                                    >
                                      <Trash2 className="w-3.5 h-3.5" />
                                    </button>

                                    <button
                                      type="button"
                                      onClick={() => toggleChapter(chapter.id)}
                                      aria-label={
                                        chOpen ? 'Collapse lecture' : 'Expand lecture'
                                      }
                                      className="p-1 text-text-muted cursor-pointer"
                                    >
                                      <ChevronDown
                                        className={`w-4 h-4 transition-transform ${
                                          chOpen ? 'rotate-180' : ''
                                        }`}
                                      />
                                    </button>
                                  </div>
                                </div>

                                {chOpen && (
                                  <div className="border-t border-border-subtle divide-y divide-border-subtle">
                                    {chapter.topics.length === 0 ? (
                                      <div className="p-6 text-center">
                                        <p className="text-xs text-text-muted border border-dashed border-border-subtle py-4 px-6 rounded-sm">
                                          No topics in this lecture yet — click{' '}
                                          <strong className="text-accent-gold">+ Topic</strong>{' '}
                                          above to add one.
                                        </p>
                                      </div>
                                    ) : (
                                      chapter.topics.map((topic) => (
                                        <div
                                          key={topic.id}
                                          className="p-3.5 px-4 flex items-center justify-between gap-3 text-xs sm:text-sm"
                                        >
                                          <span className="text-text-primary">
                                            {topic.title}
                                          </span>
                                          <div className="flex items-center gap-2 shrink-0">
                                            <span className="font-mono text-[10px] uppercase tracking-wider text-text-muted">
                                              {topic.difficulty}
                                            </span>
                                            <button
                                              type="button"
                                              onClick={() =>
                                                setDeleteTarget({
                                                  id: topic.id,
                                                  type: 'topic',
                                                  label: topic.title,
                                                  parentId: chapter.id,
                                                })
                                              }
                                              title="Delete Topic"
                                              aria-label={`Delete ${topic.title}`}
                                              className="p-1 rounded-sm text-status-rose hover:bg-rose-600 hover:text-white transition-colors cursor-pointer"
                                            >
                                              <Trash2 className="w-3.5 h-3.5" />
                                            </button>
                                          </div>
                                        </div>
                                      ))
                                    )}
                                  </div>
                                )}
                              </div>

                              {/* Bottom-Right + After Each Lecture */}
                              <div className="flex justify-end">
                                <button
                                  type="button"
                                  disabled={mutating}
                                  onClick={() =>
                                    void handleInsertChapterAt(step.id, chIdx + 1)
                                  }
                                  title={`Insert New Lecture After "${chapter.title}"`}
                                  aria-label={`Insert lecture after ${chapter.title}`}
                                  className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
                                >
                                  <Plus className="w-3.5 h-3.5" />
                                </button>
                              </div>
                            </div>
                          );
                        })}
                      </div>
                    )}
                  </div>
                )}
              </article>

              {/* Bottom-Right + After Each Step Card */}
              <div className="flex justify-end">
                {insertStepMenuPos === stepIndex + 1 ? (
                  <div className="inline-flex items-center gap-2 bg-bg-surface border border-border-gold px-3 py-1 rounded-sm shadow-md">
                    <button
                      type="button"
                      disabled={mutating}
                      onClick={() => void handleInsertStepAt(stepIndex + 1, false)}
                      className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 cursor-pointer"
                    >
                      <Plus className="w-3 h-3 text-accent-gold" /> Lecture Step
                    </button>
                    <button
                      type="button"
                      disabled={mutating}
                      onClick={() => void handleInsertStepAt(stepIndex + 1, true)}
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
                    onClick={() => setInsertStepMenuPos(stepIndex + 1)}
                    title={`Insert New Step After "${step.title}"`}
                    aria-label={`Insert step after ${step.title}`}
                    className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
                  >
                    <Plus className="w-4 h-4" />
                  </button>
                )}
              </div>
            </div>
          );
        })}
      </div>

      <ConfirmDeleteModal
        target={deleteTarget}
        isDeleting={deleting}
        onCancel={() => setDeleteTarget(null)}
        onConfirm={handleConfirmDelete}
      />
    </div>
  );
}
