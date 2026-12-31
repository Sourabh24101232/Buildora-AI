'use client';

import { Heart, RefreshCw, Star } from 'lucide-react';
import type { FeedbackResponse } from '@/types/buildora';

interface AdminFeedbackViewProps {
  feedback: FeedbackResponse | null;
  refreshing?: boolean;
  onRefresh: () => void;
}

function formatDate(isoDate: string): string {
  const parsed = new Date(isoDate);
  if (Number.isNaN(parsed.getTime())) return '';
  return parsed.toLocaleDateString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
  });
}

/**
 * Read-Only Admin view mirroring Verified Builder Feedback statistics,
 * 5-star distribution bars, and submitted student reviews from PostgreSQL.
 */
export function AdminFeedbackView({
  feedback,
  refreshing = false,
  onRefresh,
}: AdminFeedbackViewProps) {
  const summary = feedback?.summary ?? {
    averageRating: 0,
    totalReviews: 0,
    distribution: [5, 4, 3, 2, 1].map((stars) => ({
      stars,
      count: 0,
      percentage: 0,
    })),
  };
  const reviews = feedback?.reviews ?? [];
  const filledAverageStars = Math.round(summary.averageRating);

  return (
    <div className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-16 space-y-8 sm:space-y-12">
      {/* Verified Builder Feedback Summary Card */}
      <section className="bg-bg-surface border border-border-subtle p-5 sm:p-8 shadow-sm rounded-sm">
        <div className="grid md:grid-cols-12 gap-6 sm:gap-8 items-center">
          <div className="md:col-span-5 border-b md:border-b-0 md:border-r border-border-subtle pb-6 sm:pb-8 md:pb-0 md:pr-8 text-center md:text-left">
            <span className="text-[10px] uppercase tracking-[0.3em] text-accent-gold font-semibold block mb-2">
              Verified Builder Feedback (Read-Only View)
            </span>
            <div className="flex items-baseline justify-center md:justify-start gap-3">
              <span className="font-serif text-5xl sm:text-6xl text-text-primary font-semibold">
                {summary.averageRating.toFixed(1)}
              </span>
              <span className="text-text-muted text-lg font-light">/ 5.0</span>
            </div>

            <div className="flex items-center justify-center md:justify-start gap-1 my-3 text-accent-gold">
              {[1, 2, 3, 4, 5].map((starNum) => (
                <Star
                  key={starNum}
                  className={`w-5 h-5 ${
                    starNum <= filledAverageStars
                      ? 'fill-accent-gold text-accent-gold'
                      : 'text-border-subtle'
                  }`}
                />
              ))}
            </div>

            <p className="text-xs text-text-secondary font-light">
              Based on{' '}
              <span className="font-mono font-medium text-text-primary">
                {summary.totalReviews}
              </span>{' '}
              verified student {summary.totalReviews === 1 ? 'review' : 'reviews'} in
              PostgreSQL.
            </p>
          </div>

          <div className="md:col-span-7 space-y-2.5">
            {summary.distribution.map((row) => (
              <div key={row.stars} className="flex items-center gap-3 sm:gap-4 text-xs">
                <span className="w-12 sm:w-14 text-text-secondary font-light shrink-0">
                  {row.stars} {row.stars === 1 ? 'Star' : 'Stars'}
                </span>
                <div className="flex-1 h-2 bg-bg-elevated rounded-full overflow-hidden border border-border-subtle min-w-0">
                  <div
                    className="h-full bg-accent-gold rounded-full transition-all duration-500"
                    style={{ width: `${row.percentage}%` }}
                  />
                </div>
                <span className="w-8 sm:w-12 text-right font-mono text-text-muted text-[11px] shrink-0">
                  {row.count}
                </span>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Reviews Grid Header + Refresh */}
      <div className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3 sm:gap-4">
          <h2 className="font-serif text-xl sm:text-2xl text-text-primary">
            Submitted Builder Reviews
          </h2>

          <button
            type="button"
            disabled={refreshing}
            onClick={onRefresh}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle bg-bg-surface hover:border-border-gold text-[10px] uppercase tracking-wider text-text-secondary hover:text-accent-gold disabled:opacity-50 transition-colors cursor-pointer"
          >
            <RefreshCw className={`w-3 h-3 ${refreshing ? 'animate-spin' : ''}`} />
            <span>Refresh Inbox</span>
          </button>
        </div>

        {reviews.length === 0 ? (
          <div className="bg-bg-surface border border-border-subtle p-10 rounded-sm text-center">
            <p className="text-xs text-text-muted">No feedback submissions found yet.</p>
          </div>
        ) : (
          <div className="grid md:grid-cols-2 gap-6">
            {reviews.map((rev) => (
              <article
                key={rev.id}
                className="bg-bg-surface border border-border-subtle p-6 rounded-sm shadow-sm space-y-3"
              >
                <div className="flex flex-wrap justify-between items-center gap-2">
                  <div className="flex items-center gap-2">
                    <span className="font-serif text-text-primary text-sm font-semibold">
                      {rev.name}
                    </span>
                    <span className="text-[9px] uppercase tracking-wider px-2 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle text-text-muted">
                      {rev.category}
                    </span>
                  </div>

                  <div className="flex gap-1 text-accent-gold">
                    {[1, 2, 3, 4, 5].map((starNum) => (
                      <Star
                        key={starNum}
                        className={`w-3.5 h-3.5 ${
                          starNum <= rev.rating
                            ? 'fill-accent-gold text-accent-gold'
                            : 'text-border-subtle'
                        }`}
                      />
                    ))}
                  </div>
                </div>

                <p className="text-xs text-text-secondary font-light leading-relaxed">
                  &ldquo;{rev.comment}&rdquo;
                </p>

                <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
                  <div className="flex flex-wrap items-center gap-2.5">
                    <span className="text-[10px] uppercase tracking-wider text-accent-gold">
                      {rev.role}
                    </span>
                    {rev.adminLiked && (
                      <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold font-medium">
                        <Heart className="w-3 h-3 fill-accent-gold text-accent-gold" />
                        <span>Liked by Buildora Team</span>
                      </span>
                    )}
                  </div>
                  <span className="text-[10px] font-mono text-text-muted">
                    {formatDate(rev.createdAt)}
                  </span>
                </div>

                {rev.adminReply && (
                  <div className="mt-3 pl-3.5 pr-3 py-2.5 border-l-2 border-accent-gold bg-bg-elevated rounded-r-sm space-y-1.5">
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        Buildora Team
                      </span>
                      {rev.adminRepliedAt && (
                        <span className="text-[10px] font-mono text-text-muted">
                          {formatDate(rev.adminRepliedAt)}
                        </span>
                      )}
                    </div>
                    <p className="text-xs text-text-secondary font-light leading-relaxed whitespace-pre-wrap break-words">
                      {rev.adminReply}
                    </p>
                  </div>
                )}
              </article>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
