'use client';

import { useCallback, useEffect, useState } from 'react';
import Link from 'next/link';
import { useAuth, useUser } from '@clerk/nextjs';
import { ArrowLeft, RefreshCw, ShieldAlert } from 'lucide-react';
import toast from 'react-hot-toast';
import { AdminCurriculumEditor } from '@/components/admin/AdminCurriculumEditor';
import { AdminShell, type AdminTab } from '@/components/admin/AdminShell';
import { adminApi, ApiClientError, telemetryApi } from '@/lib/apiClient';
import type {
  AdminCurriculumStep,
  FeedbackResponse,
  SiteSettingsResponse,
  WorkspaceHeaderSetting,
} from '@/types/buildora';

const FALLBACK_WORKSPACE_HEADER: WorkspaceHeaderSetting = {
  kicker: 'STRUCTURED CURRICULUM PATHWAY',
  title: 'Workspace',
  quote: '"Someone will smile because of something you built from scratch..."',
  description:
    'A structured pathway for web architecture. Track your progress across core steps, graded project choices with interactive checklists, GitHub repository AI evaluations, and capstone applications.',
};

/**
 * Protected Admin Console (/admin).
 * Enforces Clerk publicMetadata.role === "admin", hydrates PostgreSQL CMS state,
 * and provides Live-Mirror Workspace, Home, About Us, and Feedback editing surfaces.
 */
export default function AdminPage() {
  const { isLoaded: authLoaded, getToken } = useAuth();
  const { isLoaded: userLoaded, user } = useUser();

  const [activeTab, setActiveTab] = useState<AdminTab>('workspace');
  const [steps, setSteps] = useState<AdminCurriculumStep[]>([]);
  const [siteSettings, setSiteSettings] = useState<SiteSettingsResponse | null>(null);
  const [feedbackData, setFeedbackData] = useState<FeedbackResponse | null>(null);
  const [dirtyStepIds, setDirtyStepIds] = useState<Set<string>>(() => new Set());
  const [escapeSignal, setEscapeSignal] = useState<number>(0);
  const [loading, setLoading] = useState<boolean>(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [isSavingAll, setIsSavingAll] = useState<boolean>(false);

  const isRoleReady = authLoaded && userLoaded;
  const isAdmin = user?.publicMetadata?.role === 'admin';

  const loadAdminData = useCallback(
    async (signal?: AbortSignal) => {
      if (!isAdmin) return;
      setLoading(true);
      setErrorMessage(null);

      try {
        const [curriculumRes, settingsRes, feedbackRes] = await Promise.all([
          adminApi.getCurriculum({ getToken, signal }),
          telemetryApi.getSiteSettings(signal),
          adminApi.getFeedback({ getToken, signal }),
        ]);

        setSteps(curriculumRes.steps);
        setSiteSettings(settingsRes);
        setFeedbackData(feedbackRes);
      } catch (err) {
        if (err instanceof ApiClientError && err.code === 'NETWORK_ERROR' && signal?.aborted) {
          return;
        }
        const message =
          err instanceof Error ? err.message : 'Unable to load Admin Console data.';
        setErrorMessage(message);
        toast.error(message);
      } finally {
        if (!signal?.aborted) {
          setLoading(false);
        }
      }
    },
    [getToken, isAdmin]
  );

  useEffect(() => {
    if (!isRoleReady) return;
    if (!isAdmin) {
      setLoading(false);
      return;
    }

    const controller = new AbortController();
    void loadAdminData(controller.signal);
    return () => controller.abort();
  }, [isRoleReady, isAdmin, loadAdminData]);

  const refreshCurriculum = useCallback(async () => {
    const res = await adminApi.getCurriculum({ getToken });
    setSteps(res.steps);
  }, [getToken]);

  const handleMarkStepDirty = useCallback((stepId: string) => {
    setDirtyStepIds((prev) => new Set([...prev, stepId]));
  }, []);

  const handleClearStepDirty = useCallback((stepId: string) => {
    setDirtyStepIds((prev) => {
      const next = new Set(prev);
      next.delete(stepId);
      return next;
    });
  }, []);

  const handleSaveAllDirty = useCallback(async () => {
    if (!isAdmin || isSavingAll) return;
    if (dirtyStepIds.size === 0) {
      toast.success('All Admin Console edits are already synced to PostgreSQL.');
      return;
    }

    setIsSavingAll(true);
    try {
      await adminApi.reorderCurriculum(
        { stepIds: steps.map((s) => s.id) },
        { getToken }
      );
      const dirtySteps = steps.filter((step) => dirtyStepIds.has(step.id));
      for (const step of dirtySteps) {
        if (!step.isProject && step.chapters.length > 0) {
          await adminApi.reorderCurriculum(
            { stepId: step.id, chapterIds: step.chapters.map((ch) => ch.id) },
            { getToken }
          );
        }
        await adminApi.updateStep(
          step.id,
          {
            title: step.title,
            phase: step.phase,
            platformNotes: step.isProject ? step.platformNotes : undefined,
          },
          { getToken }
        );
      }
      setDirtyStepIds(new Set());
      toast.success('Synced pending curriculum edits to PostgreSQL (Ctrl+S).');
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to sync pending changes.'
      );
    } finally {
      setIsSavingAll(false);
    }
  }, [dirtyStepIds, getToken, isAdmin, isSavingAll, steps]);

  if (!isRoleReady || (isAdmin && loading && steps.length === 0 && !siteSettings)) {
    return (
      <div
        className="min-h-screen bg-bg-primary px-6 py-12"
        role="status"
        aria-label="Loading Admin Console"
      >
        <div className="max-w-[1200px] mx-auto space-y-6 animate-pulse">
          <div className="h-20 bg-bg-surface border border-border-subtle rounded-sm" />
          <div className="h-44 bg-bg-surface border border-border-subtle rounded-sm" />
          <div className="h-24 bg-bg-surface border border-border-subtle rounded-sm" />
        </div>
      </div>
    );
  }

  if (!isAdmin) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-bg-primary px-6">
        <div className="max-w-md w-full bg-bg-surface border border-status-rose/50 rounded-sm p-8 text-center space-y-4 shadow-xl">
          <div className="w-12 h-12 mx-auto rounded-sm bg-status-rose/15 border border-status-rose/40 flex items-center justify-center text-status-rose">
            <ShieldAlert className="w-6 h-6" />
          </div>
          <h1 className="font-serif text-2xl text-text-primary">
            Admin Access Required
          </h1>
          <p className="text-xs sm:text-sm text-text-secondary leading-relaxed">
            This live-mirror CMS console requires a Clerk account with{' '}
            <code className="px-1.5 py-0.5 rounded bg-bg-elevated border border-border-subtle font-mono text-accent-gold">
              publicMetadata.role = &quot;admin&quot;
            </code>
            .
          </p>
          <Link
            href="/workspace"
            className="inline-flex items-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>Return to Workspace</span>
          </Link>
        </div>
      </div>
    );
  }

  if (errorMessage && steps.length === 0) {
    return (
      <AdminShell
        activeTab={activeTab}
        onTabChange={setActiveTab}
        dirtyCount={dirtyStepIds.size}
        isSavingAll={isSavingAll}
        onSaveAll={handleSaveAllDirty}
      >
        <div className="max-w-[1200px] mx-auto px-6 py-16">
          <div className="bg-bg-surface border border-border-subtle rounded-sm p-8 text-center space-y-4">
            <p className="font-serif text-xl text-text-primary">
              Unable to Load Admin CMS Data
            </p>
            <p className="text-sm text-text-secondary max-w-md mx-auto">
              {errorMessage}
            </p>
            <button
              type="button"
              onClick={() => void loadAdminData()}
              className="inline-flex items-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer"
            >
              <RefreshCw className="w-3.5 h-3.5" />
              <span>Retry Connection</span>
            </button>
          </div>
        </div>
      </AdminShell>
    );
  }

  return (
    <AdminShell
      activeTab={activeTab}
      onTabChange={setActiveTab}
      dirtyCount={dirtyStepIds.size}
      isSavingAll={isSavingAll}
      onSaveAll={handleSaveAllDirty}
      onEscapeModal={() => setEscapeSignal((prev) => prev + 1)}
    >
      {activeTab === 'workspace' ? (
        <AdminCurriculumEditor
          steps={steps}
          workspaceHeader={siteSettings?.workspace_header ?? FALLBACK_WORKSPACE_HEADER}
          dirtyStepIds={dirtyStepIds}
          escapeSignal={escapeSignal}
          onStepsChange={setSteps}
          onRefreshCurriculum={refreshCurriculum}
          onWorkspaceHeaderSaved={(nextHeader) =>
            setSiteSettings((prev) =>
              prev
                ? { ...prev, workspace_header: nextHeader }
                : { workspace_header: nextHeader, updatedAt: new Date().toISOString() }
            )
          }
          onMarkStepDirty={handleMarkStepDirty}
          onClearStepDirty={handleClearStepDirty}
          onClearAllDirty={() => setDirtyStepIds(new Set())}
        />
      ) : (
        <div className="max-w-[1200px] mx-auto px-6 py-12">
          <div className="bg-bg-surface border border-border-subtle rounded-sm p-8 space-y-2">
            <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold block">
              Live-Mirror Admin Console • {activeTab.toUpperCase()} View
            </span>
            <h1 className="font-serif text-2xl text-text-primary">
              PostgreSQL CMS Ready ({steps.length} Curriculum Steps,{' '}
              {feedbackData?.summary.totalReviews ?? 0} Feedback Reviews)
            </h1>
            <p className="text-xs text-text-muted">
              Home, About Us, and Read-Only Feedback Live-Mirror editors attach inside
              this view in Step 51.
            </p>
          </div>
        </div>
      )}
    </AdminShell>
  );
}
