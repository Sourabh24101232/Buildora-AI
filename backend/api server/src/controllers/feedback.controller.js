import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

const ALLOWED_CATEGORIES = new Set(['General', 'Bug', 'Curriculum', 'Feature Request']);
const SORT_ORDER_MAP = {
  newest: 'created_at DESC',
  highest: 'rating DESC, created_at DESC',
  liked: 'admin_liked DESC, created_at DESC',
};
const MAX_NAME_LENGTH = 100;
const MAX_ROLE_LENGTH = 100;
export const MAX_COMMENT_LENGTH = 2000;
const DEFAULT_PAGE_LIMIT = 12;
const MAX_PAGE_LIMIT = 50;

export const FEEDBACK_REVIEW_COLUMNS = `
  id, author_name, author_role, category, rating, comment,
  admin_liked, admin_liked_at, admin_reply, admin_replied_at, created_at
`;

export function mapReviewRow(r) {
  return {
    id: r.id,
    name: r.author_name,
    role: r.author_role,
    category: r.category,
    rating: r.rating,
    comment: r.comment,
    adminLiked: Boolean(r.admin_liked),
    adminLikedAt: r.admin_liked_at || null,
    adminReply: r.admin_reply || null,
    adminRepliedAt: r.admin_replied_at || null,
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
    conditions.push(`rating = $${params.length}`);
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
    conditions.push(`category = $${params.length}`);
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

  const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';
  const limitParamIndex = params.length + 1;
  const offsetParamIndex = params.length + 2;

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
       FROM feedback_submissions
       ${whereClause}`,
      params
    ),
    query(
      `SELECT ${FEEDBACK_REVIEW_COLUMNS}
       FROM feedback_submissions
       ${whereClause}
       ORDER BY ${orderBy}
       LIMIT $${limitParamIndex} OFFSET $${offsetParamIndex}`,
      [...params, limit, offset]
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

  const reviews = reviewsRes.rows.map(mapReviewRow);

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
    review: mapReviewRow(rows[0]),
  });
}
