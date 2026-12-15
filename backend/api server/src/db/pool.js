import pg from 'pg';
import env from '../config/env.js';

const { Pool } = pg;

const LOCAL_HOSTS = new Set(['localhost', '127.0.0.1', '::1']);

/**
 * Normalizes a PostgreSQL connection string so passwords containing unencoded
 * special characters (e.g. `@`) parse cleanly with pg-connection-string's URL parser.
 */
function normalizeDatabaseUrl(rawUrl) {
  try {
    return new URL(rawUrl).toString();
  } catch {
    const schemeIndex = rawUrl.indexOf('://');
    if (schemeIndex === -1) {
      throw new Error('Invalid DATABASE_URL format: missing protocol scheme.');
    }

    const scheme = rawUrl.slice(0, schemeIndex);
    const rest = rawUrl.slice(schemeIndex + 3);
    const pathStart = rest.indexOf('/');
    const authority = pathStart === -1 ? rest : rest.slice(0, pathStart);
    const pathAndQuery = pathStart === -1 ? '' : rest.slice(pathStart);

    const atIndex = authority.lastIndexOf('@');
    if (atIndex === -1) {
      return `${scheme}://${authority}${pathAndQuery}`;
    }

    const userinfo = authority.slice(0, atIndex);
    const hostPort = authority.slice(atIndex + 1);
    const colonIndex = userinfo.indexOf(':');

    if (colonIndex === -1) {
      return `${scheme}://${encodeURIComponent(userinfo)}@${hostPort}${pathAndQuery}`;
    }

    const user = userinfo.slice(0, colonIndex);
    const password = userinfo.slice(colonIndex + 1);
    const normalized = `${scheme}://${encodeURIComponent(user)}:${encodeURIComponent(password)}@${hostPort}${pathAndQuery}`;

    // Verify normalized URI is valid before handing to pg.Pool
    return new URL(normalized).toString();
  }
}

function buildPoolConfig(rawDatabaseUrl) {
  const connectionString = normalizeDatabaseUrl(rawDatabaseUrl);
  const parsed = new URL(connectionString);
  const sslMode = parsed.searchParams.get('sslmode')?.toLowerCase();
  const isLocal = LOCAL_HOSTS.has(parsed.hostname.toLowerCase());

  let ssl = false;
  if (sslMode === 'require' || sslMode === 'verify-ca' || sslMode === 'verify-full') {
    ssl = { rejectUnauthorized: false };
  } else if (!isLocal && sslMode !== 'disable') {
    ssl = { rejectUnauthorized: false };
  }

  return {
    connectionString,
    ssl,
    max: 10,
    idleTimeoutMillis: 30000,
    connectionTimeoutMillis: 15000,
  };
}

export const pool = new Pool(buildPoolConfig(env.databaseUrl));

pool.on('error', (err) => {
  console.error('Unexpected PostgreSQL idle client error:', err.message);
});

/**
 * Executes a parameterized SQL query using the shared connection pool.
 */
export function query(text, params = []) {
  return pool.query(text, params);
}

/**
 * Runs a callback inside an explicit PostgreSQL transaction (BEGIN / COMMIT / ROLLBACK).
 */
export async function withTransaction(callback) {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    const result = await callback(client);
    await client.query('COMMIT');
    return result;
  } catch (err) {
    await client.query('ROLLBACK');
    throw err;
  } finally {
    client.release();
  }
}

/**
 * Verifies live PostgreSQL connectivity via a lightweight SELECT 1 probe.
 */
export async function checkDatabaseHealth() {
  const { rows } = await pool.query('SELECT 1 AS ok');
  return { connected: rows[0]?.ok === 1 };
}

/**
 * Gracefully drains all active and idle pool connections.
 */
export async function closePool() {
  await pool.end();
}

export default pool;
