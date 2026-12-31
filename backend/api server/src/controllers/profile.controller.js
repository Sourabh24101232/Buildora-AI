import { query } from '../db/pool.js';

const MS_PER_DAY = 86_400_000;
const HEATMAP_DAYS = 365;

function parseIsoDateUtc(isoDate) {
  const [y, m, d] = isoDate.split('-').map(Number);
  return Date.UTC(y, m - 1, d);
}

function formatUtcIsoDate(utcMs) {
  return new Date(utcMs).toISOString().slice(0, 10);
}

function computeActivityLevel(count) {
  if (count <= 0) return 0;
  if (count === 1) return 1;
  if (count <= 3) return 2;
  if (count <= 5) return 3;
  return 4;
}

function computeStreaks(sortedAscDates, todayIso) {
  if (sortedAscDates.length === 0) {
    return { currentStreak: 0, longestStreak: 0, activeVisits: 0 };
  }

  let longestStreak = 1;
  let run = 1;
  for (let i = 1; i < sortedAscDates.length; i += 1) {
    const prevMs = parseIsoDateUtc(sortedAscDates[i - 1]);
    const currMs = parseIsoDateUtc(sortedAscDates[i]);
    if (currMs - prevMs === MS_PER_DAY) {
      run += 1;
      if (run > longestStreak) longestStreak = run;
    } else if (currMs !== prevMs) {
      run = 1;
    }
  }

  const activeSet = new Set(sortedAscDates);
  const todayMs = parseIsoDateUtc(todayIso);
  const yesterdayIso = formatUtcIsoDate(todayMs - MS_PER_DAY);

  let cursorMs = null;
  if (activeSet.has(todayIso)) {
    cursorMs = todayMs;
  } else if (activeSet.has(yesterdayIso)) {
    cursorMs = todayMs - MS_PER_DAY;
  }

  let currentStreak = 0;
  while (cursorMs !== null && activeSet.has(formatUtcIsoDate(cursorMs))) {
    currentStreak += 1;
    cursorMs -= MS_PER_DAY;
  }

  return {
    currentStreak,
    longestStreak,
    activeVisits: sortedAscDates.length,
  };
}

function buildWholeYearHeatmap(todayIso, countsByDate) {
  const todayMs = parseIsoDateUtc(todayIso);
  const heatmap = [];

  for (let offset = HEATMAP_DAYS - 1; offset >= 0; offset -= 1) {
    const date = formatUtcIsoDate(todayMs - offset * MS_PER_DAY);
    const count = countsByDate.get(date) || 0;
    heatmap.push({
      date,
      count,
      level: computeActivityLevel(count),
    });
  }

  return heatmap;
}

/**
 * GET /api/profile/summary
 * Returns builder dossier, stats, whole-year (365-day / 52-week) heatmap, streaks,
 * and itemized curriculum projects with AI audit scores.
 */
export async function getProfileSummary(req, res) {
  const userId = req.user.id;

  const [
    milestoneCountsRes,
    customNotesRes,
    projectStepsRes,
    variantsRes,
    projectStateRes,
    auditsRes,
    heatmapRes,
    allDatesRes,
    feedbackCountsRes,
    feedbackItemsRes,
  ] = await Promise.all([
    query(
      `SELECT
         (SELECT COUNT(*)::int FROM curriculum_topics) AS total_topics,
         (SELECT COUNT(*)::int FROM curriculum_steps WHERE is_project = TRUE) AS total_projects,
         (SELECT COUNT(*)::int FROM user_topic_progress WHERE user_id = $1 AND completed = TRUE) AS completed_topics,
         (SELECT COUNT(DISTINCT step_id)::int FROM project_audits WHERE user_id = $1) AS audited_projects`,
      [userId]
    ),
    query(
      `SELECT COUNT(*)::int AS count
       FROM user_personal_notes upn
       JOIN curriculum_topics ct ON ct.id = upn.topic_id
       WHERE upn.user_id = $1 AND upn.content <> ct.platform_notes`,
      [userId]
    ),
    query(
      `SELECT id, title, phase, order_index
       FROM curriculum_steps
       WHERE is_project = TRUE
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT id, step_id, title, difficulty, order_index
       FROM project_variants
       ORDER BY order_index ASC, id ASC`
    ),
    query(
      `SELECT step_id, selected_variant_id, repo_url, learnings
       FROM user_project_state
       WHERE user_id = $1`,
      [userId]
    ),
    query(
      `SELECT DISTINCT ON (step_id)
         step_id, id, variant_id, repo_url, overall_score, score_delta, is_showcased, created_at
       FROM project_audits
       WHERE user_id = $1
       ORDER BY step_id, created_at DESC`,
      [userId]
    ),
    query(
      `SELECT
         TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD') AS today_iso,
         TO_CHAR(visit_date, 'YYYY-MM-DD') AS visit_iso,
         SUM(activity_count)::int AS count
       FROM daily_visits
       WHERE user_id = $1
         AND visit_date >= CURRENT_DATE - INTERVAL '364 days'
       GROUP BY visit_date
       ORDER BY visit_date ASC`,
      [userId]
    ),
    query(
      `SELECT
         TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD') AS today_iso,
         ARRAY(
           SELECT DISTINCT TO_CHAR(visit_date, 'YYYY-MM-DD')
           FROM daily_visits
           WHERE user_id = $1
           ORDER BY 1 ASC
         ) AS active_dates`,
      [userId]
    ),
    query(
      `SELECT
         COUNT(*) FILTER (
           WHERE EXISTS (
             SELECT 1
             FROM feedback_likes fl
             JOIN users u ON u.id = fl.user_id
             WHERE fl.feedback_id = fs.id AND u.role = 'admin'
           )
         )::int AS liked_count,
         COUNT(*) FILTER (
           WHERE EXISTS (
             SELECT 1
             FROM feedback_replies fr
             WHERE fr.feedback_id = fs.id AND fr.is_team_reply = TRUE
           )
         )::int AS replied_count
       FROM feedback_submissions fs
       WHERE fs.user_id = $1`,
      [userId]
    ),
    query(
      `SELECT
         fs.id,
         fs.category,
         fs.rating,
         fs.comment,
         (
           SELECT MAX(fl.created_at)
           FROM feedback_likes fl
           JOIN users u ON u.id = fl.user_id
           WHERE fl.feedback_id = fs.id AND u.role = 'admin'
         ) AS admin_liked_at,
         (
           SELECT fr.content
           FROM feedback_replies fr
           WHERE fr.feedback_id = fs.id AND fr.is_team_reply = TRUE
           ORDER BY fr.created_at DESC
           LIMIT 1
         ) AS admin_reply,
         (
           SELECT MAX(fr.created_at)
           FROM feedback_replies fr
           WHERE fr.feedback_id = fs.id AND fr.is_team_reply = TRUE
         ) AS admin_replied_at
       FROM feedback_submissions fs
       WHERE fs.user_id = $1
         AND (
           EXISTS (
             SELECT 1
             FROM feedback_likes fl
             JOIN users u ON u.id = fl.user_id
             WHERE fl.feedback_id = fs.id AND u.role = 'admin'
           )
           OR EXISTS (
             SELECT 1
             FROM feedback_replies fr
             WHERE fr.feedback_id = fs.id AND fr.is_team_reply = TRUE
           )
         )
       ORDER BY GREATEST(
         COALESCE((
           SELECT MAX(fr.created_at)
           FROM feedback_replies fr
           WHERE fr.feedback_id = fs.id AND fr.is_team_reply = TRUE
         ), '-infinity'::timestamptz),
         COALESCE((
           SELECT MAX(fl.created_at)
           FROM feedback_likes fl
           JOIN users u ON u.id = fl.user_id
           WHERE fl.feedback_id = fs.id AND u.role = 'admin'
         ), '-infinity'::timestamptz)
       ) DESC
       LIMIT 5`,
      [userId]
    ),
  ]);

  const counts = milestoneCountsRes.rows[0] || {
    total_topics: 0,
    total_projects: 0,
    completed_topics: 0,
    audited_projects: 0,
  };
  const totalMilestones = counts.total_topics + counts.total_projects;
  const completedMilestones = counts.completed_topics + counts.audited_projects;
  const progressPercentage =
    totalMilestones > 0 ? Math.round((completedMilestones / totalMilestones) * 100) : 0;

  const variantsByStep = new Map();
  for (const v of variantsRes.rows) {
    if (!variantsByStep.has(v.step_id)) variantsByStep.set(v.step_id, []);
    variantsByStep.get(v.step_id).push(v);
  }

  const stateByStep = new Map(projectStateRes.rows.map((s) => [s.step_id, s]));
  const auditByStep = new Map(auditsRes.rows.map((a) => [a.step_id, a]));

  let scoreSum = 0;
  let scoredCount = 0;

  const projects = projectStepsRes.rows.map((step) => {
    const stepVariants = variantsByStep.get(step.id) || [];
    const state = stateByStep.get(step.id);
    const audit = auditByStep.get(step.id);

    const activeVariant =
      stepVariants.find((v) => v.id === (audit?.variant_id || state?.selected_variant_id)) ||
      stepVariants[0] ||
      null;

    const isScored = Boolean(audit);
    if (isScored) {
      scoreSum += audit.overall_score;
      scoredCount += 1;
    }

    return {
      stepId: step.id,
      title: step.title,
      phase: step.phase,
      orderIndex: step.order_index,
      status: isScored ? 'Audited' : 'Pending',
      selectedTrack: activeVariant
        ? {
            id: activeVariant.id,
            title: activeVariant.title,
            difficulty: activeVariant.difficulty,
          }
        : null,
      repoUrl: audit?.repo_url || state?.repo_url || '',
      learnings: state?.learnings || '',
      overallScore: isScored ? audit.overall_score : null,
      scoreDelta: isScored ? audit.score_delta : null,
      isShowcased: isScored ? Boolean(audit.is_showcased) : false,
      auditedAt: isScored ? audit.created_at : null,
    };
  });

  const averageProjectScore =
    scoredCount > 0 ? Number((scoreSum / scoredCount).toFixed(1)) : null;

  const todayIso =
    allDatesRes.rows[0]?.today_iso ||
    heatmapRes.rows[0]?.today_iso ||
    new Date().toISOString().slice(0, 10);

  const countsByDate = new Map(
    heatmapRes.rows.map((r) => [r.visit_iso, r.count])
  );
  const heatmap = buildWholeYearHeatmap(todayIso, countsByDate);
  const activeDates = Array.isArray(allDatesRes.rows[0]?.active_dates)
    ? allDatesRes.rows[0].active_dates
    : [];
  const streaks = computeStreaks(activeDates, todayIso);
  const feedbackCounts = feedbackCountsRes.rows[0] || {
    liked_count: 0,
    replied_count: 0,
  };
  const feedbackActivity = {
    likedCount: feedbackCounts.liked_count,
    repliedCount: feedbackCounts.replied_count,
    items: feedbackItemsRes.rows.map((r) => ({
      id: r.id,
      category: r.category,
      rating: r.rating,
      commentSnippet:
        r.comment.length > 140 ? `${r.comment.slice(0, 140).trimEnd()}...` : r.comment,
      adminLiked: Boolean(r.admin_liked_at),
      adminLikedAt: r.admin_liked_at || null,
      adminReply: r.admin_reply || null,
      adminRepliedAt: r.admin_replied_at || null,
    })),
  };

  return res.status(200).json({
    user: {
      id: req.user.id,
      username: req.user.username,
      email: req.user.email,
      avatarUrl: req.user.avatar_url,
      githubHandle: req.user.github_handle,
      role: req.user.role,
      createdAt: req.user.created_at,
    },
    stats: {
      totalMilestones,
      completedMilestones,
      progressPercentage,
      customNotesCount: customNotesRes.rows[0]?.count || 0,
      averageProjectScore,
      auditedProjectsCount: scoredCount,
      totalProjectsCount: projects.length,
    },
    streaks,
    heatmap,
    projects,
    feedbackActivity,
  });
}
