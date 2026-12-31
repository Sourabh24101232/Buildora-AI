import crypto from 'node:crypto';
import { query, withTransaction } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';
import {
  createContributorUploadSignature,
  deleteCloudinaryAsset,
} from '../services/cloudinary.js';
import {
  FEEDBACK_REVIEW_COLUMNS,
  getFeedback,
  mapReviewRow,
  MAX_COMMENT_LENGTH,
} from './feedback.controller.js';

const UUID_REGEX = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function requireFeedbackUuid(rawId) {
  const feedbackId = typeof rawId === 'string' ? rawId.trim() : '';
  if (!UUID_REGEX.test(feedbackId)) {
    throw new AppError(400, 'VALIDATION_ERROR', 'feedbackId must be a valid UUID.');
  }
  return feedbackId;
}

const ALLOWED_DIFFICULTIES = new Set(['Beginner', 'Intermediate', 'Advanced']);
const ALLOWED_CONTENT_FORMATS = new Set(['plain', 'markdown']);
const ALLOWED_SOURCE_STATUSES = new Set(['draft', 'verified', 'gfg_aligned', 'no_gfg']);
const ALLOWED_SETTING_KEYS = new Set([
  'home_hero',
  'home_metrics',
  'home_reference_note',
  'workspace_header',
  'about_content',
  'contributors',
]);

function shortId(prefix) {
  return `${prefix}-${crypto.randomUUID().slice(0, 8)}`;
}

function stripHtmlAngleBrackets(value) {
  return String(value).replace(/<\/?([a-zA-Z0-9-]+)>/g, '$1');
}

function requireNonEmptyString(val, fieldName, maxLength = 500) {
  if (typeof val !== 'string' || !val.trim()) {
    throw new AppError(400, 'VALIDATION_ERROR', `${fieldName} is required.`);
  }
  const trimmed = val.trim();
  if (trimmed.length > maxLength) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `${fieldName} must be ${maxLength} characters or fewer.`
    );
  }
  return trimmed;
}

async function compactOrder(client, table, parentColumn = null, parentId = null) {
  const whereClause = parentColumn ? `WHERE ${parentColumn} = $1` : '';
  const params = parentColumn ? [parentId] : [];
  const { rows } = await client.query(
    `SELECT id FROM ${table} ${whereClause} ORDER BY order_index ASC, id ASC`,
    params
  );

  for (let i = 0; i < rows.length; i += 1) {
    await client.query(
      `UPDATE ${table} SET order_index = $1, updated_at = NOW() WHERE id = $2`,
      [i + 1, rows[i].id]
    );
  }
}

function groupBy(rows, keyName) {
  const map = new Map();
  for (const row of rows) {
    const key = row[keyName];
    if (!map.has(key)) map.set(key, []);
    map.get(key).push(row);
  }
  return map;
}

/**
 * GET /api/admin/curriculum
 * Returns full ordered curriculum including topic platform_notes for inline Admin editing.
 */
export async function getAdminCurriculum(_req, res) {
  const [stepsRes, chaptersRes, topicsRes, variantsRes, specsRes] = await Promise.all([
    query(
      `SELECT id, title, phase, is_project, platform_notes, order_index
       FROM curriculum_steps
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT id, step_id, title, order_index
       FROM curriculum_chapters
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT id, chapter_id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at, order_index
       FROM curriculum_topics
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT id, step_id, variant_key, title, difficulty, order_index
       FROM project_variants
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT id, variant_id, label, order_index
       FROM project_specs
       ORDER BY order_index ASC, id ASC`
    ),
  ]);

  const chaptersByStep = groupBy(chaptersRes.rows, 'step_id');
  const topicsByChapter = groupBy(topicsRes.rows, 'chapter_id');
  const variantsByStep = groupBy(variantsRes.rows, 'step_id');
  const specsByVariant = groupBy(specsRes.rows, 'variant_id');

  const steps = stepsRes.rows.map((stepRow) => {
    if (stepRow.is_project) {
      const choices = (variantsByStep.get(stepRow.id) || []).map((v) => ({
        id: v.id,
        variantKey: v.variant_key,
        title: v.title,
        difficulty: v.difficulty,
        orderIndex: v.order_index,
        expectations: (specsByVariant.get(v.id) || []).map((s) => ({
          id: s.id,
          label: s.label,
          orderIndex: s.order_index,
        })),
      }));

      return {
        id: stepRow.id,
        title: stepRow.title,
        phase: stepRow.phase,
        isProject: true,
        orderIndex: stepRow.order_index,
        platformNotes: stepRow.platform_notes || '',
        choices,
      };
    }

    const chapters = (chaptersByStep.get(stepRow.id) || []).map((ch) => ({
      id: ch.id,
      title: ch.title,
      orderIndex: ch.order_index,
      topics: (topicsByChapter.get(ch.id) || []).map((t) => ({
        id: t.id,
        title: t.title,
        difficulty: t.difficulty,
        platformNotes: t.platform_notes || '',
        contentFormat: t.content_format || 'plain',
        aiSummary: t.ai_summary || '',
        sourceStatus: t.source_status || 'draft',
        lastVerifiedAt: t.last_verified_at || null,
        orderIndex: t.order_index,
      })),
    }));

    return {
      id: stepRow.id,
      title: stepRow.title,
      phase: stepRow.phase,
      isProject: false,
      orderIndex: stepRow.order_index,
      chapters,
    };
  });

  return res.status(200).json({ steps });
}

/**
 * POST /api/admin/steps
 * Inserts a new Lecture Step or Project Step at `insertAt` (0-based index).
 */
export async function createStep(req, res) {
  const isProject = Boolean(req.body?.isProject);
  const rawPhase = req.body?.phase ?? 1;
  const phase = Number(rawPhase);

  if (!Number.isInteger(phase) || phase < 1 || phase > 4) {
    throw new AppError(400, 'VALIDATION_ERROR', 'phase must be an integer between 1 and 4.');
  }

  const result = await withTransaction(async (client) => {
    const countRes = await client.query(`SELECT COUNT(*)::int AS count FROM curriculum_steps`);
    const existingCount = countRes.rows[0].count;
    const rawInsertAt =
      req.body?.insertAt !== undefined ? Number(req.body.insertAt) : existingCount;

    if (!Number.isInteger(rawInsertAt) || rawInsertAt < 0 || rawInsertAt > existingCount) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `insertAt must be an integer between 0 and ${existingCount}.`
      );
    }

    const targetOrder = rawInsertAt + 1;
    const defaultTitle = isProject
      ? `Step ${targetOrder}: New Project Milestone`
      : `Step ${targetOrder}: New Curriculum Module`;
    const title =
      typeof req.body?.title === 'string' && req.body.title.trim()
        ? req.body.title.trim().slice(0, 300)
        : defaultTitle;

    await client.query(
      `UPDATE curriculum_steps
       SET order_index = order_index + 1, updated_at = NOW()
       WHERE order_index >= $1`,
      [targetOrder]
    );

    const stepId = shortId('step');
    await client.query(
      `INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index)
       VALUES ($1, $2, $3, $4, '', $5)`,
      [stepId, title, phase, isProject, targetOrder]
    );

    if (isProject) {
      const starterTracks = [
        { key: 'choice-1', title: 'Beginner Project Variant', difficulty: 'Beginner', order: 1 },
        { key: 'choice-2', title: 'Intermediate Project Variant', difficulty: 'Intermediate', order: 2 },
        { key: 'choice-3', title: 'Advanced Project Variant', difficulty: 'Advanced', order: 3 },
      ];
      for (const track of starterTracks) {
        const variantId = `${stepId}-${track.key}`;
        await client.query(
          `INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index)
           VALUES ($1, $2, $3, $4, $5, $6)`,
          [variantId, stepId, track.key, track.title, track.difficulty, track.order]
        );
        await client.query(
          `INSERT INTO project_specs (id, variant_id, label, order_index)
           VALUES ($1, $2, $3, 1)`,
          [shortId('spec'), variantId, 'Core architectural requirement — click edit icon to customize']
        );
      }
    } else {
      const chapterId = shortId('c');
      await client.query(
        `INSERT INTO curriculum_chapters (id, step_id, title, order_index)
         VALUES ($1, $2, $3, 1)`,
        [chapterId, stepId, 'Lec 1: Core Foundations & Architecture']
      );
      await client.query(
        `INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, order_index)
         VALUES ($1, $2, $3, 'Beginner', $4, 1)`,
        [
          shortId('t'),
          chapterId,
          'Foundational Concept & Best Practices',
          'Add official platform notes and architectural standards for this topic.',
        ]
      );
    }

    return { id: stepId, title, phase, isProject, orderIndex: targetOrder };
  });

  return res.status(201).json({ step: result });
}

/**
 * PATCH /api/admin/steps/:stepId
 */
export async function updateStep(req, res) {
  const stepId = requireNonEmptyString(req.params.stepId, 'stepId', 120);
  const existing = await query(`SELECT id, title, phase, platform_notes FROM curriculum_steps WHERE id = $1`, [stepId]);
  if (existing.rows.length === 0) {
    throw new AppError(404, 'STEP_NOT_FOUND', `Step "${stepId}" not found.`);
  }

  const curr = existing.rows[0];
  const title =
    req.body?.title !== undefined
      ? requireNonEmptyString(req.body.title, 'title', 300)
      : curr.title;

  let phase = curr.phase;
  if (req.body?.phase !== undefined) {
    phase = Number(req.body.phase);
    if (!Number.isInteger(phase) || phase < 1 || phase > 4) {
      throw new AppError(400, 'VALIDATION_ERROR', 'phase must be an integer between 1 and 4.');
    }
  }

  const platformNotes =
    req.body?.platformNotes !== undefined
      ? typeof req.body.platformNotes === 'string'
        ? req.body.platformNotes
        : (() => {
            throw new AppError(400, 'VALIDATION_ERROR', 'platformNotes must be a string.');
          })()
      : curr.platform_notes;

  const { rows } = await query(
    `UPDATE curriculum_steps
     SET title = $1, phase = $2, platform_notes = $3, updated_at = NOW()
     WHERE id = $4
     RETURNING id, title, phase, is_project, platform_notes, order_index`,
    [title, phase, platformNotes, stepId]
  );

  return res.status(200).json({ step: rows[0] });
}

/**
 * DELETE /api/admin/steps/:stepId
 */
export async function deleteStep(req, res) {
  const stepId = requireNonEmptyString(req.params.stepId, 'stepId', 120);

  await withTransaction(async (client) => {
    const delRes = await client.query(`DELETE FROM curriculum_steps WHERE id = $1 RETURNING id`, [stepId]);
    if (delRes.rows.length === 0) {
      throw new AppError(404, 'STEP_NOT_FOUND', `Step "${stepId}" not found.`);
    }
    await compactOrder(client, 'curriculum_steps');
  });

  return res.status(200).json({ deleted: true, stepId });
}

/**
 * POST /api/admin/steps/:stepId/chapters
 * Inserts a new Lecture/Chapter inside a non-project step at `insertAt`.
 */
export async function createChapter(req, res) {
  const stepId = requireNonEmptyString(req.params.stepId, 'stepId', 120);

  const chapter = await withTransaction(async (client) => {
    const stepRes = await client.query(
      `SELECT id, is_project FROM curriculum_steps WHERE id = $1`,
      [stepId]
    );
    if (stepRes.rows.length === 0 || stepRes.rows[0].is_project) {
      throw new AppError(404, 'STEP_NOT_FOUND', `Lecture step "${stepId}" not found.`);
    }

    const countRes = await client.query(
      `SELECT COUNT(*)::int AS count FROM curriculum_chapters WHERE step_id = $1`,
      [stepId]
    );
    const existingCount = countRes.rows[0].count;
    const rawInsertAt =
      req.body?.insertAt !== undefined ? Number(req.body.insertAt) : existingCount;

    if (!Number.isInteger(rawInsertAt) || rawInsertAt < 0 || rawInsertAt > existingCount) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        `insertAt must be an integer between 0 and ${existingCount}.`
      );
    }

    const targetOrder = rawInsertAt + 1;
    const title =
      typeof req.body?.title === 'string' && req.body.title.trim()
        ? req.body.title.trim().slice(0, 300)
        : `Lec ${targetOrder}: New Lecture Module`;

    await client.query(
      `UPDATE curriculum_chapters
       SET order_index = order_index + 1, updated_at = NOW()
       WHERE step_id = $1 AND order_index >= $2`,
      [stepId, targetOrder]
    );

    const chapterId = shortId('c');
    await client.query(
      `INSERT INTO curriculum_chapters (id, step_id, title, order_index)
       VALUES ($1, $2, $3, $4)`,
      [chapterId, stepId, title, targetOrder]
    );

    await client.query(
      `INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, order_index)
       VALUES ($1, $2, $3, 'Beginner', $4, 1)`,
      [
        shortId('t'),
        chapterId,
        'New Lecture Topic — Click Edit Icon to Rename',
        'Add official platform notes and architectural standards for this topic.',
      ]
    );

    return { id: chapterId, stepId, title, orderIndex: targetOrder };
  });

  return res.status(201).json({ chapter });
}

/**
 * PATCH /api/admin/chapters/:chapterId
 */
export async function updateChapter(req, res) {
  const chapterId = requireNonEmptyString(req.params.chapterId, 'chapterId', 120);
  const title = requireNonEmptyString(req.body?.title, 'title', 300);

  const { rows } = await query(
    `UPDATE curriculum_chapters
     SET title = $1, updated_at = NOW()
     WHERE id = $2
     RETURNING id, step_id, title, order_index`,
    [title, chapterId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'CHAPTER_NOT_FOUND', `Lecture "${chapterId}" not found.`);
  }

  return res.status(200).json({ chapter: rows[0] });
}

/**
 * DELETE /api/admin/chapters/:chapterId
 */
export async function deleteChapter(req, res) {
  const chapterId = requireNonEmptyString(req.params.chapterId, 'chapterId', 120);

  await withTransaction(async (client) => {
    const delRes = await client.query(
      `DELETE FROM curriculum_chapters WHERE id = $1 RETURNING id, step_id`,
      [chapterId]
    );
    if (delRes.rows.length === 0) {
      throw new AppError(404, 'CHAPTER_NOT_FOUND', `Lecture "${chapterId}" not found.`);
    }
    await compactOrder(client, 'curriculum_chapters', 'step_id', delRes.rows[0].step_id);
  });

  return res.status(200).json({ deleted: true, chapterId });
}

/**
 * POST /api/admin/chapters/:chapterId/topics
 */
export async function createTopic(req, res) {
  const chapterId = requireNonEmptyString(req.params.chapterId, 'chapterId', 120);

  const topic = await withTransaction(async (client) => {
    const chRes = await client.query(`SELECT id FROM curriculum_chapters WHERE id = $1`, [chapterId]);
    if (chRes.rows.length === 0) {
      throw new AppError(404, 'CHAPTER_NOT_FOUND', `Lecture "${chapterId}" not found.`);
    }

    const maxRes = await client.query(
      `SELECT COALESCE(MAX(order_index), 0)::int AS max_order
       FROM curriculum_topics
       WHERE chapter_id = $1`,
      [chapterId]
    );
    const nextOrder = maxRes.rows[0].max_order + 1;

    const title =
      typeof req.body?.title === 'string' && req.body.title.trim()
        ? req.body.title.trim().slice(0, 300)
        : 'New Subtopic — Click Edit Icon to Customize';

    const difficulty =
      typeof req.body?.difficulty === 'string' && ALLOWED_DIFFICULTIES.has(req.body.difficulty)
        ? req.body.difficulty
        : 'Beginner';

    const platformNotes =
      typeof req.body?.platformNotes === 'string'
        ? req.body.platformNotes
        : 'Add official platform reference notes for this topic.';

    const topicId = shortId('t');
    const { rows } = await client.query(
      `INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, order_index)
       VALUES ($1, $2, $3, $4, $5, $6)
       RETURNING id, chapter_id, title, difficulty, platform_notes, order_index`,
      [topicId, chapterId, title, difficulty, platformNotes, nextOrder]
    );

    return rows[0];
  });

  return res.status(201).json({
    topic: {
      id: topic.id,
      chapterId: topic.chapter_id,
      title: topic.title,
      difficulty: topic.difficulty,
      platformNotes: topic.platform_notes,
      orderIndex: topic.order_index,
    },
  });
}

/**
 * PATCH /api/admin/topics/:topicId
 */
export async function updateTopic(req, res) {
  const topicId = requireNonEmptyString(req.params.topicId, 'topicId', 120);
  const existing = await query(
    `SELECT id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at
     FROM curriculum_topics
     WHERE id = $1`,
    [topicId]
  );

  if (existing.rows.length === 0) {
    throw new AppError(404, 'TOPIC_NOT_FOUND', `Topic "${topicId}" not found.`);
  }

  const curr = existing.rows[0];
  const title =
    req.body?.title !== undefined
      ? requireNonEmptyString(req.body.title, 'title', 300)
      : curr.title;

  let difficulty = curr.difficulty;
  if (req.body?.difficulty !== undefined) {
    if (!ALLOWED_DIFFICULTIES.has(req.body.difficulty)) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        'difficulty must be Beginner, Intermediate, or Advanced.'
      );
    }
    difficulty = req.body.difficulty;
  }

  const platformNotes =
    req.body?.platformNotes !== undefined
      ? typeof req.body.platformNotes === 'string'
        ? req.body.platformNotes
        : (() => {
            throw new AppError(400, 'VALIDATION_ERROR', 'platformNotes must be a string.');
          })()
      : curr.platform_notes;

  let contentFormat = curr.content_format || 'plain';
  if (req.body?.contentFormat !== undefined) {
    if (!ALLOWED_CONTENT_FORMATS.has(req.body.contentFormat)) {
      throw new AppError(400, 'VALIDATION_ERROR', 'contentFormat must be plain or markdown.');
    }
    contentFormat = req.body.contentFormat;
  }

  const aiSummary =
    req.body?.aiSummary !== undefined
      ? typeof req.body.aiSummary === 'string'
        ? req.body.aiSummary
        : (() => {
            throw new AppError(400, 'VALIDATION_ERROR', 'aiSummary must be a string.');
          })()
      : curr.ai_summary || '';

  let sourceStatus = curr.source_status || 'draft';
  if (req.body?.sourceStatus !== undefined) {
    if (!ALLOWED_SOURCE_STATUSES.has(req.body.sourceStatus)) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        'sourceStatus must be draft, verified, gfg_aligned, or no_gfg.'
      );
    }
    sourceStatus = req.body.sourceStatus;
  }

  const shouldStampVerified =
    req.body?.sourceStatus !== undefined &&
    (sourceStatus === 'verified' || sourceStatus === 'gfg_aligned') &&
    sourceStatus !== curr.source_status;

  const { rows } = await query(
    `UPDATE curriculum_topics
     SET title = $1,
         difficulty = $2,
         platform_notes = $3,
         content_format = $4,
         ai_summary = $5,
         source_status = $6,
         last_verified_at = CASE WHEN $7 THEN NOW() ELSE last_verified_at END,
         updated_at = NOW()
     WHERE id = $8
     RETURNING id, chapter_id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at, order_index`,
    [title, difficulty, platformNotes, contentFormat, aiSummary, sourceStatus, shouldStampVerified, topicId]
  );

  const notesChanged = req.body?.platformNotes !== undefined && platformNotes !== curr.platform_notes;
  const summaryChanged = req.body?.aiSummary !== undefined && aiSummary !== (curr.ai_summary || '');
  if (notesChanged || summaryChanged) {
    await query(`DELETE FROM ai_qa_cache WHERE topic_id = $1`, [topicId]);
  }

  const saved = rows[0];
  return res.status(200).json({
    topic: {
      id: saved.id,
      chapterId: saved.chapter_id,
      title: saved.title,
      difficulty: saved.difficulty,
      platformNotes: saved.platform_notes,
      contentFormat: saved.content_format || 'plain',
      aiSummary: saved.ai_summary || '',
      sourceStatus: saved.source_status || 'draft',
      lastVerifiedAt: saved.last_verified_at || null,
      orderIndex: saved.order_index,
    },
  });
}

/**
 * DELETE /api/admin/topics/:topicId
 */
export async function deleteTopic(req, res) {
  const topicId = requireNonEmptyString(req.params.topicId, 'topicId', 120);

  await withTransaction(async (client) => {
    const delRes = await client.query(
      `DELETE FROM curriculum_topics WHERE id = $1 RETURNING id, chapter_id`,
      [topicId]
    );
    if (delRes.rows.length === 0) {
      throw new AppError(404, 'TOPIC_NOT_FOUND', `Topic "${topicId}" not found.`);
    }
    await compactOrder(client, 'curriculum_topics', 'chapter_id', delRes.rows[0].chapter_id);
  });

  return res.status(200).json({ deleted: true, topicId });
}

/**
 * PATCH /api/admin/variants/:variantId
 */
export async function updateVariant(req, res) {
  const variantId = requireNonEmptyString(req.params.variantId, 'variantId', 120);
  const existing = await query(`SELECT id, title, difficulty FROM project_variants WHERE id = $1`, [variantId]);
  if (existing.rows.length === 0) {
    throw new AppError(404, 'VARIANT_NOT_FOUND', `Variant "${variantId}" not found.`);
  }

  const curr = existing.rows[0];
  const title =
    req.body?.title !== undefined
      ? requireNonEmptyString(req.body.title, 'title', 300)
      : curr.title;

  let difficulty = curr.difficulty;
  if (req.body?.difficulty !== undefined) {
    if (!ALLOWED_DIFFICULTIES.has(req.body.difficulty)) {
      throw new AppError(
        400,
        'VALIDATION_ERROR',
        'difficulty must be Beginner, Intermediate, or Advanced.'
      );
    }
    difficulty = req.body.difficulty;
  }

  const { rows } = await query(
    `UPDATE project_variants
     SET title = $1, difficulty = $2, updated_at = NOW()
     WHERE id = $3
     RETURNING id, step_id, variant_key, title, difficulty, order_index`,
    [title, difficulty, variantId]
  );

  return res.status(200).json({ variant: rows[0] });
}

/**
 * POST /api/admin/variants/:variantId/specs
 */
export async function createSpec(req, res) {
  const variantId = requireNonEmptyString(req.params.variantId, 'variantId', 120);
  const rawLabel =
    typeof req.body?.label === 'string' && req.body.label.trim()
      ? req.body.label.trim()
      : 'New project requirement — click edit icon to customize';
  const label = stripHtmlAngleBrackets(rawLabel).slice(0, 500);

  const spec = await withTransaction(async (client) => {
    const vRes = await client.query(`SELECT id FROM project_variants WHERE id = $1`, [variantId]);
    if (vRes.rows.length === 0) {
      throw new AppError(404, 'VARIANT_NOT_FOUND', `Variant "${variantId}" not found.`);
    }

    const maxRes = await client.query(
      `SELECT COALESCE(MAX(order_index), 0)::int AS max_order
       FROM project_specs
       WHERE variant_id = $1`,
      [variantId]
    );
    const nextOrder = maxRes.rows[0].max_order + 1;

    const { rows } = await client.query(
      `INSERT INTO project_specs (id, variant_id, label, order_index)
       VALUES ($1, $2, $3, $4)
       RETURNING id, variant_id, label, order_index`,
      [shortId('spec'), variantId, label, nextOrder]
    );
    return rows[0];
  });

  return res.status(201).json({ spec });
}

/**
 * PATCH /api/admin/specs/:specId
 */
export async function updateSpec(req, res) {
  const specId = requireNonEmptyString(req.params.specId, 'specId', 120);
  const rawLabel = requireNonEmptyString(req.body?.label, 'label', 500);
  const label = stripHtmlAngleBrackets(rawLabel);

  const { rows } = await query(
    `UPDATE project_specs
     SET label = $1, updated_at = NOW()
     WHERE id = $2
     RETURNING id, variant_id, label, order_index`,
    [label, specId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'SPEC_NOT_FOUND', `Spec "${specId}" not found.`);
  }

  return res.status(200).json({ spec: rows[0] });
}

/**
 * DELETE /api/admin/specs/:specId
 */
export async function deleteSpec(req, res) {
  const specId = requireNonEmptyString(req.params.specId, 'specId', 120);

  await withTransaction(async (client) => {
    const delRes = await client.query(
      `DELETE FROM project_specs WHERE id = $1 RETURNING id, variant_id`,
      [specId]
    );
    if (delRes.rows.length === 0) {
      throw new AppError(404, 'SPEC_NOT_FOUND', `Spec "${specId}" not found.`);
    }
    await compactOrder(client, 'project_specs', 'variant_id', delRes.rows[0].variant_id);
  });

  return res.status(200).json({ deleted: true, specId });
}

/**
 * PATCH /api/admin/reorder
 * Bulk-updates order_index for drag-and-drop steps, chapters, or topics.
 */
export async function reorderCurriculum(req, res) {
  const { stepIds, stepId, chapterIds, chapterId, topicIds } = req.body || {};

  if (!Array.isArray(stepIds) && !Array.isArray(chapterIds) && !Array.isArray(topicIds)) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'Provide stepIds, chapterIds (with stepId), or topicIds (with chapterId).'
    );
  }

  await withTransaction(async (client) => {
    if (Array.isArray(stepIds) && stepIds.length > 0) {
      for (let i = 0; i < stepIds.length; i += 1) {
        await client.query(
          `UPDATE curriculum_steps SET order_index = $1, updated_at = NOW() WHERE id = $2`,
          [i + 1, stepIds[i]]
        );
      }
    }

    if (Array.isArray(chapterIds) && chapterIds.length > 0) {
      const parentStepId = requireNonEmptyString(stepId, 'stepId', 120);
      for (let i = 0; i < chapterIds.length; i += 1) {
        await client.query(
          `UPDATE curriculum_chapters
           SET order_index = $1, updated_at = NOW()
           WHERE id = $2 AND step_id = $3`,
          [i + 1, chapterIds[i], parentStepId]
        );
      }
    }

    if (Array.isArray(topicIds) && topicIds.length > 0) {
      const parentChapterId = requireNonEmptyString(chapterId, 'chapterId', 120);
      for (let i = 0; i < topicIds.length; i += 1) {
        await client.query(
          `UPDATE curriculum_topics
           SET order_index = $1, updated_at = NOW()
           WHERE id = $2 AND chapter_id = $3`,
          [i + 1, topicIds[i], parentChapterId]
        );
      }
    }
  });

  return res.status(200).json({ reordered: true });
}

/**
 * POST /api/admin/steps/renumber
 * Re-indexes Step 1..N: and Lec 1..N: prefixes cleanly across PostgreSQL.
 */
export async function renumberSteps(_req, res) {
  const summary = await withTransaction(async (client) => {
    const stepsRes = await client.query(
      `SELECT id, title, is_project
       FROM curriculum_steps
       ORDER BY order_index ASC, id ASC`
    );

    let renumberedChapters = 0;

    for (let i = 0; i < stepsRes.rows.length; i += 1) {
      const step = stepsRes.rows[i];
      const cleanTitle = step.title.replace(/^Step\s*\d+\s*:\s*/i, '').trim() || step.title;
      const nextTitle = `Step ${i + 1}: ${cleanTitle}`;

      await client.query(
        `UPDATE curriculum_steps
         SET title = $1, order_index = $2, updated_at = NOW()
         WHERE id = $3`,
        [nextTitle, i + 1, step.id]
      );

      if (!step.is_project) {
        const chRes = await client.query(
          `SELECT id, title
           FROM curriculum_chapters
           WHERE step_id = $1
           ORDER BY order_index ASC, id ASC`,
          [step.id]
        );

        for (let j = 0; j < chRes.rows.length; j += 1) {
          const ch = chRes.rows[j];
          const cleanChTitle = ch.title.replace(/^Lec\s*\d+\s*:\s*/i, '').trim() || ch.title;
          const nextChTitle = `Lec ${j + 1}: ${cleanChTitle}`;

          await client.query(
            `UPDATE curriculum_chapters
             SET title = $1, order_index = $2, updated_at = NOW()
             WHERE id = $3`,
            [nextChTitle, j + 1, ch.id]
          );
          renumberedChapters += 1;
        }
      }
    }

    return {
      renumberedSteps: stepsRes.rows.length,
      renumberedChapters,
    };
  });

  return res.status(200).json({ ok: true, ...summary });
}

/**
 * PUT /api/admin/site-settings
 * Updates one or multiple site_settings keys (Hero, Metrics, About Us, Contributors, etc.).
 */
export async function updateSiteSettings(req, res) {
  const incoming =
    req.body?.settings && typeof req.body.settings === 'object' && !Array.isArray(req.body.settings)
      ? req.body.settings
      : req.body?.key
        ? { [req.body.key]: req.body.value }
        : null;

  if (!incoming || Object.keys(incoming).length === 0) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      'Provide { key, value } or { settings: { ... } } to update.'
    );
  }

  for (const [key, val] of Object.entries(incoming)) {
    if (!ALLOWED_SETTING_KEYS.has(key)) {
      throw new AppError(400, 'VALIDATION_ERROR', `Unsupported site_settings key: "${key}".`);
    }
    if (val === undefined || val === null || typeof val !== 'object') {
      throw new AppError(400, 'VALIDATION_ERROR', `Value for "${key}" must be a JSON object or array.`);
    }
  }

  await withTransaction(async (client) => {
    for (const [key, val] of Object.entries(incoming)) {
      await client.query(
        `INSERT INTO site_settings (key, value, updated_at)
         VALUES ($1, $2::jsonb, NOW())
         ON CONFLICT (key)
         DO UPDATE SET
           value = EXCLUDED.value,
           updated_at = NOW()`,
        [key, JSON.stringify(val)]
      );
    }
  });

  return res.status(200).json({ ok: true, updatedKeys: Object.keys(incoming) });
}

/**
 * POST /api/admin/media/signature
 * Issues a short-lived Cloudinary signed upload payload for Admin image uploads.
 */
export function getMediaUploadSignature(req, res) {
  const contributorId = requireNonEmptyString(
    req.body?.contributorId || 'contributor',
    'contributorId',
    120
  );
  const uploadAuth = createContributorUploadSignature(contributorId);
  return res.status(200).json(uploadAuth);
}

/**
 * DELETE /api/admin/media
 * Removes a previously uploaded contributor image asset from Cloudinary.
 */
export async function deleteMediaAsset(req, res) {
  const publicId = requireNonEmptyString(req.body?.publicId, 'publicId', 240);
  const result = await deleteCloudinaryAsset(publicId);
  return res.status(200).json({ ok: true, ...result });
}

/**
 * GET /api/admin/feedback
 * Returns read-only Verified Builder Feedback summary & submissions for Admin review.
 */
export function getAdminFeedback(req, res) {
  return getFeedback(req, res, { defaultLimit: 50 });
}

/**
 * PATCH /api/admin/feedback/:feedbackId/like
 * Idempotently sets or clears the Buildora Team heart endorsement on a review.
 */
export async function setFeedbackLike(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  if (typeof req.body?.liked !== 'boolean') {
    throw new AppError(400, 'VALIDATION_ERROR', 'liked must be a boolean.');
  }

  const { rows } = await query(
    `UPDATE feedback_submissions
     SET admin_liked = $1::boolean,
         admin_liked_by = CASE WHEN $1::boolean THEN $2::uuid ELSE NULL END,
         admin_liked_at = CASE WHEN $1::boolean THEN NOW() ELSE NULL END
     WHERE id = $3::uuid
     RETURNING ${FEEDBACK_REVIEW_COLUMNS}`,
    [req.body.liked, req.user.id, feedbackId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  return res.status(200).json({ review: mapReviewRow(rows[0]) });
}

/**
 * PUT /api/admin/feedback/:feedbackId/reply
 * Creates or updates the official Buildora Team reply on a review.
 */
export async function upsertFeedbackReply(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  const reply = requireNonEmptyString(req.body?.reply, 'reply', MAX_COMMENT_LENGTH);

  const { rows } = await query(
    `UPDATE feedback_submissions
     SET admin_reply = $1,
         admin_reply_by = $2::uuid,
         admin_replied_at = NOW()
     WHERE id = $3::uuid
     RETURNING ${FEEDBACK_REVIEW_COLUMNS}`,
    [reply, req.user.id, feedbackId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  return res.status(200).json({ review: mapReviewRow(rows[0]) });
}

/**
 * DELETE /api/admin/feedback/:feedbackId/reply
 * Clears the Buildora Team reply without deleting the user's review.
 */
export async function deleteFeedbackReply(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);

  const { rows } = await query(
    `UPDATE feedback_submissions
     SET admin_reply = NULL,
         admin_reply_by = NULL,
         admin_replied_at = NULL
     WHERE id = $1::uuid
     RETURNING ${FEEDBACK_REVIEW_COLUMNS}`,
    [feedbackId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  return res.status(200).json({ review: mapReviewRow(rows[0]) });
}

/**
 * DELETE /api/admin/feedback/:feedbackId
 * Permanently deletes a user review from feedback_submissions.
 */
export async function deleteFeedback(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);

  const { rows } = await query(
    `DELETE FROM feedback_submissions WHERE id = $1::uuid RETURNING id`,
    [feedbackId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'FEEDBACK_NOT_FOUND', `Feedback review "${feedbackId}" not found.`);
  }

  return res.status(200).json({ deleted: true, feedbackId });
}

/**
 * DELETE /api/admin/feedback/:feedbackId/replies/:replyId
 * Allows an admin to delete any reply/comment on a feedback review.
 */
export async function deleteFeedbackReplyById(req, res) {
  const feedbackId = requireFeedbackUuid(req.params.feedbackId);
  const replyId = requireFeedbackUuid(req.params.replyId);

  const { rows } = await query(
    `DELETE FROM feedback_replies
     WHERE id = $1::uuid AND feedback_id = $2::uuid
     RETURNING id`,
    [replyId, feedbackId]
  );

  if (rows.length === 0) {
    throw new AppError(404, 'REPLY_NOT_FOUND', `Feedback reply "${replyId}" not found.`);
  }

  return res.status(200).json({ deleted: true, feedbackId, replyId });
}
