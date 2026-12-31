import { query } from '../db/pool.js';

async function fetchUserCurriculumState(userId) {
  if (!userId) {
    return {
      topicProgressMap: new Map(),
      projectStateMap: new Map(),
      specCheckMap: new Map(),
      latestAuditMap: new Map(),
      auditMetaMap: new Map(),
    };
  }

  const [topicProgRes, projectStateRes, specChecksRes, auditsRes] = await Promise.all([
    query(
      `SELECT topic_id, completed, bookmarked
       FROM user_topic_progress
       WHERE user_id = $1`,
      [userId]
    ),
    query(
      `SELECT step_id, selected_variant_id, repo_url, learnings
       FROM user_project_state
       WHERE user_id = $1`,
      [userId]
    ),
    query(
      `SELECT spec_id, checked
       FROM user_spec_checks
       WHERE user_id = $1`,
      [userId]
    ),
    query(
      `WITH step_stats AS (
         SELECT
           step_id,
           COUNT(*)::int AS audit_count,
           ARRAY_AGG(overall_score ORDER BY created_at ASC) AS score_trail
         FROM project_audits
         WHERE user_id = $1
         GROUP BY step_id
       )
       SELECT DISTINCT ON (pa.step_id)
         pa.step_id, pa.id, pa.variant_id, pa.repo_url, pa.overall_score, pa.score_delta,
         pa.category_scores, pa.tips, pa.summary, pa.is_showcased, pa.created_at,
         ss.audit_count, ss.score_trail
       FROM project_audits pa
       JOIN step_stats ss ON ss.step_id = pa.step_id
       WHERE pa.user_id = $1
       ORDER BY pa.step_id, pa.created_at DESC`,
      [userId]
    ),
  ]);

  const topicProgressMap = new Map(
    topicProgRes.rows.map((r) => [
      r.topic_id,
      { completed: Boolean(r.completed), bookmarked: Boolean(r.bookmarked) },
    ])
  );

  const projectStateMap = new Map(
    projectStateRes.rows.map((r) => [
      r.step_id,
      {
        selectedVariantId: r.selected_variant_id,
        repoUrl: r.repo_url || '',
        learnings: r.learnings || '',
      },
    ])
  );

  const specCheckMap = new Map(
    specChecksRes.rows.map((r) => [r.spec_id, Boolean(r.checked)])
  );

  const latestAuditMap = new Map(
    auditsRes.rows.map((r) => [
      r.step_id,
      {
        id: r.id,
        variantId: r.variant_id,
        repoUrl: r.repo_url,
        overallScore: r.overall_score,
        scoreDelta: r.score_delta,
        categoryScores: r.category_scores,
        tips: r.tips,
        summary: r.summary,
        isShowcased: Boolean(r.is_showcased),
        createdAt: r.created_at,
      },
    ])
  );

  const auditMetaMap = new Map(
    auditsRes.rows.map((r) => [
      r.step_id,
      {
        auditCount: r.audit_count || 0,
        scoreTrail: Array.isArray(r.score_trail) ? r.score_trail : [],
      },
    ])
  );

  return { topicProgressMap, projectStateMap, specCheckMap, latestAuditMap, auditMetaMap };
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
 * GET /api/curriculum
 * Returns lightweight ordered curriculum metadata (omitting topic platform_notes for lazy loading),
 * nested chapters/topics, project variants/specs, per-user progress, and nextIncompleteTopic.
 */
export async function getCurriculum(req, res) {
  const userId = req.user?.id || null;

  const [stepsRes, chaptersRes, topicsRes, variantsRes, specsRes, userState] = await Promise.all([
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
    // Deliberately exclude platform_notes/ai_summary so topic notes remain lazy-loaded per topic
    query(
      `SELECT id, chapter_id, title, difficulty, content_format, order_index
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
    fetchUserCurriculumState(userId),
  ]);

  const chaptersByStep = groupBy(chaptersRes.rows, 'step_id');
  const topicsByChapter = groupBy(topicsRes.rows, 'chapter_id');
  const variantsByStep = groupBy(variantsRes.rows, 'step_id');
  const specsByVariant = groupBy(specsRes.rows, 'variant_id');

  const { topicProgressMap, projectStateMap, specCheckMap, latestAuditMap, auditMetaMap } = userState;

  let totalItems = 0;
  let completedItems = 0;
  let nextIncompleteTopic = null;

  const steps = stepsRes.rows.map((stepRow) => {
    const isProject = Boolean(stepRow.is_project);

    if (isProject) {
      const variantRows = variantsByStep.get(stepRow.id) || [];
      const choices = variantRows.map((v) => {
        const specRows = specsByVariant.get(v.id) || [];
        return {
          id: v.id,
          variantKey: v.variant_key,
          title: v.title,
          difficulty: v.difficulty,
          orderIndex: v.order_index,
          expectations: specRows.map((s) => ({
            id: s.id,
            label: s.label,
            orderIndex: s.order_index,
            checked: specCheckMap.get(s.id) || false,
          })),
        };
      });

      const projectState = projectStateMap.get(stepRow.id);
      const latestAudit = latestAuditMap.get(stepRow.id) || null;
      const auditMeta = auditMetaMap.get(stepRow.id) || { auditCount: 0, scoreTrail: [] };
      const selectedVariantId =
        projectState?.selectedVariantId && choices.some((c) => c.id === projectState.selectedVariantId)
          ? projectState.selectedVariantId
          : choices[0]?.id || null;

      const stepTotal = 1;
      const stepCompleted = latestAudit ? 1 : 0;
      totalItems += stepTotal;
      completedItems += stepCompleted;

      if (!nextIncompleteTopic && stepCompleted < stepTotal) {
        nextIncompleteTopic = {
          kind: 'project',
          stepId: stepRow.id,
          stepTitle: stepRow.title,
          title: 'Submit GitHub Repository for AI Code Audit',
        };
      }

      return {
        id: stepRow.id,
        title: stepRow.title,
        phase: stepRow.phase,
        isProject: true,
        orderIndex: stepRow.order_index,
        total: stepTotal,
        completed: stepCompleted,
        platformGuidance: stepRow.platform_notes || '',
        selectedVariantId,
        repoUrl: projectState?.repoUrl || latestAudit?.repoUrl || '',
        projectLearnings: projectState?.learnings || '',
        latestAudit,
        auditCount: auditMeta.auditCount,
        scoreTrail: auditMeta.scoreTrail,
        choices,
      };
    }

    const chapterRows = chaptersByStep.get(stepRow.id) || [];
    let stepTotal = 0;
    let stepCompleted = 0;

    const chapters = chapterRows.map((chRow) => {
      const topicRows = topicsByChapter.get(chRow.id) || [];
      let chCompleted = 0;

      const topics = topicRows.map((tRow) => {
        const prog = topicProgressMap.get(tRow.id);
        const done = prog?.completed || false;
        const starred = prog?.bookmarked || false;
        if (done) chCompleted += 1;

        if (!nextIncompleteTopic && !done) {
          nextIncompleteTopic = {
            kind: 'topic',
            stepId: stepRow.id,
            stepTitle: stepRow.title,
            chapterId: chRow.id,
            chapterTitle: chRow.title,
            topicId: tRow.id,
            title: tRow.title,
          };
        }

        return {
          id: tRow.id,
          title: tRow.title,
          difficulty: tRow.difficulty,
          contentFormat: tRow.content_format || 'plain',
          orderIndex: tRow.order_index,
          done,
          starred,
        };
      });

      const chTotal = topics.length;
      stepTotal += chTotal;
      stepCompleted += chCompleted;

      return {
        id: chRow.id,
        title: chRow.title,
        orderIndex: chRow.order_index,
        total: chTotal,
        completed: chCompleted,
        topics,
      };
    });

    totalItems += stepTotal;
    completedItems += stepCompleted;

    return {
      id: stepRow.id,
      title: stepRow.title,
      phase: stepRow.phase,
      isProject: false,
      orderIndex: stepRow.order_index,
      total: stepTotal,
      completed: stepCompleted,
      chapters,
    };
  });

  const progressPercentage =
    totalItems > 0 ? Math.round((completedItems / totalItems) * 100) : 0;

  return res.status(200).json({
    steps,
    summary: {
      total: totalItems,
      completed: completedItems,
      progressPercentage,
    },
    nextIncompleteTopic,
  });
}
