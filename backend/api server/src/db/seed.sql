-- Website Buildora Database Seed (Idempotent)
-- Populates site_settings, 4-phase 27-step curriculum, chapters, topics with platform_notes,
-- 3-variant project tracks + plain-text semantic project_specs, and baseline feedback.

BEGIN;

-- ============================================================================
-- 1. SITE SETTINGS (Hero, Metrics, Reference Note, Workspace Header, About, Contributors)
-- ============================================================================

INSERT INTO site_settings (key, value) VALUES
(
  'home_hero',
  '{
    "badge": "WHERE PASSION MEETS PRODUCTION CODE",
    "headlineMain": "Transform from Code Reader to",
    "headlineAccent": "Master Builder.",
    "subheadline": "Bridge the gap between passive tutorial consumption and active web building. Master full-stack engineering with structural clarity and automated AI code review."
  }'::jsonb
),
(
  'home_metrics',
  '[
    { "value": "14.2k+", "label": "Active Developers" },
    { "value": "27 Steps", "label": "Curriculum Path" },
    { "value": "94.8%", "label": "Avg AI Score" },
    { "value": "120k+", "label": "Code Audits" }
  ]'::jsonb
),
(
  'home_reference_note',
  '{
    "standardTitle": "CSS Grid vs Flexbox Layout Mechanics",
    "standardBody": "Use Flexbox for 1D dynamic content distribution along a single axis. Use CSS Grid when establishing explicit 2D matrix layout boundaries."
  }'::jsonb
),
(
  'workspace_header',
  '{
    "kicker": "STRUCTURED CURRICULUM PATHWAY",
    "title": "Workspace",
    "quote": "\"Someone will smile because of something you built from scratch...\"",
    "description": "A 27-step structured pathway for web architecture. Track your progress across core steps, graded project choices with interactive checklists, GitHub repository AI evaluations, and capstone applications."
  }'::jsonb
),
(
  'about_content',
  '{
    "tag": "Architectural Philosophy",
    "headline": "Empowering Engineers to Build with Precision",
    "subtext": "Buildora was created to address a critical flaw in modern software education: passive video consumption without rigorous, reflective building leads to fragile knowledge.",
    "purposeTitle": "Beyond Tutorial Hell: The Project-Based Imperative",
    "purposeBody": "True software mastery occurs when an engineer translates abstract concepts into concrete repositories, reflects on their choices, and receives deterministic feedback.",
    "purposeQuote": "\"We do not teach syntax; we cultivate software craftsmanship.\"",
    "pillars": [
      {
        "title": "Dual-Layer Knowledge Integration",
        "desc": "Switch seamlessly between authoritative platform standards and your own editable personal notes on every single lecture topic."
      },
      {
        "title": "Autonomous Code Auditing",
        "desc": "Our Gen AI scorecard evaluates real public repository trees across syntax standards, spec alignment, security, and accessibility."
      },
      {
        "title": "Craftsmanship Over Completion",
        "desc": "We emphasize clean abstractions, accessibility compliance, and structural elegance rather than rushing through modules."
      }
    ],
    "socials": [
      { "name": "GitHub Org", "handle": "@website-buildora", "link": "https://github.com" },
      { "name": "LinkedIn", "handle": "Website Buildora", "link": "https://linkedin.com" },
      { "name": "Twitter / X", "handle": "@buildora_code", "link": "https://twitter.com" },
      { "name": "YouTube Tech", "handle": "Buildora Labs", "link": "https://youtube.com" }
    ]
  }'::jsonb
),
(
  'contributors',
  '[
    {
      "id": "contrib-1",
      "name": "Aarav Sharma",
      "college": "IIT Kharagpur",
      "role": "Lead Architect & AI Systems",
      "image": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&auto=format&fit=crop&q=80",
      "linkedin": "https://linkedin.com"
    },
    {
      "id": "contrib-2",
      "name": "Rohan Mehta",
      "college": "BITS Pilani",
      "role": "Full-Stack Curriculum Lead",
      "image": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&auto=format&fit=crop&q=80",
      "linkedin": "https://linkedin.com"
    },
    {
      "id": "contrib-3",
      "name": "Ananya Verma",
      "college": "NIT Trichy",
      "role": "UX & Design Systems Engineer",
      "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&auto=format&fit=crop&q=80",
      "linkedin": "https://linkedin.com"
    },
    {
      "id": "contrib-4",
      "name": "Vikramaditya Roy",
      "college": "IIIT Hyderabad",
      "role": "Backend & Database Specialist",
      "image": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&auto=format&fit=crop&q=80",
      "linkedin": "https://linkedin.com"
    }
  ]'::jsonb
)
ON CONFLICT (key) DO NOTHING;

-- ============================================================================
-- 2. CURRICULUM STEPS (27 Steps across Phases 1–4)
-- ============================================================================

INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index) VALUES
('step-1',  'Step 1: Web Development Overview',                        1, FALSE, '', 1),
('step-2',  'Step 2: Git & GitHub Version Control',                    1, FALSE, '', 2),
('step-3',  'Step 3: HTML Architecture',                               1, FALSE, '', 3),
('step-4',  'Step 4: Mini Project 1 - Semantic Web Build',             1, TRUE,  'Ensure zero `div` bloat, validate with W3C HTML Validator, and verify screen-reader landmark navigation before submitting your repository.', 4),
('step-5',  'Step 5: CSS & Layout Systems',                            1, FALSE, '', 5),
('step-6',  'Step 6: Mini Project 2 - Responsive UI Engine',           1, TRUE,  'Verify responsive breakpoints from 320px to 1920px using Chrome DevTools and avoid fixed pixel widths on fluid grid containers.', 6),
('step-7',  'Step 7: JavaScript Engine Core',                          2, FALSE, '', 7),
('step-8',  'Step 8: Major Project 1 - Interactive Application',       2, TRUE,  'Keep DOM state synchronized through a single source of truth module and guard all asynchronous boundaries with explicit error UI.', 8),
('step-9',  'Step 9: React Component Engineering',                     2, FALSE, '', 9),
('step-10', 'Step 10: Tailwind CSS Styling',                           2, FALSE, '', 10),
('step-11', 'Step 11: Major Project 2 - React Production Application', 2, TRUE,  'Avoid prop drilling beyond two component layers, keep hooks single-purpose, and audit re-render paths using React DevTools Profiler.', 11),
('step-12', 'Step 12: Backend Fundamentals',                           3, FALSE, '', 12),
('step-13', 'Step 13: Node.js Runtime & Mechanics',                    3, FALSE, '', 13),
('step-14', 'Step 14: Mini Project 3 - Backend Scripting Automation',  3, TRUE,  'Use async `fs/promises` or streams instead of synchronous blocking calls and return non-zero exit codes on fatal CLI errors.', 14),
('step-15', 'Step 15: Express Framework Architecture',                 3, FALSE, '', 15),
('step-16', 'Step 16: Authentication & Authorization Systems',         3, FALSE, '', 16),
('step-17', 'Step 17: Mini Project 4 - Express Service Engine',        3, TRUE,  'Separate Express route definitions from controller/service logic and enforce centralized error middleware across every async handler.', 17),
('step-18', 'Step 18: Database Fundamentals',                          4, FALSE, '', 18),
('step-19', 'Step 19: MongoDB & Mongoose ORM',                         4, FALSE, '', 19),
('step-20', 'Step 20: Mini Project 5 - NoSQL Data Pipeline',           4, TRUE,  'Index every frequent filter and sort field, and validate query plans with `.explain("executionStats")` to eliminate full collection scans.', 20),
('step-21', 'Step 21: Major Project 3 - Production MERN Full-Stack System', 4, TRUE, 'Validate all API inputs at system boundaries, protect sensitive routes at the server layer, and document environment setup cleanly.', 21),
('step-22', 'Step 22: TypeScript (TS) Systems',                        4, FALSE, '', 22),
('step-23', 'Step 23: Next.js App Router Engineering',                 4, FALSE, '', 23),
('step-24', 'Step 24: Mini Project 6 - Type-Safe Serverless Infrastructure', 4, TRUE, 'Enable `strict: true` in `tsconfig.json`, eliminate `any` escapes, and validate every boundary payload with runtime schemas.', 24),
('step-25', 'Step 25: SQL & Relational Engineering',                   4, FALSE, '', 25),
('step-26', 'Step 26: PostgreSQL & Production Database Scaling',       4, FALSE, '', 26),
('step-27', 'Step 27: Major Project 4 - Enterprise Next.js Application', 4, TRUE, 'Combine normalized PostgreSQL constraints, connection pooling, and server-side auth guards for production-grade reliability.', 27)
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 3. CURRICULUM CHAPTERS (21 Lecture Chapters)
-- ============================================================================

INSERT INTO curriculum_chapters (id, step_id, title, order_index) VALUES
('c-1-1',  'step-1',  'Lec 1: Fundamentals of the Modern Web',          1),
('c-1-2',  'step-1',  'Lec 2: Browser Engines & Rendering Pipelines',     2),
('c-1-3',  'step-1',  'Lec 3: Developer Tooling & Runtime Environments',  3),
('c-2-1',  'step-2',  'Lec 1: Source Control & Repository Architecture',  1),
('c-2-2',  'step-2',  'Lec 2: Branching Models & Conflict Resolution',    2),
('c-2-3',  'step-2',  'Lec 3: GitHub Collaboration & CI/CD Basics',       3),
('c-3-1',  'step-3',  'Lec 1: Web Architecture & Semantics',              1),
('c-5-1',  'step-5',  'Lec 1: Box Model & Grid Matrix',                   1),
('c-7-1',  'step-7',  'Lec 1: Execution & Async Dynamics',                1),
('c-9-1',  'step-9',  'Lec 1: Declarative State & Effects',               1),
('c-10-1', 'step-10', 'Lec 1: Production Design Systems',                 1),
('c-12-1', 'step-12', 'Lec 1: Server Protocols & HTTP/S',                 1),
('c-13-1', 'step-13', 'Lec 1: Event Loop & File Stream Engine',           1),
('c-15-1', 'step-15', 'Lec 1: Middleware Pipelines & Routing',            1),
('c-16-1', 'step-16', 'Lec 1: Identity, Tokens & Access Control',         1),
('c-18-1', 'step-18', 'Lec 1: Data Modeling & Storage Theory',            1),
('c-19-1', 'step-19', 'Lec 1: Document Schemas & Indexes',                1),
('c-22-1', 'step-22', 'Lec 1: Type Systems & Generics',                   1),
('c-23-1', 'step-23', 'Lec 1: Server Components & Rendering',             1),
('c-25-1', 'step-25', 'Lec 1: Relational Schemas & Queries',              1),
('c-26-1', 'step-26', 'Lec 1: PostgreSQL Internals & Advanced Capabilities', 1)
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 4. CURRICULUM TOPICS (55 Topics with Complete Platform Notes)
-- ============================================================================

INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, order_index) VALUES
('t-1-1', 'c-1-1', 'How the Web Works: DNS, HTTP/S & Client-Server Architecture', 'Beginner',
 'DNS translates domain names to IP addresses via recursive resolvers. HTTP/3 uses `QUIC` over UDP to eliminate head-of-line blocking, while TLS 1.3 completes encrypted handshakes in 1 RTT.', 1),
('t-1-2', 'c-1-1', 'Frontend vs Backend vs Full-Stack Ecosystems', 'Beginner',
 'Frontend handles UI rendering, accessibility, and client state; Backend manages business rules, authentication, and persistent storage via REST or RPC contracts.', 2),
('t-1-3', 'c-1-2', 'DOM Construction, CSSOM & Render Tree Mechanics', 'Beginner',
 'Browsers tokenize HTML into the DOM and CSS into the CSSOM in parallel, merge visible nodes into the Render Tree, compute Layout geometry, and Paint pixels onto compositor layers.', 1),
('t-1-4', 'c-1-2', 'Critical Rendering Path & Network Waterfall Inspection', 'Intermediate',
 'Minimize render-blocking stylesheets and defer non-critical scripts with `defer` or `async`. Inspect DNS, TCP, TLS, TTFB, and content download phases in the Network waterfall.', 2),
('t-1-5', 'c-1-3', 'Chrome DevTools Mastery & Network Debugging', 'Beginner',
 'Use DevTools Elements, Console, Network throttling, Performance flamegraphs, and Application storage inspectors to isolate layout shifts and failed API payloads rapidly.', 1),
('t-1-6', 'c-1-3', 'Command Line Essentials, Package Managers (npm/pnpm) & Bundlers', 'Beginner',
 'Lockfiles (`package-lock.json`, `pnpm-lock.yaml`) guarantee deterministic dependency trees across machines. Modern bundlers perform tree-shaking and code-splitting for lean production bundles.', 2),

('t-2-1', 'c-2-1', 'Git Internals, Commits, Staging & SHA-1 Tree Hashing', 'Beginner',
 'Git stores snapshots as content-addressed `blob`, `tree`, and `commit` objects inside `.git/objects`. `git add` writes blobs to the staging index before `git commit` records an immutable parent-linked snapshot.', 1),
('t-2-2', 'c-2-1', 'Repository Initialization, .gitignore & Commit Hygiene', 'Beginner',
 'Exclude secrets (`.env`), build artifacts (`.next/`, `dist/`), and dependency caches (`node_modules/`, `.venv/`) via `.gitignore`. Write atomic commits with clear imperative subjects.', 2),
('t-2-3', 'c-2-2', 'Feature Branch Workflows, Merging & Interactive Rebase', 'Intermediate',
 'Isolate work on short-lived feature branches. Use `git merge` to preserve branch topology or `git rebase -i` on local unpushed branches to squash noisy WIP commits into clean history.', 1),
('t-2-4', 'c-2-2', 'Resolving Merge Conflicts, Stashing & Cherry-Picking', 'Intermediate',
 'Resolve conflict markers deliberately by understanding both base and incoming intents. Use `git stash push -u` for quick context switches and `git cherry-pick` for targeted hotfix ports.', 2),
('t-2-5', 'c-2-3', 'Pull Requests, Code Reviews & Forking Workflows', 'Beginner',
 'Keep pull requests focused, explain architectural trade-offs in the PR summary, verify diffs line-by-line before requesting review, and keep forks synced with `upstream/main`.', 1),
('t-2-6', 'c-2-3', 'Automated Linting & Testing with GitHub Actions', 'Intermediate',
 'Automate `lint`, typecheck, and test jobs on every push and pull request using `.github/workflows/*.yml` so regressions are caught before merge.', 2),

('t-3-1', 'c-3-1', 'Semantic HTML5 Elements & Microdata', 'Beginner',
 'Use semantic tags (`main`, `article`, `section`, `nav`, `header`, `footer`) instead of generic `div` containers to preserve accessibility trees, keyboard landmarks, and SEO indexability.', 1),
('t-3-2', 'c-3-1', 'Accessible Forms & Custom Inputs', 'Beginner',
 'Pair every `input`, `select`, and `textarea` with an explicit `label` via matching `for` and `id` attributes, leverage native constraint attributes (`required`, `type="email"`), and announce errors with `aria-describedby`.', 2),
('t-3-3', 'c-3-1', 'SEO Structure & OpenGraph Meta Standards', 'Beginner',
 'Maintain a single descriptive `h1`, logical heading levels (`h2`–`h4`), canonical link tags, and OpenGraph (`og:title`, `og:description`, `og:image`) metadata for rich social previews.', 3),

('t-5-1', 'c-5-1', 'Precision Box Model & Margin Collapse', 'Beginner',
 'Set `box-sizing: border-box` globally so padding and borders stay inside declared widths. Vertical margins collapse between adjacent block siblings unless separated by `display: flex` or `display: grid`.', 1),
('t-5-2', 'c-5-1', 'Flexbox Dynamic 1D Layout Primitives', 'Intermediate',
 'Control distribution along the main axis with `justify-content` and cross-axis alignment with `align-items`. Understand `flex: 1 1 0%` vs `flex: 0 0 auto` when sizing fluid toolbars and cards.', 2),
('t-5-3', 'c-5-1', 'CSS Grid 2D Explicit & Implicit Matrix', 'Intermediate',
 'Use `grid-template-columns: repeat(auto-fit, minmax(260px, 1fr))` for responsive cards without media-query sprawl, and `gap` for consistent gutters across rows and columns.', 3),
('t-5-4', 'c-5-1', 'Custom CSS Properties & Design Tokens', 'Intermediate',
 'Define CSS custom properties (`--bg-primary`, `--accent-gold`) at `:root` and `[data-theme]` scopes to enable zero-runtime Light and Dark mode switching across components.', 4),

('t-7-1', 'c-7-1', 'Execution Context, Lexical Scope & Closures', 'Intermediate',
 'Each function invocation creates an Execution Context with a Lexical Environment. Closures occur when inner functions retain live references to outer scope bindings after the outer frame returns.', 1),
('t-7-2', 'c-7-1', 'Event Loop, Microtasks & Macro Task Queues', 'Advanced',
 'After each call-stack flush, the runtime drains the entire Microtask queue (`Promise.then`, `queueMicrotask`) before advancing to the next Macrotask (`setTimeout`, I/O) or browser paint frame.', 2),
('t-7-3', 'c-7-1', 'Promises, Async/Await & Custom Wrappers', 'Intermediate',
 'Use `Promise.all` for concurrent independent requests and `Promise.allSettled` when partial failures are acceptable. Wrap `await` chains in structured `try/catch` blocks with contextual errors.', 3),
('t-7-4', 'c-7-1', 'DOM Mutation & Event Delegation Engines', 'Intermediate',
 'Attach a single listener on a stable parent container using `event.target.closest(...)` instead of binding hundreds of per-row listeners—reducing memory overhead and supporting dynamic nodes.', 4),

('t-9-1', 'c-9-1', 'Reconciliation Engine & JSX Primitives', 'Intermediate',
 'React compares virtual element trees via Fiber reconciliation. Stable, unique `key` props (never array indices on reorderable lists) preserve component state across renders.', 1),
('t-9-2', 'c-9-1', 'Custom Hook Design & Lifecycle Abstractions', 'Advanced',
 'Extract reusable stateful behavior into `use*` hooks with clean dependency arrays and `useEffect` cleanup functions (`AbortController`, timers, event listeners) to prevent stale closures and leaks.', 2),
('t-9-3', 'c-9-1', 'Context API & Global State Containers', 'Intermediate',
 'Split fast-changing state from stable dispatch/actions contexts to prevent unnecessary subtree re-renders across consumer components.', 3),

('t-10-1', 'c-10-1', 'Atomic Utility Classes & JIT Engine', 'Beginner',
 'Tailwind v4 compiles only the utility classes detected in your source files, delivering tiny CSS bundles while keeping spacing, typography, and color tokens consistent.', 1),
('t-10-2', 'c-10-1', 'Tailwind Config, Plugins & Custom Theme Tokens', 'Intermediate',
 'Use Tailwind v4 CSS-first `@theme` directives inside `globals.css` to map semantic color variables and `next/font` CSS font variables (`--font-serif`, `--font-sans`, `--font-mono`) cleanly.', 2),

('t-12-1', 'c-12-1', 'Client-Server Model & REST Conventions', 'Beginner',
 'Design resource-oriented endpoints (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`) with predictable JSON envelopes and accurate HTTP status semantics (`200`, `201`, `400`, `401`, `403`, `404`, `500`).', 1),
('t-12-2', 'c-12-1', 'Headers, Status Codes & CORS Policies', 'Intermediate',
 'Configure explicit `Access-Control-Allow-Origin` allowlists (never `*` with credentials), handle `OPTIONS` preflight requests cleanly, and return `401` vs `403` accurately.', 2),

('t-13-1', 'c-13-1', 'Non-Blocking I/O & Event Emitter Model', 'Advanced',
 'Node.js delegates async network and file I/O to `libuv` so the single JS thread stays responsive. Never run heavy synchronous `fs.*Sync` or CPU loops on request paths.', 1),
('t-13-2', 'c-13-1', 'Buffer Management & Stream Pipelines', 'Advanced',
 'Use `stream.pipeline()` with `Readable`, `Transform`, and `Writable` streams to process large payloads in bounded memory chunks with automatic backpressure and error cleanup.', 2),

('t-15-1', 'c-15-1', 'Custom Middleware Chains & Error Handlers', 'Intermediate',
 'Express v5 automatically forwards rejected async route promises to centralized error middleware `(err, req, res, next)`. Keep error responses structured and strip stack traces in production.', 1),
('t-15-2', 'c-15-1', 'Modular Router Architecture & Controller Patterns', 'Beginner',
 'Organize API code into `routes/` (HTTP wiring), `controllers/` (request validation & status mapping), and `services/` (domain logic & external calls) for clean testability.', 2),
('t-15-3', 'c-15-1', 'API Rate Limiting, Helmet & CORS Security Headers', 'Intermediate',
 'Apply `helmet()` for hardened HTTP headers, strict `cors({ origin })`, JSON body size limits, and `express-rate-limit` on sensitive AI and mutation endpoints.', 3),

('t-16-1', 'c-16-1', 'Managed Identity & Session Lifecycle Principles', 'Intermediate',
 'Offload credential storage, password reset flows, MFA, and session rotation to dedicated identity providers like Clerk rather than rolling custom password tables.', 1),
('t-16-2', 'c-16-1', 'Stateless Bearer Token Verification & Session Claims', 'Advanced',
 'Verify asymmetric RS256 session tokens at the API boundary using `@clerk/express` (`clerkMiddleware()` + `getAuth(req)`), and auto-sync external `clerk_user_id` records to PostgreSQL.', 2),
('t-16-3', 'c-16-1', 'OAuth 2.0 / OIDC Flows & Role-Based Access Control (RBAC)', 'Advanced',
 'Support Google and GitHub OAuth seamlessly while enforcing `publicMetadata.role === "admin"` on both Next.js route middleware and Express `/api/admin/*` guards.', 3),

('t-18-1', 'c-18-1', 'ACID Guarantees vs BASE Eventual Consistency', 'Intermediate',
 'Atomicity, Consistency, Isolation, and Durability protect financial, progress, and audit invariants in PostgreSQL transactions (`BEGIN`/`COMMIT`/`ROLLBACK`), whereas distributed NoSQL caches trade strict immediacy for horizontal scale.', 1),
('t-18-2', 'c-18-1', 'Relational vs Document Database Architecture', 'Intermediate',
 'Use PostgreSQL when relationships, foreign-key integrity, complex joins, and aggregations matter; hybrid `JSONB` columns give flexible nested payloads inside a strongly consistent relational core.', 2),

('t-19-1', 'c-19-1', 'Document Data Modeling & Relationships', 'Intermediate',
 'Embed tightly bounded child subdocuments read together; reference independent or unbounded collections by ObjectId to prevent exceeding the 16MB BSON document limit.', 1),
('t-19-2', 'c-19-1', 'Mongoose Middleware Hooks & Validations', 'Intermediate',
 'Enforce schema types, enums, and custom validators before writes, and keep `pre` hooks side-effect-safe so bulk operations do not silently bypass invariants.', 2),
('t-19-3', 'c-19-1', 'Aggregation Pipelines & Index Performance', 'Advanced',
 'Place `$match` and `$sort` stages early in aggregation pipelines so MongoDB uses compound indexes before `$group` and `$lookup` stages.', 3),

('t-22-1', 'c-22-1', 'Interface Contracts, Unions & Generics', 'Intermediate',
 'Use discriminated unions (`type Step = LectureStep | ProjectStep`) and generic API response wrappers (`ApiResponse<T>`) to make invalid UI states unrepresentable at compile time.', 1),
('t-22-2', 'c-22-1', 'Strict Type Soundness in React Props & Hooks', 'Intermediate',
 'Enable `strict: true`, type event handlers and `useState` unions explicitly, and avoid `any` escapes when parsing API payloads.', 2),
('t-22-3', 'c-22-1', 'Utility Types (Partial, Pick, Omit, Record)', 'Advanced',
 'Compose `Pick`, `Omit`, `Partial`, and `Record` from canonical domain interfaces instead of duplicating DTO types across components.', 3),

('t-23-1', 'c-23-1', 'React Server Components (RSC) & Boundaries', 'Advanced',
 'Keep data fetching and secrets in Server Components by default; add `"use client"` only at interactive leaves (`Navbar`, accordions, forms) to minimize client JavaScript.', 1),
('t-23-2', 'c-23-1', 'Server Actions & Form Mutations', 'Advanced',
 'Validate every mutation payload, check Clerk auth inside protected handlers, and return structured state errors rather than throwing opaque exceptions to the UI.', 2),
('t-23-3', 'c-23-1', 'Static & Dynamic Rendering Optimization', 'Intermediate',
 'Understand Next.js caching vs dynamic per-user routes (`cookies()`, `headers()`, `no-store`) so personalized workspace progress never leaks stale cached state.', 3),

('t-25-1', 'c-25-1', 'Relational Schema Design, Keys & Normalization (1NF–3NF)', 'Intermediate',
 'Eliminate redundant updates through 3NF table decomposition, enforce `ON DELETE CASCADE` on owned child rows, and apply `CHECK` constraints for domain invariants.', 1),
('t-25-2', 'c-25-1', 'Complex JOINs, Subqueries & Window Functions', 'Advanced',
 'Use `LEFT JOIN`, CTEs (`WITH ...`), and window functions (`ROW_NUMBER() OVER (...)`, `AVG(...)`) to compute latest project audits and streak heatmaps in single round trips.', 2),
('t-25-3', 'c-25-1', 'Parameterized SQL Queries & Migration Workflows', 'Intermediate',
 'Always pass bound parameters (`$1, $2`) to `pg.query()`—never string-interpolate user input—and keep schema migrations idempotent and transaction-wrapped.', 3),

('t-26-1', 'c-26-1', 'PostgreSQL MVCC, Isolation Levels & Transaction Locking', 'Advanced',
 'PostgreSQL Multi-Version Concurrency Control (MVCC) lets readers never block writers and writers never block readers. Use `withTransaction` when multiple tables must commit atomically.', 1),
('t-26-2', 'c-26-1', 'B-Tree, GIN & Partial Indexes with EXPLAIN ANALYZE', 'Advanced',
 'Inspect query plans with `EXPLAIN ANALYZE` to replace expensive sequential scans with targeted composite B-Tree indexes on `(user_id, visit_date DESC)` and GIN indexes on `JSONB`.', 2),
('t-26-3', 'c-26-1', 'JSONB Hybrid Columns, Connection Pooling & PostgreSQL Caching', 'Intermediate',
 'Combine relational foreign keys with `JSONB` columns for flexible rubric scores and use PostgreSQL tables (`ai_qa_cache`, `active_heartbeats`) with `pg.Pool` to eliminate external cache complexity.', 3)
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 5. PROJECT VARIANTS (30 Variants: 3 per Project Milestone Step)
-- ============================================================================

INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index) VALUES
-- Step 4
('step-4-choice-1', 'step-4', 'choice-1', 'Accessible Engineer Portfolio & Resume', 'Beginner', 1),
('step-4-choice-2', 'step-4', 'choice-2', 'Semantic Tech Blog & Article Archive', 'Intermediate', 2),
('step-4-choice-3', 'step-4', 'choice-3', 'Interactive Product Documentation Static Hub', 'Advanced', 3),
-- Step 6
('step-6-choice-1', 'step-6', 'choice-1', 'Responsive E-Commerce Product Catalog Grid', 'Beginner', 1),
('step-6-choice-2', 'step-6', 'choice-2', 'Multi-Column Media Reader with Dynamic Sidebar', 'Intermediate', 2),
('step-6-choice-3', 'step-6', 'choice-3', 'Complex SaaS Analytics Dashboard Wireframe Matrix', 'Advanced', 3),
-- Step 8
('step-8-choice-1', 'step-8', 'choice-1', 'Real-Time Weather & Currency Conversion Widget', 'Beginner', 1),
('step-8-choice-2', 'step-8', 'choice-2', 'Kanban Task Automation Board with Local Storage', 'Intermediate', 2),
('step-8-choice-3', 'step-8', 'choice-3', 'Browser-Based Code Playground Engine with Execution Sandbox', 'Advanced', 3),
-- Step 11
('step-11-choice-1', 'step-11', 'choice-1', 'Minimalist Task & Habit Tracker App', 'Beginner', 1),
('step-11-choice-2', 'step-11', 'choice-2', 'Full-Featured SaaS Platform Console UI', 'Intermediate', 2),
('step-11-choice-3', 'step-11', 'choice-3', 'Real-Time Collaborative Code & Canvas Studio', 'Advanced', 3),
-- Step 14
('step-14-choice-1', 'step-14', 'choice-1', 'Command-Line Markdown to HTML Converter', 'Beginner', 1),
('step-14-choice-2', 'step-14', 'choice-2', 'Automated Log Parsing & System Metrics Collector Daemon', 'Intermediate', 2),
('step-14-choice-3', 'step-14', 'choice-3', 'Multi-Threaded Web Scraper & Data Pipeline CLI', 'Advanced', 3),
-- Step 17
('step-17-choice-1', 'step-17', 'choice-1', 'Simple Notes & Task Microservice API', 'Beginner', 1),
('step-17-choice-2', 'step-17', 'choice-2', 'Secure User Session & Token Authorization API', 'Intermediate', 2),
('step-17-choice-3', 'step-17', 'choice-3', 'Webhook Processing & Rate-Limited Data Gateway API', 'Advanced', 3),
-- Step 20
('step-20-choice-1', 'step-20', 'choice-1', 'Personal Expense & Budget Tagging Store', 'Beginner', 1),
('step-20-choice-2', 'step-20', 'choice-2', 'MongoDB Aggregation Analytics Pipeline', 'Intermediate', 2),
('step-20-choice-3', 'step-20', 'choice-3', 'Full-Text Search Engine with Faceted Indexing', 'Advanced', 3),
-- Step 21
('step-21-choice-1', 'step-21', 'choice-1', 'Team Task Board with Real-Time Updates', 'Beginner', 1),
('step-21-choice-2', 'step-21', 'choice-2', 'Full-Stack Project Management Platform with Role Auth', 'Intermediate', 2),
('step-21-choice-3', 'step-21', 'choice-3', 'Real-Time E-Learning Marketplace with Live Payment Gateways', 'Advanced', 3),
-- Step 24
('step-24-choice-1', 'step-24', 'choice-1', 'Type-Safe Serverless Contact & Feedback API', 'Beginner', 1),
('step-24-choice-2', 'step-24', 'choice-2', 'Edge Function Authentication & Security Middleware', 'Intermediate', 2),
('step-24-choice-3', 'step-24', 'choice-3', 'Serverless Image Transformation & Cloudflare Worker Engine', 'Advanced', 3),
-- Step 27
('step-27-choice-1', 'step-27', 'choice-1', 'Production Next.js Blog with MDX & Relational Comments', 'Beginner', 1),
('step-27-choice-2', 'step-27', 'choice-2', 'Enterprise SaaS App with Clerk, PostgreSQL & Billing', 'Intermediate', 2),
('step-27-choice-3', 'step-27', 'choice-3', 'Multi-Tenant Knowledge Hub with PostgreSQL pgvector RAG Search', 'Advanced', 3)
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 6. PROJECT SPECS (90 Plain-Text Semantic Expectations: 3 per Variant)
-- ============================================================================

INSERT INTO project_specs (id, variant_id, label, order_index) VALUES
-- Step 4
('spec-step-4-c1-1', 'step-4-choice-1', 'Zero `div` overuse — utilize semantic `main`, `header`, `nav`, `article`, and `aside` landmarks correctly.', 1),
('spec-step-4-c1-2', 'step-4-choice-1', 'Full W3C Markup Validation compliance with proper heading hierarchy (H1 through H4).', 2),
('spec-step-4-c1-3', 'step-4-choice-1', 'Accessible contact form using native HTML5 validation attributes and explicit `label` pairings.', 3),

('spec-step-4-c2-1', 'step-4-choice-2', 'Structured JSON-LD schema.org microdata embedded for every published technical article.', 1),
('spec-step-4-c2-2', 'step-4-choice-2', 'Accessible ARIA landmarks, skip-to-content navigation links, and keyboard focus traps.', 2),
('spec-step-4-c2-3', 'step-4-choice-2', 'Complete OpenGraph and Twitter Card meta tag configuration for rich link previews.', 3),

('spec-step-4-c3-1', 'step-4-choice-3', 'Multi-page static architecture with semantic `details`/`summary` accordions and native `dialog` modals.', 1),
('spec-step-4-c3-2', 'step-4-choice-3', 'WCAG 2.1 AAA compliance across all interactive tables, code blocks, and search inputs.', 2),
('spec-step-4-c3-3', 'step-4-choice-3', 'Zero-JS progressive enhancement patterns using native HTML attributes and semantic anchors.', 3),

-- Step 6
('spec-step-6-c1-1', 'step-6-choice-1', 'Fluid layout adaptation across 320px to 1920px viewports without horizontal scrollbars.', 1),
('spec-step-6-c1-2', 'step-6-choice-1', 'Responsive card grid utilizing CSS Grid `repeat(auto-fit, minmax())` without media-query bloat.', 2),
('spec-step-6-c1-3', 'step-6-choice-1', 'Clean Flexbox alignment for product badges, pricing tags, and action buttons.', 3),

('spec-step-6-c2-1', 'step-6-choice-2', 'Mastery of named CSS Grid template areas that reflow seamlessly on tablet and mobile breakpoints.', 1),
('spec-step-6-c2-2', 'step-6-choice-2', 'Sticky navigation header and collapsible off-canvas drawer built with pure CSS transitions.', 2),
('spec-step-6-c2-3', 'step-6-choice-2', 'Fluid typography scaling utilizing modern CSS `clamp()` functions.', 3),

('spec-step-6-c3-1', 'step-6-choice-3', 'Design tokens architecture using CSS custom properties with seamless dark/light theme switching.', 1),
('spec-step-6-c3-2', 'step-6-choice-3', 'Subgrid alignment across nested metric cards, data tables, and chart containers.', 2),
('spec-step-6-c3-3', 'step-6-choice-3', 'Hardware-accelerated micro-interactions using `@keyframes` and `prefers-reduced-motion` queries.', 3),

-- Step 8
('spec-step-8-c1-1', 'step-8-choice-1', 'Asynchronous `fetch` API integration with `async/await` and clean `try/catch` error handling.', 1),
('spec-step-8-c1-2', 'step-8-choice-1', 'Dynamic DOM updates displaying loading spinners, API rate-limit alerts, and cached results.', 2),
('spec-step-8-c1-3', 'step-8-choice-1', 'Debounced search input to prevent excessive network requests while typing.', 3),

('spec-step-8-c2-1', 'step-8-choice-2', 'Modular vanilla JS architecture using ES6 modules with zero external UI frameworks.', 1),
('spec-step-8-c2-2', 'step-8-choice-2', 'State persistence through LocalStorage with automatic JSON serialization and hydration.', 2),
('spec-step-8-c2-3', 'step-8-choice-2', 'Native HTML5 Drag-and-Drop API with event delegation across dynamic task columns.', 3),

('spec-step-8-c3-1', 'step-8-choice-3', 'Custom reactive state store built with JavaScript `Proxy` objects and pub/sub listeners.', 1),
('spec-step-8-c3-2', 'step-8-choice-3', 'Sandboxed `iframe` execution environment capturing `console.log` and runtime exceptions safely.', 2),
('spec-step-8-c3-3', 'step-8-choice-3', 'URL hash state encoding allowing users to share live code snippets via link.', 3),

-- Step 11
('spec-step-11-c1-1', 'step-11-choice-1', 'Clean React functional component tree with clear unidirectional data flow.', 1),
('spec-step-11-c1-2', 'step-11-choice-1', 'Custom hooks (`useLocalStorage`, `useFilter`) encapsulating reusable state logic.', 2),
('spec-step-11-c1-3', 'step-11-choice-1', 'Tailwind CSS responsive layout with persistent dark/light mode toggle.', 3),

('spec-step-11-c2-1', 'step-11-choice-2', 'Global application state managed via React Context and `useReducer` patterns.', 1),
('spec-step-11-c2-2', 'step-11-choice-2', 'Accessible modal dialogs, toast notification queue, and multi-step onboarding wizard.', 2),
('spec-step-11-c2-3', 'step-11-choice-2', 'Memoized expensive computations using `useMemo` and `useCallback` to eliminate re-render lag.', 3),

('spec-step-11-c3-1', 'step-11-choice-3', 'Undo/Redo command-pattern history stack managing complex canvas node states.', 1),
('spec-step-11-c3-2', 'step-11-choice-3', 'Virtualized list rendering for high-volume data layers without frame drops.', 2),
('spec-step-11-c3-3', 'step-11-choice-3', 'Compound component architecture with custom Tailwind design system tokens.', 3),

-- Step 14
('spec-step-14-c1-1', 'step-14-choice-1', 'Asynchronous Node.js file operations (`fs/promises`) reading and writing directory trees.', 1),
('spec-step-14-c1-2', 'step-14-choice-1', 'Command-line argument parser supporting `--input`, `--output`, and `--watch` flags.', 2),
('spec-step-14-c1-3', 'step-14-choice-1', 'Graceful error handling for missing paths, invalid permissions, and malformed files.', 3),

('spec-step-14-c2-1', 'step-14-choice-2', 'Memory-efficient Node.js Readable/Transform/Writable streams processing multi-GB log files.', 1),
('spec-step-14-c2-2', 'step-14-choice-2', 'Custom `EventEmitter` architecture broadcasting threshold alerts and JSON summary reports.', 2),
('spec-step-14-c2-3', 'step-14-choice-2', 'OS module integration tracking CPU load, memory pressure, and process uptime.', 3),

('spec-step-14-c3-1', 'step-14-choice-3', 'Worker Threads (`worker_threads`) pool executing parallel CPU-bound parsing tasks.', 1),
('spec-step-14-c3-2', 'step-14-choice-3', 'Rate-limited HTTP queue with exponential backoff retries and circuit-breaker logic.', 2),
('spec-step-14-c3-3', 'step-14-choice-3', 'Backpressure-aware stream pipeline exporting cleaned records to CSV and NDJSON.', 3),

-- Step 17
('spec-step-17-c1-1', 'step-17-choice-1', 'RESTful CRUD routing structure following MVC principles with clean controller separation.', 1),
('spec-step-17-c1-2', 'step-17-choice-1', 'Request payload validation middleware returning structured 400 Bad Request schemas.', 2),
('spec-step-17-c1-3', 'step-17-choice-1', 'Centralized Express global error-handling middleware with proper HTTP status codes.', 3),

('spec-step-17-c2-1', 'step-17-choice-2', 'Complete authentication flow verified with managed identity session tokens.', 1),
('spec-step-17-c2-2', 'step-17-choice-2', 'Protected API routes enforcing strict bearer token checks and user record syncing.', 2),
('spec-step-17-c2-3', 'step-17-choice-2', 'Role-Based Access Control (RBAC) guard middleware protecting admin-only endpoints.', 3),

('spec-step-17-c3-1', 'step-17-choice-3', 'HMAC-SHA256 cryptographic signature verification for incoming third-party webhook payloads.', 1),
('spec-step-17-c3-2', 'step-17-choice-3', 'Sliding-window rate limiter middleware and idempotency key deduplication.', 2),
('spec-step-17-c3-3', 'step-17-choice-3', 'Structured request correlation IDs and OpenAPI/Swagger documentation specs.', 3),

-- Step 20
('spec-step-20-c1-1', 'step-20-choice-1', 'Strict Mongoose schemas with custom validators, default timestamps, and virtual getters.', 1),
('spec-step-20-c1-2', 'step-20-choice-1', 'Embedded vs referenced document relationships modeled cleanly for category tagging.', 2),
('spec-step-20-c1-3', 'step-20-choice-1', 'Compound indexes on user ID and transaction date for fast chronological queries.', 3),

('spec-step-20-c2-1', 'step-20-choice-2', 'Multi-stage aggregation pipelines utilizing `$match`, `$group`, `$project`, and `$lookup`.', 1),
('spec-step-20-c2-2', 'step-20-choice-2', 'Time-series bucket grouping calculating monthly revenue trends and moving averages.', 2),
('spec-step-20-c2-3', 'step-20-choice-2', 'Query execution plan verification using `.explain("executionStats")` to eliminate COLLSCAN.', 3),

('spec-step-20-c3-1', 'step-20-choice-3', 'Multi-document ACID transactions (`session.withTransaction`) ensuring atomic inventory updates.', 1),
('spec-step-20-c3-2', 'step-20-choice-3', 'Weighted text indexes and `$facet` pipelines delivering dynamic search filter counts.', 2),
('spec-step-20-c3-3', 'step-20-choice-3', 'Change Streams listener broadcasting real-time collection mutations over WebSockets.', 3),

-- Step 21
('spec-step-21-c1-1', 'step-21-choice-1', 'Complete end-to-end integration between frontend workspace and Express REST API.', 1),
('spec-step-21-c1-2', 'step-21-choice-1', 'Protected routes on both frontend middleware and backend auth guards.', 2),
('spec-step-21-c1-3', 'step-21-choice-1', 'Optimistic UI updates with rollback handling on network failures.', 3),

('spec-step-21-c2-1', 'step-21-choice-2', 'Multi-role permissions (Owner, Maintainer, Viewer) enforced at the database query layer.', 1),
('spec-step-21-c2-2', 'step-21-choice-2', 'Secure session authentication with verified server-side user lookups.', 2),
('spec-step-21-c2-3', 'step-21-choice-2', 'Cursor-based pagination, debounced server search, and environment-validated deployment config.', 3),

('spec-step-21-c3-1', 'step-21-choice-3', 'Idempotent checkout integration with cryptographic webhook fulfillment.', 1),
('spec-step-21-c3-2', 'step-21-choice-3', 'Real-time bi-directional rooms for live student-instructor Q&A and presence indicators.', 2),
('spec-step-21-c3-3', 'step-21-choice-3', 'Multi-service architecture with database-backed caching and automated integration checks.', 3),

-- Step 24
('spec-step-24-c1-1', 'step-24-choice-1', '100% strict TypeScript mode (`strict: true`) with zero explicit `any` type escapes.', 1),
('spec-step-24-c1-2', 'step-24-choice-1', 'Next.js Route Handlers validated with runtime schema checks.', 2),
('spec-step-24-c1-3', 'step-24-choice-1', 'Typed environment variable validation preventing startup with missing secrets.', 3),

('spec-step-24-c2-1', 'step-24-choice-2', 'Low-latency Next.js middleware verifying session tokens before route execution.', 1),
('spec-step-24-c2-2', 'step-24-choice-2', 'Generic TypeScript API response wrappers guaranteeing end-to-end client/server type inference.', 2),
('spec-step-24-c2-3', 'step-24-choice-2', 'Granular cache revalidation using `revalidateTag` and `revalidatePath` strategies.', 3),

('spec-step-24-c3-1', 'step-24-choice-3', 'Edge Worker streaming binary image buffers with dynamic WebP/AVIF format negotiation.', 1),
('spec-step-24-c3-2', 'step-24-choice-3', 'Discriminated union state machines handling cache hits, misses, and stale-while-revalidate.', 2),
('spec-step-24-c3-3', 'step-24-choice-3', 'End-to-end type-safe RPC client contracts shared across worker and frontend packages.', 3),

-- Step 27
('spec-step-27-c1-1', 'step-27-choice-1', 'Next.js App Router codebase using strict TypeScript, PostgreSQL, and parameterized SQL.', 1),
('spec-step-27-c1-2', 'step-27-choice-1', 'Normalized relational tables for authors, posts, tags, and nested comment threads.', 2),
('spec-step-27-c1-3', 'step-27-choice-1', 'Static generation paired with dynamic Server Actions for live comment submission.', 3),

('spec-step-27-c2-1', 'step-27-choice-2', 'ACID-compliant PostgreSQL schema with versioned migrations and foreign-key constraints.', 1),
('spec-step-27-c2-2', 'step-27-choice-2', 'OAuth + Username/Password authentication via Clerk with database user synchronization.', 2),
('spec-step-27-c2-3', 'step-27-choice-2', 'Role-based tier gating enforced across Next.js middleware and Express REST guards.', 3),

('spec-step-27-c3-1', 'step-27-choice-3', 'Row-Level Security (RLS) and tenant-isolated PostgreSQL architecture with connection pooling.', 1),
('spec-step-27-c3-2', 'step-27-choice-3', 'Hybrid full-text + semantic vector similarity search powered by PostgreSQL `pgvector` indexes.', 2),
('spec-step-27-c3-3', 'step-27-choice-3', 'Streaming AI responses with Suspense boundaries, optimistic mutations, and audit logs.', 3)
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 7. BASELINE VERIFIED FEEDBACK REVIEWS (Idempotent Seed)
-- ============================================================================

INSERT INTO feedback_submissions (id, user_id, author_name, author_role, category, rating, comment) VALUES
(
  '00000000-0000-4000-8000-000000000001'::uuid,
  NULL,
  'Elena Rostova',
  'Full-Stack Developer',
  'Curriculum',
  5,
  'The AI repository audit tool provided actionable feedback that improved my component boundaries and accessibility landmarks.'
),
(
  '00000000-0000-4000-8000-000000000002'::uuid,
  NULL,
  'Marcus Chen',
  'Frontend Engineer',
  'Feature Request',
  5,
  'Having 3 choices for every project milestone allowed me to tackle difficulty levels suited to my experience.'
)
ON CONFLICT (id) DO NOTHING;

COMMIT;
