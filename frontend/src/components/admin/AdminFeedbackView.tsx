'use client';

import { useEffect, useRef, useState } from 'react';
import { useAuth } from '@clerk/nextjs';
import { Heart, MessageSquareReply, RefreshCw, Star, Trash2, X } from 'lucide-react';
import toast from 'react-hot-toast';
import { ConfirmDeleteModal, type DeleteConfirmTarget } from '@/components/admin/ConfirmDeleteModal';
import { FeedbackReviewCard } from '@/components/feedback/FeedbackReviewCard';
import { adminApi, feedbackApi } from '@/lib/apiClient';
import type { FeedbackReply, FeedbackResponse, FeedbackReview } from '@/types/buildora';

interface AdminFeedbackViewProps {
  feedback: FeedbackResponse | null;
  refreshing?: boolean;
  escapeSignal?: number;
  onRefresh: () => void;
  onFeedbackChange: (updater: (prev: FeedbackResponse | null) => FeedbackResponse | null) => void;
}

const MAX_REPLY_LENGTH = 2000;

/**
 * Admin Feedback Moderation view inside /admin allowing admins to read, like,
 * reply as Buildora Team, delete any review, and delete any reply/comment.
 */
export function AdminFeedbackView({
  feedback,
  refreshing = false,
  escapeSignal = 0,
  onRefresh,
  onFeedbackChange,
}: AdminFeedbackViewProps) {
  const { getToken } = useAuth();
  const [pendingLikeIds, setPendingLikeIds] = useState<Set<string>>(() => new Set());
  const pendingLikeIdsRef = useRef<Set<string>>(new Set());

  const [replyingToId, setReplyingToId] = useState<string | null>(null);
  const [replyDraft, setReplyDraft] = useState<string>('');
  const [replySubmittingId, setReplySubmittingId] = useState<string | null>(null);

  const [deleteTarget, setDeleteTarget] = useState<DeleteConfirmTarget | null>(null);
  const [isDeleting, setIsDeleting] = useState<boolean>(false);

  useEffect(() => {
    if (escapeSignal === 0) return;
    if (deleteTarget && !isDeleting) {
      setDeleteTarget(null);
    } else if (replyingToId && !replySubmittingId) {
      setReplyingToId(null);
      setReplyDraft('');
    }
  }, [escapeSignal, deleteTarget, isDeleting, replyingToId, replySubmittingId]);

  const handleToggleLike = async (review: FeedbackReview) => {
    if (pendingLikeIdsRef.current.has(review.id)) return;

    const prevSnapshot = {
      likeCount: review.likeCount ?? (review.adminLiked ? 1 : 0),
      likedByMe: Boolean(review.likedByMe),
      adminLiked: Boolean(review.adminLiked),
    };
    const nextLiked = !prevSnapshot.likedByMe;
    const optimisticCount = Math.max(0, prevSnapshot.likeCount + (nextLiked ? 1 : -1));

    pendingLikeIdsRef.current.add(review.id);
    setPendingLikeIds((prev) => new Set(prev).add(review.id));

    onFeedbackChange((prev) =>
      prev
        ? {
            ...prev,
            reviews: prev.reviews.map((item) =>
              item.id === review.id
                ? {
                    ...item,
                    likeCount: optimisticCount,
                    likedByMe: nextLiked,
                    adminLiked: nextLiked ? true : prevSnapshot.adminLiked,
                  }
                : item
            ),
          }
        : prev
    );

    try {
      const res = await feedbackApi.toggleLike(review.id, nextLiked, { getToken });
      onFeedbackChange((prev) =>
        prev
          ? {
              ...prev,
              reviews: prev.reviews.map((item) =>
                item.id === review.id
                  ? {
                      ...item,
                      likeCount: res.likeCount,
                      likedByMe: res.likedByMe,
                      adminLiked: res.adminLiked,
                    }
                  : item
              ),
            }
          : prev
      );
    } catch (err) {
      onFeedbackChange((prev) =>
        prev
          ? {
              ...prev,
              reviews: prev.reviews.map((item) =>
                item.id === review.id
                  ? {
                      ...item,
                      likeCount: prevSnapshot.likeCount,
                      likedByMe: prevSnapshot.likedByMe,
                      adminLiked: prevSnapshot.adminLiked,
                    }
                  : item
              ),
            }
          : prev
      );
      toast.error(err instanceof Error ? err.message : 'Unable to update review like.');
    } finally {
      pendingLikeIdsRef.current.delete(review.id);
      setPendingLikeIds((prev) => {
        const next = new Set(prev);
        next.delete(review.id);
        return next;
      });
    }
  };

  const handleSaveReply = async (reviewId: string) => {
    const cleanReply = replyDraft.trim();
    if (!cleanReply || replySubmittingId) return;
    setReplySubmittingId(reviewId);
    try {
      const res = await feedbackApi.addReply(reviewId, cleanReply, { getToken });
      onFeedbackChange((prev) =>
        prev
          ? {
              ...prev,
              reviews: prev.reviews.map((item) =>
                item.id === reviewId
                  ? {
                      ...item,
                      replies: [...(item.replies ?? []), res.reply],
                      adminReply: res.reply.isTeamReply ? res.reply.content : item.adminReply,
                      adminRepliedAt: res.reply.isTeamReply
                        ? res.reply.createdAt
                        : item.adminRepliedAt,
                    }
                  : item
              ),
            }
          : prev
      );
      setReplyingToId(null);
      setReplyDraft('');
      toast.success('Buildora Team reply posted.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to post reply.');
    } finally {
      setReplySubmittingId(null);
    }
  };

  const handleRequestDeleteReply = (reviewId: string, reply: FeedbackReply) => {
    setDeleteTarget({
      id: reply.id,
      parentId: reviewId,
      type: 'feedbackReply',
      label: `${reply.isTeamReply ? 'Buildora Team' : reply.authorName}'s reply`,
    });
  };

  const handleConfirmDelete = async () => {
    if (!deleteTarget || isDeleting) return;
    setIsDeleting(true);
    try {
      if (deleteTarget.type === 'feedbackReply' && deleteTarget.parentId) {
        await adminApi.deleteFeedbackReplyById(deleteTarget.parentId, deleteTarget.id, {
          getToken,
        });
        onFeedbackChange((prev) =>
          prev
            ? {
                ...prev,
                reviews: prev.reviews.map((item) => {
                  if (item.id !== deleteTarget.parentId) return item;
                  const nextReplies = (item.replies ?? []).filter(
                    (reply) => reply.id !== deleteTarget.id
                  );
                  const latestTeamReply =
                    [...nextReplies].reverse().find((r) => r.isTeamReply) || null;
                  return {
                    ...item,
                    replies: nextReplies,
                    adminReply: latestTeamReply?.content ?? null,
                    adminRepliedAt: latestTeamReply?.createdAt ?? null,
                  };
                }),
              }
            : prev
        );
        setDeleteTarget(null);
        toast.success('Reply deleted.');
        return;
      }

      await adminApi.deleteFeedback(deleteTarget.id, { getToken });
      if (replyingToId === deleteTarget.id) {
        setReplyingToId(null);
        setReplyDraft('');
      }
      setDeleteTarget(null);
      onRefresh();
      toast.success('Review deleted.');
    } catch (err) {
      toast.error(
        err instanceof Error
          ? err.message
          : deleteTarget.type === 'feedbackReply'
            ? 'Unable to delete reply.'
            : 'Unable to delete review.'
      );
    } finally {
      setIsDeleting(false);
    }
  };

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
              Verified Builder Feedback (Admin Moderation)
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
                    className="h-full bg-accent-gold rounded-full transition-all duration-500 motion-reduce:transition-none"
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
            <RefreshCw className={`w-3 h-3 ${refreshing ? 'animate-spin motion-reduce:animate-none' : ''}`} />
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
              <FeedbackReviewCard
                key={rev.id}
                review={rev}
                interactive
                onDeleteReply={(reply) => handleRequestDeleteReply(rev.id, reply)}
              >
                {replyingToId === rev.id && (
                  <div className="mt-3 p-3 bg-bg-elevated border border-border-gold/60 rounded-sm space-y-2.5">
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        Reply as Buildora Team
                      </span>
                      <span className="text-[10px] font-mono text-text-muted">
                        {replyDraft.length}/{MAX_REPLY_LENGTH}
                      </span>
                    </div>
                    <textarea
                      rows={3}
                      maxLength={MAX_REPLY_LENGTH}
                      value={replyDraft}
                      onChange={(event) => setReplyDraft(event.target.value)}
                      placeholder="Write an official reply as Buildora Team..."
                      aria-label="Buildora Team reply"
                      className="w-full bg-bg-surface border border-border-subtle px-3 py-2 text-xs text-text-primary placeholder:text-text-muted rounded-sm focus:border-border-gold focus:outline-none transition-colors leading-relaxed"
                    />
                    <div className="flex flex-wrap items-center justify-end gap-2">
                      <button
                        type="button"
                        disabled={replySubmittingId === rev.id}
                        onClick={() => {
                          setReplyingToId(null);
                          setReplyDraft('');
                        }}
                        className="inline-flex items-center gap-1 px-3 py-1.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-surface text-[10px] uppercase tracking-wider text-text-secondary transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <X className="w-3 h-3" />
                        <span>Cancel</span>
                      </button>
                      <button
                        type="button"
                        disabled={replySubmittingId === rev.id || !replyDraft.trim()}
                        onClick={() => void handleSaveReply(rev.id)}
                        className="inline-flex items-center gap-1 px-3.5 py-1.5 rounded-sm bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] text-[10px] uppercase tracking-wider font-semibold transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <span>{replySubmittingId === rev.id ? 'Posting...' : 'Post Reply'}</span>
                      </button>
                    </div>
                  </div>
                )}

                <div className="flex flex-wrap items-center gap-2 pt-2 border-t border-border-subtle">
                  <button
                    type="button"
                    disabled={pendingLikeIds.has(rev.id)}
                    aria-pressed={Boolean(rev.likedByMe)}
                    aria-label={rev.likedByMe ? 'Unlike review' : 'Like review'}
                    onClick={() => void handleToggleLike(rev)}
                    className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border text-[10px] uppercase tracking-wider transition-all active:scale-95 motion-reduce:transform-none motion-reduce:transition-none disabled:opacity-75 cursor-pointer ${
                      rev.likedByMe
                        ? 'border-border-gold bg-accent-gold-tint text-accent-gold'
                        : 'border-border-subtle bg-bg-elevated text-text-muted hover:border-border-gold hover:text-accent-gold'
                    }`}
                  >
                    <Heart className={`w-3.5 h-3.5 ${rev.likedByMe ? 'fill-accent-gold' : ''}`} />
                    <span>{rev.likeCount ? rev.likeCount : rev.likedByMe ? 'Liked' : 'Like'}</span>
                  </button>

                  <button
                    type="button"
                    disabled={replySubmittingId === rev.id}
                    onClick={() => {
                      setReplyingToId(rev.id);
                      setReplyDraft('');
                    }}
                    className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-border-gold hover:text-accent-gold transition-colors disabled:opacity-50 cursor-pointer"
                  >
                    <MessageSquareReply className="w-3.5 h-3.5" />
                    <span>Reply</span>
                  </button>

                  <button
                    type="button"
                    disabled={isDeleting && deleteTarget?.id === rev.id}
                    onClick={() =>
                      setDeleteTarget({
                        id: rev.id,
                        type: 'feedback',
                        label: `${rev.name}'s review`,
                      })
                    }
                    className="ml-auto inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-rose-700/70 hover:text-rose-400 transition-colors disabled:opacity-50 cursor-pointer"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                    <span>Delete</span>
                  </button>
                </div>
              </FeedbackReviewCard>
            ))}
          </div>
        )}
      </div>

      <ConfirmDeleteModal
        target={deleteTarget}
        isDeleting={isDeleting}
        onCancel={() => {
          if (!isDeleting) setDeleteTarget(null);
        }}
        onConfirm={() => void handleConfirmDelete()}
      />
    </div>
  );
}
