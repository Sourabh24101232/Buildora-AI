'use client';

import { ChevronsDownUp, ChevronsUpDown, Search, X } from 'lucide-react';

export type PhaseFilter = 'all' | 1 | 2 | 3 | 4;
export type StatusFilter = 'all' | 'lectures' | 'projects' | 'starred' | 'completed';

const PHASE_FILTERS: ReadonlyArray<{ id: PhaseFilter; label: string }> = [
  { id: 'all', label: 'All Phases' },
  { id: 1, label: 'Phase 1: Web Foundations' },
  { id: 2, label: 'Phase 2: JS, TS, React & Tailwind' },
  { id: 3, label: 'Phase 3: Backend, DBs & Security' },
  { id: 4, label: 'Phase 4: Next.js, DevOps & Design' },
];

interface FilterBarProps {
  activePhase: PhaseFilter;
  onPhaseChange: (phase: PhaseFilter) => void;
  searchQuery: string;
  onSearchChange: (query: string) => void;
  activeFilter: StatusFilter;
  onFilterChange: (filter: StatusFilter) => void;
  totalStepCount: number;
  areAllVisibleExpanded: boolean;
  onToggleExpandCollapseAll: () => void;
}

/**
 * Separate Phase Quick-Jump strip paired with Search, Status filter pills,
 * and a single Expand / Collapse toggle button for /workspace.
 */
export function FilterBar({
  activePhase,
  onPhaseChange,
  searchQuery,
  onSearchChange,
  activeFilter,
  onFilterChange,
  totalStepCount,
  areAllVisibleExpanded,
  onToggleExpandCollapseAll,
}: FilterBarProps) {
  const statusPills: ReadonlyArray<{ id: StatusFilter; label: string }> = [
    { id: 'all', label: `All (${totalStepCount})` },
    { id: 'lectures', label: 'Lectures' },
    { id: 'projects', label: 'Projects' },
    { id: 'starred', label: 'Bookmarked ★' },
    { id: 'completed', label: 'Completed' },
  ];

  return (
    <>
      {/* Phase Quick-Jump Strip */}
      <div
        className="flex flex-wrap items-center gap-2 mb-4"
        role="group"
        aria-label="Curriculum phase filter"
      >
        {PHASE_FILTERS.map((phase) => {
          const isActive = activePhase === phase.id;
          return (
            <button
              key={String(phase.id)}
              type="button"
              onClick={() => onPhaseChange(phase.id)}
              aria-pressed={isActive}
              className={`px-3 py-1.5 text-[10px] uppercase tracking-wider rounded-sm border transition-all cursor-pointer ${
                isActive
                  ? 'bg-accent-gold-tint border-border-gold text-accent-gold font-semibold'
                  : 'bg-bg-surface border-border-subtle text-text-muted hover:text-text-primary'
              }`}
            >
              {phase.label}
            </button>
          );
        })}
      </div>

      {/* Search, Filter Pills & Single Expand Toggle Button */}
      <div className="bg-bg-surface border border-border-subtle p-3.5 sm:p-4 mb-6 rounded-sm flex flex-col lg:flex-row lg:items-center justify-between gap-3.5 sm:gap-4 transition-colors duration-300">
        <div className="relative flex-1 w-full lg:max-w-md min-w-0">
          <Search
            className="w-4 h-4 text-text-muted absolute left-3.5 top-1/2 -translate-y-1/2 pointer-events-none"
            aria-hidden="true"
          />
          <input
            type="text"
            value={searchQuery}
            onChange={(event) => onSearchChange(event.target.value)}
            placeholder="Filter steps, lectures, or topics..."
            aria-label="Filter steps, lectures, or topics"
            className="w-full bg-bg-elevated border border-border-subtle pl-10 pr-8 py-2 text-xs text-text-primary placeholder:text-text-muted focus:border-border-gold focus:outline-none rounded-sm transition-colors"
          />
          {searchQuery && (
            <button
              type="button"
              onClick={() => onSearchChange('')}
              aria-label="Clear search query"
              className="absolute right-2.5 top-1/2 -translate-y-1/2 text-text-muted hover:text-text-primary cursor-pointer"
            >
              <X className="w-3.5 h-3.5" />
            </button>
          )}
        </div>

        <div className="flex flex-wrap items-center gap-2">
          {statusPills.map((pill) => {
            const isActive = activeFilter === pill.id;
            return (
              <button
                key={pill.id}
                type="button"
                onClick={() => onFilterChange(pill.id)}
                aria-pressed={isActive}
                className={`px-3 py-1.5 text-[10px] uppercase tracking-wider rounded-sm border transition-all cursor-pointer ${
                  isActive
                    ? 'bg-accent-gold-tint border-border-gold text-accent-gold font-semibold'
                    : 'bg-bg-elevated border-border-subtle text-text-muted hover:text-text-primary'
                }`}
              >
                {pill.label}
              </button>
            );
          })}

          <div
            className="h-4 w-px bg-border-subtle mx-1 hidden sm:block"
            aria-hidden="true"
          />

          {/* Single Expand / Collapse Toggle Button */}
          <button
            type="button"
            onClick={onToggleExpandCollapseAll}
            title={
              areAllVisibleExpanded
                ? 'Collapse All Visible Steps'
                : 'Expand All Visible Steps'
            }
            className="px-3 py-1.5 text-[10px] uppercase tracking-wider rounded-sm border border-border-subtle bg-bg-elevated text-text-muted hover:text-accent-gold hover:border-border-gold flex items-center gap-1.5 transition-all cursor-pointer"
          >
            {areAllVisibleExpanded ? (
              <ChevronsDownUp className="w-3.5 h-3.5" />
            ) : (
              <ChevronsUpDown className="w-3.5 h-3.5" />
            )}
            <span>{areAllVisibleExpanded ? 'Collapse' : 'Expand'}</span>
          </button>
        </div>
      </div>
    </>
  );
}
