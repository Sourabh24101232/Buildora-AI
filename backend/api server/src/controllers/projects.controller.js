import { query, withTransaction } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';
import { requestProjectAudit } from '../services/aiClient.js';
import { recordDailyContribution } from './progress.controller.js';

const MAX_REPO_URL_LENGTH = 500;
const GITHUB_REPO_PATH_RE = /^\/([A-Za-z0-9_.-]+)\/([A-Za-z0-9_.-]+?)(?:\.git)?\/?$/;

export function parseAndValidateGitHubUrl(rawUrl) {
  if (typeof rawUrl !== 'string' || !rawUrl.trim()) {
    throw new AppError(400, 'INVALID_GITHUB_URL', 'A public GitHub repository URL is required.');
  }

  const trimmed = rawUrl.trim();
  if (trimmed.length > MAX_REPO_URL_LENGTH) {
    throw new AppError(
      400,
      'INVALID_GITHUB_URL',
      `Repository URL must be ${MAX_REPO_URL_LENGTH} characters or fewer.`
    );
  }

  let parsed;
  try {
    parsed = new URL(trimmed);
  } catch {
    throw new AppError(
      400,
      'INVALID_GITHUB_URL',
      'Invalid URL format. Provide a valid https://github.com/<owner>/<repo> URL.'
    );
  }

  const host = parsed.hostname.toLowerCase();
  if (parsed.protocol !== 'https:' || (host !== 'github.com' && host !== 'www.github.com')) {
    throw new AppError(
      400,
      'INVALID_GITHUB_URL',
      'Repository URL must use https://github.com/<owner>/<repo>.'
    );
  }

  const match = GITHUB_REPO_PATH_RE.exec(parsed.pathname);
  if (!match) {
    throw new AppError(
      400,
      'INVALID_GITHUB_URL',
      'Repository URL must point to a repository root: https://github.com/<owner>/<repo>.'
    );
  }

  const [, owner, repo] = match;
  return `https://github.com/${owner}/${repo}`;
}

async function findProjectStepOrThrow(stepId) {
  const cleanId = typeof stepId === 'string' ? stepId.trim() : '';
  if (!cleanId) {
    throw new AppError(400, 'VALIDATION_ERROR', 'Project step ID is required.');
  }

  const { rows } = await query(
    `SELECT id, title, is_project
     FROM curriculum_steps
     WHERE id = $1`,
    [cleanId]
  );

  if (rows.length === 0 || !rows[0].is_project) {
    throw new AppError(404, 'PROJECT_STEP_NOT_FOUND', `Project milestone "${cleanId}" not found.`);
  }

  return rows[0];
}

async function resolveProjectVariant(userId, stepId, requestedVariantId) {
  if (requestedVariantId !== undefined) {
    if (typeof requestedVariantId !== 'string' || !requestedVariantId.trim()) {
      throw new AppError(400, 'INVALID_VARIANT', 'variantId must be a non-empty string.');
    }
    const { rows } = await query(
      `SELECT id, title, difficulty
       FROM project_variants
       WHERE id = $1 AND step_id = $2`,
      [requestedVariantId.trim(), stepId]
    );
    if (rows.length === 0) {
      throw new AppError(400, 'INVALID_VARIANT', 'Selected variant does not belong to this project.');
    }
    return rows[0];
  }

  const stateRes = await query(
    `SELECT pv.id, pv.title, pv.difficulty
     FROM user_project_state ups
     JOIN project_variants pv ON pv.id = ups.selected_variant_id
     WHERE ups.user_id = $1 AND ups.step_id = $2 AND pv.step_id = $2`,
    [userId, stepId]
  );
  if (stateRes.rows.length > 0) {
    return stateRes.rows[0];
  }

  const fallbackRes = await query(
    `SELECT id, title, difficulty
     FROM project_variants
     WHERE step_id = $1
     ORDER BY order_index ASC, id ASC
     LIMIT 1`,
    [stepId]
  );
  if (fallbackRes.rows.length === 0) {
    throw new AppError(400, 'INVALID_VARIANT', 'No implementation variants configured for this project.');
  }
  return fallbackRes.rows[0];
}

/**
 * POST /api/projects/:stepId/audit
 * Validates GitHub URL, loads variant specs from PostgreSQL, calls FastAPI audit chain,
 * computes score delta, and persists audit results in project_audits.
 */
export async function auditProjectRepo(req, res) {
  const step = await findProjectStepOrThrow(req.params.stepId);
  const repoUrl = parseAndValidateGitHubUrl(req.body?.repoUrl);
  const variant = await resolveProjectVariant(req.user.id, step.id, req.body?.variantId);

  const specsRes = await query(
    `SELECT label
     FROM project_specs
     WHERE variant_id = $1
     ORDER BY order_index ASC, id ASC`,
    [variant.id]
  );
  const specs = specsRes.rows.map((r) => r.label);

  const aiResult = await requestProjectAudit({
    stepTitle: step.title,
    variantTitle: variant.title,
    difficulty: variant.difficulty,
    repoUrl,
    specs,
  });

  const rawScore = Number(aiResult?.overall_score ?? aiResult?.overallScore ?? 0);
  const overallScore = Math.max(0, Math.min(100, Math.round(rawScore)));
  const categoryScores = aiResult?.categories ?? aiResult?.category_scores ?? [];
  const tips = Array.isArray(aiResult?.tips) ? aiResult.tips : [];
  const summary = typeof aiResult?.summary === 'string' ? aiResult.summary : '';

  const savedAudit = await withTransaction(async (client) => {
    const prevRes = await client.query(
      `SELECT overall_score, is_showcased
       FROM project_audits
       WHERE user_id = $1 AND step_id = $2
       ORDER BY created_at DESC
       LIMIT 1`,
      [req.user.id, step.id]
    );
    const prev = prevRes.rows[0] || null;
    const scoreDelta = prev ? overallScore - prev.overall_score : 0;
    const keepShowcased = Boolean(prev?.is_showcased) && overallScore >= 90;

    const insertRes = await client.query(
      `INSERT INTO project_audits (
         user_id, step_id, variant_id, repo_url, overall_score, score_delta,
         category_scores, tips, summary, is_showcased
       )
       VALUES ($1, $2, $3, $4, $5, $6, $7::jsonb, $8::jsonb, $9, $10)
       RETURNING id, step_id, variant_id, repo_url, overall_score, score_delta,
                 category_scores, tips, summary, is_showcased, created_at`,
      [
        req.user.id,
        step.id,
        variant.id,
        repoUrl,
        overallScore,
        scoreDelta,
        JSON.stringify(categoryScores),
        JSON.stringify(tips),
        summary,
        keepShowcased,
      ]
    );

    await client.query(
      `INSERT INTO user_project_state (user_id, step_id, selected_variant_id, repo_url, updated_at)
       VALUES ($1, $2, $3, $4, NOW())
       ON CONFLICT (user_id, step_id)
       DO UPDATE SET
         selected_variant_id = EXCLUDED.selected_variant_id,
         repo_url = EXCLUDED.repo_url,
         updated_at = NOW()`,
      [req.user.id, step.id, variant.id, repoUrl]
    );

    await recordDailyContribution(client, req.user.id);

    return insertRes.rows[0];
  });

  return res.status(201).json({
    id: savedAudit.id,
    stepId: savedAudit.step_id,
    variantId: savedAudit.variant_id,
    repoUrl: savedAudit.repo_url,
    overallScore: savedAudit.overall_score,
    scoreDelta: savedAudit.score_delta,
    categoryScores: savedAudit.category_scores,
    tips: savedAudit.tips,
    summary: savedAudit.summary,
    isShowcased: Boolean(savedAudit.is_showcased),
    createdAt: savedAudit.created_at,
  });
}

/**
 * PATCH /api/projects/:stepId/showcase
 * Opts a builder's audited repository into the Hall of Craftsmanship (enforces score >= 90).
 */
export async function toggleShowcaseProject(req, res) {
  const step = await findProjectStepOrThrow(req.params.stepId);

  if (typeof req.body?.showcased !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', '"showcased" must be a boolean.');
  }
  const showcased = req.body.showcased;

  const latestRes = await query(
    `SELECT id, overall_score
     FROM project_audits
     WHERE user_id = $1 AND step_id = $2
     ORDER BY created_at DESC
     LIMIT 1`,
    [req.user.id, step.id]
  );

  if (latestRes.rows.length === 0) {
    throw new AppError(
      404,
      'AUDIT_NOT_FOUND',
      'Complete an AI repository audit before toggling Hall of Craftsmanship showcase.'
    );
  }

  const latest = latestRes.rows[0];
  if (showcased && latest.overall_score < 90) {
    throw new AppError(
      403,
      'SCORE_TOO_LOW',
      'An AI Audit score of 90 or higher is required to showcase in the Hall of Craftsmanship.'
    );
  }

  const updateRes = await query(
    `UPDATE project_audits
     SET is_showcased = $1
     WHERE id = $2
     RETURNING id, step_id, is_showcased, overall_score`,
    [showcased, latest.id]
  );

  const updated = updateRes.rows[0];
  return res.status(200).json({
    auditId: updated.id,
    stepId: updated.step_id,
    isShowcased: Boolean(updated.is_showcased),
    overallScore: updated.overall_score,
  });
}

/**
 * GET /api/projects/:stepId/hall-of-craftsmanship
 * Lists top peer builds (score >= 90 and opted-in) for a project milestone.
 */
export async function getHallOfCraftsmanship(req, res) {
  const step = await findProjectStepOrThrow(req.params.stepId);
  const currentUserId = req.user?.id || null;

  const { rows } = await query(
    `SELECT *
     FROM (
       SELECT DISTINCT ON (pa.user_id)
         pa.id,
         pa.user_id,
         pa.repo_url,
         pa.overall_score,
         pa.category_scores,
         pa.summary,
         pa.created_at,
         u.username,
         u.avatar_url,
         u.github_handle,
         pv.title AS variant_title,
         pv.difficulty AS variant_difficulty,
         ups.learnings
       FROM project_audits pa
       JOIN users u ON u.id = pa.user_id
       LEFT JOIN project_variants pv ON pv.id = pa.variant_id
       LEFT JOIN user_project_state ups ON ups.user_id = pa.user_id AND ups.step_id = pa.step_id
       WHERE pa.step_id = $1
         AND pa.is_showcased = TRUE
         AND pa.overall_score >= 90
       ORDER BY pa.user_id, pa.created_at DESC
     ) latest_showcased
     ORDER BY overall_score DESC, created_at DESC
     LIMIT 50`,
    [step.id]
  );

  const entries = rows.map((r) => ({
    id: r.id,
    builder: r.username,
    avatarUrl: r.avatar_url,
    githubHandle: r.github_handle,
    track: r.variant_title || 'Project Track',
    difficulty: r.variant_difficulty || 'Intermediate',
    score: r.overall_score,
    repoUrl: r.repo_url,
    highlight:
      (r.learnings && r.learnings.trim()) ||
      r.summary ||
      'Verified >= 90 AI Craftsmanship Score.',
    categoryScores: r.category_scores,
    isCurrentUser: currentUserId !== null && r.user_id === currentUserId,
    createdAt: r.created_at,
  }));

  return res.status(200).json({
    stepId: step.id,
    entries,
  });
}

/**
 * GET /api/projects/:stepId/audits
 * Returns the authenticated builder's audit attempt history for a project milestone (newest first).
 */
export async function getProjectAuditHistory(req, res) {
  const step = await findProjectStepOrThrow(req.params.stepId);

  const { rows } = await query(
    `SELECT
       pa.id,
       pa.step_id,
       pa.variant_id,
       pv.title AS variant_title,
       pv.difficulty AS variant_difficulty,
       pa.repo_url,
       pa.overall_score,
       pa.score_delta,
       pa.category_scores,
       pa.tips,
       pa.summary,
       pa.is_showcased,
       pa.created_at
     FROM project_audits pa
     LEFT JOIN project_variants pv ON pv.id = pa.variant_id
     WHERE pa.user_id = $1 AND pa.step_id = $2
     ORDER BY pa.created_at DESC
     LIMIT 50`,
    [req.user.id, step.id]
  );

  const audits = rows.map((r) => ({
    id: r.id,
    stepId: r.step_id,
    variantId: r.variant_id,
    variantTitle: r.variant_title || undefined,
    variantDifficulty: r.variant_difficulty || undefined,
    repoUrl: r.repo_url,
    overallScore: r.overall_score,
    scoreDelta: r.score_delta,
    categoryScores: Array.isArray(r.category_scores) ? r.category_scores : [],
    tips: Array.isArray(r.tips) ? r.tips : [],
    summary: r.summary || '',
    isShowcased: Boolean(r.is_showcased),
    createdAt: r.created_at,
  }));

  return res.status(200).json({
    stepId: step.id,
    audits,
  });
}
