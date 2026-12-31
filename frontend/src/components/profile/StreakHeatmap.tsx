'use client';

import { useCallback, useEffect, useMemo, useRef, useState, type KeyboardEvent } from 'react';
import type { HeatmapDay, StreakSummary } from '@/types/buildora';

interface StreakHeatmapProps {
  streaks: StreakSummary;
  heatmap: HeatmapDay[];
}

interface TooltipState {
  day: HeatmapDay;
  left: number;
  top: number;
  placeBelow: boolean;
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

const INTENSITY_LABELS: Record<HeatmapDay['level'], string> = {
  0: 'Rest Day',
  1: 'Light',
  2: 'Steady',
  3: 'Strong',
  4: 'Peak',
};

function getIsoWeekdayIndex(isoDate: string): number {
  const date = new Date(`${isoDate}T00:00:00Z`);
  return (date.getUTCDay() + 6) % 7;
}

function formatFullUtcDate(isoDate: string): string {
  const date = new Date(`${isoDate}T00:00:00Z`);
  if (Number.isNaN(date.getTime())) return isoDate;
  return date.toLocaleDateString('en-US', {
    weekday: 'long',
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    timeZone: 'UTC',
  });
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
 * and contribution heatmap with keyboard navigation and unclipped floating tooltips.
 */
export function StreakHeatmap({ streaks, heatmap }: StreakHeatmapProps) {
  const sectionRef = useRef<HTMLElement | null>(null);
  const cellRefs = useRef<Map<string, HTMLButtonElement>>(new Map());
  const [tooltip, setTooltip] = useState<TooltipState | null>(null);
  const [activeDate, setActiveDate] = useState<string | null>(null);

  const { weeks, monthLabels, todayIso, dayIndexMap } = useMemo(() => {
    if (heatmap.length === 0) {
      return {
        weeks: [] as Array<Array<HeatmapDay | null>>,
        monthLabels: [] as string[],
        todayIso: null,
        dayIndexMap: new Map<string, number>(),
      };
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

    const indexMap = new Map<string, number>();
    heatmap.forEach((d, idx) => indexMap.set(d.date, idx));

    return {
      weeks: builtWeeks,
      monthLabels: labels,
      todayIso: heatmap[heatmap.length - 1]?.date ?? null,
      dayIndexMap: indexMap,
    };
  }, [heatmap]);

  const showTooltipForCell = useCallback((day: HeatmapDay, el: HTMLButtonElement) => {
    const container = sectionRef.current;
    if (!container) return;

    const cRect = container.getBoundingClientRect();
    const eRect = el.getBoundingClientRect();
    const rawCenterX = eRect.left - cRect.left + eRect.width / 2;
    const minX = 112;
    const maxX = Math.max(minX, cRect.width - 112);
    const clampedX = Math.min(maxX, Math.max(minX, rawCenterX));
    const cellTop = eRect.top - cRect.top;
    const cellBottom = eRect.bottom - cRect.top;
    const placeBelow = cellTop < 76;

    setTooltip({
      day,
      left: clampedX,
      top: placeBelow ? cellBottom + 10 : cellTop - 10,
      placeBelow,
    });
  }, []);

  const hideTooltip = useCallback(() => {
    setTooltip(null);
  }, []);

  useEffect(() => {
    if (!tooltip) return;
    const onScroll = () => setTooltip(null);
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => window.removeEventListener('scroll', onScroll);
  }, [tooltip]);

  const focusDayByOffset = (currentDate: string, deltaDays: number) => {
    const currentIdx = dayIndexMap.get(currentDate);
    if (currentIdx === undefined) return;
    const nextIdx = Math.max(0, Math.min(heatmap.length - 1, currentIdx + deltaDays));
    const nextDay = heatmap[nextIdx];
    if (!nextDay || nextDay.date === currentDate) return;

    setActiveDate(nextDay.date);
    const nextEl = cellRefs.current.get(nextDay.date);
    if (nextEl) {
      nextEl.focus();
    }
  };

  const handleCellKeyDown = (event: KeyboardEvent<HTMLButtonElement>, day: HeatmapDay) => {
    switch (event.key) {
      case 'ArrowLeft':
        event.preventDefault();
        focusDayByOffset(day.date, -7);
        break;
      case 'ArrowRight':
        event.preventDefault();
        focusDayByOffset(day.date, 7);
        break;
      case 'ArrowUp':
        event.preventDefault();
        focusDayByOffset(day.date, -1);
        break;
      case 'ArrowDown':
        event.preventDefault();
        focusDayByOffset(day.date, 1);
        break;
      case 'Escape':
        event.preventDefault();
        hideTooltip();
        break;
      default:
        break;
    }
  };

  const rovingDate = activeDate ?? todayIso;
  const activeTooltipDay = tooltip?.day ?? null;

  return (
    <section
      ref={sectionRef}
      className="relative bg-bg-surface border border-border-subtle p-5 sm:p-8 rounded-sm shadow-sm space-y-5 transition-colors duration-300"
    >
      {/* Floating Unclipped Tooltip Card */}
      {tooltip && (
        <div
          role="tooltip"
          style={{
            left: `${tooltip.left}px`,
            top: `${tooltip.top}px`,
          }}
          className={`pointer-events-none absolute z-30 -translate-x-1/2 ${
            tooltip.placeBelow ? '' : '-translate-y-full'
          } w-52 px-3 py-2.5 bg-bg-surface border border-border-gold rounded-sm shadow-xl space-y-1`}
        >
          <div className="flex items-center justify-between gap-2">
            <span className="text-[10px] uppercase tracking-wider text-accent-gold font-semibold">
              {INTENSITY_LABELS[tooltip.day.level]}
            </span>
            {tooltip.day.date === todayIso && (
              <span className="text-[9px] uppercase tracking-wider px-1.5 py-0.5 rounded-sm bg-status-emerald/15 border border-status-emerald/40 text-status-emerald font-medium">
                Today
              </span>
            )}
          </div>
          <p className="text-[11px] font-medium text-text-primary">
            {formatFullUtcDate(tooltip.day.date)}
          </p>
          <p className="text-[11px] font-mono text-text-secondary">
            {tooltip.day.count === 0
              ? 'No recorded activity'
              : `${tooltip.day.count} ${
                  tooltip.day.count === 1 ? 'activity / visit' : 'activities / visits'
                }`}
          </p>
        </div>
      )}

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
      <div className="overflow-x-auto pb-2" onScroll={hideTooltip}>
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
                    const ariaLabel =
                      day.count === 0
                        ? `${formatFullUtcDate(day.date)}: No recorded activity`
                        : `${formatFullUtcDate(day.date)}: ${day.count} workspace ${
                            day.count === 1 ? 'visit or milestone' : 'visits or milestones'
                          }`;

                    return (
                      <button
                        key={day.date}
                        ref={(el) => {
                          if (el) {
                            cellRefs.current.set(day.date, el);
                          } else {
                            cellRefs.current.delete(day.date);
                          }
                        }}
                        type="button"
                        role="gridcell"
                        tabIndex={day.date === rovingDate ? 0 : -1}
                        aria-label={ariaLabel}
                        onMouseEnter={(e) => showTooltipForCell(day, e.currentTarget)}
                        onMouseLeave={hideTooltip}
                        onFocus={(e) => {
                          setActiveDate(day.date);
                          showTooltipForCell(day, e.currentTarget);
                        }}
                        onBlur={hideTooltip}
                        onKeyDown={(e) => handleCellKeyDown(e, day)}
                        className={`w-3 h-3 p-0 rounded-[2px] border transition-transform motion-reduce:transition-none hover:scale-125 focus-visible:scale-125 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-accent-gold focus-visible:z-10 cursor-pointer ${getCellColorClass(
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
          {activeTooltipDay
            ? `${activeTooltipDay.date} · ${activeTooltipDay.count} ${
                activeTooltipDay.count === 1 ? 'activity/visit' : 'activities/visits'
              }`
            : 'Past 52 Weeks (365 Days) · Use arrow keys to explore days'}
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
