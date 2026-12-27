import crypto from 'node:crypto';
import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';
import { requestTopicMentor } from '../services/aiClient.js';

const MAX_PROMPT_LENGTH = 1000;

function computePromptHash(prompt, platformNotes) {
  const normalizedPrompt = prompt.trim().toLowerCase().replace(/\s+/g, ' ');
  const normalizedNotes = (platformNotes || '').trim();
  return crypto
    .createHash('sha256')
    .update(`${normalizedPrompt}\n---\n${normalizedNotes}`)
    .digest('hex');
}

/**
 * POST /api/ai/ask
 * Loads topic context from PostgreSQL, serves identical hits from ai_qa_cache,
 * and proxies cache misses to FastAPI POST /internal/ask.
 */
export async function askBuildoraAi(req, res) {
  const topicId = typeof req.body?.topicId === 'string' ? req.body.topicId.trim() : '';
  const prompt = typeof req.body?.prompt === 'string' ? req.body.prompt.trim() : '';

  if (!topicId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'topicId is required.');
  }

  if (!prompt) {
    throw new AppError(400, 'VALIDATION_ERROR', 'prompt is required.');
  }

  if (prompt.length > MAX_PROMPT_LENGTH) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `prompt must be ${MAX_PROMPT_LENGTH} characters or fewer.`
    );
  }

  const topicRes = await query(
    `SELECT id, title, platform_notes, ai_summary
     FROM curriculum_topics
     WHERE id = $1`,
    [topicId]
  );

  if (topicRes.rows.length === 0) {
    throw new AppError(404, 'TOPIC_NOT_FOUND', `Curriculum topic "${topicId}" not found.`);
  }

  const topic = topicRes.rows[0];
  const aiContext =
    (topic.ai_summary || '').trim() || (topic.platform_notes || '').slice(0, 3500);
  const promptHash = computePromptHash(prompt, aiContext);

  const cacheRes = await query(
    `SELECT response_text, model_name, created_at
     FROM ai_qa_cache
     WHERE topic_id = $1 AND prompt_hash = $2`,
    [topic.id, promptHash]
  );

  if (cacheRes.rows.length > 0) {
    const cachedRow = cacheRes.rows[0];
    return res.status(200).json({
      topicId: topic.id,
      topicTitle: topic.title,
      prompt,
      answer: cachedRow.response_text,
      model: cachedRow.model_name,
      cached: true,
    });
  }

  const aiResult = await requestTopicMentor({
    topicTitle: topic.title,
    platformNotes: aiContext,
    prompt,
  });

  await query(
    `INSERT INTO ai_qa_cache (topic_id, prompt_hash, prompt_text, response_text, model_name)
     VALUES ($1, $2, $3, $4, $5)
     ON CONFLICT (topic_id, prompt_hash) DO NOTHING`,
    [topic.id, promptHash, prompt, aiResult.answer, aiResult.model]
  );

  return res.status(200).json({
    topicId: topic.id,
    topicTitle: topic.title,
    prompt,
    answer: aiResult.answer,
    model: aiResult.model,
    cached: false,
  });
}
