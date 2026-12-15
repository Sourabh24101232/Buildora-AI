'use client';

import Link from 'next/link';
import { ArrowRight, UserCheck } from 'lucide-react';
import type { ProfileProjectDossier, ProfileSummaryResponse } from '@/types/buildora';

interface ProjectsScorecardGridProps {
  stats: ProfileSummaryResponse['stats'];
  projects: ProfileProjectDossier[];
}

function getScorePillClass(score: number): string {
  if (score >= 90) {
    return 'text-status-emerald bg-status-emerald/15 border-status-emerald/40';
  }
  if (score >= 75) {
    return 'text-status-amber bg-status-amber/15 border-status-amber/40';
  }
  return 'text-status-rose bg-status-rose/15 border-status-rose/40';
}

/**
 * Verified Builder Dossier bottom section rendering Average Project Score, Audited/Total
 * badge, and a 2-column grid of all curriculum project milestones with Workspace deep links.
 */
export function ProjectsScorecardGrid({ stats, projects }: ProjectsScorecardGridProps) {
  return (
    <section className="bg-bg-surface border border-border-gold p-5 sm:p-8 rounded-sm shadow-sm space-y-6 transition-colors duration-300">
      {/* Header Row */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-border-subtle pb-4">
        <div>
          <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold flex items-center gap-1.5">
            <UserCheck className="w-3.5 h-3.5" />
            <span>Verified Builder Dossier</span>
          </span>
          <h2 className="font-serif text-xl sm:text-2xl text-text-primary mt-1">
            All Project Milestones &amp; AI Audit Scores
          </h2>
        </div>

        <div className="flex flex-wrap items-center justify-between sm:justify-end gap-3 sm:gap-4 w-full sm:w-auto">
          <div className="text-left sm:text-right">
            <span className="text-[10px] uppercase tracking-wider text-text-muted block">
              Average Project Score
            </span>
            <span className="text-base font-serif text-status-emerald font-semibold">
              {stats.averageProjectScore !== null
                ? `${stats.averageProjectScore} / 100`
                : 'Not Audited Yet'}
            </span>
          </div>

          <span className="text-xs font-mono text-accent-gold px-3 py-1 rounded border border-border-gold bg-accent-gold-tint shrink-0">
            {stats.auditedProjectsCount} / {stats.totalProjectsCount} Audited
          </span>
        </div>
      </div>

      {/* 2-Column Project Milestones Grid */}
      {projects.length === 0 ? (
        <div className="p-6 bg-bg-elevated border border-border-subtle rounded-sm text-center">
          <p className="text-xs text-text-muted">No project milestones configured yet.</p>
        </div>
      ) : (
        <div className="grid md:grid-cols-2 gap-4">
          {projects.map((proj) => {
            const isScored = proj.overallScore !== null;
            return (
              <div
                key={proj.stepId}
                className="p-4 bg-bg-elevated border border-border-subtle rounded-sm space-y-2.5 flex flex-col justify-between transition-colors hover:border-border-gold min-w-0"
              >
                <div className="space-y-1.5">
                  <div className="flex items-start justify-between gap-2">
                    <span className="font-serif text-sm text-text-primary font-semibold">
                      {proj.title}
                    </span>

                    {isScored && proj.overallScore !== null ? (
                      <span
                        className={`text-xs font-mono font-semibold shrink-0 border px-2 py-0.5 rounded ${getScorePillClass(
                          proj.overallScore
                        )}`}
                      >
                        {proj.overallScore}/100
                      </span>
                    ) : (
                      <span className="text-[10px] uppercase tracking-wider text-text-muted border border-border-subtle px-2 py-0.5 rounded shrink-0">
                        Pending
                      </span>
                    )}
                  </div>

                  {proj.selectedTrack && (
                    <p className="text-[11px] text-accent-gold">
                      Track: {proj.selectedTrack.title} ({proj.selectedTrack.difficulty})
                    </p>
                  )}

                  {proj.repoUrl ? (
                    <p className="text-[11px] font-mono text-text-muted truncate">
                      {proj.repoUrl}
                    </p>
                  ) : (
                    <p className="text-[11px] text-text-muted italic">
                      No repository submitted yet
                    </p>
                  )}

                  {proj.learnings.trim().length > 0 && (
                    <p className="text-xs text-text-secondary font-light leading-relaxed pt-1">
                      &ldquo;{proj.learnings}&rdquo;
                    </p>
                  )}
                </div>

                <div className="pt-2 flex justify-end">
                  <Link
                    href={`/workspace?step=${encodeURIComponent(proj.stepId)}`}
                    className="text-[10px] uppercase tracking-wider text-accent-gold hover:underline inline-flex items-center gap-1"
                  >
                    <span>{isScored ? 'View Audit' : 'Submit Repo'}</span>
                    <ArrowRight className="w-3 h-3" />
                  </Link>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </section>
  );
}
