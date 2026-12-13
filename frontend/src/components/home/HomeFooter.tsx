'use client';

import { Code } from 'lucide-react';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import type { TelemetrySnapshot } from '@/types/buildora';

interface HomeFooterProps {
  initialTelemetry: TelemetrySnapshot | null;
}

/**
 * Home page footer displaying live PostgreSQL platform telemetry counters
 * (Total Builders, Active Now, Visitors Today) kept fresh via session heartbeats.
 */
export function HomeFooter({ initialTelemetry }: HomeFooterProps) {
  const { telemetry } = useTelemetryHeartbeat({ initialTelemetry });

  const formatMetric = (value: number | undefined) =>
    typeof value === 'number' ? value.toLocaleString() : '--';

  return (
    <footer className="border-t border-border-subtle bg-bg-surface py-8 px-6 text-xs text-text-muted font-light transition-colors duration-300">
      <div className="max-w-[1600px] mx-auto flex flex-col md:flex-row justify-between items-center gap-4 text-center">
        {/* Left Brand */}
        <div className="flex items-center gap-2">
          <div className="w-5 h-5 rounded-sm bg-accent-gold-tint border border-border-gold flex items-center justify-center text-accent-gold">
            <Code className="w-3 h-3" />
          </div>
          <span className="font-serif tracking-widest text-text-primary uppercase">
            Website Buildora
          </span>
        </div>

        {/* Center Live Telemetry Counters */}
        <div
          className="flex flex-wrap items-center justify-center gap-4 sm:gap-6 text-[11px]"
          aria-live="polite"
        >
          <div className="flex items-center gap-2">
            <span className="uppercase tracking-wider text-text-muted">Total Builders:</span>
            <span className="font-mono font-semibold text-text-primary">
              {formatMetric(telemetry?.totalBuilders)}
            </span>
          </div>

          <span className="text-text-muted" aria-hidden="true">
            •
          </span>

          <div className="flex items-center gap-2">
            <span
              className="w-2 h-2 rounded-full bg-status-emerald animate-pulse"
              aria-hidden="true"
            />
            <span className="uppercase tracking-wider text-text-muted">Active Now:</span>
            <span className="font-mono font-semibold text-status-emerald">
              {formatMetric(telemetry?.activeNow)}
            </span>
          </div>

          <span className="text-text-muted" aria-hidden="true">
            •
          </span>

          <div className="flex items-center gap-2">
            <span className="uppercase tracking-wider text-text-muted">Visitors Today:</span>
            <span className="font-mono font-semibold text-accent-gold">
              {formatMetric(telemetry?.visitorsToday)}
            </span>
          </div>
        </div>

        {/* Right Copyright */}
        <span>© 2026 Website Buildora. Architecting Code Mastery.</span>
      </div>
    </footer>
  );
}
