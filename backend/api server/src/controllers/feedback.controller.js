import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

const ALLOWED_CATEGORIES = new Set(['General', 'Bug', 'Curriculum', 'Feature Request']);
const SORT_ORDER_MAP = {
  newest: 'fs.created_at DESC',
  highest: 'fs.rating DESC, fs.created_at DESC',
  liked: 'COALESCE(fl_stats.like_count, 0) DESC, fs.created_at DESC',
};
const MAX_NAME_LENGTH = 100;
const MAX_ROLE_LENGTH = 100;
export const MAX_COMMENT_LENGTH = 2000;
const DEFAULT_PAGE_LIMIT = 12;
const MAX_PAGE_LIMIT = 50;
const UUID_REGEX = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function requireFeedbackUuid(rawId, label = 'feedbackId') {
  const value = typeof rawId === 'string' ? rawId.trim() : '';
  if (!UUID_REGEX.test(value)) {
    throw new AppError(400, 'VALIDATION_ERROR', `${label} must be a valid UUID.`);
  }
  return value;
}

export const FEEDBACK_REVIEW_COLUMNS = `
  id, user_id, author_name, author_role, category, rating, comment,
  admin_liked, admin_liked_at, admin_reply, admin_replied_at, created_at
`;

export function mapReplyRow(r) {
  return {
    id: r.id,
    authorName: r.is_team_reply ? 'Buildora Team' : r.author_name,
    isTeamReply: Boolean(r.is_team_reply),
    content: r.content,
    createdAt: r.created_at,
  };
}

export function mapReviewRow(r, currentUserId = null, replies = []) {
  const latestTeamReply = [...replies].reverse().find((item) => item.isTeamReply) || null;
  return {
    id: r.id,
    name: r.author_name,
    role: r.author_role,
    category: r.category,
    rating: r.rating,
    comment: r.comment,
    likeCount: Number(r.like_count ?? (r.admin_liked ? 1 : 0)),
    likedByMe: Boolean(r.liked_by_me),
    adminLiked: Boolean(r.admin_liked),
    adminLikedAt: r.admin_liked_at || null,
    adminReply: latestTeamReply ? latestTeamReply.content : r.admin_reply || null,
    adminRepliedAt: latestTeamReply ? latestTeamReply.createdAt : r.admin_replied_at || null,
    replies,
    isOwner: Boolean(currentUserId && r.user_id && r.user_id === currentUserId),
    createdAt: r.created_at,
  };
}

/**
 * GET /api/feedback
 * Returns aggregate star rating summary (unfiltered), 5-star breakdown distribution,
 * and filtered/sorted reviews.
 */
export async function getFeedback(req, res, options = {}) {
  const defaultLimit = options.defaultLimit ?? DEFAULT_PAGE_LIMIT;
  const conditions = [];
  const params = [];

  if (req.query?.rating !== undefined && req.query.rating !== '') {
    const parsedRating = Number(req.query.rating);
    if (!Number.isInteger(parsedRating) || parsedRating < 1 || parsedRating > 5) {
      throw new AppError(400, 'VALIDATION_ERROR', 'rating filter must be an integer between 1 and 5.');
    }
    params.push(parsedRating);
    conditions.push(`fs.rating = $${params.length}`);
  }

  if (req.query?.category !== undefined && req.query.category !== '') {
    const rawCategory = String(req.query.category).trim();
    if (!ALLOWED_CATEGORIES.has(rawCategory)) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        'category filter must be one of General, Bug, Curriculum, or Feature Request.'
      );
    }
    params.push(rawCategory);
    conditions.push(`fs.category = $${params.length}`);
  }

  const rawSort =
    typeof req.query?.sort === 'string' && req.query.sort.trim()
      ? req.query.sort.trim().toLowerCase()
      : 'newest';
  const orderBy = SORT_ORDER_MAP[rawSort];
  if (!orderBy) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'sort must be one of newest, highest, or liked.'
    );
  }

  let limit = defaultLimit;
  if (req.query?.limit !== undefined && req.query.limit !== '') {
    const parsedLimit = Number(req.query.limit);
    if (!Number.isInteger(parsedLimit) || parsedLimit < 1 || parsedLimit > MAX_PAGE_LIMIT) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `limit must be an integer between 1 and ${MAX_PAGE_LIMIT}.`
      );
    }
    limit = parsedLimit;
  }

  let offset = 0;
  if (req.query?.offset !== undefined && req.query.offset !== '') {
    const parsedOffset = Number(req.query.offset);
    if (!Number.isInteger(parsedOffset) || parsedOffset < 0) {
      throw new AppError(400, 'VALIDATION_ERROR', 'offset must be a non-negative integer.');
    }
    offset = parsedOffset;
  }

  const currentUserId = req.user?.id || null;
  const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';
  const userParamIndex = params.length + 1;
  const limitParamIndex = params.length + 2;
  const offsetParamIndex = params.length + 3;

  const [statsRes, distRes, filteredCountRes, reviewsRes] = await Promise.all([
    query(
      `SELECT
         COUNT(*)::int AS total_reviews,
         COALESCE(ROUND(AVG(rating)::numeric, 1), 0)::float AS average_rating
       FROM feedback_submissions`
    ),
    query(
      `SELECT rating, COUNT(*)::int AS count
       FROM feedback_submissions
       GROUP BY rating`
    ),
    query(
      `SELECT COUNT(*)::int AS total
       FROM feedback_submissions fs
       ${whereClause}`,
      params
    ),
    query(
      `SELECT
         fs.id, fs.user_id, fs.author_name, fs.author_role, fs.category, fs.rating, fs.comment,
         fs.admin_liked_at, fs.admin_reply, fs.admin_replied_at, fs.created_at,
         COALESCE(fl_stats.like_count, 0)::int AS like_count,
         COALESCE(fl_stats.admin_liked, FALSE) AS admin_liked,
         COALESCE(fl_stats.liked_by_me, FALSE) AS liked_by_me
       FROM feedback_submissions fs
       LEFT JOIN (
         SELECT
           fl.feedback_id,
           COUNT(*)::int AS like_count,
           BOOL_OR(u.role = 'admin') AS admin_liked,
           BOOL_OR($${userParamIndex}::uuid IS NOT NULL AND fl.user_id = $${userParamIndex}::uuid) AS liked_by_me
         FROM feedback_likes fl
         LEFT JOIN users u ON u.id = fl.user_id
         GROUP BY fl.feedback_id
       ) fl_stats ON fl_stats.feedback_id = fs.id
       ${whereClause}
       ORDER BY ${orderBy}
       LIMIT $${limitParamIndex} OFFSET $${offsetParamIndex}`,
      [...params, currentUserId, limit, offset]
    ),
  ]);

  const totalReviews = statsRes.rows[0]?.total_reviews || 0;
  const averageRating = statsRes.rows[0]?.average_rating || 0;
  const filteredTotal = filteredCountRes.rows[0]?.total || 0;
  const countsMap = new Map(distRes.rows.map((r) => [r.rating, r.count]));

  const distribution = [5, 4, 3, 2, 1].map((stars) => {
    const count = countsMap.get(stars) || 0;
    const percentage = totalReviews > 0 ? Math.round((count / totalReviews) * 100) : 0;
    return { stars, count, percentage };
  });

  const reviewIds = reviewsRes.rows.map((r) => r.id);
  const repliesByFeedback = new Map();
  if (reviewIds.length > 0) {
    const repliesRes = await query(
      `SELECT id, feedback_id, author_name, is_team_reply, content, created_at
       FROM feedback_replies
       WHERE feedback_id = ANY($1::uuid[])
       ORDER BY created_at ASC`,
      [reviewIds]
    );
    for (const row of repliesRes.rows) {
      if (!repliesByFeedback.has(row.feedback_id)) {
        repliesByFeedback.set(row.feedback_id, []);
      }
      repliesByFeedback.get(row.feedback_id).push(mapReplyRow(row));
    }
  }

  const reviews = reviewsRes.rows.map((row) =>
    mapReviewRow(row, currentUserId, repliesByFeedback.get(row.id) || [])
  );

  return res.status(200).json({
    summary: {
      averageRating,
      totalReviews,
      distribution,
    },
    reviews,
    pagination: {
      total: filteredTotal,
      limit,
      offset,
      hasMore: offset + reviews.length < filteredTotal,
    },
  });
}

/**
 * POST /api/feedback
 * Validates and persists a builder's feedback review into feedback_submissions.
 */
export async function submitFeedback(req, res) {
  const rawRating = req.body?.rating;
  const rating = Number(rawRating);

  if (!Number.isInteger(rating) || rating < 1 || rating > 5) {
    throw new AppError(400, 'VALIDATION_ERROR', 'rating must be an integer between 1 and 5.');
  }

  const comment = typeof req.body?.comment === 'string' ? req.body.comment.trim() : '';
  if (!comment) {
    throw new AppError(400, 'VALIDATION_ERROR', 'comment is required.');
  }
  if (comment.length > MAX_COMMENT_LENGTH) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `comment must be ${MAX_COMMENT_LENGTH} characters or fewer.`
    );
  }

  const category =
    typeof req.body?.category === 'string' && req.body.category.trim()
      ? req.body.category.trim()
      : 'General';
  if (!ALLOWED_CATEGORIES.has(category)) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'category must be one of General, Bug, Curriculum, or Feature Request.'
    );
  }

  const rawName = typeof req.body?.authorName === 'string' ? req.body.authorName.trim() : '';
  const authorName = (rawName || req.user.username || 'Builder').slice(0, MAX_NAME_LENGTH);

  const rawRole = typeof req.body?.authorRole === 'string' ? req.body.authorRole.trim() : '';
  const authorRole = (rawRole || 'Software Builder').slice(0, MAX_ROLE_LENGTH);

  const { rows } = await query(
    `INSERT INTO feedback_submissions (user_id, author_name, author_role, category, rating, comment)
     VALUES ($1, $2, $3, $4, $5, $6)
     RETURNING ${FEEDBACK_REVIEW_COLUMNS}`,
    [req.user.id, authorName, authorRole, category, rating, comment]
  );

  return res.status(201).json({
    review: mapReviewRow(rows[0], req.user.id),
  });
}

/**
 * PATCH /api/feedback/:feedbackId
 * Lets the original author edit their own review's rating, category, or comment
 * without affecting Buildora Team likes or replies.
 */
export async function updateOwnFeedback(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  const existingRes = await query(
    `SELECT id, user_id, rating, category, comment
     FROM feedback_submissions
     WHERE id = $1::uuid`,
    [feedbackId]
  );

  if (existingRes.rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  const existing = existingRes.rows[0];
  if (!existing.user_id || existing.user_id !== req.user.id) {
    throw new AppError(403, 'FORBIDDEN', 'You can only edit your own feedback reviews.');
  }

  let rating = existing.rating;
  if (req.body?.rating !== undefined) {
    rating = Number(req.body.rating);
    if (!Number.isInteger(rating) || rating < 1 || rating > 5) {
      throw new AppError(400, 'VALIDATION_ERROR', 'rating must be an integer between 1 and 5.');
    }
  }

  let category = existing.category;
  if (req.body?.category !== undefined) {
    const rawCategory = typeof req.body.category === 'string' ? req.body.category.trim() : '';
    if (!ALLOWED_CATEGORIES.has(rawCategory)) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        'category must be one of General, Bug, Curriculum, or Feature Request.'
      );
    }
    category = rawCategory;
  }

  let comment = existing.comment;
  if (req.body?.comment !== undefined) {
    comment = typeof req.body.comment === 'string' ? req.body.comment.trim() : '';
    if (!comment) {
      throw new AppError(400, 'VALIDATION_ERROR', 'comment is required.');
    }
    if (comment.length > MAX_COMMENT_LENGTH) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `comment must be ${MAX_COMMENT_LENGTH} characters or fewer.`
      );
    }
  }

  const { rows } = await query(
    `UPDATE feedback_submissions
     SET rating = $1, category = $2, comment = $3
     WHERE id = $4::uuid AND user_id = $5::uuid
     RETURNING ${FEEDBACK_REVIEW_COLUMNS}`,
    [rating, category, comment, feedbackId, req.user.id]
  );

  return res.status(200).json({
    review: mapReviewRow(rows[0], req.user.id),
  });
}

/**
 * DELETE /api/feedback/:feedbackId
 * Lets the original author permanently delete their own review.
 */
export async function deleteOwnFeedback(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  const existingRes = await query(
    `SELECT id, user_id
     FROM feedback_submissions
     WHERE id = $1::uuid`,
    [feedbackId]
  );

  if (existingRes.rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  const existing = existingRes.rows[0];
  if (!existing.user_id || existing.user_id !== req.user.id) {
    throw new AppError(403, 'FORBIDDEN', 'You can only delete your own feedback reviews.');
  }

  await query(
    `DELETE FROM feedback_submissions WHERE id = $1::uuid AND user_id = $2::uuid`,
    [feedbackId, req.user.id]
  );

  return res.status(200).json({ deleted: true, feedbackId });
}

/**
 * PATCH /api/feedback/:feedbackId/like
 * Allows any signed-in user (admin or non-admin) to like/unlike a review.
 */
export async function toggleFeedbackLike(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  if (typeof req.body?.liked !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', 'liked must be a boolean.');
  }

  const existsRes = await query(
    `SELECT id FROM feedback_submissions WHERE id = $1::uuid`,
    [feedbackId]
  );
  if (existsRes.rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  if (req.body.liked) {
    await query(
      `INSERT INTO feedback_likes (feedback_id, user_id)
       VALUES ($1::uuid, $2::uuid)
       ON CONFLICT (feedback_id, user_id) DO NOTHING`,
      [feedbackId, req.user.id]
    );
  } else {
    await query(
      `DELETE FROM feedback_likes
       WHERE feedback_id = $1::uuid AND user_id = $2::uuid`,
      [feedbackId, req.user.id]
    );
  }

  const statsRes = await query(
    `SELECT
       COUNT(*)::int AS like_count,
       COALESCE(BOOL_OR(u.role = 'admin'), FALSE) AS admin_liked,
       COALESCE(BOOL_OR(fl.user_id = $2::uuid), FALSE) AS liked_by_me
     FROM feedback_likes fl
     LEFT JOIN users u ON u.id = fl.user_id
     WHERE fl.feedback_id = $1::uuid`,
    [feedbackId, req.user.id]
  );
  const stats = statsRes.rows[0] || { like_count: 0, admin_liked: false, liked_by_me: false };

  return res.status(200).json({
    reviewId: feedbackId,
    likeCount: stats.like_count,
    adminLiked: Boolean(stats.admin_liked),
    likedByMe: Boolean(stats.liked_by_me),
  });
}

/**
 * POST /api/feedback/:feedbackId/replies
 * Allows any signed-in user (admin or non-admin) to reply to a review.
 * Admin replies are posted as "Buildora Team".
 */
export async function createFeedbackReply(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  const content = typeof req.body?.content === 'string' ? req.body.content.trim() : '';
  if (!content) {
    throw new AppError(400, 'VALIDATION_ERROR', 'content is required.');
  }
  if (content.length > MAX_COMMENT_LENGTH) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `content must be ${MAX_COMMENT_LENGTH} characters or fewer.`
    );
  }

  const existsRes = await query(
    `SELECT id FROM feedback_submissions WHERE id = $1::uuid`,
    [feedbackId]
  );
  if (existsRes.rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  const isTeamReply = req.user.role === 'admin';
  const authorName = isTeamReply
    ? 'Buildora Team'
    : (req.user.username || 'Builder').slice(0, MAX_NAME_LENGTH);

  const { rows } = await query(
    `INSERT INTO feedback_replies (feedback_id, user_id, author_name, is_team_reply, content)
     VALUES ($1::uuid, $2::uuid, $3, $4::boolean, $5)
     RETURNING id, feedback_id, author_name, is_team_reply, content, created_at`,
    [feedbackId, req.user.id, authorName, isTeamReply, content]
  );

  return res.status(201).json({
    feedbackId,
    reply: mapReplyRow(rows[0]),
  });
}
