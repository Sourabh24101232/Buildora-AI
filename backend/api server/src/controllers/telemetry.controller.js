import { query } from '../db/pool.js';
import { AppError } from '../middleware/errorHandler.js';

async function fetchTelemetrySnapshot() {
  const { rows } = await query(
    `SELECT
       (SELECT COUNT(*)::int FROM users) AS total_builders,
       (SELECT COUNT(*)::int FROM active_heartbeats WHERE last_seen_at >= NOW() - INTERVAL '5 minutes') AS active_now,
       (SELECT COUNT(*)::int FROM daily_visits WHERE visit_date = CURRENT_DATE) AS visitors_today`
  );

  const row = rows[0] || { total_builders: 0, active_now: 0, visitors_today: 0 };
  return {
    totalBuilders: row.total_builders,
    activeNow: row.active_now,
    visitorsToday: row.visitors_today,
  };
}

/**
 * GET /api/telemetry
 * Returns live platform counts backed exclusively by PostgreSQL.
 */
export async function getTelemetry(_req, res) {
  const telemetry = await fetchTelemetrySnapshot();
  return res.status(200).json(telemetry);
}

/**
 * POST /api/telemetry/heartbeat
 * Records an active session heartbeat (5-minute rolling window) and daily visit.
 */
export async function recordHeartbeat(req, res) {
  const rawVisitorId =
    typeof req.body?.visitorId === 'string'
      ? req.body.visitorId.trim()
      : typeof req.get('x-visitor-id') === 'string'
        ? req.get('x-visitor-id').trim()
        : '';

  if (rawVisitorId.length > 128) {
    throw new AppError(400, 'VALIDATION_ERROR', 'visitorId must be 128 characters or fewer.');
  }

  if (!rawVisitorId && !req.user) {
    throw new AppError(400, 'VALIDATION_ERROR', 'visitorId or X-Visitor-Id header is required.');
  }

  const userId = req.user?.id || null;
  const sessionKey = rawVisitorId ? rawVisitorId : `user:${userId}`;
  const visitorKey = userId ? `user:${userId}` : `anon:${rawVisitorId}`;

  await query(`DELETE FROM active_heartbeats WHERE last_seen_at < NOW() - INTERVAL '1 hour'`);

  await query(
    `INSERT INTO active_heartbeats (session_key, user_id, last_seen_at)
     VALUES ($1, $2, NOW())
     ON CONFLICT (session_key)
     DO UPDATE SET
       user_id = COALESCE(EXCLUDED.user_id, active_heartbeats.user_id),
       last_seen_at = NOW()`,
    [sessionKey, userId]
  );

  await query(
    `INSERT INTO daily_visits (visit_date, visitor_key, user_id, activity_count)
     VALUES (CURRENT_DATE, $1, $2, 1)
     ON CONFLICT (visit_date, visitor_key)
     DO UPDATE SET
       user_id = COALESCE(EXCLUDED.user_id, daily_visits.user_id),
       updated_at = NOW()`,
    [visitorKey, userId]
  );

  const telemetry = await fetchTelemetrySnapshot();
  return res.status(200).json({ ok: true, ...telemetry });
}

/**
 * GET /api/site-settings
 * Returns all public site settings (hero, metrics, workspace header, about content, contributors).
 */
export async function getSiteSettings(_req, res) {
  const { rows } = await query(
    `SELECT key, value, updated_at
     FROM site_settings
     ORDER BY key ASC`
  );

  const settings = {};
  let latestUpdatedAt = null;

  for (const row of rows) {
    settings[row.key] = row.value;
    if (!latestUpdatedAt || row.updated_at > latestUpdatedAt) {
      latestUpdatedAt = row.updated_at;
    }
  }

  return res.status(200).json({
    ...settings,
    updatedAt: latestUpdatedAt ? new Date(latestUpdatedAt).toISOString() : null,
  });
}
