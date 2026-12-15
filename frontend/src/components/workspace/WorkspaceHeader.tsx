'use client';

import type { CurriculumSummary, WorkspaceHeaderSetting } from '@/types/buildora';

interface WorkspaceHeaderProps {
  header: WorkspaceHeaderSetting;
  summary: CurriculumSummary;
}

const CIRCLE_CIRCUMFERENCE = 283;

/**
 * Top Workspace header card showing the structured pathway title, architectural quote,
 * and a 128px × 128px SVG circular completion gauge backed by live PostgreSQL counts.
 */
export function WorkspaceHeader({ header, summary }: WorkspaceHeaderProps) {
  const clampedPct = Math.max(0, Math.min(100, summary.progressPercentage));
  const strokeDashoffset =
    CIRCLE_CIRCUMFERENCE - (CIRCLE_CIRCUMFERENCE * clampedPct) / 100;

  return (
    <section className="bg-bg-surface border border-border-subtle shadow-sm p-5 sm:p-8 flex flex-col md:flex-row justify-between items-center gap-6 sm:gap-8 mb-6 rounded-sm transition-colors duration-300">
      <div className="flex-1 min-w-0 w-full">
        <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold block mb-2">
          {header.kicker}
        </span>
        <h1 className="font-serif text-2xl sm:text-3xl text-text-primary font-semibold mb-2">
          {header.title}
        </h1>
        <p className="font-serif italic text-base text-accent-gold mb-4">
          {header.quote}
        </p>
        <p className="text-xs sm:text-sm font-light text-text-muted leading-relaxed max-w-2xl">
          {header.description}
        </p>
      </div>

      {/* 128px × 128px Circular SVG Progress Gauge */}
      <div
        className="relative w-32 h-32 shrink-0 flex items-center justify-center"
        aria-label={`Curriculum progress: ${summary.completed} of ${summary.total} milestones completed (${clampedPct}%)`}
      >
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
            strokeLinecap="round"
            strokeDasharray={CIRCLE_CIRCUMFERENCE}
            strokeDashoffset={strokeDashoffset}
            className="transition-all duration-700 ease-out"
          />
        </svg>
        <div className="absolute inset-0 flex flex-col items-center justify-center">
          <span className="text-2xl font-serif text-text-primary font-semibold leading-none pb-1">
            {summary.completed}
          </span>
          <span className="text-[11px] font-mono text-text-muted border-t border-border-subtle w-12 text-center pt-1 leading-none">
            {summary.total}
          </span>
        </div>
      </div>
    </section>
  );
}
