<div align="center">

<img src="./frontend/src/app/icon.svg" alt="Buildora AI Logo" width="68" height="68" />

# BUILDORA AI

### *Move from Watching Tutorials to Verified Code.*

A full-stack, milestone-driven **MERN & Full-Stack Engineering** platform that pairs a **31-step PostgreSQL-backed curriculum** and **651 interlinked Markdown deep-dives** with a **topic-grounded AI mentor**, **automated 4-category GitHub repository audits**, and a **Live-Mirror Admin CMS**.

[![Live Demo](https://img.shields.io/badge/Live_App-buildora--ai--puce.vercel.app-D4AF37?style=for-the-badge&labelColor=0A0A0B)](https://buildora-ai-puce.vercel.app)
[![CI](https://img.shields.io/github/actions/workflow/status/Sourabh24101232/Buildora-AI/ci.yml?branch=main&style=for-the-badge&label=CI&labelColor=0A0A0B)](https://github.com/Sourabh24101232/Buildora-AI/actions/workflows/ci.yml)
[![API Status](https://img.shields.io/badge/API-Express_v5_on_Render-10B981?style=for-the-badge&labelColor=0A0A0B)](https://buildora-api-server.onrender.com/api/health)
[![License: MIT](https://img.shields.io/badge/License-MIT-F4F4F5?style=for-the-badge&labelColor=0A0A0B)](./LICENSE)

![Next.js 16](https://img.shields.io/badge/Next.js_16-0A0A0B?style=flat-square&logo=nextdotjs&logoColor=F4F4F5)
![React 19](https://img.shields.io/badge/React_19-0A0A0B?style=flat-square&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-0A0A0B?style=flat-square&logo=typescript&logoColor=3178C6)
![Tailwind CSS v4](https://img.shields.io/badge/Tailwind_v4-0A0A0B?style=flat-square&logo=tailwindcss&logoColor=06B6D4)
![Node.js 22](https://img.shields.io/badge/Node.js_22-0A0A0B?style=flat-square&logo=nodedotjs&logoColor=339933)
![FastAPI](https://img.shields.io/badge/FastAPI-0A0A0B?style=flat-square&logo=fastapi&logoColor=009688)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL_16-0A0A0B?style=flat-square&logo=postgresql&logoColor=4169E1)
![Google Gemini](https://img.shields.io/badge/Gemini_2.5-0A0A0B?style=flat-square&logo=googlegemini&logoColor=D4AF37)
![Clerk Auth](https://img.shields.io/badge/Clerk_RBAC-0A0A0B?style=flat-square&logo=clerk&logoColor=F4F4F5)

</div>

---

## Why Buildora AI Exists

Most developer roadmaps fail for one simple reason: **watching tutorials and checking boxes proves nothing.**

Buildora AI closes the gap between *studying* and *shipping* by requiring builders to turn concepts into real public GitHub repositories, check off concrete engineering specs, and pass an **automated AI code audit (`0–100`)** before unlocking the peer **Hall of Craftsmanship**.

| 31 Steps | 77 Lectures | 262 Notes | 651 Internal Links | 11 Project Builds | 33 Tracks / 198 Specs |
| :---: | :---: | :---: | :---: | :---: | :---: |
| 4-Phase Progressive Path | Organized Core Modules | Structured Markdown | Zero-Broken `topic://` Graph | AI-Audited Milestones | Beginner / Intermediate / Advanced |

> Designed with an **Obsidian & Soft Gold** dark/light editorial aesthetic, keyboard accessibility, and mobile-first responsive layouts.

---

## Product Preview

<p align="center">
  <img src="./docs/assets/home.png" alt="Buildora AI Landing Page showing 31 Steps, 77 Lectures, 262 Topics, and 11 Builds" width="100%" />
</p>

<table>
  <tr>
    <td width="50%" align="center">
      <strong>Student Workspace (<code>/workspace</code>)</strong><br/>
      <sub>Progress ring, resume banner, phase filters & 31-step accordions</sub><br/><br/>
      <img src="./docs/assets/workspace.png" alt="Student Curriculum Workspace" width="100%" />
    </td>
    <td width="50%" align="center">
      <strong>Builder Profile & 365-Day Heatmap (<code>/profile</code>)</strong><br/>
      <sub>Streak telemetry, verified dossier & 11-project scorecard</sub><br/><br/>
      <img src="./docs/assets/profile-heatmap.png" alt="Builder Profile and 365-day Activity Heatmap" width="100%" />
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <strong>Live-Mirror Admin CMS (<code>/admin</code>)</strong><br/>
      <sub>Drag-and-drop steps/lectures, Auto-Renumber & inline Markdown editor</sub><br/><br/>
      <img src="./docs/assets/admin-cms.png" alt="Live-Mirror Admin CMS Editor" width="100%" />
    </td>
    <td width="50%" align="center">
      <strong>About & Engineering Philosophy (<code>/about</code>)</strong><br/>
      <sub>CMS-managed editorial brand pillars & Obsidian accent contrast</sub><br/><br/>
      <img src="./docs/assets/about.png" alt="Buildora AI About Page" width="100%" />
    </td>
  </tr>
</table>

---

## System Architecture

Buildora AI runs as a **3-service polyglot monorepo** with **PostgreSQL** as the single source of truth — zero Redis, zero unnecessary orchestration overhead, and strict service-to-service boundaries.

```mermaid
flowchart LR
    U["Builder / Admin Browser"] -->|"HTTPS + Clerk Session"| FE["Next.js 16 Frontend<br/>(Vercel · App Router)"]
    FE -->|"REST + Clerk JWT"| API["Express v5 Core API<br/>(Render · Node.js 22+)"]
    FE -.->|"Signed Direct Upload"| CLD["Cloudinary Media CDN"]

    API -->|"Parameterized SQL (pg.Pool)"| DB[("PostgreSQL 16<br/>(Neon · 16 Tables)")]
    API -->|"Verify JWT & Role Sync"| CLK["Clerk Identity"]
    API -->|"HMAC-Style X-Internal-Secret"| AI["FastAPI AI Microservice<br/>(Render · Python 3.11+)"]

    AI -->|"LangChain LCEL"| GEM["Google Gemini 2.5<br/>(Flash-Lite & Flash)"]
    AI -->|"Fetch Tree & Source Files"| GH["GitHub REST API"]
```

### How the AI Repository Audit Works

```mermaid
sequenceDiagram
    actor Dev as Builder
    participant FE as Next.js Workspace
    participant API as Express v5 API
    participant DB as PostgreSQL
    participant AI as FastAPI + LangChain
    participant GH as GitHub API
    participant LLM as Gemini 2.5 Flash

    Dev->>FE: Submit public GitHub repo URL + selected track
    FE->>API: POST /api/projects/:stepId/audit (JWT)
    API->>API: requireAuth + rate limit (10 req/min)
    API->>DB: Load selected variant & spec checklist
    API->>AI: POST /internal/audit-project (X-Internal-Secret)
    AI->>GH: Fetch repository tree & key source files
    AI->>LLM: Structured 4-category rubric evaluation
    LLM-->>AI: Scores (0-100), category feedback & tips
    AI-->>API: Validated Pydantic response
    API->>DB: Persist project_audits & compute score_delta
    API-->>FE: Audit report (unlocks Hall of Craftsmanship if score >= 90)
```

---

## Engineering Decisions That Matter

These aren't just features — each solves a real cost, latency, security, or maintainability problem:

| Problem | Buildora Solution | Why It Matters |
| :--- | :--- | :--- |
| **Long-form notes bloating initial load & LLM cost** | `GET /api/curriculum` omits note bodies for lazy loading, while a separate `ai_summary` column feeds Gemini instead of full 3,000+ char articles. | Keeps workspace load snappy and cuts mentor token usage & latency dramatically. |
| **Repeated AI mentor questions burning API quota** | Deterministic **SHA-256 `(prompt + ai_context)` cache** stored directly in PostgreSQL (`ai_qa_cache`), automatically invalidated when an admin edits a topic's notes or summary. | Sub-millisecond cached answers with zero Redis infrastructure cost. |
| **External links bouncing learners off-platform** | Custom `react-markdown` + `remark-gfm` + `rehype-sanitize` pipeline with a strict `urlTransform` supporting **`topic://` internal jumps** (`651` validated links, `0` broken) and a **Back** history stack. | XSS-safe rich tables/code blocks (preserving HTML tags accurately) with Wikipedia-style topic exploration inside the app. |
| **Serverless cold starts hurting UX** | `GET /api/health?warmup=1` fires an async wake-up ping to the FastAPI AI microservice as soon as a visitor lands on `/`. | Hides Render free-tier cold start before the user ever clicks *Ask Buildora AI*. |
| **Database security & multi-layer RBAC** | Defense-in-depth: Next.js route proxy + Express Clerk JWT verification + PostgreSQL `role` checks + timing-safe `X-Internal-Secret` middleware blocking direct access to FastAPI `/internal/*`. | Zero single-point-of-failure auth bypasses; parameterized SQL everywhere. |
| **Monolithic SQL dumps bloating Git diffs** | Curriculum lives in modular JS (`syllabus/roadmapPart*.js`) + `262` standalone `.md` files with automated link auditing (`npm run db:sync-all-notes`). The generated `seed.sql` is backed up in a separate private `Buildora-Syllabus` repo and `.gitignore`d here. | Clean Git history, accurate language metrics, and zero broken internal links before any DB sync. |

---

## Core Product Walkthrough

### 1. Student Workspace (`/workspace`)
- **4-Phase, 31-Step Progressive Pathway:** Every project milestone strictly uses *only* concepts learned up to that step — moving cleanly from Web Fundamentals → Git → HTML5 → CSS3 → JavaScript → TypeScript → React → **Tailwind CSS** → Node.js → Express → MongoDB → **SQL/PostgreSQL** → Auth/Security → Real-Time/Redis → **Next.js** → Docker/CI-CD → **System Design** → Capstone.
- **Dual-Layer Notes System:** Toggle smoothly between **Platform** (rich GFM Markdown with comparison tables, diagrams, code blocks & `topic://` jump links) and **Personal** (editable notes saved via `PUT`, 1-click reset via `DELETE`).
- **Ask Buildora AI Mentor:** Embedded inside every topic panel with one-click interview prompts (*Real-world production bug*, *Quiz me with 2 interview questions*), PostgreSQL SHA-256 caching, and `20 req/min` rate limiting.
- **4-Category AI Repository Auditor:** Scores any public GitHub repo (`0–100` with delta tracking) across:
  1. **Code Architecture & Syntax**
  2. **Requirements & Spec Alignment**
  3. **Best Practices & Security**
  4. **UI Precision & Accessibility**
- **Hall of Craftsmanship:** Opt-in peer showcase unlocked strictly by PostgreSQL constraint (`CHECK (NOT is_showcased OR overall_score >= 90)`).
- **Smart Navigation:** *Continue Where You Left Off* banner, Phase quick-jump strip, live keyword search, bookmark/completion filters, and Expand/Collapse All.

### 2. Builder Profile & Activity Heatmap (`/profile`)
- Verified builder dossier (`Completed`, `Avg Score`, `Custom Notes`, GitHub handle, Clerk account management).
- **365-Day Visiting Streak Heatmap** powered by `daily_visits` with Current Streak, Longest Streak, and Active Visits.
- Complete **11-Project Scorecard Grid** with deep links straight back into `/workspace?step=...`.

### 3. Live-Mirror Admin Console (`/admin`)
- Exact visual mirror of Home, Workspace, About Us, and Feedback with **Write / Preview** Markdown topic editing, `Format` (`plain`/`markdown`), `Source Status`, and `AI Summary` fields.
- Drag-and-drop (`⋮⋮`) reordering, `+ Lecture Step` / `+ Project Step` insertion, **Auto-Renumber Steps**, `Ctrl/Cmd + S` quick save, **Preview as Student** modal, and dirty-state tracking.
- **Signed Direct-to-Cloudinary Media Pipeline** (`POST /api/admin/media/signature` & `DELETE /api/admin/media`) for team maintainer portraits and community channel assets.

### 4. Landing, About & Verified Feedback (`/`, `/about`, `/feedback`)
- CMS-editable Hero, live metrics bar, interactive Architecture Preview tabs, session-heartbeat footer telemetry (**Total Builders**, **Active Now**, **Visitors Today**), and authenticated 5-star review feed with distribution bars.

---

<details>
<summary><strong>Explore the Complete 31-Step Curriculum Map (20 Lecture Steps · 11 Project Milestones)</strong></summary>

#### Phase 1 — Web Foundations & Version Control
1. **Web Fundamentals & How the Internet Works** (5 lectures · 21 topics)
2. **Terminal, Git & GitHub** (4 lectures · 14 topics)
3. **HTML5** (5 lectures · 17 topics)
4. **Mini Project 1 — Semantic Web** *(3 tracks: Portfolio · Blog Archive · Static Docs Hub)*
5. **CSS3 & Responsive Design** (6 lectures · 22 topics)
6. **Mini Project 2 — Responsive UI** *(3 tracks: E-Commerce Grid · Media Reader · SaaS Layout Matrix)*

#### Phase 2 — JavaScript, TypeScript, React & Tailwind
7. **JavaScript Fundamentals** (5 lectures · 20 topics)
8. **Advanced JavaScript, DOM & Async Programming** (5 lectures · 22 topics)
9. **Major Project 1 — Interactive JS App** *(3 tracks: Weather/Currency · Kanban Board · Quiz/Flashcard Engine)*
10. **TypeScript Fundamentals** (3 lectures · 10 topics)
11. **React.js Core** (5 lectures · 16 topics)
12. **React Routing, Forms, Data Fetching & State Management** (4 lectures · 12 topics)
13. **Tailwind CSS** (2 lectures · 6 topics)
14. **React Performance, Patterns & Frontend Testing** (3 lectures · 9 topics)
15. **Major Project 2 — React & Tailwind App** *(3 tracks: Habit Tracker · Storefront UI · SaaS Analytics UI)*

#### Phase 3 — Backend, Databases, Auth, Security & Real-Time
16. **Node.js Runtime & Core Modules** (4 lectures · 14 topics)
17. **Mini Project 3 — Node.js CLI & Streams Tool** *(3 tracks: Markdown CLI · Streaming Log Parser · CSV/Hash Pipeline)*
18. **Express.js & RESTful API Design** (3 lectures · 11 topics)
19. **Mini Project 4 — Express REST API** *(3 tracks: Notes API · Event Booking · Rate-Limited Gateway)*
20. **MongoDB & Mongoose ODM** (5 lectures · 14 topics)
21. **Mini Project 5 — MongoDB & Mongoose Backend** *(3 tracks: Expense Store · Catalog Analytics · Faceted Search)*
22. **SQL & PostgreSQL Essentials** (3 lectures · 9 topics)
23. **Mini Project 6 — SQL & PostgreSQL Relational API** *(3 tracks: Library/Enrollment · Ledger · Job Board Analytics)*
24. **Full-Stack MERN Integration, Authentication & Security** (3 lectures · 11 topics)
25. **Real-Time Communication, Media Uploads & Redis Caching** (3 lectures · 7 topics)
26. **Major Project 3 — Full-Stack MERN App** *(3 tracks: Live Task Board · PM/Blog Platform · Real-Time Marketplace)*

#### Phase 4 — Next.js, DevOps, Testing & System Design
27. **Next.js (App Router & Full-Stack React)** (3 lectures · 7 topics)
28. **Mini Project 7 — Next.js Full-Stack App** *(3 tracks: MDX Blog · Feedback Portal · Multi-Tenant SaaS Starter)*
29. **Backend Testing, Docker, CI/CD & Cloud Deployment** (3 lectures · 10 topics)
30. **System Design Basics for MERN Freshers** (3 lectures · 10 topics)
31. **Major Project 4 — Production Full-Stack Capstone** *(3 tracks: Knowledge Hub · SaaS Collaboration · High-Scale Marketplace)*

</details>

---

<details>
<summary><strong>Monorepo Structure & Tech Stack Details</strong></summary>

```text
Buildora/
├── backend/
│   ├── ai service/                  # Python 3.11+ · FastAPI · LangChain · Gemini 2.5
│   │   ├── app/
│   │   │   ├── chains/              # Linear LCEL mentor & structured audit chains
│   │   │   ├── routers/             # /internal/ask & /internal/audit-project
│   │   │   ├── services/            # GitHub repository tree & file fetcher
│   │   │   ├── config.py            # Pydantic Settings
│   │   │   ├── main.py              # X-Internal-Secret middleware & /health
│   │   │   ├── schemas.py           # Strict Pydantic v2 contracts
│   │   │   └── security.py          # Constant-time secret verification
│   │   └── requirements.txt
│   └── api server/                  # Node.js 22+ · Express v5 · PostgreSQL (pg)
│       ├── src/
│       │   ├── config/env.js        # Validated environment loader
│       │   ├── controllers/         # admin, ai, curriculum, feedback, notes, profile, progress, projects, telemetry
│       │   ├── db/
│       │   │   ├── content/step-*/  # 262 standalone structured Markdown notes + manifests
│       │   │   ├── syllabus/        # Structured 31-step roadmap source modules
│       │   │   ├── applySyllabus.js # Transactional curriculum builder & validator
│       │   │   ├── syncAllNotes.js  # Link/format auditor & full DB note sync
│       │   │   ├── syncStepNotes.js # Single-step isolated note sync
│       │   │   ├── migrate.js       # Idempotent schema.sql runner
│       │   │   ├── pool.js          # SSL-aware pg.Pool & transaction helper
│       │   │   └── schema.sql       # 16 PostgreSQL tables, constraints & indexes
│       │   ├── middleware/          # Clerk auth/RBAC & centralized error handler
│       │   ├── routes/              # Modular Express v5 REST routers
│       │   ├── services/            # aiClient.js, userSync.js, cloudinary.js
│       │   ├── app.js               # Helmet, multi-origin CORS, Clerk, /api/health
│       │   └── server.js            # Graceful SIGINT/SIGTERM startup
│       └── package.json
├── frontend/                        # Next.js 16 · React 19 · TypeScript · Tailwind v4
│   ├── src/
│   │   ├── app/                     # /, /workspace, /profile, /about, /feedback, /admin, /sign-in, /sign-up
│   │   ├── components/              # admin, home, layout, profile, providers, workspace (incl. MarkdownNoteRenderer)
│   │   ├── hooks/                   # useTelemetryHeartbeat
│   │   ├── lib/                     # apiClient.ts, clerkAppearance.ts, markdownUtils.ts
│   │   ├── types/                   # Shared TypeScript contracts (buildora.ts)
│   │   └── proxy.ts                 # Clerk route protection
│   └── package.json
└── Readme.md
```

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS v4, `react-markdown`, `remark-gfm`, `rehype-sanitize`, Lucide React, React Hot Toast |
| **Identity & RBAC** | Clerk (`@clerk/nextjs` & `@clerk/express`) — Email/Password, Reset, Google & GitHub OAuth, `publicMetadata.role` |
| **Core REST API** | Node.js 22+, Express v5, `pg`, Helmet, CORS, Express Rate Limit |
| **AI Microservice** | Python 3.11+, FastAPI, Pydantic v2, LangChain (`langchain-google-genai`), `httpx` |
| **Models** | Google Gemini `gemini-2.5-flash-lite` (mentor Q&A) & `gemini-2.5-flash` (4-category code audit) |
| **Database & Media** | PostgreSQL 16+ (Neon · 16 tables) & Cloudinary (signed direct uploads) |
| **Hosting** | Vercel (frontend) · Render (Express API + FastAPI AI service) · Neon (Postgres) |

</details>

---

<details>
<summary><strong>API Reference (Express v5 Core API + FastAPI AI Service)</strong></summary>

#### Public & Student Endpoints (`/api/*`)
| Domain | Endpoints |
| :--- | :--- |
| **Health & Telemetry** | `GET /api/health` (`?warmup=1`), `GET /api/site-settings`, `GET /api/telemetry`, `POST /api/telemetry/heartbeat` |
| **Curriculum & Notes** | `GET /api/curriculum`, `GET /api/topics/:topicId/notes`, `PUT /api/topics/:topicId/notes`, `DELETE /api/topics/:topicId/notes` |
| **Progress & Projects** | `PATCH /api/progress/topics/:topicId`, `PATCH /api/progress/specs/:specId`, `PATCH /api/projects/:stepId/state` |
| **AI & Showcase** | `POST /api/ai/ask` (`20/min`), `POST /api/projects/:stepId/audit` (`10/min`), `PATCH /api/projects/:stepId/showcase`, `GET /api/projects/:stepId/hall-of-craftsmanship` |
| **Profile & Feedback** | `GET /api/profile/summary`, `GET /api/feedback`, `POST /api/feedback` |

#### Admin Endpoints (`requireAuth` + `requireAdmin` — `/api/admin/*`)
- `GET /curriculum` · `PATCH /reorder` · `PUT /site-settings` · `GET /feedback`
- `POST /steps` · `POST /steps/renumber` · `PATCH /steps/:stepId` · `DELETE /steps/:stepId`
- `POST /steps/:stepId/chapters` · `PATCH /chapters/:chapterId` · `DELETE /chapters/:chapterId`
- `POST /chapters/:chapterId/topics` · `PATCH /topics/:topicId` · `DELETE /topics/:topicId`
- `PATCH /variants/:variantId` · `POST /variants/:variantId/specs` · `PATCH /specs/:specId` · `DELETE /specs/:specId`
- `POST /media/signature` · `DELETE /media`

#### Internal FastAPI AI Service (`X-Internal-Secret` required for `/internal/*`)
- `GET /health` · `POST /internal/ask` · `POST /internal/audit-project`

</details>

---

## Local Setup

> **Note:** The generated `seed.sql` dump is intentionally excluded from Git via `.gitignore` (backed up in a separate private `Buildora-Syllabus` repository) so this repo stays lightweight. Generate and sync everything directly from the structured source modules below.

### 1. Core API & PostgreSQL (`backend/api server/`)
```env
PORT=5000
NODE_ENV=development
DATABASE_URL=postgresql://postgres:password@localhost:5432/buildora
CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...
FRONTEND_URL=http://localhost:3000
AI_SERVICE_URL=http://localhost:8000
INTERNAL_AI_SECRET=your_shared_internal_secret

# Optional (Admin Cloudinary uploads)
CLOUDINARY_CLOUD_NAME=...
CLOUDINARY_API_KEY=...
CLOUDINARY_API_SECRET=...
CLOUDINARY_FOLDER=buildora/contributors
```
```bash
cd "backend/api server"
npm install
npm run db:schema          # Apply idempotent schema.sql (16 tables & indexes)
npm run db:apply-syllabus  # Build 31 steps, 77 lectures, 33 variants & 198 specs
npm run db:sync-all-notes  # Validate & sync all 262 Markdown notes (651 internal links)
npm run dev                # Start Express v5 API on http://localhost:5000
```

### 2. FastAPI AI Microservice (`backend/ai service/`)
```env
PORT=8000
GEMINI_API_KEY=your_gemini_api_key
INTERNAL_AI_SECRET=your_shared_internal_secret
GITHUB_TOKEN=optional_github_pat
GEMINI_MENTOR_MODEL=gemini-2.5-flash-lite
GEMINI_AUDIT_MODEL=gemini-2.5-flash
```
```bash
cd "backend/ai service"
python -m venv .venv
# PowerShell: .\.venv\Scripts\Activate.ps1 | macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

### 3. Next.js 16 Frontend (`frontend/`)
```env
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...
NEXT_PUBLIC_API_URL=http://localhost:5000
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```
```bash
cd frontend
npm install
npm run dev                # Start Next.js 16 on http://localhost:3000
```

### Quality & Validation Checks
```bash
npm --prefix frontend run typecheck                         # Strict TypeScript check
npm --prefix frontend run build                             # Next.js 16 production build
node "backend/api server/src/db/syncAllNotes.js" --audit-only  # Validate 262 notes & 651 links
python -m compileall "backend/ai service/app"               # FastAPI syntax check
```

---

## Challenges, Lessons & What's Next

**Key Engineering Lessons**
- **Local vs Production Schema Drift:** Pushing new columns (`content_format`, `ai_summary`, `source_status`) triggered a `42703` mismatch on Render against Neon before production SQL ran — led to idempotent `ALTER TABLE ... IF NOT EXISTS` migrations and clean CI checks validating the schema/note contract.
- **Controlling LLM Cost on Long-Form Content:** Replacing 1-paragraph notes with 262 full Markdown deep-dives risked bloated Gemini prompts; separating a concise `ai_summary` column keeps mentor responses fast, focused, and predictable in token usage.
- **Keeping a Polyglot Repo Clean:** Offloading the 932 KB auto-generated `seed.sql` dump into a separate private **`Buildora-Syllabus`** backup repo (and `.gitignore`ing it here) restored clean diffs and accurate GitHub language stats while keeping all 262 source `.md` notes audited in CI.

**Roadmap**
- Streaming Server-Sent Events (SSE) token delivery for *Ask Buildora AI*
- `pgvector` semantic search across all 262 curriculum Markdown notes
- `ETag` / conditional `304 Not Modified` caching on `GET /api/curriculum`
- Playwright end-to-end smoke tests running inside GitHub Actions

---

## Admin Access & Deployment Notes

- **Frontend:** Vercel (`frontend/`) with Clerk keys and `NEXT_PUBLIC_API_URL`.
- **Core API & AI Service:** Two Render Web Services with multi-origin `FRONTEND_URL` CORS and `GET /api/health?warmup=1` cold-start warmup.
- **Database:** Neon PostgreSQL 16+ with SSL enabled automatically for non-local hosts in `pool.js`.
- **Granting Admin Access:** Set `{"role": "admin"}` under **Clerk Dashboard → Users → Metadata → Public** to unlock `/admin` and `/api/admin/*`.

---

<div align="center">

Built by **Sourabh Kumar** ([@Sourabh24101232](https://github.com/Sourabh24101232))

**[Try Buildora AI Live →](https://buildora-ai-puce.vercel.app)**

</div>
