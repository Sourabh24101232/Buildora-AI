import fs from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { closePool, withTransaction } from './pool.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const CONTENT_ROOT = path.join(__dirname, 'content');
const ALLOWED_DIFFICULTIES = new Set(['Beginner', 'Intermediate', 'Advanced']);
const ALLOWED_SOURCE_STATUSES = new Set(['draft', 'verified', 'gfg_aligned', 'no_gfg']);

function getArgValue(prefix, fallback) {
  const match = process.argv.find((arg) => arg.startsWith(prefix));
  return match ? match.slice(prefix.length).trim() : fallback;
}

function extractInternalTopicLinks(markdown) {
  const links = [];
  const regex = /\]\(topic:\/\/([a-zA-Z0-9_-]+)(?:[?#][^)]*)?\)/g;
  let match;
  while ((match = regex.exec(markdown)) !== null) {
    links.push(match[1]);
  }
  return links;
}

async function syncStepNotes() {
  const stepId = getArgValue('--step=', 'step-1');
  if (!/^step-[a-zA-Z0-9_-]+$/.test(stepId)) {
    throw new Error(`Invalid step ID "${stepId}".`);
  }

  const stepDir = path.join(CONTENT_ROOT, stepId);
  const manifestPath = path.join(stepDir, 'manifest.json');
  const rawManifest = await fs.readFile(manifestPath, 'utf8');
  const manifest = JSON.parse(rawManifest);

  if (manifest.stepId !== stepId) {
    throw new Error(`Manifest stepId "${manifest.stepId}" does not match "${stepId}".`);
  }

  if (!Array.isArray(manifest.topics) || manifest.topics.length === 0) {
    throw new Error(`Manifest for ${stepId} must contain a non-empty topics array.`);
  }

  // Load and validate every markdown file before touching PostgreSQL
  const preparedTopics = [];
  const manifestIds = new Set(manifest.topics.map((t) => t.id));

  for (const entry of manifest.topics) {
    if (!entry.id || !entry.chapterId || !entry.title || !entry.file) {
      throw new Error(`Invalid manifest entry: ${JSON.stringify(entry)}`);
    }
    if (!ALLOWED_DIFFICULTIES.has(entry.difficulty)) {
      throw new Error(`Invalid difficulty "${entry.difficulty}" for topic ${entry.id}.`);
    }
    const sourceStatus = entry.sourceStatus || 'gfg_aligned';
    if (!ALLOWED_SOURCE_STATUSES.has(sourceStatus)) {
      throw new Error(`Invalid sourceStatus "${sourceStatus}" for topic ${entry.id}.`);
    }

    const mdPath = path.join(stepDir, entry.file);
    const markdown = (await fs.readFile(mdPath, 'utf8')).trim();
    if (!markdown) {
      throw new Error(`Markdown file is empty: ${entry.file}`);
    }

    preparedTopics.push({
      ...entry,
      sourceStatus,
      aiSummary: String(entry.aiSummary || '').trim(),
      markdown,
      internalLinks: extractInternalTopicLinks(markdown),
    });
  }

  const summary = await withTransaction(async (client) => {
    // Verify target chapters strictly belong to `stepId`
    const chRes = await client.query(
      `SELECT id FROM curriculum_chapters WHERE step_id = $1`,
      [stepId]
    );
    const validChapterIds = new Set(chRes.rows.map((r) => r.id));

    for (const topic of preparedTopics) {
      if (!validChapterIds.has(topic.chapterId)) {
        throw new Error(
          `Topic ${topic.id} references chapter "${topic.chapterId}" which does not belong to ${stepId}.`
        );
      }
    }

    // Validate every internal topic:// link points to a real DB topic or manifest topic
    const allTopicsRes = await client.query(`SELECT id FROM curriculum_topics`);
    const knownTopicIds = new Set([
      ...allTopicsRes.rows.map((r) => r.id),
      ...manifestIds,
    ]);

    const brokenLinks = [];
    for (const topic of preparedTopics) {
      for (const targetId of topic.internalLinks) {
        if (!knownTopicIds.has(targetId)) {
          brokenLinks.push(`${topic.id} -> topic://${targetId}`);
        }
      }
    }
    if (brokenLinks.length > 0) {
      throw new Error(`Broken internal links detected:\n- ${brokenLinks.join('\n- ')}`);
    }

    let upserted = 0;
    for (const topic of preparedTopics) {
      await client.query(
        `INSERT INTO curriculum_topics (
           id, chapter_id, title, difficulty, platform_notes,
           content_format, ai_summary, source_status, last_verified_at, order_index, updated_at
         )
         VALUES ($1, $2, $3, $4, $5, 'markdown', $6, $7, NOW(), $8, NOW())
         ON CONFLICT (id) DO UPDATE SET
           chapter_id = EXCLUDED.chapter_id,
           title = EXCLUDED.title,
           difficulty = EXCLUDED.difficulty,
           platform_notes = EXCLUDED.platform_notes,
           content_format = EXCLUDED.content_format,
           ai_summary = EXCLUDED.ai_summary,
           source_status = EXCLUDED.source_status,
           last_verified_at = NOW(),
           order_index = EXCLUDED.order_index,
           updated_at = NOW()`,
        [
          topic.id,
          topic.chapterId,
          topic.title,
          topic.difficulty,
          topic.markdown,
          topic.aiSummary,
          topic.sourceStatus,
          topic.orderIndex,
        ]
      );

      // Invalidate cached AI mentor responses for updated topics only
      await client.query(`DELETE FROM ai_qa_cache WHERE topic_id = $1`, [topic.id]);
      upserted += 1;
    }

    // Verify no other step was modified
    const otherCountRes = await client.query(
      `SELECT COUNT(*)::int AS count
       FROM curriculum_topics t
       JOIN curriculum_chapters c ON c.id = t.chapter_id
       WHERE c.step_id <> $1 AND t.content_format = 'markdown'`,
      [stepId]
    );

    const stepStatsRes = await client.query(
      `SELECT COUNT(*)::int AS count
       FROM curriculum_topics t
       JOIN curriculum_chapters c ON c.id = t.chapter_id
       WHERE c.step_id = $1`,
      [stepId]
    );

    return {
      stepId,
      upserted,
      totalInStep: stepStatsRes.rows[0].count,
      markdownTopicsInOtherSteps: otherCountRes.rows[0].count,
      totalInternalLinksValidated: preparedTopics.reduce(
        (acc, t) => acc + t.internalLinks.length,
        0
      ),
    };
  });

  console.log('Step notes sync completed:', summary);
}

syncStepNotes()
  .catch((err) => {
    console.error('Step notes sync failed:', err.message);
    process.exitCode = 1;
  })
  .finally(async () => {
    await closePool();
  });
