'use client';

import { useCallback, useEffect, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { RefreshCw } from 'lucide-react';
import toast from 'react-hot-toast';
import { BuilderDossierCard } from '@/components/profile/BuilderDossierCard';
import { ProjectsScorecardGrid } from '@/components/profile/ProjectsScorecardGrid';
import { StreakHeatmap } from '@/components/profile/StreakHeatmap';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import { ApiClientError, profileApi } from '@/lib/apiClient';
import type { ProfileSummaryResponse } from '@/types/buildora';

/**
 * Protected Builder Profile Page (/profile).
 * Fetches live user dossier, streak heatmap, and project audit scorecards from GET /api/profile/summary.
 */
export default function ProfilePage() {
  useTelemetryHeartbeat();

  const { isLoaded, getToken } = useAuth();
  const [profile, setProfile] = useState<ProfileSummaryResponse | null>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const loadProfile = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setErrorMessage(null);
      try {
        const res = await profileApi.getSummary({ getToken, signal });
        setProfile(res);
      } catch (err) {
        if (err instanceof ApiClientError && err.code === 'NETWORK_ERROR' && signal?.aborted) {
          return;
        }
        const message =
          err instanceof Error ? err.message : 'Unable to load builder profile.';
        setErrorMessage(message);
        toast.error(message);
      } finally {
        if (!signal?.aborted) {
          setLoading(false);
        }
      }
    },
    [getToken]
  );

  useEffect(() => {
    if (!isLoaded) return;
    const controller = new AbortController();
    void loadProfile(controller.signal);
    return () => controller.abort();
  }, [isLoaded, loadProfile]);

  if (loading && !profile) {
    return (
      <div
        className="max-w-[1050px] mx-auto px-4 sm:px-6 py-8 sm:py-16 space-y-6 sm:space-y-8"
        role="status"
        aria-label="Loading builder profile"
      >
        <div className="bg-bg-surface border border-border-subtle p-5 sm:p-8 rounded-sm animate-pulse flex flex-col lg:flex-row items-center gap-6">
          <div className="w-20 h-20 rounded-full bg-bg-elevated shrink-0" />
          <div className="flex-1 w-full space-y-3">
            <div className="h-3 w-36 bg-bg-elevated rounded-sm" />
            <div className="h-7 w-44 sm:w-48 bg-bg-elevated rounded-sm" />
            <div className="h-3 w-48 sm:w-72 bg-bg-elevated rounded-sm" />
          </div>
          <div className="grid grid-cols-3 gap-2 sm:gap-3 w-full lg:w-72">
            {[1, 2, 3].map((tile) => (
              <div key={tile} className="h-16 bg-bg-elevated rounded-sm" />
            ))}
          </div>
        </div>
        <div className="h-56 bg-bg-surface border border-border-subtle rounded-sm animate-pulse" />
        <div className="h-64 bg-bg-surface border border-border-subtle rounded-sm animate-pulse" />
      </div>
    );
  }

  if (errorMessage && !profile) {
    return (
      <div className="max-w-[1050px] mx-auto px-4 sm:px-6 py-10 sm:py-16">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-6 sm:p-8 text-center space-y-4">
          <p className="font-serif text-xl text-text-primary">Unable to Load Profile</p>
          <p className="text-sm text-text-secondary max-w-md mx-auto">{errorMessage}</p>
          <button
            type="button"
            onClick={() => void loadProfile()}
            className="inline-flex items-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer"
          >
            <RefreshCw className="w-3.5 h-3.5" />
            <span>Retry Connection</span>
          </button>
        </div>
      </div>
    );
  }

  if (!profile) {
    return null;
  }

  return (
    <div className="max-w-[1050px] mx-auto px-4 sm:px-6 py-8 sm:py-16 space-y-6 sm:space-y-8">
      <BuilderDossierCard user={profile.user} stats={profile.stats} />
      <StreakHeatmap streaks={profile.streaks} heatmap={profile.heatmap} />
      <ProjectsScorecardGrid stats={profile.stats} projects={profile.projects} />
    </div>
  );
}
