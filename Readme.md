# ✨ BUILDORA AI — Architecting Code Mastery

**Buildora AI** is a full-stack, milestone-driven web engineering learning platform and AI-powered repository evaluation workspace. Built with a signature **Obsidian (`#0A0A0B`) & Soft Gold (`#D4AF37`)** light/dark design system and responsive mobile-first UI, it takes builders through a **4-phase, 35-step curriculum** (**124 modules**, **422 topics**, and **11 multi-track project milestones**) backed by contextual AI mentorship, automated GitHub repository audits, and a Live-Mirror Admin CMS.

---

## 🎯 What Is Buildora AI?

Passive video tutorials leave architectural gaps when shipping real production software. **Buildora AI** replaces passive watching with a structured engineering pathway stored in PostgreSQL—pairing dual-layer reference/personal notes and a topic-grounded AI mentor with **4-category GitHub repository audits** and a score-gated peer craftsmanship showcase.

---

## 🚀 Implemented Features

### 🔐 Authentication & Role-Based Access (Clerk + PostgreSQL)
- **Username/Password & OAuth:** Complete Sign Up (`/sign-up`), Sign In (`/sign-in`), Forgot Password / Password Reset, plus **Google** and **GitHub** OAuth via Clerk (`@clerk/nextjs` & `@clerk/express`).
- **Automatic PostgreSQL User Sync:** Express `requireAuth` / `optionalAuth` middleware verifies Clerk JWTs and upserts `clerk_user_id`, `username`, `email`, `avatar_url`, `github_handle`, and `role` into PostgreSQL `users`.
- **Role-Gated Navigation & Defense-in-Depth RBAC:**
  - The **Admin Console** navbar button is hidden from signed-out visitors and student accounts—shown only when `publicMetadata.role === "admin"`.
  - Next.js `src/proxy.ts` protects `/workspace`, `/profile`, `/feedback`, and `/admin`, while Express `requireAdmin` enforces `role === "admin"` on all `/api/admin/*` routes (`401`/`403`).

### 🏠 Public Landing, Telemetry, About Us & Feedback
- **Home Page (`/`):** CMS-editable Hero, 4-part metrics bar, interactive **Architecture Preview** (*AI Repository Audit* vs. *Toggleable Topic Notes* tabs), and live footer telemetry (**Total Builders**, **Active Now**, **Visitors Today**) powered by session heartbeats (`POST /api/telemetry/heartbeat`).
- **About Us (`/about`):** CMS-managed architectural philosophy, *"Our Purpose"* banner, 3 core pillars, clickable **Platform & Community Channels** (Instagram, LinkedIn, YouTube, or custom channels with uploaded/URL images), and **Platform Maintainers** cards.
- **Verified Builder Feedback (`/feedback`):** Live 5-star rating summary & distribution bars, reviews feed, and authenticated review submission form (`General`, `Curriculum`, `Feature Request`, `Bug`).

### 🧑‍💻 Student Curriculum Workspace (`/workspace`)
- **35-Step Structured Pathway:**
  - **24 Lecture Steps** organized as `Step → Lecture/Chapter → Topic` accordions (`124` modules, `422` topics) across **Phase 1–4**.
  - **11 Project Milestones**, each offering **3 Implementation Variants** (`Beginner`, `Intermediate`, `Advanced` tracks) and interactive spec checklists (`X/Y Specs Checked`).
- **Smart Navigation & Filtering:** *"Continue Where You Left Off"* resume banner, Phase quick-jump strip, live keyword search, status filters (*All*, *Lectures*, *Projects*, *Bookmarked ★*, *Completed*), Expand/Collapse All toggle, and floating Back-to-Top button.
- **Single-View Dual Notes System:** Lazy-loaded per topic (`GET /api/topics/:topicId/notes`) with a **Platform | Personal** switch, inline personal-note editing (`PUT`), and 1-click reset to official defaults (`DELETE`).
- **Contextual "Ask Buildora AI" Mentor:** Embedded inside every expanded topic notes panel—pre-loaded with the topic’s title and `platform_notes` context, quick prompts (*Real-world production bug*, *Quiz me with 2 interview questions*), SHA-256 PostgreSQL response caching (`ai_qa_cache`), and per-user rate limiting (`20 req/min`).
- **4-Category AI GitHub Repository Audit:** Submit a public GitHub repo URL (`POST /api/projects/:stepId/audit`, `10 req/min` limit) for automated `0–100` scoring, score deltas, and improvement tips across:
  1. **Code Architecture & Syntax**
  2. **Requirements & Spec Alignment**
  3. **Best Practices & Security**
  4. **UI Precision & Accessibility**
- **Hall of Craftsmanship:** Projects scoring **≥ 90** unlock an opt-in **Showcase Repository** toggle (`PATCH /api/projects/:stepId/showcase`), publishing their architecture and learnings to that step’s peer showcase tab.

### 📊 Builder Profile & Activity Heatmap (`/profile`)
- **Verified Builder Dossier:** Displays avatar, GitHub handle, track progress percentage, `Completed` / `Avg Score` / `Custom Notes` tiles, and Clerk account/password management modal.
- **52-Week (365-Day) Visiting Streak Heatmap:** Calendar-aligned activity grid backed by PostgreSQL `daily_visits` with **Current Streak**, **Longest Streak**, and **Active Visits**.
- **Project Scorecard Grid:** Lists all 11 project milestones with AI scores (or `Pending`), selected tracks, repository URLs, key architectural learnings, and deep links back into `/workspace?step=...`.

### 🛠️ Live-Mirror Admin Console (`/admin`)
- **Exact Live-Mirror CMS:** Mirrors Home, Workspace, About Us, and Feedback views with Light/Dark theme toggle, `Ctrl/Cmd + S` quick-save, `Esc` modal close, dirty-step tracking (`N Unsaved`), and **Preview as Student** modal.
- **Curriculum Tree Management:** Drag-and-drop reordering (`⋮⋮`) for steps and lectures, `+ Lecture Step` / `+ Project Step` insertion popovers, `+ Topic` creation, **Auto-Renumber Steps** (`Step 1..N:` & `Lec 1..N:`), inline `EditableText` editing, difficulty dropdowns, inline Official Platform Notes editing, variant/spec CRUD, and rose-bordered delete confirmation modals.
- **About Us & Cloudinary Media Pipeline:** Box-level editing for Hero/Purpose/Pillars, quick-add buttons for **Instagram**, **LinkedIn**, **YouTube**, and **Other Channel**, **+ Add Contributor**, and signed direct-to-Cloudinary image uploads (`POST /api/admin/media/signature` & `DELETE /api/admin/media`) for both contributor photos and community channel images.

---

## ⚙️ Tech Stack & Service-Oriented Architecture

Buildora AI uses a **3-service polyglot monorepo** with **PostgreSQL** as the single source of truth (no Redis, no LangGraph, and no hardcoded curriculum arrays in the frontend):

| Layer | Technologies | Purpose |
| :--- | :--- | :--- |
| **Frontend** | **Next.js 16 (App Router)**, **React 19**, **TypeScript**, **Tailwind CSS v4**, **Lucide React**, **React Hot Toast** | Public pages, Student Workspace, Profile Heatmap, Clerk Auth, and Admin Console |
| **Auth & Identity** | **Clerk** (`@clerk/nextjs` & `@clerk/express`) | Sign Up/In, Password Reset, Google & GitHub OAuth, `publicMetadata.role` RBAC |
| **Core REST API** | **Node.js (≥22 LTS)**, **Express v5**, **`pg` (`node-postgres`)**, **Helmet**, **CORS**, **Express Rate Limit** | Auth verification/user sync, curriculum CRUD, notes, progress, telemetry, AI proxy, Cloudinary signatures |
| **AI Microservice** | **Python 3.11+**, **FastAPI**, **Pydantic v2**, **LangChain** (`langchain`, `langchain-core`, `langchain-google-genai`), **httpx** | Internal `/internal/ask` mentor chain & `/internal/audit-project` GitHub repo inspection + structured scoring |
| **LLM Engine** | **Google Gemini API** (`gemini-2.5-flash-lite` & `gemini-2.5-flash`) | Fast contextual Q&A mentorship and structured 4-category code repository analysis |
| **Media Storage** | **Cloudinary** (`cloudinary`) | Signed direct browser image uploads & cleanup for Admin contributor and channel assets |
| **Database** | **PostgreSQL 16+** (16 tables) | Curriculum, personal notes, progress, spec checks, AI Q&A cache, project audits, streaks, telemetry & feedback |

### 📂 Monorepo Structure
```text
Buildora/
├── backend/
│   ├── ai service/               # Python 3.11+ + FastAPI + LangChain + Gemini
│   │   ├── app/
│   │   │   ├── chains/           # Linear LCEL mentor & structured audit chains
│   │   │   ├── routers/          # /internal/ask & /internal/audit-project
│   │   │   ├── services/         # GitHub repository tree/file fetcher
│   │   │   ├── config.py         # Pydantic settings
│   │   │   ├── main.py           # FastAPI app, X-Internal-Secret middleware, /health
│   │   │   ├── schemas.py        # Request/response schemas
│   │   │   └── security.py       # Internal secret verification
│   │   └── requirements.txt
│   └── api server/               # Node.js 22+ + Express v5 + PostgreSQL
│       ├── src/
│       │   ├── config/env.js     # Validated environment configuration
│       │   ├── controllers/      # Route handlers (admin, ai, curriculum, feedback, notes, profile, progress, projects, telemetry)
│       │   ├── db/
│       │   │   ├── migrate.js    # Idempotent schema + seed runner (db:init / db:schema)
│       │   │   ├── pool.js       # SSL-aware pg.Pool & transaction helper
│       │   │   ├── schema.sql    # 16 PostgreSQL tables & indexes
│       │   │   └── seed.sql      # 35-step, 124-module, 422-topic curriculum seed
│       │   ├── middleware/       # Clerk auth/RBAC & centralized error handler
│       │   ├── routes/           # Express REST routers (/api/*)
│       │   ├── services/         # aiClient.js, userSync.js, cloudinary.js
│       │   ├── app.js            # Helmet, multi-origin CORS, Clerk, /api/health
│       │   └── server.js         # Graceful SIGINT/SIGTERM HTTP server
│       └── package.json
├── frontend/                     # Next.js 16 + Tailwind v4 + Clerk UI
│   ├── src/
│   │   ├── app/                  # App Router pages (/, /workspace, /profile, /about, /feedback, /admin, /sign-in, /sign-up)
│   │   ├── components/           # Modular admin, home, layout, profile, providers, and workspace components
│   │   ├── hooks/                # useTelemetryHeartbeat
│   │   ├── lib/                  # apiClient.ts, clerkAppearance.ts
│   │   ├── types/                # Shared TypeScript contracts (buildora.ts)
│   │   └── proxy.ts              # Clerk route protection middleware
│   ├── next.config.ts
│   └── package.json
└── Readme.md
```

---

## 🔌 API Overview

### Express Core API (`backend/api server/` — `/api/*`)
- **Health & Public Settings:** `GET /api/health` (supports `?warmup=1` to wake the AI service), `GET /api/site-settings`, `GET /api/telemetry`, `POST /api/telemetry/heartbeat`
- **Curriculum & Notes:** `GET /api/curriculum`, `GET /api/topics/:topicId/notes`, `PUT /api/topics/:topicId/notes`, `DELETE /api/topics/:topicId/notes`
- **Progress, Projects & AI:** `PATCH /api/progress/topics/:topicId`, `PATCH /api/progress/specs/:specId`, `PATCH /api/projects/:stepId/state`, `POST /api/ai/ask`, `POST /api/projects/:stepId/audit`, `PATCH /api/projects/:stepId/showcase`, `GET /api/projects/:stepId/hall-of-craftsmanship`
- **Profile & Feedback:** `GET /api/profile/summary`, `GET /api/feedback`, `POST /api/feedback`
- **Admin CMS (`requireAuth` + `requireAdmin`):**
  - `GET /api/admin/curriculum`, `PATCH /api/admin/reorder`
  - `POST /api/admin/steps`, `POST /api/admin/steps/renumber`, `PATCH /api/admin/steps/:stepId`, `DELETE /api/admin/steps/:stepId`
  - `POST /api/admin/steps/:stepId/chapters`, `PATCH /api/admin/chapters/:chapterId`, `DELETE /api/admin/chapters/:chapterId`
  - `POST /api/admin/chapters/:chapterId/topics`, `PATCH /api/admin/topics/:topicId`, `DELETE /api/admin/topics/:topicId`
  - `PATCH /api/admin/variants/:variantId`, `POST /api/admin/variants/:variantId/specs`, `PATCH /api/admin/specs/:specId`, `DELETE /api/admin/specs/:specId`
  - `PUT /api/admin/site-settings`, `POST /api/admin/media/signature`, `DELETE /api/admin/media`, `GET /api/admin/feedback`

### FastAPI AI Microservice (`backend/ai service/`)
- `GET /health` — Service liveness and active Gemini model names
- `POST /internal/ask` — Topic-grounded Q&A mentor (`X-Internal-Secret` required)
- `POST /internal/audit-project` — GitHub repo fetch + 4-category structured audit (`X-Internal-Secret` required)

---

## 🛠️ Local Setup & Run Commands

### 1. Core REST API & PostgreSQL (`backend/api server/`)
Create `backend/api server/.env`:
```env
PORT=5000
NODE_ENV=development
DATABASE_URL=postgresql://postgres:password@localhost:5432/buildora
CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...
FRONTEND_URL=http://localhost:3000
AI_SERVICE_URL=http://localhost:8000
INTERNAL_AI_SECRET=your_shared_internal_secret

# Optional (required for Admin Cloudinary image uploads)
CLOUDINARY_CLOUD_NAME=...
CLOUDINARY_API_KEY=...
CLOUDINARY_API_SECRET=...
CLOUDINARY_FOLDER=buildora/contributors
```

Install, initialize PostgreSQL schema + seed, and start:
```bash
cd "backend/api server"
npm install
npm run db:init       # Applies schema.sql & idempotent seed.sql (35 steps, 124 modules, 422 topics)
npm run dev           # Starts Express v5 API on http://localhost:5000
```

### 2. FastAPI AI Microservice (`backend/ai service/`)
Create `backend/ai service/.env`:
```env
PORT=8000
GEMINI_API_KEY=your_gemini_api_key
INTERNAL_AI_SECRET=your_shared_internal_secret
GITHUB_TOKEN=optional_github_pat_for_higher_rate_limits
GEMINI_MENTOR_MODEL=gemini-2.5-flash-lite
GEMINI_AUDIT_MODEL=gemini-2.5-flash
```

Create a virtual environment, install dependencies, and start:
```bash
cd "backend/ai service"
python -m venv .venv
# Windows PowerShell: .\.venv\Scripts\Activate.ps1
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

### 3. Next.js 16 Frontend (`frontend/`)
Create `frontend/.env`:
```env
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...
NEXT_PUBLIC_API_URL=http://localhost:5000
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

Install and start:
```bash
cd frontend
npm install
npm run dev           # Starts Next.js 16 on http://localhost:3000
```

### Verification Scripts
- **Frontend:** `npm --prefix frontend run typecheck` (`tsc --noEmit`), `npm --prefix frontend run build` (`next build`)
- **API Server:** `npm --prefix "backend/api server" run db:schema` (`--schema-only`), `npm --prefix "backend/api server" start`
- **AI Service:** `python -m compileall app` (from `backend/ai service/`)

---

## ☁️ Production Deployment Architecture

- **Frontend (`frontend/`):** Deployed on **Vercel** (`NEXT_PUBLIC_API_URL`, Clerk keys, `NEXT_PUBLIC_SITE_URL`).
- **Core API (`backend/api server/`) & AI Service (`backend/ai service/`):** Deployed on **Render** as two Web Services with multi-origin `FRONTEND_URL` CORS support, `GET /api/health?warmup=1` cold-start cascade, and bounded SSR fetches on `/`.
- **Database:** **PostgreSQL 16+** on **Neon** (or Supabase Session Pooler / Render PostgreSQL) using `ssl: { rejectUnauthorized: false }` for non-local hosts in `pool.js`.
- **Admin Access Setup:** In **Clerk Dashboard → Users → Metadata → Public**, assign `{"role": "admin"}` to grant `/admin` Console and `/api/admin/*` access.
