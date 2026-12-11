import fs from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { closePool, pool, withTransaction } from './pool.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const SCHEMA_PATH = path.join(__dirname, 'schema.sql');
const SEED_PATH = path.join(__dirname, 'seed.sql');

const SUMMARY_TABLES = [
  'site_settings',
  'curriculum_steps',
  'curriculum_chapters',
  'curriculum_topics',
  'project_variants',
  'project_specs',
  'feedback_submissions',
];

async function fetchTableSummary() {
  const counts = {};
  for (const table of SUMMARY_TABLES) {
    const { rows } = await pool.query(`SELECT COUNT(*)::int AS count FROM ${table}`);
    counts[table] = rows[0].count;
  }
  return counts;
}

async function runMigration() {
  const schemaOnly = process.argv.includes('--schema-only');
  const schemaSql = await fs.readFile(SCHEMA_PATH, 'utf8');

  console.log('Applying PostgreSQL schema...');
  await withTransaction(async (client) => {
    await client.query(schemaSql);
  });
  console.log('Schema applied successfully.');

  if (!schemaOnly) {
    const seedSql = await fs.readFile(SEED_PATH, 'utf8');
    console.log('Running idempotent database seed...');
    await pool.query(seedSql);
    console.log('Seed completed successfully.');
  }

  const summary = await fetchTableSummary();
  console.log('Database row summary:', summary);
}

runMigration()
  .catch((err) => {
    const detail = err?.message || err?.code || String(err);
    console.error('Database migration failed:', detail);
    process.exitCode = 1;
  })
  .finally(async () => {
    await closePool();
  });
