import fs from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { closePool, withTransaction } from './pool.js';
import { ROADMAP_PART_1 } from './syllabus/roadmapPart1.js';
import { ROADMAP_PART_2 } from './syllabus/roadmapPart2.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const CONTENT_STEP1_DIR = path.join(__dirname, 'content', 'step-1');
const SEED_PATH = path.join(__dirname, 'seed.sql');

const ROADMAP = [...ROADMAP_PART_1, ...ROADMAP_PART_2];
const ALLOWED_DIFFICULTIES = new Set(['Beginner', 'Intermediate', 'Advanced']);

function sqlEscape(value) {
  return String(value).replace(/'/g, "''");
}

function buildStarterNote(stepTitle, chapterTitle, topicTitle) {
  const cleanStep = stepTitle.replace(/^Step\s*\d+\s*:\s*/i, '');
  const cleanChapter = chapterTitle.replace(/^Lec\s*\d+\s*:\s*/i, '');
  return `Reference notes for **${topicTitle}** (${cleanStep} — ${cleanChapter}) will be populated in the upcoming GFG-aligned notes rollout.`;
}

function buildStarterAiSummary(stepTitle, chapterTitle, topicTitle) {
  const cleanStep = stepTitle.replace(/^Step\s*\d+\s*:\s*/i, '');
  const cleanChapter = chapterTitle.replace(/^Lec\s*\d+\s*:\s*/i, '');
  return `${topicTitle} under ${cleanChapter} in ${cleanStep}.`;
}

async function loadPreservedMarkdownNotes() {
  const manifestPath = path.join(CONTENT_STEP1_DIR, 'manifest.json');
  const rawManifest = await fs.readFile(manifestPath, 'utf8');
  const manifest = JSON.parse(rawManifest);
  const summaryByFile = new Map();
  for (const item of manifest.topics) {
    summaryByFile.set(item.file, {
      aiSummary: item.aiSummary || '',
      sourceStatus: item.sourceStatus || 'gfg_aligned',
    });
  }

  const files = await fs.readdir(CONTENT_STEP1_DIR);
  const mdByFile = new Map();
  for (const file of files) {
    if (!file.endsWith('.md')) continue;
    const content = (await fs.readFile(path.join(CONTENT_STEP1_DIR, file), 'utf8')).trim();
    const meta = summaryByFile.get(file) || { aiSummary: '', sourceStatus: 'gfg_aligned' };
    mdByFile.set(file, { markdown: content, ...meta });
  }
  return mdByFile;
}

function validateAndFlatten(roadmap, mdByFile) {
  const stepIds = new Set();
  const chapterIds = new Set();
  const topicIds = new Set();
  const variantIds = new Set();
  const specIds = new Set();

  const steps = [];
  const chapters = [];
  const topics = [];
  const variants = [];
  const specs = [];

  let lectureStepsCount = 0;
  let projectStepsCount = 0;

  roadmap.forEach((step, stepIdx) => {
    if (stepIds.has(step.id)) throw new Error(`Duplicate step ID: ${step.id}`);
    stepIds.add(step.id);

    if (!Number.isInteger(step.phase) || step.phase < 1 || step.phase > 4) {
      throw new Error(`Invalid phase ${step.phase} for ${step.id}`);
    }

    steps.push({
      id: step.id,
      title: step.title,
      phase: step.phase,
      isProject: Boolean(step.isProject),
      platformNotes: step.isProject ? step.platformNotes || '' : '',
      orderIndex: stepIdx + 1,
    });

    if (step.isProject) {
      projectStepsCount += 1;
      if (!Array.isArray(step.choices) || step.choices.length !== 3) {
        throw new Error(`Project step ${step.id} must have exactly 3 choices.`);
      }
      step.choices.forEach((choice, vIdx) => {
        if (!ALLOWED_DIFFICULTIES.has(choice.difficulty)) {
          throw new Error(`Invalid difficulty ${choice.difficulty} on ${step.id}`);
        }
        const variantId = `${step.id}-${choice.key}`;
        if (variantIds.has(variantId)) throw new Error(`Duplicate variant ID: ${variantId}`);
        variantIds.add(variantId);

        variants.push({
          id: variantId,
          stepId: step.id,
          variantKey: choice.key,
          title: choice.title,
          difficulty: choice.difficulty,
          orderIndex: vIdx + 1,
        });

        choice.specs.forEach((label, sIdx) => {
          const specId = `spec-${step.id}-c${vIdx + 1}-${sIdx + 1}`;
          if (specIds.has(specId)) throw new Error(`Duplicate spec ID: ${specId}`);
          specIds.add(specId);
          specs.push({ id: specId, variantId, label, orderIndex: sIdx + 1 });
        });
      });
    } else {
      lectureStepsCount += 1;
      step.chapters.forEach((chapter, cIdx) => {
        if (chapterIds.has(chapter.id)) throw new Error(`Duplicate chapter ID: ${chapter.id}`);
        chapterIds.add(chapter.id);

        chapters.push({
          id: chapter.id,
          stepId: step.id,
          title: chapter.title,
          orderIndex: cIdx + 1,
        });

        chapter.topics.forEach((topic, tIdx) => {
          if (topicIds.has(topic.id)) throw new Error(`Duplicate topic ID: ${topic.id}`);
          topicIds.add(topic.id);
          if (!ALLOWED_DIFFICULTIES.has(topic.difficulty)) {
            throw new Error(`Invalid difficulty ${topic.difficulty} on ${topic.id}`);
          }

          if (topic.mdFile) {
            const loaded = mdByFile.get(topic.mdFile);
            if (!loaded) {
              throw new Error(`Missing markdown file "${topic.mdFile}" for topic ${topic.id}`);
            }
            topics.push({
              id: topic.id,
              chapterId: chapter.id,
              title: topic.title,
              difficulty: topic.difficulty,
              platformNotes: loaded.markdown,
              contentFormat: 'markdown',
              aiSummary: loaded.aiSummary,
              sourceStatus: loaded.sourceStatus,
              hasVerifiedTimestamp: true,
              orderIndex: tIdx + 1,
              mdFile: topic.mdFile,
            });
          } else {
            topics.push({
              id: topic.id,
              chapterId: chapter.id,
              title: topic.title,
              difficulty: topic.difficulty,
              platformNotes: buildStarterNote(step.title, chapter.title, topic.title),
              contentFormat: 'plain',
              aiSummary: buildStarterAiSummary(step.title, chapter.title, topic.title),
              sourceStatus: 'draft',
              hasVerifiedTimestamp: false,
              orderIndex: tIdx + 1,
            });
          }
        });
      });
    }
  });

  // Verify every internal topic:// link inside preserved markdown notes resolves!
  const brokenLinks = [];
  for (const topic of topics) {
    if (topic.contentFormat !== 'markdown') continue;
    const regex = /\]\(topic:\/\/([a-zA-Z0-9_-]+)(?:[?#][^)]*)?\)/g;
    let match;
    while ((match = regex.exec(topic.platformNotes)) !== null) {
      if (!topicIds.has(match[1])) {
        brokenLinks.push(`${topic.id} -> topic://${match[1]}`);
      }
    }
  }
  if (brokenLinks.length > 0) {
    throw new Error(`Broken internal topic:// links:\n- ${brokenLinks.join('\n- ')}`);
  }

  return {
    steps,
    chapters,
    topics,
    variants,
    specs,
    stats: {
      totalSteps: steps.length,
      lectureSteps: lectureStepsCount,
      projectSteps: projectStepsCount,
      totalChapters: chapters.length,
      totalTopics: topics.length,
      markdownTopics: topics.filter((t) => t.contentFormat === 'markdown').length,
      totalVariants: variants.length,
      totalSpecs: specs.length,
    },
  };
}

function generateSeedSql(flat) {
  const { stats } = flat;
  const hero = {
    badge: 'PRODUCTION MERN & FULL-STACK CURRICULUM',
    headlineMain: 'Move from Passive Reading to',
    headlineAccent: 'Verified Code.',
    subheadline: `Follow a ${stats.totalSteps}-step MERN & full-stack engineering sequence with structured reference notes, interactive project checklists, and automated repository audits.`,
  };
  const metrics = [
    { value: `${stats.totalSteps} Steps`, label: 'Structured Path' },
    { value: `${stats.totalChapters} Lectures`, label: 'Core Modules' },
    { value: `${stats.totalTopics} Topics`, label: 'Official Notes' },
    { value: `${stats.projectSteps} Builds`, label: 'Project Audits' },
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
    description: `A ${stats.totalSteps}-step GFG-aligned MERN & full-stack pathway across web fundamentals, Git, HTML5, CSS3, JavaScript, TypeScript, React, Tailwind CSS, Node.js, Express, MongoDB, PostgreSQL, Auth/Security, Real-Time/Redis, Next.js, Docker, CI/CD, and System Design.`,
  };

  const lines = [];
  lines.push(`-- Website Buildora Database Seed (Auto-generated from src/db/syllabus/roadmapPart*.js)`);
  lines.push(`-- ${stats.totalSteps} steps (${stats.lectureSteps} lecture steps, ${stats.projectSteps} project milestones), ${stats.totalChapters} lectures, ${stats.totalTopics} topics, ${stats.totalVariants} variants, ${stats.totalSpecs} specs.`);
  lines.push('');
  lines.push('BEGIN;');
  lines.push('');
  lines.push('-- 1. SITE SETTINGS');
  lines.push('INSERT INTO site_settings (key, value) VALUES');
  lines.push(`('home_hero', '${sqlEscape(JSON.stringify(hero))}'::jsonb),`);
  lines.push(`('home_metrics', '${sqlEscape(JSON.stringify(metrics))}'::jsonb),`);
  lines.push(`('home_reference_note', '${sqlEscape(JSON.stringify(refNote))}'::jsonb),`);
  lines.push(`('workspace_header', '${sqlEscape(JSON.stringify(wsHeader))}'::jsonb)`);
  lines.push('ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();');
  lines.push('');
  lines.push('-- 2. CLEAN REPLACEMENT OF CURRICULUM TABLES');
  lines.push('DELETE FROM curriculum_steps;');
  lines.push('');
  lines.push('-- 3. CURRICULUM STEPS');
  lines.push('INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index) VALUES');
  flat.steps.forEach((s, i) => {
    const comma = i === flat.steps.length - 1 ? ';' : ',';
    lines.push(
      `('${sqlEscape(s.id)}', '${sqlEscape(s.title)}', ${s.phase}, ${s.isProject ? 'TRUE' : 'FALSE'}, '${sqlEscape(s.platformNotes)}', ${s.orderIndex})${comma}`
    );
  });
  lines.push('');
  lines.push('-- 4. CURRICULUM CHAPTERS');
  lines.push('INSERT INTO curriculum_chapters (id, step_id, title, order_index) VALUES');
  flat.chapters.forEach((c, i) => {
    const comma = i === flat.chapters.length - 1 ? ';' : ',';
    lines.push(
      `('${sqlEscape(c.id)}', '${sqlEscape(c.stepId)}', '${sqlEscape(c.title)}', ${c.orderIndex})${comma}`
    );
  });
  lines.push('');
  lines.push('-- 5. CURRICULUM TOPICS');
  lines.push('INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at, order_index) VALUES');
  flat.topics.forEach((t, i) => {
    const comma = i === flat.topics.length - 1 ? ';' : ',';
    const verifiedSql = t.hasVerifiedTimestamp ? 'NOW()' : 'NULL';
    lines.push(
      `('${sqlEscape(t.id)}', '${sqlEscape(t.chapterId)}', '${sqlEscape(t.title)}', '${sqlEscape(t.difficulty)}', '${sqlEscape(t.platformNotes)}', '${sqlEscape(t.contentFormat)}', '${sqlEscape(t.aiSummary)}', '${sqlEscape(t.sourceStatus)}', ${verifiedSql}, ${t.orderIndex})${comma}`
    );
  });
  lines.push('');
  lines.push('-- 6. PROJECT VARIANTS');
  lines.push('INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index) VALUES');
  flat.variants.forEach((v, i) => {
    const comma = i === flat.variants.length - 1 ? ';' : ',';
    lines.push(
      `('${sqlEscape(v.id)}', '${sqlEscape(v.stepId)}', '${sqlEscape(v.variantKey)}', '${sqlEscape(v.title)}', '${sqlEscape(v.difficulty)}', ${v.orderIndex})${comma}`
    );
  });
  lines.push('');
  lines.push('-- 7. PROJECT SPECS');
  lines.push('INSERT INTO project_specs (id, variant_id, label, order_index) VALUES');
  flat.specs.forEach((sp, i) => {
    const comma = i === flat.specs.length - 1 ? ';' : ',';
    lines.push(
      `('${sqlEscape(sp.id)}', '${sqlEscape(sp.variantId)}', '${sqlEscape(sp.label)}', ${sp.orderIndex})${comma}`
    );
  });
  lines.push('');
  lines.push('COMMIT;');
  lines.push('');

  return { sql: lines.join('\n'), hero, metrics, wsHeader };
}

async function applySyllabus() {
  const mdByFile = await loadPreservedMarkdownNotes();
  const flat = validateAndFlatten(ROADMAP, mdByFile);
  const { sql, hero, metrics, wsHeader } = generateSeedSql(flat);

  // Sync content/step-1/manifest.json with the new 5-lecture Step 1 structure
  const step1Topics = flat.topics
    .filter((t) => t.chapterId.startsWith('c-1-'))
    .map((t) => ({
      id: t.id,
      chapterId: t.chapterId,
      title: t.title,
      difficulty: t.difficulty,
      orderIndex: t.orderIndex,
      file: t.mdFile,
      sourceStatus: t.sourceStatus,
      aiSummary: t.aiSummary,
    }));

  const nextManifest = {
    stepId: 'step-1',
    title: 'Step 1: Web Fundamentals & How the Internet Works',
    notesPolicy:
      'Original Buildora Markdown notes aligned strictly to official GeeksforGeeks Web Technology, Computer Networks, Browser Rendering, Security, and DevTools concepts. Related concepts link internally via topic://.',
    topics: step1Topics,
  };

  await fs.writeFile(
    path.join(CONTENT_STEP1_DIR, 'manifest.json'),
    JSON.stringify(nextManifest, null, 2) + '\n',
    'utf8'
  );
  await fs.writeFile(SEED_PATH, sql, 'utf8');

  if (process.argv.includes('--seed-only')) {
    console.log('Generated seed.sql & Step 1 manifest (--seed-only):', flat.stats);
    return;
  }

  await withTransaction(async (client) => {
    await client.query(`DELETE FROM curriculum_steps`);

    for (const s of flat.steps) {
      await client.query(
        `INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index)
         VALUES ($1, $2, $3, $4, $5, $6)`,
        [s.id, s.title, s.phase, s.isProject, s.platformNotes, s.orderIndex]
      );
    }

    for (const c of flat.chapters) {
      await client.query(
        `INSERT INTO curriculum_chapters (id, step_id, title, order_index)
         VALUES ($1, $2, $3, $4)`,
        [c.id, c.stepId, c.title, c.orderIndex]
      );
    }

    for (const t of flat.topics) {
      await client.query(
        `INSERT INTO curriculum_topics (
           id, chapter_id, title, difficulty, platform_notes,
           content_format, ai_summary, source_status, last_verified_at, order_index
         )
         VALUES ($1, $2, $3, $4, $5, $6, $7, $8, CASE WHEN $9 THEN NOW() ELSE NULL END, $10)`,
        [
          t.id,
          t.chapterId,
          t.title,
          t.difficulty,
          t.platformNotes,
          t.contentFormat,
          t.aiSummary,
          t.sourceStatus,
          t.hasVerifiedTimestamp,
          t.orderIndex,
        ]
      );
    }

    for (const v of flat.variants) {
      await client.query(
        `INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index)
         VALUES ($1, $2, $3, $4, $5, $6)`,
        [v.id, v.stepId, v.variantKey, v.title, v.difficulty, v.orderIndex]
      );
    }

    for (const sp of flat.specs) {
      await client.query(
        `INSERT INTO project_specs (id, variant_id, label, order_index)
         VALUES ($1, $2, $3, $4)`,
        [sp.id, sp.variantId, sp.label, sp.orderIndex]
      );
    }

    for (const [key, val] of [
      ['home_hero', hero],
      ['home_metrics', metrics],
      ['workspace_header', wsHeader],
    ]) {
      await client.query(
        `INSERT INTO site_settings (key, value, updated_at)
         VALUES ($1, $2::jsonb, NOW())
         ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW()`,
        [key, JSON.stringify(val)]
      );
    }
  });

  console.log('Applied 31-step syllabus cleanly:', flat.stats);
}

applySyllabus()
  .catch((err) => {
    console.error('Failed to apply syllabus:', err.message);
    process.exitCode = 1;
  })
  .finally(async () => {
    await closePool();
  });
