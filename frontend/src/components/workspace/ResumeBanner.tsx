'use client';

import { ArrowRight, Play } from 'lucide-react';
import type { NextIncompleteTarget } from '@/types/buildora';

interface ResumeBannerProps {
  target: NextIncompleteTarget | null;
  onJump: (target: NextIncompleteTarget) => void;
}

/**
 * Gold-bordered resume banner pinpointing the next incomplete curriculum topic or project
 * for 1-click scroll-and-expand navigation inside /workspace.
 */
export function ResumeBanner({ target, onJump }: ResumeBannerProps) {
  if (!target) {
    return null;
  }

  return (
    <section
      aria-label="Continue where you left off"
      className="bg-bg-surface border border-border-gold px-4 sm:px-6 py-4 mb-6 rounded-sm flex flex-col sm:flex-row sm:items-center justify-between gap-4 shadow-sm transition-colors duration-300"
    >
      <div className="flex items-start sm:items-center gap-3.5 min-w-0">
        <div className="w-9 h-9 rounded-sm bg-accent-gold-tint border border-border-gold flex items-center justify-center text-accent-gold shrink-0">
          <Play className="w-4 h-4 fill-current" />
        </div>
        <div className="min-w-0">
          <span className="text-[9px] uppercase tracking-[0.25em] text-accent-gold font-semibold block">
            Continue Where You Left Off
          </span>
          <p className="text-xs text-text-primary font-medium mt-0.5 line-clamp-2 sm:truncate">
            {target.stepTitle}{' '}
            <span className="text-text-muted" aria-hidden="true">
              →
            </span>{' '}
            <span className="text-text-secondary font-normal">{target.title}</span>
          </p>
        </div>
      </div>

      <button
        type="button"
        onClick={() => onJump(target)}
        className="w-full sm:w-auto justify-center bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-4 py-2 text-[10px] uppercase tracking-widest rounded-sm flex items-center gap-1.5 shrink-0 transition-colors cursor-pointer"
      >
        <span>Jump to Topic</span>
        <ArrowRight className="w-3.5 h-3.5" />
      </button>
    </section>
  );
}
