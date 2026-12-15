'use client';

import { useMemo, useState } from 'react';
import type { HeatmapDay, StreakSummary } from '@/types/buildora';

interface StreakHeatmapProps {
  streaks: StreakSummary;
  heatmap: HeatmapDay[];
}

const MONTH_NAMES = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
] as const;

const DAY_AXIS_LABELS = ['Mon', '', 'Wed', '', 'Fri', '', 'Sun'] as const;

function getIsoWeekdayIndex(isoDate: string): number {
  const date = new Date(`${isoDate}T00:00:00Z`);
  return (date.getUTCDay() + 6) % 7;
}

function formatDayPlural(days: number): string {
  return `${days} ${days === 1 ? 'Day' : 'Days'}`;
}

function getCellColorClass(level: HeatmapDay['level']): string {
  switch (level) {
    case 0:
      return 'bg-bg-elevated border-border-subtle';
    case 1:
      return 'bg-accent-gold/25 border-accent-gold/40';
    case 2:
      return 'bg-accent-gold/50 border-accent-gold/60';
    case 3:
      return 'bg-accent-gold/75 border-accent-gold/80';
    case 4:
      return 'bg-accent-gold border-accent-gold';
  }
}

/**
 * Full-width 52-week (365-day / whole year) calendar-aligned GitHub-style visiting streak
 * and contribution heatmap backed exclusively by PostgreSQL daily_visits.
 */
export function StreakHeatmap({ streaks, heatmap }: StreakHeatmapProps) {
  const [hoveredDay, setHoveredDay] = useState<HeatmapDay | null>(null);

  const { weeks, monthLabels, todayIso } = useMemo(() => {
    if (heatmap.length === 0) {
      return { weeks: [] as Array<Array<HeatmapDay | null>>, monthLabels: [] as string[], todayIso: null };
    }

    const leadingPad = getIsoWeekdayIndex(heatmap[0].date);
    const cells: Array<HeatmapDay | null> = [
      ...Array.from({ length: leadingPad }, () => null),
      ...heatmap,
    ];

    const trailingPad = (7 - (cells.length % 7)) % 7;
    for (let i = 0; i < trailingPad; i += 1) {
      cells.push(null);
    }

    const builtWeeks: Array<Array<HeatmapDay | null>> = [];
    for (let i = 0; i < cells.length; i += 7) {
      builtWeeks.push(cells.slice(i, i + 7));
    }

    const labels: string[] = Array.from({ length: builtWeeks.length }, () => '');
    let lastMonth = -1;
    let lastLabelWeekIdx = -3;

    builtWeeks.forEach((week, wIdx) => {
      const anchor = week.find((d): d is HeatmapDay => d !== null);
      if (!anchor) return;
      const monthIdx = Number(anchor.date.slice(5, 7)) - 1;
      if (monthIdx !== lastMonth) {
        lastMonth = monthIdx;
        if (wIdx - lastLabelWeekIdx >= 2) {
          labels[wIdx] = MONTH_NAMES[monthIdx] ?? '';
          lastLabelWeekIdx = wIdx;
        }
      }
    });

    return {
      weeks: builtWeeks,
      monthLabels: labels,
      todayIso: heatmap[heatmap.length - 1]?.date ?? null,
    };
  }, [heatmap]);

  return (
    <section className="bg-bg-surface border border-border-subtle p-5 sm:p-8 rounded-sm shadow-sm space-y-5 transition-colors duration-300">
      {/* Header & Streak Badges */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-border-subtle pb-4">
        <div>
          <span className="text-[10px] uppercase tracking-[0.25em] text-accent-gold font-semibold block">
            Builder Consistency Telemetry
          </span>
          <h2 className="font-serif text-xl sm:text-2xl text-text-primary mt-1">
            Visiting Streak &amp; Activity Heatmap
          </h2>
        </div>

        <div className="grid grid-cols-3 sm:flex items-center gap-2 sm:gap-3 w-full sm:w-auto">
          <div className="px-2 sm:px-3.5 py-2 bg-bg-elevated border border-border-gold rounded-sm text-center min-w-0">
            <span className="block font-serif text-base sm:text-lg text-accent-gold font-semibold">
              {formatDayPlural(streaks.currentStreak)}
            </span>
            <span className="text-[8px] sm:text-[9px] uppercase tracking-wider text-text-muted block truncate">
              Current Streak
            </span>
          </div>

          <div className="px-2 sm:px-3.5 py-2 bg-bg-elevated border border-border-subtle rounded-sm text-center min-w-0">
            <span className="block font-serif text-base sm:text-lg text-text-primary font-semibold">
              {formatDayPlural(streaks.longestStreak)}
            </span>
            <span className="text-[8px] sm:text-[9px] uppercase tracking-wider text-text-muted block truncate">
              Longest Streak
            </span>
          </div>

          <div className="px-2 sm:px-3.5 py-2 bg-bg-elevated border border-border-subtle rounded-sm text-center min-w-0">
            <span className="block font-serif text-base sm:text-lg text-text-primary font-semibold">
              {formatDayPlural(streaks.activeVisits)}
            </span>
            <span className="text-[8px] sm:text-[9px] uppercase tracking-wider text-text-muted block truncate">
              Active Visits
            </span>
          </div>
        </div>
      </div>

      {/* Whole-Year 52-Week / 365-Day Scrollable Activity Grid */}
      <div className="overflow-x-auto pb-2">
        <div className="inline-flex flex-col gap-1.5 min-w-max">
          {/* Month Headers */}
          <div className="flex items-center gap-2">
            <div className="w-7 shrink-0" aria-hidden="true" />
            <div className="flex gap-1">
              {weeks.map((_week, wIdx) => (
                <span
                  key={wIdx}
                  className="w-3 text-[9px] font-mono text-text-muted whitespace-nowrap overflow-visible"
                >
                  {monthLabels[wIdx]}
                </span>
              ))}
            </div>
          </div>

          {/* Weekday Labels + Cells Matrix */}
          <div className="flex items-start gap-2">
            <div className="w-7 shrink-0 flex flex-col gap-1 text-[9px] font-mono text-text-muted">
              {DAY_AXIS_LABELS.map((label, idx) => (
                <span key={idx} className="h-3 leading-3 block text-left">
                  {label}
                </span>
              ))}
            </div>

            <div className="flex gap-1" role="grid" aria-label="365-day activity heatmap">
              {weeks.map((week, wIdx) => (
                <div key={wIdx} className="flex flex-col gap-1">
                  {week.map((day, dIdx) => {
                    if (!day) {
                      return <div key={dIdx} className="w-3 h-3" aria-hidden="true" />;
                    }

                    const isTodayActive = day.date === todayIso && day.count > 0;
                    const tooltipText =
                      day.count === 0
                        ? `${day.date}: No recorded visits`
                        : `${day.date}: ${day.count} workspace ${
                            day.count === 1 ? 'visit/milestone' : 'visits/milestones'
                          }`;

                    return (
                      <div
                        key={day.date}
                        role="gridcell"
                        title={tooltipText}
                        aria-label={tooltipText}
                        onMouseEnter={() => setHoveredDay(day)}
                        onMouseLeave={() => setHoveredDay(null)}
                        className={`w-3 h-3 rounded-[2px] border transition-transform hover:scale-125 ${getCellColorClass(
                          day.level
                        )} ${isTodayActive ? 'ring-1 ring-status-emerald' : ''}`}
                      />
                    );
                  })}
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>

      {/* Footer Readout & Intensity Legend */}
      <div className="flex flex-wrap items-center justify-between gap-3 text-[10px] text-text-muted pt-1">
        <span className="font-mono">
          {hoveredDay
            ? `${hoveredDay.date} · ${hoveredDay.count} ${
                hoveredDay.count === 1 ? 'activity/visit' : 'activities/visits'
              }`
            : 'Past 52 Weeks (365 Days) of Workspace Visits & Milestones'}
        </span>

        <div className="flex items-center gap-1.5">
          <span>Less</span>
          <span className="w-3 h-3 rounded-[2px] border bg-bg-elevated border-border-subtle" />
          <span className="w-3 h-3 rounded-[2px] border bg-accent-gold/25 border-accent-gold/40" />
          <span className="w-3 h-3 rounded-[2px] border bg-accent-gold/50 border-accent-gold/60" />
          <span className="w-3 h-3 rounded-[2px] border bg-accent-gold/75 border-accent-gold/80" />
          <span className="w-3 h-3 rounded-[2px] border bg-accent-gold border-accent-gold" />
          <span>More</span>
        </div>
      </div>
    </section>
  );
}
