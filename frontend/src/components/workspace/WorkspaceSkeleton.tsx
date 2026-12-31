'use client';

/**
 * Obsidian & Soft Gold loading skeleton mirroring /workspace Header, Resume Banner,
 * Phase Quick-Jump Strip, Filter Bar, and Step Accordions during initial data fetch.
 */
export function WorkspaceSkeleton() {
  return (
    <div
      className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-12 space-y-6"
      role="status"
      aria-label="Loading Buildora curriculum workspace"
    >
      {/* Header Card Skeleton */}
      <div className="bg-bg-surface border border-border-subtle rounded-sm p-5 sm:p-8 animate-pulse motion-reduce:animate-none flex flex-col md:flex-row justify-between items-center gap-6 sm:gap-8">
        <div className="flex-1 w-full space-y-3">
          <div className="h-3 w-40 sm:w-44 bg-bg-elevated rounded-sm" />
          <div className="h-8 w-44 sm:w-56 bg-bg-elevated rounded-sm" />
          <div className="h-4 w-56 sm:w-72 bg-bg-elevated rounded-sm" />
          <div className="h-3 w-full max-w-xl bg-bg-elevated rounded-sm" />
        </div>
        <div className="w-32 h-32 rounded-full bg-bg-elevated border-4 border-border-subtle shrink-0" />
      </div>

      {/* Continue Where You Left Off Banner Skeleton */}
      <div className="bg-bg-surface border border-border-gold rounded-sm px-4 sm:px-6 py-4 animate-pulse motion-reduce:animate-none flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="flex items-center gap-3.5 min-w-0">
          <div className="w-9 h-9 rounded-sm bg-bg-elevated shrink-0" />
          <div className="space-y-2 min-w-0">
            <div className="h-2.5 w-32 sm:w-36 bg-bg-elevated rounded-sm" />
            <div className="h-3.5 w-44 sm:w-64 bg-bg-elevated rounded-sm" />
          </div>
        </div>
        <div className="h-8 w-28 bg-bg-elevated rounded-sm shrink-0" />
      </div>

      {/* Phase Quick-Jump Strip Skeleton */}
      <div className="flex flex-wrap items-center gap-2 animate-pulse motion-reduce:animate-none">
        {[1, 2, 3, 4, 5].map((idx) => (
          <div
            key={idx}
            className="h-7 w-32 bg-bg-surface border border-border-subtle rounded-sm"
          />
        ))}
      </div>

      {/* Search & Filter Bar Skeleton */}
      <div className="bg-bg-surface border border-border-subtle p-4 rounded-sm animate-pulse motion-reduce:animate-none flex flex-col lg:flex-row lg:items-center justify-between gap-4">
        <div className="h-9 w-full max-w-md bg-bg-elevated rounded-sm" />
        <div className="flex flex-wrap items-center gap-2">
          {[1, 2, 3, 4, 5, 6].map((idx) => (
            <div key={idx} className="h-7 w-20 bg-bg-elevated rounded-sm" />
          ))}
        </div>
      </div>

      {/* Curriculum Step Accordion Skeletons */}
      <div className="space-y-4 animate-pulse motion-reduce:animate-none">
        {[
          { isProject: false },
          { isProject: false },
          { isProject: false },
          { isProject: true },
          { isProject: false },
        ].map((item, idx) => (
          <div
            key={idx}
            className={`h-20 bg-bg-surface border rounded-sm border-t-4 px-5 flex items-center justify-between ${
              item.isProject
                ? 'border-border-gold border-t-accent-gold'
                : 'border-border-subtle border-t-text-muted'
            }`}
          >
            <div className="h-4 w-64 bg-bg-elevated rounded-sm" />
            <div className="h-4 w-16 bg-bg-elevated rounded-sm" />
          </div>
        ))}
      </div>
    </div>
  );
}
