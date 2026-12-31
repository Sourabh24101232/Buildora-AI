'use client';

import type { ReactNode } from 'react';
import { Heart, MessageSquareReply, Star, Trash2 } from 'lucide-react';
import type { FeedbackReply, FeedbackReview } from '@/types/buildora';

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
  interactive?: boolean;
  onDeleteReply?: (reply: FeedbackReply) => void;
  children?: ReactNode;
}

/**
 * Shared review card displaying author details, star rating, comment,
 * like count & Buildora Team Heart badge, threaded replies, and optional action slot.
 */
export function FeedbackReviewCard({
  review,
  interactive = false,
  onDeleteReply,
  children,
}: FeedbackReviewCardProps) {
  const replies: FeedbackReply[] =
    Array.isArray(review.replies) && review.replies.length > 0
      ? review.replies
      : review.adminReply
        ? [
            {
              id: `legacy-${review.id}`,
              authorName: 'Buildora Team',
              isTeamReply: true,
              content: review.adminReply,
              createdAt: review.adminRepliedAt || review.createdAt,
            },
          ]
        : [];

  const hasTeamReply = replies.some((r) => r.isTeamReply);
  const likeCount = review.likeCount ?? (review.adminLiked ? 1 : 0);
  const hasTeamUpdate = Boolean(review.isOwner && (review.adminLiked || hasTeamReply));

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
          {!review.adminLiked && likeCount > 0 && (
            <span className="inline-flex items-center gap-1 text-[10px] font-mono text-text-muted">
              <Heart className="w-3 h-3 text-accent-gold" />
              <span>{likeCount}</span>
            </span>
          )}
          {review.isOwner && hasTeamReply && (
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

      {replies.length > 0 && (
        <div className="space-y-2 pt-1">
          {replies.map((reply) => (
            <div
              key={reply.id}
              className={`pl-3.5 pr-3 py-2.5 border-l-2 bg-bg-elevated rounded-r-sm space-y-1 ${
                reply.isTeamReply ? 'border-accent-gold' : 'border-border-subtle'
              }`}
            >
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex items-center gap-2 min-w-0">
                  <span
                    className={`text-[10px] uppercase tracking-widest font-semibold truncate ${
                      reply.isTeamReply ? 'text-accent-gold' : 'text-text-primary'
                    }`}
                  >
                    {reply.isTeamReply ? 'Buildora Team' : reply.authorName}
                  </span>
                  {reply.createdAt && (
                    <span className="text-[10px] font-mono text-text-muted shrink-0">
                      {formatReviewDate(reply.createdAt)}
                    </span>
                  )}
                </div>

                {onDeleteReply && !reply.id.startsWith('legacy-') && (
                  <button
                    type="button"
                    aria-label={`Delete reply by ${reply.isTeamReply ? 'Buildora Team' : reply.authorName}`}
                    onClick={() => onDeleteReply(reply)}
                    className="p-1 rounded-sm text-text-muted hover:text-rose-400 transition-colors cursor-pointer shrink-0"
                    title="Delete reply"
                  >
                    <Trash2 className="w-3 h-3" />
                  </button>
                )}
              </div>
              <p className="text-xs text-text-secondary font-light leading-relaxed whitespace-pre-wrap break-words">
                {reply.content}
              </p>
            </div>
          ))}
        </div>
      )}

      {children}
    </article>
  );
}
