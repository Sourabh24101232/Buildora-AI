'use client';

import { useCallback, useEffect, useState } from 'react';
import Link from 'next/link';
import { useAuth, useClerk, useUser } from '@clerk/nextjs';
import { ArrowLeft, LogOut, RefreshCw, ShieldAlert } from 'lucide-react';
import toast from 'react-hot-toast';
import { AdminAboutEditor } from '@/components/admin/AdminAboutEditor';
import { AdminCurriculumEditor } from '@/components/admin/AdminCurriculumEditor';
import { AdminFeedbackView } from '@/components/admin/AdminFeedbackView';
import { AdminHomeEditor } from '@/components/admin/AdminHomeEditor';
import { AdminShell, type AdminTab } from '@/components/admin/AdminShell';
import { adminApi, ApiClientError, telemetryApi } from '@/lib/apiClient';
import type {
  AboutContentSetting,
  AdminCurriculumStep,
  FeedbackResponse,
  HomeHeroSetting,
  HomeReferenceNoteSetting,
  SiteSettingKey,
  SiteSettingsResponse,
  WorkspaceHeaderSetting,
} from '@/types/buildora';

const FALLBACK_HERO: HomeHeroSetting = {
  badge: '',
  headlineMain: '',
  headlineAccent: '',
  subheadline: '',
};

const FALLBACK_REFERENCE_NOTE: HomeReferenceNoteSetting = {
  standardTitle: '',
  standardBody: '',
};

const FALLBACK_ABOUT: AboutContentSetting = {
  tag: '',
  headline: '',
  subtext: '',
  purposeTitle: '',
  purposeBody: '',
  purposeQuote: '',
  pillars: [],
  socials: [],
};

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
  const { signOut } = useClerk();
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
  const [refreshingFeedback, setRefreshingFeedback] = useState<boolean>(false);
  const [recheckingRole, setRecheckingRole] = useState<boolean>(false);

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

  const handleSettingSaved = useCallback((key: SiteSettingKey, value: unknown) => {
    setSiteSettings((prev) => ({
      ...(prev ?? { updatedAt: new Date().toISOString() }),
      [key]: value,
      updatedAt: new Date().toISOString(),
    }));
  }, []);

  const refreshFeedback = useCallback(async () => {
    setRefreshingFeedback(true);
    try {
      const res = await adminApi.getFeedback({ getToken });
      setFeedbackData(res);
    } catch (err) {
      toast.error(
        err instanceof Error ? err.message : 'Unable to refresh feedback reviews.'
      );
    } finally {
      setRefreshingFeedback(false);
    }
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
    const accountLabel =
      user?.primaryEmailAddress?.emailAddress ??
      user?.username ??
      user?.fullName ??
      'Signed-in account';
    const currentRole =
      typeof user?.publicMetadata?.role === 'string'
        ? user.publicMetadata.role
        : 'student';

    const handleRecheckRole = async () => {
      if (!user) return;
      setRecheckingRole(true);
      try {
        const updated = await user.reload();
        if (updated.publicMetadata?.role === 'admin') {
          toast.success('Admin role verified. Loading console...');
        } else {
          toast.error('Current Clerk account still has role "' + String(updated.publicMetadata?.role ?? 'student') + '".');
        }
      } catch {
        toast.error('Could not refresh Clerk user metadata.');
      } finally {
        setRecheckingRole(false);
      }
    };

    return (
      <div className="min-h-screen flex items-center justify-center bg-bg-primary px-6 py-12">
        <div className="max-w-lg w-full bg-bg-surface border border-status-rose/50 rounded-sm p-8 text-center space-y-5 shadow-xl">
          <div className="w-12 h-12 mx-auto rounded-sm bg-status-rose/15 border border-status-rose/40 flex items-center justify-center text-status-rose">
            <ShieldAlert className="w-6 h-6" />
          </div>
          <div className="space-y-2">
            <h1 className="font-serif text-2xl text-text-primary">
              Admin Access Required
            </h1>
            <p className="text-xs sm:text-sm text-text-secondary leading-relaxed">
              This console unlocks curriculum creation, updates, and site editing only for Clerk users with{' '}
              <code className="px-1.5 py-0.5 rounded bg-bg-elevated border border-border-subtle font-mono text-accent-gold">
                publicMetadata.role = &quot;admin&quot;
              </code>
              .
            </p>
          </div>

          <div className="rounded-sm bg-bg-elevated border border-border-subtle p-4 text-left space-y-2 text-xs">
            <div className="flex items-center justify-between gap-2">
              <span className="text-text-muted uppercase tracking-wider font-mono">Signed In As</span>
              <span className="text-text-primary font-mono truncate">{accountLabel}</span>
            </div>
            {user?.id && (
              <div className="flex items-center justify-between gap-2">
                <span className="text-text-muted uppercase tracking-wider font-mono">Clerk User ID</span>
                <span className="text-text-secondary font-mono truncate">{user.id}</span>
              </div>
            )}
            <div className="flex items-center justify-between gap-2">
              <span className="text-text-muted uppercase tracking-wider font-mono">Current Role</span>
              <span className="px-2 py-0.5 rounded-sm bg-bg-surface border border-border-subtle font-mono text-accent-gold">
                {currentRole}
              </span>
            </div>
          </div>

          <p className="text-xs text-text-muted leading-relaxed text-left">
            To grant admin access, open Clerk Dashboard &rarr; Users &rarr; select this user &rarr; Metadata &rarr; Public metadata, set{' '}
            <code className="px-1 py-0.5 rounded bg-bg-elevated border border-border-subtle font-mono text-text-primary">
              {'{ "role": "admin" }'}
            </code>
            , then click Re-check Role below or sign in with your admin account.
          </p>

          <div className="flex flex-col sm:flex-row items-stretch sm:items-center justify-center gap-3 pt-1">
            <button
              type="button"
              onClick={() => void signOut({ redirectUrl: '/sign-in?redirect_url=/admin' })}
              className="inline-flex items-center justify-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-4 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer"
            >
              <LogOut className="w-3.5 h-3.5" />
              <span>Sign Out &amp; Open Admin Login</span>
            </button>
            <button
              type="button"
              disabled={recheckingRole}
              onClick={() => void handleRecheckRole()}
              className="inline-flex items-center justify-center gap-2 bg-bg-elevated hover:border-border-gold border border-border-subtle text-text-primary font-medium px-4 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer disabled:opacity-50"
            >
              <RefreshCw className={`w-3.5 h-3.5 ${recheckingRole ? 'animate-spin' : ''}`} />
              <span>Re-check Role</span>
            </button>
          </div>

          <div className="pt-1">
            <Link
              href="/workspace"
              className="inline-flex items-center gap-2 text-xs uppercase tracking-widest text-text-muted hover:text-text-primary transition-colors"
            >
              <ArrowLeft className="w-3.5 h-3.5" />
              <span>Return to Workspace</span>
            </Link>
          </div>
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
      {activeTab === 'home' && (
        <AdminHomeEditor
          hero={siteSettings?.home_hero ?? FALLBACK_HERO}
          metrics={siteSettings?.home_metrics ?? []}
          referenceNote={siteSettings?.home_reference_note ?? FALLBACK_REFERENCE_NOTE}
          escapeSignal={escapeSignal}
          onNavigateTab={(tab) => setActiveTab(tab)}
          onSettingSaved={handleSettingSaved}
        />
      )}

      {activeTab === 'workspace' && (
        <AdminCurriculumEditor
          steps={steps}
          workspaceHeader={siteSettings?.workspace_header ?? FALLBACK_WORKSPACE_HEADER}
          dirtyStepIds={dirtyStepIds}
          escapeSignal={escapeSignal}
          onStepsChange={setSteps}
          onRefreshCurriculum={refreshCurriculum}
          onWorkspaceHeaderSaved={(nextHeader) =>
            handleSettingSaved('workspace_header', nextHeader)
          }
          onMarkStepDirty={handleMarkStepDirty}
          onClearStepDirty={handleClearStepDirty}
          onClearAllDirty={() => setDirtyStepIds(new Set())}
        />
      )}

      {activeTab === 'about' && (
        <AdminAboutEditor
          about={siteSettings?.about_content ?? FALLBACK_ABOUT}
          contributors={siteSettings?.contributors ?? []}
          escapeSignal={escapeSignal}
          onSettingSaved={handleSettingSaved}
        />
      )}

      {activeTab === 'feedback' && (
        <AdminFeedbackView
          feedback={feedbackData}
          refreshing={refreshingFeedback}
          escapeSignal={escapeSignal}
          onRefresh={() => void refreshFeedback()}
          onFeedbackChange={setFeedbackData}
        />
      )}
    </AdminShell>
  );
}
