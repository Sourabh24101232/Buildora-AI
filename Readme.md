# ✨ BUILDORA — Architecting Code Mastery

> 🚧 **Project Status:** Active Development — Crafting a structured web engineering platform, AI repository auditor, and live Admin CMS.

**Website Buildora** is a milestone-driven web engineering learning platform and AI-powered project evaluation workspace. Built with a signature **Obsidian (`#0A0A0B`) & Soft Gold (`#D4AF37`)** aesthetic, it takes builders from semantic web fundamentals to production-grade full-stack systems through structured pathways, contextual AI mentorship, and automated GitHub repository audits.

---

## 🎯 What Is Website Buildora?

Most coding platforms passively stream videos without verifying architectural quality. **Buildora** combines a curated 4-phase engineering curriculum with real-time AI code reviews and peer craftsmanship showcases—turning every project milestone into a verified engineering artifact.

---

## 🚀 Complete Features

### 🔐 Authentication & Identity (Powered by Clerk)
- 🔑 **Username & Password Auth:** Complete Sign Up, Login, and Forgot Password / Password Reset workflows.
- 🌐 **One-Click Social OAuth:** Seamless sign-in with **Google** and **GitHub** accounts.
- 🛡️ **Role-Based Access Control:** Automatic session verification separating **Builders (Students)** from **Admins (`/admin`)** with real-time PostgreSQL user syncing.

### 🧑‍💻 Student Learning Workspace
- 🏠 **Hero & Live Platform Telemetry:** Real-time footer counters tracking **Total Builders**, **Active Now** (with live emerald pulse), and **Visitors Today**.
- ⚡ **Smart Resume Banner:** *"Continue Where You Left Off"* automatically pinpoints your next incomplete lecture or project milestone for 1-click navigation.
- 🧭 **Phase-Filtered Curriculum:** Filter across `Phase 1`–`Phase 4`, search by keyword, filter by status (*Lectures*, *Projects*, *Bookmarked ★*, *Completed*), and expand or collapse all steps with a single toggle.
- 📝 **Single-View Dual Notes System:** Switch effortlessly between official **Platform Notes** and your own editable **Personal Notes** (with inline editing & 1-click reset to platform defaults).
- 🤖 **"Ask Buildora AI" Contextual Mentor:** Built directly inside every expanded topic notes panel—pre-loaded with that topic's context for instant Q&A, real-world production bug scenarios, and interview drills.

### 🏆 Project Milestones, AI Audits & Community Showcase
- ✅ **Interactive Spec Checklists:** Trackable project expectations (`X/Y Specs Checked`) rendered cleanly with semantic engineering precision.
- 🔍 **4-Category AI GitHub Repository Audit:** Submit your GitHub repo URL to receive granular diagnostic scorecards (`0–100`), score deltas, and actionable improvement tips across:
  1. 🏗️ **Code Architecture & Syntax**
  2. 📋 **Requirements & Spec Alignment**
  3. 🔒 **Best Practices & Security**
  4. ♿ **UI Precision & Accessibility**
- 🏛️ **Hall of Craftsmanship:** Builders scoring **≥ 90** on a project audit unlock an opt-in **"Showcase Repository"** toggle, publishing their architecture to that milestone's peer showcase tab.

### 📊 Builder Profile & Insights
- 🔥 **52-Week Whole-Year Visiting Streak & Contribution Heatmap:** Visual daily activity tracker powered directly by PostgreSQL (`daily_visits`).
- 📈 **Portfolio Scorecard:** Displays your **Average AI Project Score**, itemized scores across every curriculum project, and your Verified Builder Dossier.

### 🛠️ Admin Console (`/admin`)
- 🎛️ **Live Curriculum CMS:** Protected Admin dashboard synced directly to PostgreSQL.
- ↕️ **Drag-and-Drop & Auto-Renumbering:** Reorder steps and lectures effortlessly with six-dot drag handles (`⋮⋮`) and 1-click step renumbering.
- ✏️ **Inline Content & Spec Editor:** Edit platform notes, difficulty tags (`BEGINNER`, `INTERMEDIATE`, `ADVANCED`), project expectations, and contributor rosters.
- 👁️ **Preview as Student:** Inspect any step or project modal exactly as students experience it before publishing.

---

## ⚙️ Tech Stack & Service-Oriented Architecture

Website Buildora uses a **polyglot Service-Oriented Architecture inside a monorepo**—combining a unified Node.js/Express core REST API with a dedicated Python/FastAPI AI microservice, backed by **PostgreSQL** as the single source of truth (zero hardcoded curriculum bloat in the frontend, no Redis, and no LangGraph).

| Layer | Technologies | Purpose |
| :--- | :--- | :--- |
| 🖥️ **Frontend** | **Next.js 16 (App Router)**, **Tailwind CSS v4**, **Lucide React**, **React Hot Toast** | Student Workspace, Profile Heatmap, Auth Views, and Admin Console |
| 🔐 **Auth & Identity** | **Clerk** (`@clerk/nextjs` & `@clerk/express`) | Username/Password, Forgot Password, Google & GitHub OAuth, RBAC |
| ⚙️ **Core REST API** | **Node.js (v22+ LTS)**, **Express.js (v5)**, **`pg` (`node-postgres`)** | Curriculum CRUD, lazy-loaded notes, progress, telemetry & AI proxy |
| 🧠 **AI Microservice** | **Python (3.11+)**, **FastAPI**, **LangChain**, **Pydantic v2** | Linear LCEL chains & structured JSON repository audit scoring |
| ✨ **LLM Engine** | **Google Gemini API** (`gemini-2.5-flash-lite` & `gemini-2.5-flash`) | Contextual topic Q&A mentor & 4-category code repository analysis |
| 🗄️ **Database** | **PostgreSQL 16+** | Curriculum, personal notes, AI response cache, audits & streak logs |

### 📂 Monorepo Structure
```text
Buildora/
├── backend/
│   ├── ai service/     # Python 3.11+ + FastAPI + LangChain + Gemini
│   └── api server/     # Node.js 22+ + Express v5 + PostgreSQL
├── frontend/           # Next.js 16 + Tailwind v4 + Clerk UI
├── .gitignore          # Monorepo ignore rules
└── Readme.md           # Project overview & setup guide
```

---

## 🛠️ Local Setup & Run Commands

1. **PostgreSQL & Express Core API (`backend/api server/`)**
   ```bash
   cd "backend/api server"
   npm install
   # Configure .env (DATABASE_URL, CLERK_SECRET_KEY, CLERK_PUBLISHABLE_KEY, AI_SERVICE_URL, AI_INTERNAL_SECRET)
   npm run db:init       # Apply idempotent schema.sql & seed.sql (27 steps, 21 chapters, 55 topics, 30 variants, 90 specs)
   npm run dev           # Starts Express v5 API on http://localhost:5000
   ```

2. **FastAPI AI Microservice (`backend/ai service/`)**
   ```bash
   cd "backend/ai service"
   python -m venv .venv
   # Windows PowerShell: .\.venv\Scripts\Activate.ps1
   # macOS/Linux: source .venv/bin/activate
   pip install -r requirements.txt
   # Configure .env (GEMINI_API_KEY, AI_INTERNAL_SECRET, optional GITHUB_TOKEN)
   uvicorn app.main:app --reload --port 8000
   ```

3. **Next.js 16 Frontend (`frontend/`)**
   ```bash
   cd frontend
   npm install
   # Configure .env (NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY, CLERK_SECRET_KEY, NEXT_PUBLIC_API_URL)
   npm run dev           # Starts Next.js 16 on http://localhost:3000
   ```

   Additional verification scripts:
   - `frontend/`: `npm run typecheck` (`tsc --noEmit`), `npm run build` (`next build`), `npm run start`
   - `backend/api server/`: `npm run db:schema` (`--schema-only`), `npm run start`
   - `backend/ai service/`: `python -m compileall app`