'use client';

import { useState } from 'react';
import { useClerk } from '@clerk/nextjs';
import { Github, Settings } from 'lucide-react';
import { useTheme } from '@/components/providers/ThemeProvider';
import { getClerkAppearance } from '@/lib/clerkAppearance';
import type { ProfileSummaryResponse } from '@/types/buildora';

interface BuilderDossierCardProps {
  user: ProfileSummaryResponse['user'];
  stats: ProfileSummaryResponse['stats'];
}

/**
 * Top Verified Builder Profile header card displaying builder avatar, Clerk identity,
 * GitHub handle, completion summary, Clerk account settings modal trigger, and 3 stat tiles.
 */
export function BuilderDossierCard({ user, stats }: BuilderDossierCardProps) {
  const { theme } = useTheme();
  const { openUserProfile } = useClerk();
  const [avatarFailed, setAvatarFailed] = useState<boolean>(false);

  const initial = user.username.trim().charAt(0).toUpperCase() || 'B';
  const showAvatarImage = Boolean(user.avatarUrl) && !avatarFailed;

  return (
    <section className="bg-bg-surface border border-border-subtle p-5 sm:p-8 rounded-sm shadow-sm flex flex-col lg:flex-row items-center gap-5 sm:gap-6 transition-colors duration-300">
      {/* Avatar */}
      {showAvatarImage ? (
        <img
          src={user.avatarUrl ?? ''}
          alt={`${user.username} avatar`}
          onError={() => setAvatarFailed(true)}
          className="w-20 h-20 rounded-full object-cover border border-border-gold shrink-0"
        />
      ) : (
        <div className="w-20 h-20 rounded-full bg-accent-gold text-[#0A0A0B] font-serif font-bold text-3xl flex items-center justify-center shrink-0">
          {initial}
        </div>
      )}

      {/* Identity & Account Controls */}
      <div className="text-center lg:text-left flex-1 min-w-0 w-full space-y-2">
        <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold block">
          Verified Builder Profile
        </span>

        <div className="flex flex-wrap items-center justify-center lg:justify-start gap-2.5 sm:gap-3">
          <h1 className="font-serif text-2xl sm:text-3xl text-text-primary font-semibold truncate max-w-full">
            {user.username}
          </h1>

          {user.githubHandle && (
            <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle text-[11px] font-mono text-text-secondary">
              <Github className="w-3 h-3 text-accent-gold" />
              <span>@{user.githubHandle}</span>
            </span>
          )}
        </div>

        <p className="text-xs text-text-muted">
          Full-Stack Web Architecture Track{' '}
          <span className="mx-1" aria-hidden="true">
            •
          </span>{' '}
          Progress:{' '}
          <span className="font-mono text-text-primary font-medium">
            {stats.progressPercentage}%
          </span>{' '}
          <span className="font-mono">
            ({stats.completedMilestones}/{stats.totalMilestones} milestones)
          </span>
        </p>

        <div className="pt-1 flex justify-center lg:justify-start">
          <button
            type="button"
            onClick={() => openUserProfile({ appearance: getClerkAppearance(theme) })}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle bg-bg-elevated hover:border-border-gold text-[10px] uppercase tracking-wider font-medium text-text-secondary hover:text-accent-gold transition-colors cursor-pointer"
          >
            <Settings className="w-3.5 h-3.5" />
            <span>Manage Account &amp; Password</span>
          </button>
        </div>
      </div>

      {/* 3 Core Telemetry Stat Tiles */}
      <div className="grid grid-cols-3 gap-2 sm:gap-3 text-center w-full lg:w-auto shrink-0">
        <div className="px-2 sm:px-4 py-2.5 sm:py-3 bg-bg-elevated border border-border-subtle rounded-sm min-w-0">
          <span className="block font-serif text-lg sm:text-xl text-text-primary font-semibold">
            {stats.completedMilestones}
          </span>
          <span className="text-[9px] uppercase tracking-wider text-text-muted block truncate">
            Completed
          </span>
        </div>

        <div className="px-2 sm:px-4 py-2.5 sm:py-3 bg-bg-elevated border border-border-subtle rounded-sm min-w-0">
          <span className="block font-serif text-lg sm:text-xl text-accent-gold font-semibold">
            {stats.averageProjectScore !== null ? `${stats.averageProjectScore}%` : '--'}
          </span>
          <span className="text-[9px] uppercase tracking-wider text-text-muted block truncate">
            Avg Score
          </span>
        </div>

        <div className="px-2 sm:px-4 py-2.5 sm:py-3 bg-bg-elevated border border-border-subtle rounded-sm min-w-0">
          <span className="block font-serif text-lg sm:text-xl text-text-primary font-semibold">
            {stats.customNotesCount}
          </span>
          <span className="text-[9px] uppercase tracking-wider text-text-muted block truncate">
            Custom Notes
          </span>
        </div>
      </div>
    </section>
  );
}
