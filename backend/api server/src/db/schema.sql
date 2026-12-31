-- Website Buildora PostgreSQL Schema (Idempotent)

CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clerk_user_id TEXT NOT NULL UNIQUE,
  username TEXT NOT NULL,
  email TEXT,
  avatar_url TEXT,
  github_handle TEXT,
  role TEXT NOT NULL DEFAULT 'student' CHECK (role IN ('student', 'admin')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS site_settings (
  key TEXT PRIMARY KEY,
  value JSONB NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS curriculum_steps (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  phase INTEGER NOT NULL DEFAULT 1 CHECK (phase BETWEEN 1 AND 4),
  is_project BOOLEAN NOT NULL DEFAULT FALSE,
  platform_notes TEXT NOT NULL DEFAULT '',
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_curriculum_steps_order
  ON curriculum_steps (order_index);

CREATE INDEX IF NOT EXISTS idx_curriculum_steps_phase
  ON curriculum_steps (phase, order_index);

CREATE TABLE IF NOT EXISTS curriculum_chapters (
  id TEXT PRIMARY KEY,
  step_id TEXT NOT NULL REFERENCES curriculum_steps(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_curriculum_chapters_step_order
  ON curriculum_chapters (step_id, order_index);

CREATE TABLE IF NOT EXISTS curriculum_topics (
  id TEXT PRIMARY KEY,
  chapter_id TEXT NOT NULL REFERENCES curriculum_chapters(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  difficulty TEXT NOT NULL DEFAULT 'Beginner' CHECK (difficulty IN ('Beginner', 'Intermediate', 'Advanced')),
  platform_notes TEXT NOT NULL DEFAULT '',
  content_format TEXT NOT NULL DEFAULT 'plain' CHECK (content_format IN ('plain', 'markdown')),
  ai_summary TEXT NOT NULL DEFAULT '',
  source_status TEXT NOT NULL DEFAULT 'draft' CHECK (source_status IN ('draft', 'verified', 'gfg_aligned', 'no_gfg')),
  last_verified_at TIMESTAMPTZ,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Idempotent column migrations for existing databases
ALTER TABLE curriculum_topics
  ADD COLUMN IF NOT EXISTS content_format TEXT NOT NULL DEFAULT 'plain';
ALTER TABLE curriculum_topics
  ADD COLUMN IF NOT EXISTS ai_summary TEXT NOT NULL DEFAULT '';
ALTER TABLE curriculum_topics
  ADD COLUMN IF NOT EXISTS source_status TEXT NOT NULL DEFAULT 'draft';
ALTER TABLE curriculum_topics
  ADD COLUMN IF NOT EXISTS last_verified_at TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_curriculum_topics_chapter_order
  ON curriculum_topics (chapter_id, order_index);

CREATE TABLE IF NOT EXISTS project_variants (
  id TEXT PRIMARY KEY,
  step_id TEXT NOT NULL REFERENCES curriculum_steps(id) ON DELETE CASCADE,
  variant_key TEXT NOT NULL,
  title TEXT NOT NULL,
  difficulty TEXT NOT NULL CHECK (difficulty IN ('Beginner', 'Intermediate', 'Advanced')),
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (step_id, variant_key)
);

CREATE INDEX IF NOT EXISTS idx_project_variants_step_order
  ON project_variants (step_id, order_index);

CREATE TABLE IF NOT EXISTS project_specs (
  id TEXT PRIMARY KEY,
  variant_id TEXT NOT NULL REFERENCES project_variants(id) ON DELETE CASCADE,
  label TEXT NOT NULL,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_project_specs_variant_order
  ON project_specs (variant_id, order_index);

CREATE TABLE IF NOT EXISTS user_topic_progress (
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  topic_id TEXT NOT NULL REFERENCES curriculum_topics(id) ON DELETE CASCADE,
  completed BOOLEAN NOT NULL DEFAULT FALSE,
  bookmarked BOOLEAN NOT NULL DEFAULT FALSE,
  completed_at TIMESTAMPTZ,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, topic_id)
);

CREATE INDEX IF NOT EXISTS idx_user_topic_progress_completed
  ON user_topic_progress (user_id, completed);

CREATE INDEX IF NOT EXISTS idx_user_topic_progress_bookmarked
  ON user_topic_progress (user_id, bookmarked);

CREATE TABLE IF NOT EXISTS user_personal_notes (
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  topic_id TEXT NOT NULL REFERENCES curriculum_topics(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, topic_id)
);

CREATE TABLE IF NOT EXISTS user_project_state (
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  step_id TEXT NOT NULL REFERENCES curriculum_steps(id) ON DELETE CASCADE,
  selected_variant_id TEXT REFERENCES project_variants(id) ON DELETE SET NULL,
  repo_url TEXT NOT NULL DEFAULT '',
  learnings TEXT NOT NULL DEFAULT '',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, step_id)
);

CREATE TABLE IF NOT EXISTS user_spec_checks (
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  spec_id TEXT NOT NULL REFERENCES project_specs(id) ON DELETE CASCADE,
  checked BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, spec_id)
);

CREATE TABLE IF NOT EXISTS project_audits (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  step_id TEXT NOT NULL REFERENCES curriculum_steps(id) ON DELETE CASCADE,
  variant_id TEXT REFERENCES project_variants(id) ON DELETE SET NULL,
  repo_url TEXT NOT NULL,
  overall_score INTEGER NOT NULL CHECK (overall_score BETWEEN 0 AND 100),
  score_delta INTEGER NOT NULL DEFAULT 0,
  category_scores JSONB NOT NULL,
  tips JSONB NOT NULL DEFAULT '[]'::jsonb,
  summary TEXT NOT NULL DEFAULT '',
  is_showcased BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CHECK (NOT is_showcased OR overall_score >= 90)
);

CREATE INDEX IF NOT EXISTS idx_project_audits_user_step_created
  ON project_audits (user_id, step_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_project_audits_hall
  ON project_audits (step_id, is_showcased, overall_score DESC);

CREATE TABLE IF NOT EXISTS ai_qa_cache (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id TEXT NOT NULL REFERENCES curriculum_topics(id) ON DELETE CASCADE,
  prompt_hash TEXT NOT NULL,
  prompt_text TEXT NOT NULL,
  response_text TEXT NOT NULL,
  model_name TEXT NOT NULL DEFAULT 'gemini-2.5-flash-lite',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (topic_id, prompt_hash)
);

CREATE TABLE IF NOT EXISTS daily_visits (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  visit_date DATE NOT NULL DEFAULT CURRENT_DATE,
  visitor_key TEXT NOT NULL,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  activity_count INTEGER NOT NULL DEFAULT 1,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (visit_date, visitor_key)
);

CREATE INDEX IF NOT EXISTS idx_daily_visits_date
  ON daily_visits (visit_date);

CREATE INDEX IF NOT EXISTS idx_daily_visits_user_date
  ON daily_visits (user_id, visit_date DESC);

CREATE TABLE IF NOT EXISTS active_heartbeats (
  session_key TEXT PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_active_heartbeats_last_seen
  ON active_heartbeats (last_seen_at DESC);

CREATE TABLE IF NOT EXISTS feedback_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  author_name TEXT NOT NULL,
  author_role TEXT NOT NULL DEFAULT 'Software Builder',
  category TEXT NOT NULL DEFAULT 'General' CHECK (category IN ('General', 'Bug', 'Curriculum', 'Feature Request')),
  rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
  comment TEXT NOT NULL,
  admin_liked BOOLEAN NOT NULL DEFAULT FALSE,
  admin_liked_by UUID REFERENCES users(id) ON DELETE SET NULL,
  admin_liked_at TIMESTAMPTZ,
  admin_reply TEXT,
  admin_reply_by UUID REFERENCES users(id) ON DELETE SET NULL,
  admin_replied_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Idempotent column migrations for existing databases
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_liked BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_liked_by UUID REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_liked_at TIMESTAMPTZ;
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_reply TEXT;
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_reply_by UUID REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE feedback_submissions
  ADD COLUMN IF NOT EXISTS admin_replied_at TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_feedback_submissions_created
  ON feedback_submissions (created_at DESC);

CREATE INDEX IF NOT EXISTS idx_feedback_submissions_rating
  ON feedback_submissions (rating);

CREATE TABLE IF NOT EXISTS feedback_likes (
  feedback_id UUID NOT NULL REFERENCES feedback_submissions(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (feedback_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_feedback_likes_feedback
  ON feedback_likes (feedback_id);

CREATE TABLE IF NOT EXISTS feedback_replies (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  feedback_id UUID NOT NULL REFERENCES feedback_submissions(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  author_name TEXT NOT NULL,
  is_team_reply BOOLEAN NOT NULL DEFAULT FALSE,
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_feedback_replies_feedback_created
  ON feedback_replies (feedback_id, created_at ASC);

-- One-time idempotent backfill from legacy single-admin columns on feedback_submissions
INSERT INTO feedback_likes (feedback_id, user_id, created_at)
SELECT id, admin_liked_by, COALESCE(admin_liked_at, NOW())
FROM feedback_submissions
WHERE admin_liked = TRUE AND admin_liked_by IS NOT NULL
ON CONFLICT (feedback_id, user_id) DO NOTHING;

INSERT INTO feedback_replies (feedback_id, user_id, author_name, is_team_reply, content, created_at)
SELECT fs.id, fs.admin_reply_by, 'Buildora Team', TRUE, fs.admin_reply, COALESCE(fs.admin_replied_at, NOW())
FROM feedback_submissions fs
WHERE fs.admin_reply IS NOT NULL
  AND BTRIM(fs.admin_reply) <> ''
  AND NOT EXISTS (
    SELECT 1
    FROM feedback_replies fr
    WHERE fr.feedback_id = fs.id
      AND fr.is_team_reply = TRUE
  );
