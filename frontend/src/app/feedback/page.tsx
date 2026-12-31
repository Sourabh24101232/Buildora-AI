'use client';

import { useCallback, useEffect, useState, type FormEvent } from 'react';
import { useAuth, useUser } from '@clerk/nextjs';
import { Heart, MessageSquareReply, Pencil, RefreshCw, Star, Trash2, X } from 'lucide-react';
import toast from 'react-hot-toast';
import { ConfirmDeleteModal, type DeleteConfirmTarget } from '@/components/admin/ConfirmDeleteModal';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import { adminApi, ApiClientError, feedbackApi } from '@/lib/apiClient';
import type { FeedbackCategory, FeedbackResponse, FeedbackReview } from '@/types/buildora';

const FEEDBACK_CATEGORIES: readonly FeedbackCategory[] = [
  'General',
  'Curriculum',
  'Feature Request',
  'Bug',
];

const MAX_REPLY_LENGTH = 2000;

function formatReviewDate(isoDate: string): string {
  const parsed = new Date(isoDate);
  if (Number.isNaN(parsed.getTime())) return '';
  return parsed.toLocaleDateString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
  });
}

/**
 * Protected Feedback Page (/feedback) displaying Verified Builder Feedback rating distribution,
 * live PostgreSQL reviews feed, and an interactive star-rating submission form.
 */
export default function FeedbackPage() {
  useTelemetryHeartbeat();

  const { isLoaded, getToken } = useAuth();
  const { user, isLoaded: userLoaded } = useUser();
  const isAdmin = isLoaded && userLoaded && user?.publicMetadata?.role === 'admin';

  const [data, setData] = useState<FeedbackResponse | null>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const [authorName, setAuthorName] = useState<string>('');
  const [authorRole, setAuthorRole] = useState<string>('');
  const [category, setCategory] = useState<FeedbackCategory>('General');
  const [rating, setRating] = useState<number>(5);
  const [comment, setComment] = useState<string>('');
  const [submitting, setSubmitting] = useState<boolean>(false);

  const [likingId, setLikingId] = useState<string | null>(null);
  const [replyingToId, setReplyingToId] = useState<string | null>(null);
  const [replyDraft, setReplyDraft] = useState<string>('');
  const [replySubmittingId, setReplySubmittingId] = useState<string | null>(null);
  const [deleteTarget, setDeleteTarget] = useState<DeleteConfirmTarget | null>(null);
  const [isDeleting, setIsDeleting] = useState<boolean>(false);

  useEffect(() => {
    if (!user) return;
    const defaultName =
      user.fullName?.trim() ||
      user.username?.trim() ||
      user.firstName?.trim() ||
      '';
    if (defaultName) {
      setAuthorName((prev) => (prev ? prev : defaultName));
    }
  }, [user]);

  const loadFeedback = useCallback(async (signal?: AbortSignal) => {
    setLoading(true);
    setErrorMessage(null);
    try {
      const res = await feedbackApi.getFeedback(signal);
      setData(res);
    } catch (err) {
      if (err instanceof ApiClientError && err.code === 'NETWORK_ERROR' && signal?.aborted) {
        return;
      }
      const message =
        err instanceof Error ? err.message : 'Unable to load Verified Builder Feedback.';
      setErrorMessage(message);
      toast.error(message);
    } finally {
      if (!signal?.aborted) {
        setLoading(false);
      }
    }
  }, []);

  useEffect(() => {
    if (!isLoaded) return;
    const controller = new AbortController();
    void loadFeedback(controller.signal);
    return () => controller.abort();
  }, [isLoaded, loadFeedback]);

  useEffect(() => {
    if (!replyingToId && !deleteTarget) return;
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return;
      if (deleteTarget && !isDeleting) {
        setDeleteTarget(null);
      } else if (replyingToId && !replySubmittingId) {
        setReplyingToId(null);
        setReplyDraft('');
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [deleteTarget, isDeleting, replyingToId, replySubmittingId]);

  const replaceReview = useCallback((updated: FeedbackReview) => {
    setData((prev) =>
      prev
        ? {
            ...prev,
            reviews: prev.reviews.map((item) => (item.id === updated.id ? updated : item)),
          }
        : prev
    );
  }, []);

  const handleToggleLike = async (review: FeedbackReview) => {
    if (!isAdmin || likingId === review.id) return;
    const nextLiked = !review.adminLiked;
    setLikingId(review.id);
    try {
      const res = await adminApi.setFeedbackLike(review.id, nextLiked, { getToken });
      replaceReview(res.review);
      toast.success(nextLiked ? 'Liked as Buildora Team.' : 'Removed Buildora Team like.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to update review like.');
    } finally {
      setLikingId(null);
    }
  };

  const handleOpenReply = (review: FeedbackReview) => {
    setReplyingToId(review.id);
    setReplyDraft(review.adminReply ?? '');
  };

  const handleSaveReply = async (reviewId: string) => {
    const cleanReply = replyDraft.trim();
    if (!isAdmin || !cleanReply || replySubmittingId) return;
    setReplySubmittingId(reviewId);
    try {
      const res = await adminApi.replyToFeedback(reviewId, cleanReply, { getToken });
      replaceReview(res.review);
      setReplyingToId(null);
      setReplyDraft('');
      toast.success('Buildora Team reply published.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to save reply.');
    } finally {
      setReplySubmittingId(null);
    }
  };

  const handleRemoveReply = async (reviewId: string) => {
    if (!isAdmin || replySubmittingId) return;
    setReplySubmittingId(reviewId);
    try {
      const res = await adminApi.deleteFeedbackReply(reviewId, { getToken });
      replaceReview(res.review);
      if (replyingToId === reviewId) {
        setReplyingToId(null);
        setReplyDraft('');
      }
      toast.success('Buildora Team reply removed.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to remove reply.');
    } finally {
      setReplySubmittingId(null);
    }
  };

  const handleConfirmDelete = async () => {
    if (!isAdmin || !deleteTarget || isDeleting) return;
    setIsDeleting(true);
    try {
      await adminApi.deleteFeedback(deleteTarget.id, { getToken });
      if (replyingToId === deleteTarget.id) {
        setReplyingToId(null);
        setReplyDraft('');
      }
      setDeleteTarget(null);
      await loadFeedback();
      toast.success('Review deleted.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to delete review.');
    } finally {
      setIsDeleting(false);
    }
  };

  const handleSubmitReview = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const cleanComment = comment.trim();
    if (!cleanComment || submitting) return;

    setSubmitting(true);
    try {
      await feedbackApi.submitFeedback(
        {
          rating,
          comment: cleanComment,
          category,
          authorName: authorName.trim() || undefined,
          authorRole: authorRole.trim() || undefined,
        },
        { getToken }
      );

      setComment('');
      setRating(5);
      await loadFeedback();
      toast.success('Thank you! Your review has been published.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to submit feedback.');
    } finally {
      setSubmitting(false);
    }
  };

  if (loading && !data) {
    return (
      <div
        className="max-w-[1200px] mx-auto px-6 py-16 space-y-12"
        role="status"
        aria-label="Loading feedback reviews"
      >
        <div className="h-52 bg-bg-surface border border-border-subtle rounded-sm animate-pulse" />
        <div className="grid lg:grid-cols-12 gap-8">
          <div className="lg:col-span-7 space-y-4">
            {[1, 2, 3].map((item) => (
              <div
                key={item}
                className="h-32 bg-bg-surface border border-border-subtle rounded-sm animate-pulse"
              />
            ))}
          </div>
          <div className="lg:col-span-5 h-80 bg-bg-surface border border-border-subtle rounded-sm animate-pulse" />
        </div>
      </div>
    );
  }

  if (errorMessage && !data) {
    return (
      <div className="max-w-[1200px] mx-auto px-6 py-16">
        <div className="bg-bg-surface border border-border-subtle rounded-sm p-8 text-center space-y-4">
          <p className="font-serif text-xl text-text-primary">Unable to Load Feedback</p>
          <p className="text-sm text-text-secondary max-w-md mx-auto">{errorMessage}</p>
          <button
            type="button"
            onClick={() => void loadFeedback()}
            className="inline-flex items-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold px-5 py-2.5 text-xs uppercase tracking-widest rounded-sm transition-colors cursor-pointer"
          >
            <RefreshCw className="w-3.5 h-3.5" />
            <span>Retry Connection</span>
          </button>
        </div>
      </div>
    );
  }

  const summary = data?.summary ?? {
    averageRating: 0,
    totalReviews: 0,
    distribution: [5, 4, 3, 2, 1].map((stars) => ({
      stars,
      count: 0,
      percentage: 0,
    })),
  };
  const reviews = data?.reviews ?? [];
  const filledAverageStars = Math.round(summary.averageRating);

  return (
    <div className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-16 transition-colors duration-300">
      {/* Top Rating Summary Card */}
      <section className="bg-bg-surface border border-border-subtle p-5 sm:p-8 shadow-sm rounded-sm mb-8 sm:mb-12">
        <div className="grid md:grid-cols-12 gap-6 sm:gap-8 items-center">
          <div className="md:col-span-5 border-b md:border-b-0 md:border-r border-border-subtle pb-6 sm:pb-8 md:pb-0 md:pr-8 text-center md:text-left">
            <span className="text-[10px] uppercase tracking-[0.3em] text-accent-gold font-semibold block mb-2">
              Verified Builder Feedback
            </span>
            <div className="flex items-baseline justify-center md:justify-start gap-3">
              <span className="font-serif text-5xl sm:text-6xl text-text-primary font-semibold">
                {summary.averageRating.toFixed(1)}
              </span>
              <span className="text-text-muted text-lg font-light">/ 5.0</span>
            </div>

            <div className="flex items-center justify-center md:justify-start gap-1 my-3 text-accent-gold">
              {[1, 2, 3, 4, 5].map((starIndex) => (
                <Star
                  key={starIndex}
                  className={`w-5 h-5 ${
                    starIndex <= filledAverageStars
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
              verified student {summary.totalReviews === 1 ? 'review' : 'reviews'}.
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

      {/* Bottom 2-Column Split: Live Reviews Feed (7 Cols) + Submission Form (5 Cols) */}
      <div className="grid lg:grid-cols-12 gap-8">
        {/* Reviews Feed */}
        <div className="lg:col-span-7 space-y-4">
          {reviews.length === 0 ? (
            <div className="bg-bg-surface border border-border-subtle p-8 rounded-sm text-center">
              <p className="text-sm font-serif text-text-primary mb-1">
                No Builder Reviews Yet
              </p>
              <p className="text-xs text-text-muted">
                Be the first builder to share feedback on the Buildora curriculum or AI audits.
              </p>
            </div>
          ) : (
            reviews.map((rev) => (
              <article
                key={rev.id}
                className="bg-bg-surface border border-border-subtle p-4 sm:p-6 rounded-sm shadow-sm space-y-3 hover:border-border-gold transition-colors"
              >
                <div className="flex flex-wrap justify-between items-center gap-2">
                  <div className="flex items-center gap-2.5">
                    <span className="font-serif text-text-primary text-sm font-semibold">
                      {rev.name}
                    </span>
                    <span className="text-[9px] uppercase tracking-wider px-2 py-0.5 rounded-sm bg-bg-elevated border border-border-subtle text-text-muted">
                      {rev.category}
                    </span>
                  </div>

                  <div
                    className="flex gap-1 text-accent-gold"
                    aria-label={`${rev.rating} out of 5 stars`}
                  >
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

                <p className="text-xs sm:text-[13px] text-text-secondary font-light leading-relaxed">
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
                    {formatReviewDate(rev.createdAt)}
                  </span>
                </div>

                {rev.adminReply && replyingToId !== rev.id && (
                  <div className="mt-3 pl-3.5 pr-3 py-2.5 border-l-2 border-accent-gold bg-bg-elevated rounded-r-sm space-y-1.5">
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        Buildora Team
                      </span>
                      {rev.adminRepliedAt && (
                        <span className="text-[10px] font-mono text-text-muted">
                          {formatReviewDate(rev.adminRepliedAt)}
                        </span>
                      )}
                    </div>
                    <p className="text-xs text-text-secondary font-light leading-relaxed whitespace-pre-wrap break-words">
                      {rev.adminReply}
                    </p>
                  </div>
                )}

                {isAdmin && replyingToId === rev.id && (
                  <div className="mt-3 p-3 bg-bg-elevated border border-border-gold/60 rounded-sm space-y-2.5">
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        {rev.adminReply ? 'Edit Buildora Team Reply' : 'Reply as Buildora Team'}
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
                        <span>{replySubmittingId === rev.id ? 'Saving...' : 'Save Reply'}</span>
                      </button>
                    </div>
                  </div>
                )}

                {isAdmin && (
                  <div className="flex flex-wrap items-center gap-2 pt-2 border-t border-border-subtle">
                    <button
                      type="button"
                      disabled={likingId === rev.id}
                      aria-pressed={Boolean(rev.adminLiked)}
                      aria-label={rev.adminLiked ? 'Unlike review' : 'Like review'}
                      onClick={() => void handleToggleLike(rev)}
                      className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border text-[10px] uppercase tracking-wider transition-colors disabled:opacity-50 cursor-pointer ${
                        rev.adminLiked
                          ? 'border-border-gold bg-accent-gold-tint text-accent-gold'
                          : 'border-border-subtle bg-bg-elevated text-text-muted hover:border-border-gold hover:text-accent-gold'
                      }`}
                    >
                      <Heart className={`w-3.5 h-3.5 ${rev.adminLiked ? 'fill-accent-gold' : ''}`} />
                      <span>{rev.adminLiked ? 'Liked' : 'Like'}</span>
                    </button>

                    <button
                      type="button"
                      disabled={replySubmittingId === rev.id}
                      onClick={() => handleOpenReply(rev)}
                      className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-border-gold hover:text-accent-gold transition-colors disabled:opacity-50 cursor-pointer"
                    >
                      {rev.adminReply ? (
                        <>
                          <Pencil className="w-3.5 h-3.5" />
                          <span>Edit Reply</span>
                        </>
                      ) : (
                        <>
                          <MessageSquareReply className="w-3.5 h-3.5" />
                          <span>Reply</span>
                        </>
                      )}
                    </button>

                    {rev.adminReply && (
                      <button
                        type="button"
                        disabled={replySubmittingId === rev.id}
                        onClick={() => void handleRemoveReply(rev.id)}
                        className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-rose-700/70 hover:text-rose-400 transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <X className="w-3.5 h-3.5" />
                        <span>Remove Reply</span>
                      </button>
                    )}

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
                )}
              </article>
            ))
          )}
        </div>

        {/* Share Your Experience Form */}
        <div className="lg:col-span-5">
          <form
            onSubmit={(e) => void handleSubmitReview(e)}
            className="bg-bg-surface border border-border-subtle p-4 sm:p-6 rounded-sm space-y-4 lg:sticky lg:top-28"
          >
            <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold block">
              Share Your Experience
            </span>

            <input
              type="text"
              value={authorName}
              onChange={(event) => setAuthorName(event.target.value)}
              placeholder="Your Name"
              aria-label="Your Name"
              className="w-full bg-bg-elevated border border-border-subtle px-3 py-2.5 text-xs text-text-primary placeholder:text-text-muted rounded-sm focus:border-border-gold focus:outline-none transition-colors"
            />

            <input
              type="text"
              value={authorRole}
              onChange={(event) => setAuthorRole(event.target.value)}
              placeholder="Role (e.g., Full-Stack Engineer)"
              aria-label="Your Role"
              className="w-full bg-bg-elevated border border-border-subtle px-3 py-2.5 text-xs text-text-primary placeholder:text-text-muted rounded-sm focus:border-border-gold focus:outline-none transition-colors"
            />

            <div className="flex items-center justify-between gap-3">
              <label
                htmlFor="feedback-category"
                className="text-xs text-text-muted shrink-0"
              >
                Category:
              </label>
              <select
                id="feedback-category"
                value={category}
                onChange={(event) => setCategory(event.target.value as FeedbackCategory)}
                className="flex-1 bg-bg-elevated border border-border-subtle px-3 py-2 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none transition-colors"
              >
                {FEEDBACK_CATEGORIES.map((cat) => (
                  <option key={cat} value={cat}>
                    {cat}
                  </option>
                ))}
              </select>
            </div>

            <div className="flex items-center gap-2">
              <span className="text-xs text-text-muted">Rating:</span>
              <div className="flex items-center" role="group" aria-label="Star rating">
                {[1, 2, 3, 4, 5].map((num) => (
                  <button
                    type="button"
                    key={num}
                    onClick={() => setRating(num)}
                    aria-label={`Rate ${num} star${num === 1 ? '' : 's'}`}
                    aria-pressed={num <= rating}
                    className="p-1 cursor-pointer transition-transform active:scale-90"
                  >
                    <Star
                      className={`w-4 h-4 ${
                        num <= rating
                          ? 'fill-accent-gold text-accent-gold'
                          : 'text-text-muted hover:text-accent-gold'
                      }`}
                    />
                  </button>
                ))}
              </div>
            </div>

            <textarea
              rows={4}
              required
              maxLength={2000}
              value={comment}
              onChange={(event) => setComment(event.target.value)}
              placeholder="Write your feedback on the curriculum or AI code audits..."
              aria-label="Feedback comment"
              className="w-full bg-bg-elevated border border-border-subtle px-3 py-2.5 text-xs text-text-primary placeholder:text-text-muted rounded-sm focus:border-border-gold focus:outline-none transition-colors leading-relaxed"
            />

            <button
              type="submit"
              disabled={submitting || !comment.trim()}
              className="w-full bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold py-3 text-xs uppercase tracking-widest rounded-sm disabled:opacity-50 transition-colors cursor-pointer"
            >
              {submitting ? 'Submitting Review...' : 'Submit Review'}
            </button>
          </form>
        </div>
      </div>

      {isAdmin && (
        <ConfirmDeleteModal
          target={deleteTarget}
          isDeleting={isDeleting}
          onCancel={() => {
            if (!isDeleting) setDeleteTarget(null);
          }}
          onConfirm={() => void handleConfirmDelete()}
        />
      )}
    </div>
  );
}
