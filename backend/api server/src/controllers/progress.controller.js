import { query, withTransaction } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

const MAX_REPO_URL_LENGTH = 500;
const MAX_LEARNINGS_LENGTH = 10000;

/**
 * Increments today's contribution count for the user's whole-year activity heatmap.
 */
export async function recordDailyContribution(client, userId) {
  await client.query(
    `INSERT INTO daily_visits (visit_date, visitor_key, user_id, activity_count, updated_at)
     VALUES (CURRENT_DATE, $1, $2, 1, NOW())
     ON CONFLICT (visit_date, visitor_key)
     DO UPDATE SET
       user_id = COALESCE(EXCLUDED.user_id, daily_visits.user_id),
       activity_count = daily_visits.activity_count + 1,
       updated_at = NOW()`,
    [`user:${userId}`, userId]
  );
}

/**
 * PATCH /api/progress/topics/:topicId
 * Toggles topic completion and/or bookmark status for the authenticated builder.
 */
export async function updateTopicProgress(req, res) {
  const topicId = typeof req.params.topicId === 'string' ? req.params.topicId.trim() : '';
  if (!topicId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'Topic ID is required.');
  }

  const hasCompleted = req.body?.completed !== undefined;
  const hasBookmarked = req.body?.bookmarked !== undefined;

  if (!hasCompleted && !hasBookmarked) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'At least one of "completed" or "bookmarked" boolean fields is required.'
    );
  }

  if (hasCompleted && typeof req.body.completed !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', '"completed" must be a boolean.');
  }

  if (hasBookmarked && typeof req.body.bookmarked !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', '"bookmarked" must be a boolean.');
  }

  const topicRes = await query(`SELECT id FROM curriculum_topics WHERE id = $1`, [topicId]);
  if (topicRes.rows.length === 0) {
    throw new AppError(404, 'TOPIC_NOT_FOUND', `Curriculum topic "${topicId}" not found.`);
  }

  const saved = await withTransaction(async (client) => {
    const existingRes = await client.query(
      `SELECT completed, bookmarked, completed_at
       FROM user_topic_progress
       WHERE user_id = $1 AND topic_id = $2`,
      [req.user.id, topicId]
    );
    const existing = existingRes.rows[0] || null;

    const nextCompleted = hasCompleted ? req.body.completed : (existing?.completed ?? false);
    const nextBookmarked = hasBookmarked ? req.body.bookmarked : (existing?.bookmarked ?? false);
    const nextCompletedAt = nextCompleted
      ? existing?.completed_at || new Date()
      : null;

    const { rows } = await client.query(
      `INSERT INTO user_topic_progress (user_id, topic_id, completed, bookmarked, completed_at, updated_at)
       VALUES ($1, $2, $3, $4, $5, NOW())
       ON CONFLICT (user_id, topic_id)
       DO UPDATE SET
         completed = EXCLUDED.completed,
         bookmarked = EXCLUDED.bookmarked,
         completed_at = EXCLUDED.completed_at,
         updated_at = NOW()
       RETURNING completed, bookmarked, completed_at`,
      [req.user.id, topicId, nextCompleted, nextBookmarked, nextCompletedAt]
    );

    if (nextCompleted && !existing?.completed) {
      await recordDailyContribution(client, req.user.id);
    }

    return rows[0];
  });

  return res.status(200).json({
    topicId,
    done: Boolean(saved.completed),
    starred: Boolean(saved.bookmarked),
    completedAt: saved.completed_at,
  });
}

/**
 * PATCH /api/progress/specs/:specId
 * Toggles checked state for a project expectation checklist item.
 */
export async function updateSpecCheck(req, res) {
  const specId = typeof req.params.specId === 'string' ? req.params.specId.trim() : '';
  if (!specId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'Spec ID is required.');
  }

  if (typeof req.body?.checked !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', '"checked" must be a boolean.');
  }

  const specRes = await query(`SELECT id FROM project_specs WHERE id = $1`, [specId]);
  if (specRes.rows.length === 0) {
    throw new AppError(404, 'SPEC_NOT_FOUND', `Project spec "${specId}" not found.`);
  }

  const checked = req.body.checked;

  const saved = await withTransaction(async (client) => {
    const existingRes = await client.query(
      `SELECT checked
       FROM user_spec_checks
       WHERE user_id = $1 AND spec_id = $2`,
      [req.user.id, specId]
    );
    const wasChecked = existingRes.rows[0]?.checked || false;

    const { rows } = await client.query(
      `INSERT INTO user_spec_checks (user_id, spec_id, checked, updated_at)
       VALUES ($1, $2, $3, NOW())
       ON CONFLICT (user_id, spec_id)
       DO UPDATE SET
         checked = EXCLUDED.checked,
         updated_at = NOW()
       RETURNING checked, updated_at`,
      [req.user.id, specId, checked]
    );

    if (checked && !wasChecked) {
      await recordDailyContribution(client, req.user.id);
    }

    return rows[0];
  });

  return res.status(200).json({
    specId,
    checked: Boolean(saved.checked),
    updatedAt: saved.updated_at,
  });
}

/**
 * PATCH /api/projects/:stepId/state
 * Persists selected implementation variant, draft repoUrl, and Key Architectural Learnings.
 */
export async function updateProjectState(req, res) {
  const stepId = typeof req.params.stepId === 'string' ? req.params.stepId.trim() : '';
  if (!stepId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'Step ID is required.');
  }

  const hasVariant = req.body?.selectedVariantId !== undefined;
  const hasRepoUrl = req.body?.repoUrl !== undefined;
  const hasLearnings = req.body?.learnings !== undefined;

  if (!hasVariant && !hasRepoUrl && !hasLearnings) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'Provide at least one of "selectedVariantId", "repoUrl", or "learnings".'
    );
  }

  const stepRes = await query(
    `SELECT id, is_project
     FROM curriculum_steps
     WHERE id = $1`,
    [stepId]
  );

  if (stepRes.rows.length === 0 || !stepRes.rows[0].is_project) {
    throw new AppError(404, 'PROJECT_STEP_NOT_FOUND', `Project step "${stepId}" not found.`);
  }

  let validatedVariantId;
  if (hasVariant) {
    if (typeof req.body.selectedVariantId !== 'string' || !req.body.selectedVariantId.trim()) {
      throw new AppError(400, 'VALIDATION_ERROR', '"selectedVariantId" must be a non-empty string.');
    }
    validatedVariantId = req.body.selectedVariantId.trim();

    const variantRes = await query(
      `SELECT id
       FROM project_variants
       WHERE id = $1 AND step_id = $2`,
      [validatedVariantId, stepId]
    );
    if (variantRes.rows.length === 0) {
      throw new AppError(
        400,
        'INVALID_VARIANT',
        `Variant "${validatedVariantId}" does not belong to project "${stepId}".`
      );
    }
  }

  let validatedRepoUrl;
  if (hasRepoUrl) {
    if (typeof req.body.repoUrl !== 'string') {
      throw new AppError(400, 'VALIDATION_ERROR', '"repoUrl" must be a string.');
    }
    validatedRepoUrl = req.body.repoUrl.trim();
    if (validatedRepoUrl.length > MAX_REPO_URL_LENGTH) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `"repoUrl" must be ${MAX_REPO_URL_LENGTH} characters or fewer.`
      );
    }
    if (validatedRepoUrl.length > 0) {
      let parsed;
      try {
        parsed = new URL(validatedRepoUrl);
      } catch {
        throw new AppError(400, 'VALIDATION_ERROR', '"repoUrl" must be a valid URL.');
      }
      if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') {
        throw new AppError(400, 'VALIDATION_ERROR', '"repoUrl" must use http or https.');
      }
    }
  }

  let validatedLearnings;
  if (hasLearnings) {
    if (typeof req.body.learnings !== 'string') {
      throw new AppError(400, 'VALIDATION_ERROR', '"learnings" must be a string.');
    }
    if (req.body.learnings.length > MAX_LEARNINGS_LENGTH) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `"learnings" must be ${MAX_LEARNINGS_LENGTH} characters or fewer.`
      );
    }
    validatedLearnings = req.body.learnings;
  }

  const saved = await withTransaction(async (client) => {
    const existingRes = await client.query(
      `SELECT selected_variant_id, repo_url, learnings
       FROM user_project_state
       WHERE user_id = $1 AND step_id = $2`,
      [req.user.id, stepId]
    );
    const existing = existingRes.rows[0] || null;

    const nextVariantId = hasVariant ? validatedVariantId : (existing?.selected_variant_id ?? null);
    const nextRepoUrl = hasRepoUrl ? validatedRepoUrl : (existing?.repo_url ?? '');
    const nextLearnings = hasLearnings ? validatedLearnings : (existing?.learnings ?? '');

    const { rows } = await client.query(
      `INSERT INTO user_project_state (user_id, step_id, selected_variant_id, repo_url, learnings, updated_at)
       VALUES ($1, $2, $3, $4, $5, NOW())
       ON CONFLICT (user_id, step_id)
       DO UPDATE SET
         selected_variant_id = EXCLUDED.selected_variant_id,
         repo_url = EXCLUDED.repo_url,
         learnings = EXCLUDED.learnings,
         updated_at = NOW()
       RETURNING selected_variant_id, repo_url, learnings, updated_at`,
      [req.user.id, stepId, nextVariantId, nextRepoUrl, nextLearnings]
    );

    return rows[0];
  });

  return res.status(200).json({
    stepId,
    selectedVariantId: saved.selected_variant_id,
    repoUrl: saved.repo_url,
    projectLearnings: saved.learnings,
    updatedAt: saved.updated_at,
  });
}
