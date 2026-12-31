'use client';

import { useCallback, useEffect, useRef, useState, type FormEvent } from 'react';
import Link from 'next/link';
import { useAuth, useUser } from '@clerk/nextjs';
import { Heart, LogIn, MessageSquareReply, Pencil, RefreshCw, Star, Trash2, X } from 'lucide-react';
import toast from 'react-hot-toast';
import { ConfirmDeleteModal, type DeleteConfirmTarget } from '@/components/admin/ConfirmDeleteModal';
import { FeedbackReviewCard } from '@/components/feedback/FeedbackReviewCard';
import { useTelemetryHeartbeat } from '@/hooks/useTelemetryHeartbeat';
import { adminApi, ApiClientError, feedbackApi } from '@/lib/apiClient';
import type {
  FeedbackCategory,
  FeedbackReply,
  FeedbackResponse,
  FeedbackReview,
  FeedbackSortOption,
} from '@/types/buildora';

const FEEDBACK_CATEGORIES: readonly FeedbackCategory[] = [
  'General',
  'Curriculum',
  'Feature Request',
  'Bug',
];

const CATEGORY_FILTER_OPTIONS: readonly (FeedbackCategory | 'All')[] = [
  'All',
  ...FEEDBACK_CATEGORIES,
];

const SORT_OPTIONS: ReadonlyArray<{ value: FeedbackSortOption; label: string }> = [
  { value: 'newest', label: 'Newest' },
  { value: 'highest', label: 'Highest Rated' },
  { value: 'liked', label: 'Buildora Liked' },
];

const MAX_REPLY_LENGTH = 2000;
const PAGE_SIZE = 12;

/**
 * Public Feedback Page (/feedback) displaying Verified Builder Feedback rating distribution,
 * live PostgreSQL reviews feed, and a star-rating submission form for signed-in builders.
 */
export default function FeedbackPage() {
  useTelemetryHeartbeat();

  const { isLoaded, isSignedIn, getToken } = useAuth();
  const { user, isLoaded: userLoaded } = useUser();
  const isAdmin = Boolean(isSignedIn) && isLoaded && userLoaded && user?.publicMetadata?.role === 'admin';

  const [data, setData] = useState<FeedbackResponse | null>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const [authorName, setAuthorName] = useState<string>('');
  const [authorRole, setAuthorRole] = useState<string>('');
  const [category, setCategory] = useState<FeedbackCategory>('General');
  const [rating, setRating] = useState<number>(5);
  const [comment, setComment] = useState<string>('');
  const [submitting, setSubmitting] = useState<boolean>(false);

  const [pendingLikeIds, setPendingLikeIds] = useState<Set<string>>(() => new Set());
  const pendingLikeIdsRef = useRef<Set<string>>(new Set());
  const [replyingToId, setReplyingToId] = useState<string | null>(null);
  const [replyDraft, setReplyDraft] = useState<string>('');
  const [replySubmittingId, setReplySubmittingId] = useState<string | null>(null);
  const [deleteTarget, setDeleteTarget] = useState<DeleteConfirmTarget | null>(null);
  const [deleteScope, setDeleteScope] = useState<'admin' | 'owner'>('admin');
  const [isDeleting, setIsDeleting] = useState<boolean>(false);

  const [editingReviewId, setEditingReviewId] = useState<string | null>(null);
  const [editRating, setEditRating] = useState<number>(5);
  const [editCategory, setEditCategory] = useState<FeedbackCategory>('General');
  const [editComment, setEditComment] = useState<string>('');
  const [editSubmitting, setEditSubmitting] = useState<boolean>(false);

  const [ratingFilter, setRatingFilter] = useState<number | null>(null);
  const [categoryFilter, setCategoryFilter] = useState<FeedbackCategory | 'All'>('All');
  const [sortBy, setSortBy] = useState<FeedbackSortOption>('newest');
  const [loadingMore, setLoadingMore] = useState<boolean>(false);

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

  const loadFeedback = useCallback(
    async (signal?: AbortSignal) => {
      setLoading(true);
      setErrorMessage(null);
      try {
        const res = await feedbackApi.getFeedback(
          {
            rating: ratingFilter,
            category: categoryFilter,
            sort: sortBy,
            limit: PAGE_SIZE,
            offset: 0,
          },
          isSignedIn ? { getToken, signal } : { signal }
        );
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
    },
    [ratingFilter, categoryFilter, sortBy, isSignedIn, getToken]
  );

  const handleLoadMore = async () => {
    if (loadingMore || loading || !data?.pagination?.hasMore) return;
    setLoadingMore(true);
    try {
      const nextOffset = data.reviews.length;
      const res = await feedbackApi.getFeedback(
        {
          rating: ratingFilter,
          category: categoryFilter,
          sort: sortBy,
          limit: PAGE_SIZE,
          offset: nextOffset,
        },
        isSignedIn ? { getToken } : undefined
      );
      setData((prev) => {
        if (!prev) return res;
        const existingIds = new Set(prev.reviews.map((item) => item.id));
        const fresh = res.reviews.filter((item) => !existingIds.has(item.id));
        return {
          summary: res.summary,
          reviews: [...prev.reviews, ...fresh],
          pagination: res.pagination,
        };
      });
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to load more reviews.');
    } finally {
      setLoadingMore(false);
    }
  };

  const hasActiveFilters = ratingFilter !== null || categoryFilter !== 'All';

  const handleClearFilters = () => {
    setRatingFilter(null);
    setCategoryFilter('All');
  };

  useEffect(() => {
    if (!isLoaded) return;
    const controller = new AbortController();
    void loadFeedback(controller.signal);
    return () => controller.abort();
  }, [isLoaded, loadFeedback]);

  useEffect(() => {
    if (!replyingToId && !deleteTarget && !editingReviewId) return;
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return;
      if (deleteTarget && !isDeleting) {
        setDeleteTarget(null);
      } else if (editingReviewId && !editSubmitting) {
        setEditingReviewId(null);
      } else if (replyingToId && !replySubmittingId) {
        setReplyingToId(null);
        setReplyDraft('');
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [deleteTarget, isDeleting, editingReviewId, editSubmitting, replyingToId, replySubmittingId]);

  const handleToggleLike = async (review: FeedbackReview) => {
    if (!isSignedIn || pendingLikeIdsRef.current.has(review.id)) return;

    const prevSnapshot = {
      likeCount: review.likeCount ?? (review.adminLiked ? 1 : 0),
      likedByMe: Boolean(review.likedByMe),
      adminLiked: Boolean(review.adminLiked),
    };
    const nextLiked = !prevSnapshot.likedByMe;
    const optimisticCount = Math.max(0, prevSnapshot.likeCount + (nextLiked ? 1 : -1));
    const optimisticAdminLiked = isAdmin && nextLiked ? true : prevSnapshot.adminLiked;

    pendingLikeIdsRef.current.add(review.id);
    setPendingLikeIds((prev) => new Set(prev).add(review.id));

    setData((prev) =>
      prev
        ? {
            ...prev,
            reviews: prev.reviews.map((item) =>
              item.id === review.id
                ? {
                    ...item,
                    likeCount: optimisticCount,
                    likedByMe: nextLiked,
                    adminLiked: optimisticAdminLiked,
                  }
                : item
            ),
          }
        : prev
    );

    try {
      const res = await feedbackApi.toggleLike(review.id, nextLiked, { getToken });
      setData((prev) =>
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
      setData((prev) =>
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

  const handleOpenReply = (review: FeedbackReview) => {
    setReplyingToId(review.id);
    setReplyDraft('');
    if (editingReviewId === review.id) {
      setEditingReviewId(null);
    }
  };

  const handleSaveReply = async (reviewId: string) => {
    const cleanReply = replyDraft.trim();
    if (!isSignedIn || !cleanReply || replySubmittingId) return;
    setReplySubmittingId(reviewId);
    try {
      const res = await feedbackApi.addReply(reviewId, cleanReply, { getToken });
      setData((prev) =>
        prev
          ? {
              ...prev,
              reviews: prev.reviews.map((item) =>
                item.id === reviewId
                  ? {
                      ...item,
                      replies: [...(item.replies ?? []), res.reply],
                      ...(res.reply.isTeamReply
                        ? {
                            adminReply: res.reply.content,
                            adminRepliedAt: res.reply.createdAt,
                          }
                        : {}),
                    }
                  : item
              ),
            }
          : prev
      );
      setReplyingToId(null);
      setReplyDraft('');
      toast.success(isAdmin ? 'Buildora Team reply posted.' : 'Reply posted.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to post reply.');
    } finally {
      setReplySubmittingId(null);
    }
  };

  const handleDeleteReplyRequest = (reviewId: string, reply: FeedbackReply) => {
    if (!isAdmin) return;
    setDeleteScope('admin');
    setDeleteTarget({
      id: reply.id,
      parentId: reviewId,
      type: 'feedbackReply',
      label: `${reply.isTeamReply ? 'Buildora Team' : reply.authorName}'s reply`,
    });
  };

  const handleOpenEdit = (review: FeedbackReview) => {
    if (!review.isOwner) return;
    setEditingReviewId(review.id);
    setEditRating(review.rating);
    setEditCategory(review.category);
    setEditComment(review.comment);
    if (replyingToId === review.id) {
      setReplyingToId(null);
      setReplyDraft('');
    }
  };

  const handleSaveEdit = async (reviewId: string) => {
    const cleanComment = editComment.trim();
    if (!isSignedIn || !cleanComment || editSubmitting) return;
    setEditSubmitting(true);
    try {
      await feedbackApi.updateFeedback(
        reviewId,
        {
          rating: editRating,
          category: editCategory,
          comment: cleanComment,
        },
        { getToken }
      );
      setEditingReviewId(null);
      await loadFeedback();
      toast.success('Your review has been updated.');
    } catch (err) {
      toast.error(err instanceof Error ? err.message : 'Unable to update review.');
    } finally {
      setEditSubmitting(false);
    }
  };

  const handleConfirmDelete = async () => {
    if (!isSignedIn || !deleteTarget || isDeleting) return;
    setIsDeleting(true);
    try {
      if (deleteTarget.type === 'feedbackReply' && deleteTarget.parentId) {
        if (!isAdmin) return;
        await adminApi.deleteFeedbackReplyById(deleteTarget.parentId, deleteTarget.id, {
          getToken,
        });
        setData((prev) =>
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

      if (deleteScope === 'admin' && isAdmin) {
        await adminApi.deleteFeedback(deleteTarget.id, { getToken });
      } else {
        await feedbackApi.deleteOwnFeedback(deleteTarget.id, { getToken });
      }
      if (replyingToId === deleteTarget.id) {
        setReplyingToId(null);
        setReplyDraft('');
      }
      if (editingReviewId === deleteTarget.id) {
        setEditingReviewId(null);
      }
      setDeleteTarget(null);
      await loadFeedback();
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

  const handleSubmitReview = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const cleanComment = comment.trim();
    if (!isSignedIn || !cleanComment || submitting) return;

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
        className="max-w-[1200px] mx-auto px-4 sm:px-6 py-8 sm:py-16 space-y-8 sm:space-y-12"
        role="status"
        aria-label="Loading feedback reviews"
      >
        <div className="bg-bg-surface border border-border-subtle p-5 sm:p-8 rounded-sm animate-pulse motion-reduce:animate-none grid md:grid-cols-12 gap-8 items-center">
          <div className="md:col-span-5 space-y-3">
            <div className="h-3 w-36 bg-bg-elevated rounded-sm mx-auto md:mx-0" />
            <div className="h-12 w-32 bg-bg-elevated rounded-sm mx-auto md:mx-0" />
            <div className="h-4 w-48 bg-bg-elevated rounded-sm mx-auto md:mx-0" />
          </div>
          <div className="md:col-span-7 space-y-3">
            {[1, 2, 3, 4, 5].map((row) => (
              <div key={row} className="h-3 w-full bg-bg-elevated rounded-sm" />
            ))}
          </div>
        </div>

        <div className="grid lg:grid-cols-12 gap-8">
          <div className="lg:col-span-7 space-y-4">
            <div className="h-12 bg-bg-surface border border-border-subtle rounded-sm animate-pulse motion-reduce:animate-none" />
            {[1, 2, 3].map((item) => (
              <div
                key={item}
                className="bg-bg-surface border border-border-subtle p-4 sm:p-6 rounded-sm animate-pulse motion-reduce:animate-none space-y-3"
              >
                <div className="flex justify-between items-center gap-2">
                  <div className="flex items-center gap-2">
                    <div className="h-4 w-28 bg-bg-elevated rounded-sm" />
                    <div className="h-4 w-16 bg-bg-elevated rounded-sm" />
                  </div>
                  <div className="h-3.5 w-20 bg-bg-elevated rounded-sm" />
                </div>
                <div className="h-3 w-full bg-bg-elevated rounded-sm" />
                <div className="h-3 w-4/5 bg-bg-elevated rounded-sm" />
                <div className="flex justify-between items-center pt-1">
                  <div className="h-3 w-24 bg-bg-elevated rounded-sm" />
                  <div className="h-3 w-16 bg-bg-elevated rounded-sm" />
                </div>
              </div>
            ))}
          </div>
          <div className="lg:col-span-5 h-80 bg-bg-surface border border-border-subtle rounded-sm animate-pulse motion-reduce:animate-none" />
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

          <div className="md:col-span-7 space-y-1.5">
            {summary.distribution.map((row) => {
              const isSelected = ratingFilter === row.stars;
              return (
                <button
                  key={row.stars}
                  type="button"
                  aria-pressed={isSelected}
                  onClick={() =>
                    setRatingFilter((prev) => (prev === row.stars ? null : row.stars))
                  }
                  className={`w-full flex items-center gap-3 sm:gap-4 text-xs px-2.5 py-1.5 rounded-sm border transition-colors cursor-pointer ${
                    isSelected
                      ? 'bg-accent-gold-tint border-border-gold text-text-primary'
                      : 'border-transparent hover:bg-bg-elevated hover:border-border-subtle'
                  }`}
                >
                  <span
                    className={`w-12 sm:w-14 text-left shrink-0 ${
                      isSelected ? 'text-accent-gold font-medium' : 'text-text-secondary font-light'
                    }`}
                  >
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
                </button>
              );
            })}
          </div>
        </div>
      </section>

      {/* Bottom 2-Column Split: Live Reviews Feed (7 Cols) + Submission Form (5 Cols) */}
      <div className="grid lg:grid-cols-12 gap-8">
        {/* Reviews Feed */}
        <div className="lg:col-span-7 space-y-4">
          {/* Category Filter Pills & Sort Toggle */}
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-bg-surface border border-border-subtle p-3 rounded-sm">
            <div className="flex flex-wrap items-center gap-1.5" role="group" aria-label="Filter reviews by category">
              {CATEGORY_FILTER_OPTIONS.map((opt) => {
                const isActive = categoryFilter === opt;
                return (
                  <button
                    key={opt}
                    type="button"
                    aria-pressed={isActive}
                    onClick={() => setCategoryFilter(opt)}
                    className={`px-2.5 py-1 rounded-sm border text-[10px] uppercase tracking-wider transition-colors cursor-pointer ${
                      isActive
                        ? 'bg-accent-gold-tint border-border-gold text-accent-gold font-medium'
                        : 'bg-bg-elevated border-border-subtle text-text-muted hover:border-border-gold hover:text-text-primary'
                    }`}
                  >
                    {opt}
                  </button>
                );
              })}
            </div>

            <div className="flex items-center gap-2 shrink-0">
              {hasActiveFilters && (
                <button
                  type="button"
                  onClick={handleClearFilters}
                  className="inline-flex items-center gap-1 px-2 py-1 rounded-sm border border-border-subtle text-[10px] uppercase tracking-wider text-text-muted hover:border-border-gold hover:text-accent-gold transition-colors cursor-pointer"
                >
                  <X className="w-3 h-3" />
                  <span>Reset Filters</span>
                </button>
              )}
              <label htmlFor="feedback-sort" className="sr-only">
                Sort reviews
              </label>
              <select
                id="feedback-sort"
                value={sortBy}
                onChange={(event) => setSortBy(event.target.value as FeedbackSortOption)}
                className="bg-bg-elevated border border-border-subtle px-2.5 py-1 text-[11px] text-text-primary rounded-sm focus:border-border-gold focus:outline-none transition-colors cursor-pointer"
              >
                {SORT_OPTIONS.map((opt) => (
                  <option key={opt.value} value={opt.value}>
                    {opt.label}
                  </option>
                ))}
              </select>
            </div>
          </div>

          {/* Subtle Count & Active Filter Chips */}
          {(reviews.length > 0 || hasActiveFilters) && (
            <div className="flex flex-wrap items-center justify-between gap-2 px-1 text-[11px]">
              <span className="font-mono text-text-muted">
                Showing {reviews.length} of {data?.pagination?.total ?? reviews.length}{' '}
                {(data?.pagination?.total ?? reviews.length) === 1 ? 'review' : 'reviews'}
              </span>

              {hasActiveFilters && (
                <div className="flex flex-wrap items-center gap-1.5">
                  {ratingFilter !== null && (
                    <button
                      type="button"
                      onClick={() => setRatingFilter(null)}
                      aria-label={`Remove ${ratingFilter} star filter`}
                      className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold cursor-pointer"
                    >
                      <span>{ratingFilter} {ratingFilter === 1 ? 'Star' : 'Stars'}</span>
                      <X className="w-3 h-3" />
                    </button>
                  )}
                  {categoryFilter !== 'All' && (
                    <button
                      type="button"
                      onClick={() => setCategoryFilter('All')}
                      aria-label={`Remove ${categoryFilter} category filter`}
                      className="inline-flex items-center gap-1 px-2 py-0.5 rounded-sm bg-accent-gold-tint border border-border-gold/60 text-[10px] text-accent-gold cursor-pointer"
                    >
                      <span>{categoryFilter}</span>
                      <X className="w-3 h-3" />
                    </button>
                  )}
                </div>
              )}
            </div>
          )}

          <div className={`space-y-4 transition-opacity motion-reduce:transition-none ${loading ? 'opacity-60' : 'opacity-100'}`}>
          {reviews.length === 0 ? (
            <div className="bg-bg-surface border border-border-subtle p-8 rounded-sm text-center space-y-2">
              <p className="text-sm font-serif text-text-primary">
                {hasActiveFilters ? 'No Matching Reviews' : 'No Builder Reviews Yet'}
              </p>
              <p className="text-xs text-text-muted">
                {hasActiveFilters
                  ? 'No reviews match the selected star rating or category filter.'
                  : 'Be the first builder to share feedback on the Buildora curriculum or AI audits.'}
              </p>
              {hasActiveFilters && (
                <button
                  type="button"
                  onClick={handleClearFilters}
                  className="mt-2 inline-flex items-center gap-1.5 px-3 py-1.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-elevated text-[10px] uppercase tracking-wider text-text-secondary hover:text-accent-gold transition-colors cursor-pointer"
                >
                  <X className="w-3 h-3" />
                  <span>Reset Filters</span>
                </button>
              )}
            </div>
          ) : (
            reviews.map((rev) => (
              <FeedbackReviewCard
                key={rev.id}
                review={rev}
                interactive
                onDeleteReply={
                  isAdmin ? (reply) => handleDeleteReplyRequest(rev.id, reply) : undefined
                }
              >
                {isSignedIn && replyingToId === rev.id && (
                  <div className="mt-3 p-3 bg-bg-elevated border border-border-gold/60 rounded-sm space-y-2.5">
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        {isAdmin ? 'Reply as Buildora Team' : 'Add a Reply'}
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
                      placeholder={
                        isAdmin
                          ? 'Write an official reply as Buildora Team...'
                          : 'Write a reply to this review...'
                      }
                      aria-label={isAdmin ? 'Buildora Team reply' : 'Reply comment'}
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

                {rev.isOwner && editingReviewId === rev.id && (
                  <div className="mt-3 p-3 bg-bg-elevated border border-border-gold/60 rounded-sm space-y-3">
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold">
                        Edit Your Review
                      </span>
                      <span className="text-[10px] font-mono text-text-muted">
                        {editComment.length}/{MAX_REPLY_LENGTH}
                      </span>
                    </div>

                    <div className="flex flex-wrap items-center justify-between gap-3">
                      <div className="flex items-center gap-1" role="group" aria-label="Edit star rating">
                        {[1, 2, 3, 4, 5].map((num) => (
                          <button
                            key={num}
                            type="button"
                            onClick={() => setEditRating(num)}
                            aria-label={`Rate ${num} star${num === 1 ? '' : 's'}`}
                            aria-pressed={num <= editRating}
                            className="p-0.5 cursor-pointer"
                          >
                            <Star
                              className={`w-4 h-4 ${
                                num <= editRating
                                  ? 'fill-accent-gold text-accent-gold'
                                  : 'text-text-muted hover:text-accent-gold'
                              }`}
                            />
                          </button>
                        ))}
                      </div>

                      <select
                        value={editCategory}
                        onChange={(event) => setEditCategory(event.target.value as FeedbackCategory)}
                        aria-label="Edit review category"
                        className="bg-bg-surface border border-border-subtle px-2.5 py-1 text-xs text-text-primary rounded-sm focus:border-border-gold focus:outline-none transition-colors"
                      >
                        {FEEDBACK_CATEGORIES.map((cat) => (
                          <option key={cat} value={cat}>
                            {cat}
                          </option>
                        ))}
                      </select>
                    </div>

                    <textarea
                      rows={3}
                      maxLength={MAX_REPLY_LENGTH}
                      value={editComment}
                      onChange={(event) => setEditComment(event.target.value)}
                      placeholder="Update your review..."
                      aria-label="Edit review comment"
                      className="w-full bg-bg-surface border border-border-subtle px-3 py-2 text-xs text-text-primary placeholder:text-text-muted rounded-sm focus:border-border-gold focus:outline-none transition-colors leading-relaxed"
                    />

                    <div className="flex flex-wrap items-center justify-end gap-2">
                      <button
                        type="button"
                        disabled={editSubmitting}
                        onClick={() => setEditingReviewId(null)}
                        className="inline-flex items-center gap-1 px-3 py-1.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-surface text-[10px] uppercase tracking-wider text-text-secondary transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <X className="w-3 h-3" />
                        <span>Cancel</span>
                      </button>
                      <button
                        type="button"
                        disabled={editSubmitting || !editComment.trim()}
                        onClick={() => void handleSaveEdit(rev.id)}
                        className="inline-flex items-center gap-1 px-3.5 py-1.5 rounded-sm bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] text-[10px] uppercase tracking-wider font-semibold transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <span>{editSubmitting ? 'Saving...' : 'Save Changes'}</span>
                      </button>
                    </div>
                  </div>
                )}

                {isSignedIn && (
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
                      onClick={() => handleOpenReply(rev)}
                      className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-border-gold hover:text-accent-gold transition-colors disabled:opacity-50 cursor-pointer"
                    >
                      <MessageSquareReply className="w-3.5 h-3.5" />
                      <span>Reply</span>
                    </button>

                    {rev.isOwner && (
                      <button
                        type="button"
                        disabled={editSubmitting}
                        onClick={() => handleOpenEdit(rev)}
                        className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-border-gold hover:text-accent-gold transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <Pencil className="w-3.5 h-3.5" />
                        <span>Edit</span>
                      </button>
                    )}

                    {(isAdmin || rev.isOwner) && (
                      <button
                        type="button"
                        disabled={isDeleting && deleteTarget?.id === rev.id}
                        onClick={() => {
                          setDeleteScope(isAdmin ? 'admin' : 'owner');
                          setDeleteTarget({
                            id: rev.id,
                            type: 'feedback',
                            label: rev.isOwner ? 'your review' : `${rev.name}'s review`,
                          });
                        }}
                        className="ml-auto inline-flex items-center gap-1.5 px-2.5 py-1 rounded-sm border border-border-subtle bg-bg-elevated text-[10px] uppercase tracking-wider text-text-muted hover:border-rose-700/70 hover:text-rose-400 transition-colors disabled:opacity-50 cursor-pointer"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                        <span>Delete</span>
                      </button>
                    )}
                  </div>
                )}
              </FeedbackReviewCard>
            ))
          )}
          </div>

          {reviews.length > 0 && (
            <div className="flex flex-col items-center gap-3 pt-2">
              <p className="text-[11px] font-mono text-text-muted">
                Showing {reviews.length} of {data?.pagination?.total ?? reviews.length}{' '}
                {(data?.pagination?.total ?? reviews.length) === 1 ? 'review' : 'reviews'}
              </p>
              {data?.pagination?.hasMore && (
                <button
                  type="button"
                  disabled={loadingMore || loading}
                  onClick={() => void handleLoadMore()}
                  className="inline-flex items-center gap-2 px-5 py-2.5 rounded-sm border border-border-subtle hover:border-border-gold bg-bg-surface text-xs uppercase tracking-widest text-text-primary hover:text-accent-gold transition-colors disabled:opacity-50 cursor-pointer"
                >
                  <span>{loadingMore ? 'Loading More...' : 'Load More Reviews'}</span>
                </button>
              )}
            </div>
          )}
        </div>

        {/* Share Your Experience Form / Guest Sign-In CTA */}
        <div className="lg:col-span-5">
          {!isLoaded ? (
            <div className="h-64 bg-bg-surface border border-border-subtle rounded-sm animate-pulse lg:sticky lg:top-28" />
          ) : !isSignedIn ? (
            <div className="bg-bg-surface border border-border-subtle p-6 rounded-sm space-y-4 lg:sticky lg:top-28 text-center">
              <span className="text-[10px] uppercase tracking-widest text-accent-gold font-semibold block">
                Share Your Experience
              </span>
              <p className="font-serif text-lg text-text-primary">
                Sign In to Leave a Review
              </p>
              <p className="text-xs text-text-secondary font-light leading-relaxed">
                Browse verified builder reviews publicly, or sign in to share your feedback on the Buildora curriculum and AI code audits.
              </p>
              <Link
                href="/sign-in?redirect_url=/feedback"
                className="w-full inline-flex items-center justify-center gap-2 bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold py-3 text-xs uppercase tracking-widest rounded-sm transition-colors"
              >
                <LogIn className="w-3.5 h-3.5" />
                <span>Sign In to Post Review</span>
              </Link>
            </div>
          ) : (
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
          )}
        </div>
      </div>

      {isSignedIn && (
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
