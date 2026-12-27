import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

const MAX_PERSONAL_NOTE_LENGTH = 50000;

async function findTopicOrThrow(topicId) {
  const cleanId = typeof topicId === 'string' ? topicId.trim() : '';
  if (!cleanId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'Topic ID is required.');
  }

  const { rows } = await query(
    `SELECT id, title, platform_notes, content_format, last_verified_at
     FROM curriculum_topics
     WHERE id = $1`,
    [cleanId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'TOPIC_NOT_FOUND', `Curriculum topic "${cleanId}" not found.`);
  }

  return rows[0];
}

/**
 * GET /api/topics/:topicId/notes
 * Lazily fetches platform_notes and personal_notes for a single expanded topic.
 */
export async function getTopicNotes(req, res) {
  const topic = await findTopicOrThrow(req.params.topicId);
  const userId = req.user?.id || null;

  let personalNotes = topic.platform_notes;
  let isCustomized = false;
  let updatedAt = null;

  if (userId) {
    const { rows } = await query(
      `SELECT content, updated_at
       FROM user_personal_notes
       WHERE user_id = $1 AND topic_id = $2`,
      [userId, topic.id]
    );

    if (rows.length > 0) {
      personalNotes = rows[0].content;
      isCustomized = rows[0].content !== topic.platform_notes;
      updatedAt = rows[0].updated_at;
    }
  }

  return res.status(200).json({
    topicId: topic.id,
    title: topic.title,
    platformNotes: topic.platform_notes,
    contentFormat: topic.content_format || 'plain',
    lastVerifiedAt: topic.last_verified_at || null,
    personalNotes,
    isCustomized,
    updatedAt,
  });
}

/**
 * PUT /api/topics/:topicId/notes
 * Saves the signed-in builder's customized personal notes for a topic.
 */
export async function updateTopicPersonalNotes(req, res) {
  const content = req.body?.content;

  if (typeof content !== 'string') {
    throw new AppError(400, 'VALIDATION_ERROR', 'content must be a string.');
  }

  if (content.length > MAX_PERSONAL_NOTE_LENGTH) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `Personal notes must be ${MAX_PERSONAL_NOTE_LENGTH} characters or fewer.`
    );
  }

  const topic = await findTopicOrThrow(req.params.topicId);

  const { rows } = await query(
    `INSERT INTO user_personal_notes (user_id, topic_id, content, updated_at)
     VALUES ($1, $2, $3, NOW())
     ON CONFLICT (user_id, topic_id)
     DO UPDATE SET
       content = EXCLUDED.content,
       updated_at = NOW()
     RETURNING content, updated_at`,
    [req.user.id, topic.id, content]
  );

  const saved = rows[0];
  return res.status(200).json({
    topicId: topic.id,
    title: topic.title,
    platformNotes: topic.platform_notes,
    contentFormat: topic.content_format || 'plain',
    lastVerifiedAt: topic.last_verified_at || null,
    personalNotes: saved.content,
    isCustomized: saved.content !== topic.platform_notes,
    updatedAt: saved.updated_at,
  });
}

/**
 * DELETE /api/topics/:topicId/notes
 * Resets the builder's personal notes back to the official platform_notes default.
 */
export async function resetTopicPersonalNotes(req, res) {
  const topic = await findTopicOrThrow(req.params.topicId);

  await query(
    `DELETE FROM user_personal_notes
     WHERE user_id = $1 AND topic_id = $2`,
    [req.user.id, topic.id]
  );

  return res.status(200).json({
    topicId: topic.id,
    title: topic.title,
    platformNotes: topic.platform_notes,
    contentFormat: topic.content_format || 'plain',
    lastVerifiedAt: topic.last_verified_at || null,
    personalNotes: topic.platform_notes,
    isCustomized: false,
    updatedAt: null,
    reset: true,
  });
}
