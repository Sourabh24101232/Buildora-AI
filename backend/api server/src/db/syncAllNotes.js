import fs from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { closePool, withTransaction } from './pool.js';
import { ROADMAP_PART_1 } from './syllabus/roadmapPart1.js';
import { ROADMAP_PART_2 } from './syllabus/roadmapPart2.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const CONTENT_ROOT = path.join(__dirname, 'content');
const SEED_PATH = path.join(__dirname, 'seed.sql');
const ROADMAP = [...ROADMAP_PART_1, ...ROADMAP_PART_2];

function sqlEscape(value) {
  return String(value).replace(/'/g, "''");
}

function extractInternalLinks(markdown) {
  const links = [];
  const regex = /\]\(topic:\/\/([a-zA-Z0-9_-]+)(?:[?#][^)]*)?\)/g;
  let match;
  while ((match = regex.exec(markdown)) !== null) {
    links.push(match[1]);
  }
  return links;
}

function extractExternalLinks(markdown) {
  const links = [];
  const regex = /\]\((https?:\/\/[^)]+)\)/gi;
  let match;
  while ((match = regex.exec(markdown)) !== null) {
    links.push(match[1]);
  }
  return links;
}

async function loadAllManifests() {
  const byTopicId = new Map();
  const entries = await fs.readdir(CONTENT_ROOT, { withFileTypes: true });
  for (const dirent of entries) {
    if (!dirent.isDirectory() || !dirent.name.startsWith('step-')) continue;
    const stepDir = path.join(CONTENT_ROOT, dirent.name);
    const manifestPath = path.join(stepDir, 'manifest.json');
    let raw;
    try {
      raw = await fs.readFile(manifestPath, 'utf8');
    } catch {
      continue;
    }
    const manifest = JSON.parse(raw);
    for (const item of manifest.topics || []) {
      const mdPath = path.join(stepDir, item.file);
      const markdown = (await fs.readFile(mdPath, 'utf8')).trim();
      byTopicId.set(item.id, {
        markdown,
        aiSummary: String(item.aiSummary || '').trim(),
        sourceStatus: item.sourceStatus || 'gfg_aligned',
        sourceFile: `${dirent.name}/${item.file}`,
      });
    }
  }
  return byTopicId;
}

async function syncAllNotes() {
  const loadedByTopicId = await loadAllManifests();

  // Also map preserved cross-moved markdown notes (`t-1-17.md` -> `t-2-1`, `t-1-18.md` -> `t-16-1`)
  const fallbackMdFiles = new Map();
  for (const fname of ['t-1-17.md', 't-1-18.md']) {
    try {
      const content = (await fs.readFile(path.join(CONTENT_ROOT, 'step-1', fname), 'utf8')).trim();
      fallbackMdFiles.set(fname, content);
    } catch {
      // ignore if absent
    }
  }

  const allTopicIds = new Set();
  const preparedTopics = [];
  const missingTopics = [];

  for (const step of ROADMAP) {
    if (step.isProject) continue;
    for (const chapter of step.chapters) {
      for (const topic of chapter.topics) {
        allTopicIds.add(topic.id);
        let note = loadedByTopicId.get(topic.id);
        if (!note && topic.mdFile && fallbackMdFiles.has(topic.mdFile)) {
          note = {
            markdown: fallbackMdFiles.get(topic.mdFile),
            aiSummary: `${topic.title} — essential concepts, commands, and interview takeaways.`,
            sourceStatus: 'gfg_aligned',
            sourceFile: `step-1/${topic.mdFile}`,
          };
        }
        if (!note || !note.markdown) {
          missingTopics.push(`${step.id}:${topic.id}`);
          continue;
        }
        preparedTopics.push({
          id: topic.id,
          stepId: step.id,
          chapterId: chapter.id,
          title: topic.title,
          difficulty: topic.difficulty,
          platformNotes: note.markdown,
          aiSummary: note.aiSummary || `${topic.title} core concepts and interview takeaways.`,
          sourceStatus: note.sourceStatus,
          internalLinks: extractInternalLinks(note.markdown),
          externalLinks: extractExternalLinks(note.markdown),
        });
      }
    }
  }

  // Validate internal links & check for accidental external links
  const brokenLinks = [];
  const externalHits = [];
  for (const t of preparedTopics) {
    for (const target of t.internalLinks) {
      if (!allTopicIds.has(target)) {
        brokenLinks.push(`${t.id} -> topic://${target}`);
      }
    }
    for (const ext of t.externalLinks) {
      externalHits.push(`${t.id} -> ${ext}`);
    }
  }

  console.log('Pre-sync audit:', {
    totalRoadmapTopics: allTopicIds.size,
    preparedTopics: preparedTopics.length,
    missingTopicsCount: missingTopics.length,
    brokenInternalLinks: brokenLinks.length,
    externalLinks: externalHits.length,
  });

  if (missingTopics.length > 0) {
    console.log('Missing topics:', missingTopics.slice(0, 30));
  }
  if (brokenLinks.length > 0) {
    console.log('Broken links:', brokenLinks.slice(0, 30));
  }
  if (externalHits.length > 0) {
    console.log('External links found:', externalHits.slice(0, 30));
  }

  if (process.argv.includes('--audit-only')) {
    if (missingTopics.length > 0 || brokenLinks.length > 0 || externalHits.length > 0) {
      process.exitCode = 1;
    }
    return;
  }

  if (brokenLinks.length > 0) {
    throw new Error(`Aborting sync due to ${brokenLinks.length} broken internal links.`);
  }

  const shouldStrict = !process.argv.includes('--allow-partial');
  if (shouldStrict && missingTopics.length > 0) {
    throw new Error(`Aborting sync due to ${missingTopics.length} missing topics.`);
  }

  await withTransaction(async (client) => {
    for (const t of preparedTopics) {
      await client.query(
        `UPDATE curriculum_topics
         SET platform_notes = $1,
             content_format = 'markdown',
             ai_summary = $2,
             source_status = $3,
             last_verified_at = NOW(),
             updated_at = NOW()
         WHERE id = $4`,
        [t.platformNotes, t.aiSummary, t.sourceStatus, t.id]
      );
      await client.query(`DELETE FROM ai_qa_cache WHERE topic_id = $1`, [t.id]);
    }

    const counts = await client.query(
      `SELECT content_format, source_status, COUNT(*)::int AS cnt
       FROM curriculum_topics
       GROUP BY content_format, source_status
       ORDER BY content_format, source_status`
    );
    console.log('Live DB status after sync:', counts.rows);
  });

  // Regenerate seed.sql so fresh deployments also have every single complete Markdown note!
  const lines = [];
  lines.push('-- Website Buildora Database Seed (Auto-generated with full GFG-aligned Markdown notes)');
  lines.push('BEGIN;');
  lines.push('');

  let totalSteps = 0;
  let lectureSteps = 0;
  let projectSteps = 0;
  let totalChapters = 0;
  let totalTopics = 0;
  const stepRows = [];
  const chapterRows = [];
  const topicRows = [];
  const variantRows = [];
  const specRows = [];
  const preparedById = new Map(preparedTopics.map((t) => [t.id, t]));

  ROADMAP.forEach((s, si) => {
    totalSteps += 1;
    stepRows.push(
      `('${sqlEscape(s.id)}', '${sqlEscape(s.title)}', ${s.phase}, ${s.isProject ? 'TRUE' : 'FALSE'}, '${sqlEscape(s.isProject ? s.platformNotes || '' : '')}', ${si + 1})`
    );
    if (s.isProject) {
      projectSteps += 1;
      s.choices.forEach((ch, ci) => {
        const vid = `${s.id}-${ch.key}`;
        variantRows.push(
          `('${sqlEscape(vid)}', '${sqlEscape(s.id)}', '${sqlEscape(ch.key)}', '${sqlEscape(ch.title)}', '${sqlEscape(ch.difficulty)}', ${ci + 1})`
        );
        ch.specs.forEach((lbl, spIdx) => {
          const spId = `spec-${s.id}-c${ci + 1}-${spIdx + 1}`;
          specRows.push(
            `('${sqlEscape(spId)}', '${sqlEscape(vid)}', '${sqlEscape(lbl)}', ${spIdx + 1})`
          );
        });
      });
    } else {
      lectureSteps += 1;
      s.chapters.forEach((c, ci) => {
        totalChapters += 1;
        chapterRows.push(
          `('${sqlEscape(c.id)}', '${sqlEscape(s.id)}', '${sqlEscape(c.title)}', ${ci + 1})`
        );
        c.topics.forEach((t, ti) => {
          totalTopics += 1;
          const p = preparedById.get(t.id);
          const body = p ? p.platformNotes : '';
          const fmt = p ? 'markdown' : 'plain';
          const sum = p ? p.aiSummary : '';
          const status = p ? p.sourceStatus : 'draft';
          const verified = p ? 'NOW()' : 'NULL';
          topicRows.push(
            `('${sqlEscape(t.id)}', '${sqlEscape(c.id)}', '${sqlEscape(t.title)}', '${sqlEscape(t.difficulty)}', '${sqlEscape(body)}', '${fmt}', '${sqlEscape(sum)}', '${status}', ${verified}, ${ti + 1})`
          );
        });
      });
    }
  });

  const hero = {
    badge: 'PRODUCTION MERN & FULL-STACK CURRICULUM',
    headlineMain: 'Move from Passive Reading to',
    headlineAccent: 'Verified Code.',
    subheadline: `Follow a ${totalSteps}-step MERN & full-stack engineering sequence with complete GFG-aligned reference notes, interactive project checklists, and automated repository audits.`,
  };
  const metrics = [
    { value: `${totalSteps} Steps`, label: 'Structured Path' },
    { value: `${totalChapters} Lectures`, label: 'Core Modules' },
    { value: `${totalTopics} Topics`, label: 'Official Notes' },
    { value: `${projectSteps} Builds`, label: 'Project Audits' },
  ];
  const refNote = {
    standardTitle: 'CSS Grid vs Flexbox Layout Mechanics',
    standardBody:
      'Use Flexbox for 1D dynamic content distribution along a single axis. Use CSS Grid when establishing explicit 2D matrix layout boundaries.',
  };
  const wsHeader = {
    kicker: 'STRUCTURED CURRICULUM PATHWAY',
    title: 'Workspace',
    quote: '"Someone will smile because of something you built from scratch..."',
    description: `A ${totalSteps}-step GFG-aligned MERN & full-stack pathway across web fundamentals, Git, HTML5, CSS3, JavaScript, TypeScript, React, Tailwind CSS, Node.js, Express, MongoDB, PostgreSQL, Auth/Security, Real-Time/Redis, Next.js, Docker, CI/CD, and System Design.`,
  };

  lines.push('INSERT INTO site_settings (key, value) VALUES');
  lines.push(`('home_hero', '${sqlEscape(JSON.stringify(hero))}'::jsonb),`);
  lines.push(`('home_metrics', '${sqlEscape(JSON.stringify(metrics))}'::jsonb),`);
  lines.push(`('home_reference_note', '${sqlEscape(JSON.stringify(refNote))}'::jsonb),`);
  lines.push(`('workspace_header', '${sqlEscape(JSON.stringify(wsHeader))}'::jsonb)`);
  lines.push('ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();');
  lines.push('');
  lines.push('DELETE FROM curriculum_steps;');
  lines.push('');
  lines.push('INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index) VALUES');
  lines.push(stepRows.join(',\n') + ';');
  lines.push('');
  lines.push('INSERT INTO curriculum_chapters (id, step_id, title, order_index) VALUES');
  lines.push(chapterRows.join(',\n') + ';');
  lines.push('');
  lines.push('INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at, order_index) VALUES');
  lines.push(topicRows.join(',\n') + ';');
  lines.push('');
  lines.push('INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index) VALUES');
  lines.push(variantRows.join(',\n') + ';');
  lines.push('');
  lines.push('INSERT INTO project_specs (id, variant_id, label, order_index) VALUES');
  lines.push(specRows.join(',\n') + ';');
  lines.push('');
  lines.push('COMMIT;');
  lines.push('');

  await fs.writeFile(SEED_PATH, lines.join('\n'), 'utf8');
  console.log(`Sync complete! ${preparedTopics.length}/${allTopicIds.size} topics synced and seed.sql regenerated.`);
}

syncAllNotes()
  .catch((err) => {
    console.error('syncAllNotes failed:', err.message);
    process.exitCode = 1;
  })
  .finally(async () => {
    await closePool();
  });
