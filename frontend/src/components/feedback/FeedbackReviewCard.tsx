'use client';

import type { ReactNode } from 'react';
import { Heart, MessageSquareReply, Star } from 'lucide-react';
import type { FeedbackReview } from '@/types/buildora';

export function formatReviewDate(isoDate: string): string {
  const parsed = new Date(isoDate);
  if (Number.isNaN(parsed.getTime())) return '';
  return parsed.toLocaleDateString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
  });
}

interface FeedbackReviewCardProps {
  review: FeedbackReview;
  hideReply?: boolean;
  interactive?: boolean;
  children?: ReactNode;
}

/**
 * Shared review card displaying author details, star rating, comment,
 * Buildora Team Heart endorsement badge, and official Buildora Team reply.
 */
export function FeedbackReviewCard({
  review,
  hideReply = false,
  interactive = false,
  children,
}: FeedbackReviewCardProps) {
  const hasTeamUpdate = Boolean(review.isOwner && (review.adminLiked || review.adminReply));

  return (
    <article
      className={`bg-bg-surface border p-4 sm:p-6 rounded-sm shadow-sm space-y-3 ${
        hasTeamUpdate ? 'border-border-gold/70' : 'border-border-subtle'
      } ${interactive ? 'hover:border-border-gold transition-colors' : ''}`}
    >
      <div className="flex flex-wrap justify-between items-center gap-2">
        <div className="flex flex-wrap items-center gap-2">
          <span className="font-serif text-text-primary text-sm font-semibold">
            {review.name}
          </span>
          <span className="text-[9px] uppercase tracking-wider px-2 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle text-text-muted">
            {review.category}
          </span>
          {review.isOwner && (
            <span className="text-[9px] uppercase tracking-wider px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-accent-gold font-medium">
              Your Review
            </span>
          )}
        </div>

        <div
          className="flex gap-1 text-accent-gold"
          aria-label={`${review.rating} out of 5 stars`}
        >
          {[1, 2, 3, 4, 5].map((starNum) => (
            <Star
              key={starNum}
              className={`w-3.5 h-3.5 ${
                starNum <= review.rating
                  ? 'fill-accent-gold text-accent-gold'
                  : 'text-border-subtle'
              }`}
            />
          ))}
        </div>
      </div>

      <p className="text-xs sm:text-[13px] text-text-secondary font-light leading-relaxed">
        &ldquo;{review.comment}&rdquo;
      </p>

      <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
        <div className="flex flex-wrap items-center gap-2.5">
          <span className="text-[10px] uppercase tracking-wider text-accent-gold">
            {review.role}
          </span>
          {review.adminLiked && (
            <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold font-medium">
              <Heart className="w-3 h-3 fill-accent-gold text-accent-gold" />
              <span>Liked by Buildora Team</span>
            </span>
          )}
          {review.isOwner && review.adminReply && (
            <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold font-medium">
              <MessageSquareReply className="w-3 h-3 text-accent-gold" />
              <span>Buildora Team replied</span>
            </span>
          )}
        </div>
        <span className="text-[10px] font-mono text-text-muted">
          {formatReviewDate(review.createdAt)}
        </span>
      </div>

      {review.adminReply && !hideReply && (
        <div className="mt-3 pl-3.5 pr-3 py-2.5 border-l-2 border-accent-gold bg-bg-elevated rounded-r-sm space-y-1.5">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
              Buildora Team
            </span>
            {review.adminRepliedAt && (
              <span className="text-[10px] font-mono text-text-muted">
                {formatReviewDate(review.adminRepliedAt)}
              </span>
            )}
          </div>
          <p className="text-xs text-text-secondary font-light leading-relaxed whitespace-pre-wrap break-words">
            {review.adminReply}
          </p>
        </div>
      )}

      {children}
    </article>
  );
}
