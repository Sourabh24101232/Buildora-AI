// Phase 3 (Steps 16–26) and Phase 4 (Steps 27–31) of the 31-step Buildora MERN+Full-Stack Roadmap

export const ROADMAP_PART_2 = [
  // ==========================================================================
  // PHASE 3: BACKEND, DATABASES, AUTH, SECURITY & REAL-TIME (Steps 16–26)
  // ==========================================================================
  {
    id: 'step-16',
    title: 'Step 16: Node.js Runtime & Core Modules',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-16-1',
        title: 'Lec 1: Node.js Architecture & Package Ecosystem',
        topics: [
          { id: 't-16-1', title: 'Node.js Runtime, npm / pnpm Workspaces, SemVer & Lockfiles', difficulty: 'Beginner', mdFile: 't-1-18.md' },
          { id: 't-16-2', title: 'V8 Engine, `libuv`, Single-Threaded Event Loop & Worker Overview', difficulty: 'Intermediate' },
          { id: 't-16-3', title: 'Event Loop Phases (Timers, Poll, Check, `process.nextTick` vs Promises)', difficulty: 'Advanced' },
          { id: 't-16-4', title: 'CommonJS (`require`) vs ES Modules (`import`) & Package Scripts', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-16-2',
        title: 'Lec 2: Core Modules (`fs`, `path`, `os`, `events`, `crypto`)',
        topics: [
          { id: 't-16-5', title: 'Async File I/O (`fs/promises`) vs Blocking Sync Pitfalls', difficulty: 'Beginner' },
          { id: 't-16-6', title: 'Cross-Platform Paths (`path.join`, `path.resolve`), `os` & `url`', difficulty: 'Beginner' },
          { id: 't-16-7', title: 'Event-Driven Architecture with `EventEmitter`', difficulty: 'Intermediate' },
          { id: 't-16-8', title: 'Hashing, Random Bytes & HMAC Verification with `crypto`', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-16-3',
        title: 'Lec 3: Buffers, Streams & Backpressure',
        topics: [
          { id: 't-16-9', title: 'Binary Data Handling with `Buffer` & Encodings', difficulty: 'Intermediate' },
          { id: 't-16-10', title: 'Readable, Writable, Duplex & Transform Streams', difficulty: 'Intermediate' },
          { id: 't-16-11', title: '`stream.pipeline()`, Backpressure & Memory-Safe Large File Processing', difficulty: 'Advanced' },
        ],
      },
      {
        id: 'c-16-4',
        title: 'Lec 4: Raw HTTP Server & Process Management',
        topics: [
          { id: 't-16-12', title: '`http.createServer`, Headers & Streaming HTTP Responses', difficulty: 'Intermediate' },
          { id: 't-16-13', title: 'Graceful Shutdown (`SIGINT`/`SIGTERM`) & Unhandled Rejections', difficulty: 'Intermediate' },
          { id: 't-16-14', title: '`cluster` & `worker_threads` Overview for CPU-Bound Tasks', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-17',
    title: 'Step 17: Mini Project 3 - Node.js CLI & Streams Tool',
    phase: 3,
    isProject: true,
    platformNotes:
      'Use non-blocking `fs/promises` and backpressure-aware `stream.pipeline()`, return non-zero exit codes on failures, and avoid loading arbitrarily large files into memory with `readFileSync`.',
    choices: [
      {
        key: 'choice-1',
        title: 'CLI Markdown-to-HTML / File Batch Renamer Tool',
        difficulty: 'Beginner',
        specs: [
          'Uses `fs/promises` and `path.join`/`path.resolve` cleanly across OS paths.',
          'Parses CLI flags cleanly with `--help` usage documentation and dry-run option.',
          'Zero synchronous `readFileSync`/`writeFileSync` inside runtime execution paths.',
          'Handles missing input files and invalid arguments with clear stderr messages and exit code `1`.',
          'Structured into focused ES Modules with clean error propagation.',
          'Verified with sample fixtures and README usage examples.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Streaming Log Parser & Metrics Summarizer CLI',
        difficulty: 'Intermediate',
        specs: [
          'Processes multi-hundred-MB log files safely via `createReadStream` and `stream.pipeline()`.',
          'Implements custom `Transform` stream parsing JSON/text lines with constant memory usage.',
          'Aggregates error rates, status counts, and latency percentiles into a clean summary report.',
          'Handles malformed log lines gracefully without crashing the stream pipeline.',
          'Supports graceful `SIGINT` termination flushing partial stats safely.',
          'Includes automated sample log generator script to benchmark memory usage.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Large CSV/JSON Transform Pipeline & Duplicate File Hasher CLI',
        difficulty: 'Advanced',
        specs: [
          'Streaming CSV-to-JSONL converter respecting backpressure via `stream.pipeline()`.',
          'Computes SHA-256 content hashes via `crypto` streaming hashers to detect duplicate files.',
          'Offloads CPU-heavy hashing batches safely using `worker_threads`.',
          'Bounded concurrency pool preventing open-file-descriptor exhaustion.',
          'Emits progress events cleanly via `EventEmitter` with structured summary JSON output.',
          'Clean graceful shutdown and automated verification script.',
        ],
      },
    ],
  },
  {
    id: 'step-18',
    title: 'Step 18: Express.js & RESTful API Design',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-18-1',
        title: 'Lec 1: Express Fundamentals & Routing',
        topics: [
          { id: 't-18-1', title: 'Express Setup & Layered Architecture (Routes -> Controllers -> Services)', difficulty: 'Beginner' },
          { id: 't-18-2', title: 'Route Handlers, Params, Query Strings & Modular `express.Router()`', difficulty: 'Beginner' },
          { id: 't-18-3', title: 'Request/Response Helpers & Accurate HTTP Status Codes', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-18-2',
        title: 'Lec 2: Middleware Architecture',
        topics: [
          { id: 't-18-4', title: 'Middleware Lifecycle (`req`, `res`, `next`) & Execution Order', difficulty: 'Beginner' },
          { id: 't-18-5', title: 'Built-In (`express.json`, `urlencoded`, `static`) & Security (`cors`, `helmet`, `morgan`)', difficulty: 'Beginner' },
          { id: 't-18-6', title: 'Custom Middleware (Request IDs, Logging, Validation & Rate Limiting)', difficulty: 'Intermediate' },
          { id: 't-18-7', title: 'Centralized 4-Arg Error Middleware & Async Error Propagation', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-18-3',
        title: 'Lec 3: RESTful API Design & Validation',
        topics: [
          { id: 't-18-8', title: 'Resource Naming, CRUD Semantics, Filtering, Sorting & Pagination (Offset vs Cursor)', difficulty: 'Intermediate' },
          { id: 't-18-9', title: 'Runtime Payload Validation with Zod / Joi', difficulty: 'Intermediate' },
          { id: 't-18-10', title: 'Consistent Error/Response Envelopes & API Versioning (`/api/v1`)', difficulty: 'Intermediate' },
          { id: 't-18-11', title: 'API Testing with Postman / Thunder Client & OpenAPI (Swagger) Basics', difficulty: 'Beginner' },
        ],
      },
    ],
  },
  {
    id: 'step-19',
    title: 'Step 19: Mini Project 4 - Express REST API',
    phase: 3,
    isProject: true,
    platformNotes:
      'Enforce strict router/controller/service separation, validate every request boundary with Zod, return accurate HTTP status codes, centralize error handling, and ship an exportable Postman collection.',
    choices: [
      {
        key: 'choice-1',
        title: 'Notes & Bookmarks REST API',
        difficulty: 'Beginner',
        specs: [
          'Clean separation of `routes/`, `controllers/`, `services/`, and `middleware/`.',
          'Full CRUD endpoints under `/api/v1` returning accurate `200`, `201`, `204`, `400`, `404` codes.',
          'Runtime request validation with Zod for body, params, and query strings.',
          'Search, tag filtering, sorting, and offset pagination with consistent response envelopes.',
          'Centralized 4-argument error handler plus clean `404` catch-all route.',
          'Exported Postman/Thunder Client collection documenting every endpoint.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Event Booking & Ticketing API',
        difficulty: 'Intermediate',
        specs: [
          'Versioned Express REST API managing events, seat availability, and bookings.',
          'Strict state-transition checks preventing invalid cancellations or overbooking.',
          'Idempotency-Key header handling ensuring duplicate `POST` bookings never double-book.',
          'Request correlation IDs, structured request logging (`morgan`), and `helmet` headers.',
          'Centralized `AppError` hierarchy mapping domain errors cleanly to HTTP status codes.',
          'Complete Postman test flow including edge-case validation and conflict (`409`) tests.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Rate-Limited API Gateway & Webhook Receiver',
        difficulty: 'Advanced',
        specs: [
          'Custom sliding/window rate-limiting middleware returning `429` with `Retry-After` headers.',
          'Webhook receiver verifying raw-body HMAC-SHA256 signatures via timing-safe comparison.',
          'Strict Zod schema validation and payload size limits defending against oversized payloads.',
          'Structured JSON request logs, graceful shutdown, and `/api/health` readiness endpoint.',
          'Interactive OpenAPI/Swagger spec documenting every route and error schema.',
          'Complete modular service layer ready to swap storage adapters cleanly.',
        ],
      },
    ],
  },
  {
    id: 'step-20',
    title: 'Step 20: MongoDB & Mongoose ODM',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-20-1',
        title: 'Lec 1: NoSQL & MongoDB Fundamentals',
        topics: [
          { id: 't-20-1', title: 'SQL vs NoSQL Trade-Offs & Document Database Model', difficulty: 'Beginner' },
          { id: 't-20-2', title: 'Databases, Collections, Documents & BSON Types (`ObjectId`, `Date`, `Decimal128`)', difficulty: 'Beginner' },
          { id: 't-20-3', title: 'MongoDB Atlas Setup, Compass GUI & `mongosh` Essentials', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-20-2',
        title: 'Lec 2: CRUD Operations & Query Operators',
        topics: [
          { id: 't-20-4', title: '`insertOne`/`insertMany`, `find`/`findOne`, Projections, Sort & Pagination', difficulty: 'Beginner' },
          { id: 't-20-5', title: 'Comparison, Logical, Element & Array Operators (`$in`, `$and`, `$or`, `$elemMatch`)', difficulty: 'Beginner' },
          { id: 't-20-6', title: 'Updates & Deletes (`$set`, `$inc`, `$push`, `$pull`, `$addToSet`)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-20-3',
        title: 'Lec 3: Schema Design & Data Modeling',
        topics: [
          { id: 't-20-7', title: 'Embedding vs Referencing (1:1, 1:N & N:N Relationships)', difficulty: 'Intermediate' },
          { id: 't-20-8', title: 'Avoiding Unbounded Arrays & Schema Design Anti-Patterns', difficulty: 'Intermediate' },
          { id: 't-20-9', title: 'Mongoose ODM: Schemas, Models, Validators, Virtuals, Hooks & `.populate()`', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-20-4',
        title: 'Lec 4: Indexing & Query Performance',
        topics: [
          { id: 't-20-10', title: '`COLLSCAN` vs `IXSCAN` & Reading `.explain("executionStats")`', difficulty: 'Intermediate' },
          { id: 't-20-11', title: 'Index Types (Single, Compound, Unique, TTL, Text & Multikey)', difficulty: 'Intermediate' },
          { id: 't-20-12', title: 'Compound Index ESR Rule (Equality, Sort, Range)', difficulty: 'Advanced' },
        ],
      },
      {
        id: 'c-20-5',
        title: 'Lec 5: Aggregation Pipeline & Transactions',
        topics: [
          { id: 't-20-13', title: 'Aggregation Stages (`$match`, `$project`, `$group`, `$sort`, `$limit`, `$unwind`, `$lookup`, `$facet`)', difficulty: 'Intermediate' },
          { id: 't-20-14', title: 'Multi-Document ACID Transactions, Replica Sets & Sharding Overview', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-21',
    title: 'Step 21: Mini Project 5 - MongoDB & Mongoose Backend',
    phase: 3,
    isProject: true,
    platformNotes:
      'Index every frequent filter and sort key, verify key queries with `.explain("executionStats")`, avoid unbounded embedded arrays, and power analytics via MongoDB aggregation pipelines.',
    choices: [
      {
        key: 'choice-1',
        title: 'Personal Expense & Budget Tagging API',
        difficulty: 'Beginner',
        specs: [
          'Connected cleanly to MongoDB Atlas via environment variables with connection retry logging.',
          'Mongoose schemas with strict validation, timestamps, and compound user/date indexes.',
          'Full CRUD endpoints for expenses, categories, and monthly budgets.',
          'Monthly spend summary and category breakdown powered by `$match` + `$group` aggregation.',
          'Safe pagination and strict ObjectId validation returning `400`/`404` properly.',
          'No unbounded arrays stored inside parent budget documents.',
        ],
      },
      {
        key: 'choice-2',
        title: 'E-Commerce Catalog & Inventory Analytics Backend',
        difficulty: 'Intermediate',
        specs: [
          'Intentional embedding (product variants/specs) vs referencing (orders/reviews) schema design.',
          'Atomic inventory decrement updates preventing negative stock race conditions.',
          'Multi-stage aggregation pipeline computing top sellers, revenue trends, and average ratings.',
          'Compound indexes aligned to the ESR rule verified with `.explain("executionStats")`.',
          'Zod request validation paired with centralized Mongoose duplicate-key (`11000`) error mapping.',
          'Seed script populating realistic sample catalog and order documents.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Multi-Facet Search & Review Ranking API',
        difficulty: 'Advanced',
        specs: [
          'Text and compound indexes powering keyword search with category, price, and rating facets.',
          'Single-query `$facet` aggregation returning both filtered results and facet counts.',
          'Cursor-based pagination avoiding slow high-offset `$skip` scans.',
          'Multi-document ACID transaction updating reviews and parent aggregate scores atomically.',
          'TTL index expiring stale draft/search records automatically.',
          'Documented `.explain("executionStats")` before/after index benchmark in README.',
        ],
      },
    ],
  },
  {
    id: 'step-22',
    title: 'Step 22: SQL & PostgreSQL Essentials',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-22-1',
        title: 'Lec 1: Relational Modeling & Normalization',
        topics: [
          { id: 't-22-1', title: 'Tables, Primary Keys, Foreign Keys & Constraints (`UNIQUE`, `CHECK`, `NOT NULL`)', difficulty: 'Beginner' },
          { id: 't-22-2', title: 'Normalization (`1NF`, `2NF`, `3NF`) & When to Denormalize', difficulty: 'Intermediate' },
          { id: 't-22-3', title: 'Modeling 1:1, 1:N & N:N Relationships (Join Tables & Cascade Rules)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-22-2',
        title: 'Lec 2: SQL Queries, Joins & Analytics',
        topics: [
          { id: 't-22-4', title: '`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY` & Pagination', difficulty: 'Beginner' },
          { id: 't-22-5', title: 'Joins (`INNER`, `LEFT`, `RIGHT`, `FULL` & Self Joins)', difficulty: 'Beginner' },
          { id: 't-22-6', title: 'Subqueries, CTEs (`WITH`) & Window Functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`/`LEAD`)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-22-3',
        title: 'Lec 3: Transactions, ACID, Indexing & Node Integration',
        topics: [
          { id: 't-22-7', title: 'ACID Properties & Transaction Isolation Levels', difficulty: 'Intermediate' },
          { id: 't-22-8', title: 'B-Tree, Composite & Partial Indexes + `EXPLAIN ANALYZE`', difficulty: 'Advanced' },
          { id: 't-22-9', title: 'Parameterized Queries (`pg` / Prisma), SQL Injection Prevention & Migrations', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-23',
    title: 'Step 23: Mini Project 6 - SQL & PostgreSQL Relational API',
    phase: 3,
    isProject: true,
    platformNotes:
      'Use parameterized SQL or Prisma everywhere, enforce integrity with foreign keys and `CHECK` constraints, wrap multi-step writes in explicit transactions, and prove index usage with `EXPLAIN ANALYZE`.',
    choices: [
      {
        key: 'choice-1',
        title: 'Library & Course Enrollment Relational API',
        difficulty: 'Beginner',
        specs: [
          'Normalized 3NF PostgreSQL schema with explicit foreign keys and `CHECK` constraints.',
          'All database queries parameterized cleanly via `pg` or Prisma (zero string interpolation).',
          'Proper N:N join table modeling enrollments/loans with duplicate prevention.',
          'REST endpoints returning joined details and aggregated counts using `GROUP BY`/`HAVING`.',
          'Idempotent schema migration and seed script.',
          'Clear error mapping for foreign-key (`23503`) and unique (`23505`) violations.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Ledger & Expense-Split Backend',
        difficulty: 'Intermediate',
        specs: [
          'Atomic multi-row transfers wrapped in explicit `BEGIN`/`COMMIT`/`ROLLBACK` transactions.',
          'Row-level locking or `CHECK (balance >= 0)` preventing concurrent overdraft race conditions.',
          'Double-entry ledger table storing immutable credit/debit audit records.',
          'Monthly net balance and settlement reports written cleanly with SQL CTEs (`WITH`).',
          'Zod input validation rejecting negative or floating-point precision bugs (`NUMERIC`/cents).',
          'Verified concurrent-request correctness test demonstrating zero lost updates.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Job Board & Applicant Analytics Engine',
        difficulty: 'Advanced',
        specs: [
          'Relational schema with composite and partial indexes tailored to active job searches.',
          'Full-text search using PostgreSQL `tsvector`/`GIN` indexing ranked by relevance.',
          'Hiring funnel and salary percentile metrics powered by window functions (`RANK`, `LAG`).',
          'Keyset/cursor pagination avoiding slow large-offset scans.',
          'Clean Prisma or `pg` migration workflow with repeatable seed data.',
          'Documented `EXPLAIN ANALYZE` query plan comparison inside README.',
        ],
      },
    ],
  },
  {
    id: 'step-24',
    title: 'Step 24: Full-Stack MERN Integration, Authentication & Security',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-24-1',
        title: 'Lec 1: Connecting React Frontend to Express Backend',
        topics: [
          { id: 't-24-1', title: 'Proxy vs CORS (`origin`, `credentials: true`, Preflight & `Vary: Origin`)', difficulty: 'Beginner' },
          { id: 't-24-2', title: 'Environment Configs (`VITE_API_URL`, `.env` Separation & Secret Safety)', difficulty: 'Beginner' },
          { id: 't-24-3', title: 'Shared Typed API Client, Error Mapping & Refresh Interceptors', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-24-2',
        title: 'Lec 2: Authentication & Authorization',
        topics: [
          { id: 't-24-4', title: 'Password Hashing with `bcrypt`/`argon2` (Salting & Cost Factor)', difficulty: 'Beginner' },
          { id: 't-24-5', title: 'Server Sessions vs JWT (Access + Refresh Tokens, Rotation & Revocation)', difficulty: 'Intermediate' },
          { id: 't-24-6', title: '`HttpOnly; Secure; SameSite` Cookies vs `Authorization: Bearer` Headers', difficulty: 'Intermediate' },
          { id: 't-24-7', title: 'RBAC, Resource Ownership Checks & OAuth 2.0 / Social Login Overview', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-24-3',
        title: 'Lec 3: Web Security (OWASP Top 10)',
        topics: [
          { id: 't-24-8', title: 'SQL & NoSQL Injection Prevention + Input Sanitization', difficulty: 'Intermediate' },
          { id: 't-24-9', title: 'XSS (Stored, Reflected, DOM), Content Security Policy (CSP) & Safe Rendering', difficulty: 'Intermediate' },
          { id: 't-24-10', title: 'CSRF Defenses, Clickjacking & `helmet` Security Headers', difficulty: 'Intermediate' },
          { id: 't-24-11', title: 'Rate Limiting, Brute-Force Protection, SSRF & Secret Hygiene', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-25',
    title: 'Step 25: Real-Time Communication, Media Uploads & Redis Caching',
    phase: 3,
    isProject: false,
    chapters: [
      {
        id: 'c-25-1',
        title: 'Lec 1: Real-Time Web (SSE & WebSockets)',
        topics: [
          { id: 't-25-1', title: 'Polling vs Long Polling vs Server-Sent Events (SSE) vs WebSockets', difficulty: 'Beginner' },
          { id: 't-25-2', title: 'Building Real-Time Flows with Socket.io (Events, Rooms, Namespaces, Auth & Reconnects)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-25-2',
        title: 'Lec 2: File & Media Uploads',
        topics: [
          { id: 't-25-3', title: '`multipart/form-data` & `Multer` (MIME/Size Limits & Safe Filenames)', difficulty: 'Beginner' },
          { id: 't-25-4', title: 'Direct Cloud Uploads & Signed URLs (Cloudinary / AWS S3)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-25-3',
        title: 'Lec 3: Redis Caching & Background Jobs',
        topics: [
          { id: 't-25-5', title: 'Cache-Aside Pattern, TTLs, Invalidation & Cache Stampede Basics', difficulty: 'Intermediate' },
          { id: 't-25-6', title: 'Redis for Rate Limiting, Sessions & Pub/Sub (Scaling Socket.io Across Instances)', difficulty: 'Intermediate' },
          { id: 't-25-7', title: 'Async Queues & Background Jobs Overview (Emails, Webhooks & Retries)', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-26',
    title: 'Step 26: Major Project 3 - Full-Stack MERN App',
    phase: 3,
    isProject: true,
    platformNotes:
      'Combine authenticated REST APIs, server-enforced RBAC, validated media uploads, secure `HttpOnly` cookie or refresh-token flows, Redis caching/rate limiting, and real-time updates across React and Express.',
    choices: [
      {
        key: 'choice-1',
        title: 'Team Task Board with Auth, Roles & Live Socket.io Updates',
        difficulty: 'Beginner',
        specs: [
          'End-to-end TypeScript React + Tailwind frontend connected securely to Express + DB.',
          'Password hashing (`bcrypt`/`argon2`) with JWT/cookie auth and server-enforced protected routes.',
          'Role/ownership checks preventing unauthorized edits or deletes (`403`).',
          'Real-time board updates synced instantly across browser tabs via Socket.io rooms.',
          'CORS configured strictly for frontend origin with `credentials: true` and `helmet` enabled.',
          'Rate limiting on auth endpoints and clean Zod validation across frontend & backend.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Full-Stack Project Management / Blogging Platform',
        difficulty: 'Intermediate',
        specs: [
          'Access + refresh token rotation (or Redis-backed sessions) stored safely in `HttpOnly` cookies.',
          'Full RBAC (member/editor/admin) enforced in Express middleware and reflected in UI.',
          'Signed direct image uploads via Cloudinary/S3 with strict MIME/size validation.',
          'Redis cache-aside layer speeding up hot reads with explicit invalidation on mutations.',
          'OWASP hardening: parameterized/sanitized queries, CSP/helmet headers, and rate limiting.',
          'Real-time comment/notification feed via SSE or Socket.io.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Real-Time Chat & E-Learning / E-Commerce Marketplace',
        difficulty: 'Advanced',
        specs: [
          'Socket.io multi-room chat/notifications scaled cleanly with Redis pub/sub adapter.',
          'Full auth/RBAC with OAuth login option, token revocation, and brute-force lockout.',
          'Idempotent payment/checkout webhook handler with HMAC verification and async email queue.',
          'Secure media pipeline using signed cloud URLs and automatic orphan asset cleanup.',
          'Redis sliding-window rate limiting and hot catalog/query caching with TTL tuning.',
          'Comprehensive security checklist documented in README verifying OWASP defenses.',
        ],
      },
    ],
  },

  // ==========================================================================
  // PHASE 4: NEXT.JS, DEVOPS, TESTING & SYSTEM DESIGN (Steps 27–31)
  // ==========================================================================
  {
    id: 'step-27',
    title: 'Step 27: Next.js (App Router & Full-Stack React)',
    phase: 4,
    isProject: false,
    chapters: [
      {
        id: 'c-27-1',
        title: 'Lec 1: App Router, Layouts & Navigation',
        topics: [
          { id: 't-27-1', title: 'File-Based Routing, Nested `layout.tsx`, `loading.tsx`, `error.tsx` & Dynamic Segments', difficulty: 'Beginner' },
          { id: 't-27-2', title: '`Link`, `useRouter`, Metadata & SEO (`generateMetadata`, `sitemap`, Open Graph)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-27-2',
        title: 'Lec 2: Server vs Client Components & Rendering',
        topics: [
          { id: 't-27-3', title: 'React Server Components (RSC) vs `use client` Boundaries', difficulty: 'Intermediate' },
          { id: 't-27-4', title: 'SSR, SSG, ISR, Streaming with `Suspense` & Cache Revalidation', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-27-3',
        title: 'Lec 3: Route Handlers, Server Actions & Security',
        topics: [
          { id: 't-27-5', title: 'API `route.ts` Handlers & Runtime Validation with Zod', difficulty: 'Intermediate' },
          { id: 't-27-6', title: 'Server Actions, Optimistic Updates & Keeping Secrets Strictly Server-Only', difficulty: 'Intermediate' },
          { id: 't-27-7', title: 'Middleware/Proxy Guards & Media/Font Optimization (`next/image`, `next/font`)', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-28',
    title: 'Step 28: Mini Project 7 - Next.js Full-Stack App',
    phase: 4,
    isProject: true,
    platformNotes:
      'Enable `strict: true` in `tsconfig.json`, keep secrets and database queries strictly in server modules, validate every Route Handler / Server Action with Zod, and optimize SEO metadata and images.',
    choices: [
      {
        key: 'choice-1',
        title: 'SEO-Optimized MDX Blog with Server-Rendered Comments',
        difficulty: 'Beginner',
        specs: [
          'App Router nested layouts, dynamic post routes, `loading.tsx`, and `error.tsx` boundaries.',
          'Static generation (`SSG`/`ISR`) with dynamic `generateMetadata`, Open Graph, and `sitemap.xml`.',
          'Server Actions submitting validated comments with Zod and triggering revalidation.',
          'Zero secrets exposed in client bundles (`NEXT_PUBLIC_` hygiene verified).',
          'Optimized images and typography via `next/image` and `next/font`.',
          'Responsive Tailwind CSS dark/light reading UI.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Authenticated Feedback & Product Roadmap Portal',
        difficulty: 'Intermediate',
        specs: [
          'Server Components fetching initial data with fine-grained `Suspense` streaming skeletons.',
          'Protected admin moderation panel enforced server-side via role checks.',
          'Zod-validated `route.ts` handlers with rate limiting and consistent error envelopes.',
          'Optimistic upvote toggles rolling back cleanly on API failure.',
          'Full database persistence using MongoDB or PostgreSQL with clean indexing.',
          'Accessible keyboard navigation and mobile-friendly Tailwind layout.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Multi-Tenant SaaS Starter',
        difficulty: 'Advanced',
        specs: [
          'Workspace/organization scoping enforced strictly on every server query and mutation.',
          'RBAC matrix (owner/admin/member) verified inside both Server Actions and Route Handlers.',
          'Streaming RSC dashboards combining fast shell rendering with cached dynamic analytics.',
          'Proxy/middleware auth routing plus per-tenant metadata and billing/webhook route handler.',
          'Strict TypeScript end-to-end with zero unsafe client-to-server data leaks.',
          'Verified production `next build` with clean bundle and Core Web Vitals report.',
        ],
      },
    ],
  },
  {
    id: 'step-29',
    title: 'Step 29: Backend Testing, Docker, CI/CD & Cloud Deployment',
    phase: 4,
    isProject: false,
    chapters: [
      {
        id: 'c-29-1',
        title: 'Lec 1: Backend & Integration Testing',
        topics: [
          { id: 't-29-1', title: 'Unit Tests with Jest/Vitest & Mocking External Dependencies', difficulty: 'Beginner' },
          { id: 't-29-2', title: 'HTTP Integration Tests with Supertest Against a Test Database', difficulty: 'Intermediate' },
          { id: 't-29-3', title: 'Contract & Regression Testing Critical Auth/CRUD Flows', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-29-2',
        title: 'Lec 2: Docker & Containerization',
        topics: [
          { id: 't-29-4', title: 'Images, Containers, Layers & Multi-Stage `Dockerfile`', difficulty: 'Beginner' },
          { id: 't-29-5', title: '`docker-compose.yml` (Frontend + Express + MongoDB/PostgreSQL + Redis)', difficulty: 'Intermediate' },
          { id: 't-29-6', title: '`.dockerignore`, Health Checks & Non-Root Container Security', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-29-3',
        title: 'Lec 3: CI/CD, Cloud Deployment & Observability',
        topics: [
          { id: 't-29-7', title: 'GitHub Actions Pipelines (Lint -> Typecheck -> Test -> Build -> Deploy)', difficulty: 'Intermediate' },
          { id: 't-29-8', title: 'Cloud Deployment (Vercel/Netlify, Render/Railway/AWS & Atlas/Neon/RDS)', difficulty: 'Beginner' },
          { id: 't-29-9', title: 'Custom Domains, HTTPS/SSL, Secrets & Zero-Downtime Rollouts', difficulty: 'Intermediate' },
          { id: 't-29-10', title: 'Structured Logging (Pino/Winston), Error Tracking (Sentry) & Uptime Alerts', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-30',
    title: 'Step 30: System Design Basics for MERN Freshers',
    phase: 4,
    isProject: false,
    chapters: [
      {
        id: 'c-30-1',
        title: 'Lec 1: Scalability & Distributed Foundations',
        topics: [
          { id: 't-30-1', title: 'Vertical vs Horizontal Scaling, Load Balancing & Stateless Servers', difficulty: 'Beginner' },
          { id: 't-30-2', title: 'Database Read Replicas, Partitioning, Sharding & Replication Lag', difficulty: 'Intermediate' },
          { id: 't-30-3', title: 'Multi-Layer Caching (Browser, CDN, Redis, DB Buffer) & Invalidation Strategies', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-30-2',
        title: 'Lec 2: Reliability & High-Level Design Patterns',
        topics: [
          { id: 't-30-4', title: 'Rate Limiting Algorithms (Token Bucket & Sliding Window)', difficulty: 'Intermediate' },
          { id: 't-30-5', title: 'Pagination at Scale (Offset vs Cursor) & Idempotency Keys', difficulty: 'Intermediate' },
          { id: 't-30-6', title: 'Async Message Queues, Retries with Exponential Backoff & Webhooks', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-30-3',
        title: 'Lec 3: End-to-End MERN System Design Case Studies',
        topics: [
          { id: 't-30-7', title: 'Case Study: URL Shortener (Hashing, Redirects, Caching & Analytics)', difficulty: 'Intermediate' },
          { id: 't-30-8', title: 'Case Study: Real-Time Chat App (WebSockets, Redis Pub/Sub & Storage)', difficulty: 'Advanced' },
          { id: 't-30-9', title: 'Case Study: E-Commerce Checkout / Flash Sale (Locking, ACID & Queues)', difficulty: 'Advanced' },
          { id: 't-30-10', title: 'Case Study: Social Feed (Fan-Out on Write vs Read & Cursor Pagination)', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-31',
    title: 'Step 31: Major Project 4 - Production Full-Stack Capstone',
    phase: 4,
    isProject: true,
    platformNotes:
      'Ship a live deployed repository with strict TypeScript, indexed DB persistence, automated unit/integration/E2E tests in GitHub Actions, multi-stage Docker Compose setup, structured logging, and a System Design diagram in `README.md`.',
    choices: [
      {
        key: 'choice-1',
        title: 'Production Knowledge Hub / Blogging Platform',
        difficulty: 'Beginner',
        specs: [
          'Full-stack Next.js/React + Express app deployed live over HTTPS with custom env config.',
          'Indexed MongoDB or PostgreSQL persistence with clean auth/RBAC and input validation.',
          'Multi-stage `Dockerfile` and working `docker-compose.yml` for one-command local startup.',
          'GitHub Actions CI running lint, typecheck, unit, and Supertest integration tests.',
          'Structured JSON logging, `/api/health` readiness check, and error-tracking integration.',
          'README including architecture diagram, API overview, and trade-off notes.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Full-Stack SaaS Collaboration App',
        difficulty: 'Intermediate',
        specs: [
          'End-to-end TypeScript, Tailwind, React/Next.js, Express, DB, and Redis architecture.',
          'Secure Auth/RBAC, rate limiting, signed media uploads, and real-time updates.',
          'Automated unit, Supertest integration, and Playwright E2E smoke tests in CI/CD.',
          'Multi-container Docker Compose running app, DB, and Redis with health checks and non-root user.',
          'Structured logging, error alerting (Sentry), and zero-downtime deployment pipeline.',
          'Complete System Design section covering scaling bottlenecks, caching, and indexing.',
        ],
      },
      {
        key: 'choice-3',
        title: 'High-Scale E-Commerce or Marketplace Platform',
        difficulty: 'Advanced',
        specs: [
          'Full production architecture uniting MERN/Next.js, strict TypeScript, Tailwind, DB, and Redis.',
          'Idempotent checkout/payment webhooks, atomic inventory safety, and async background jobs.',
          'Multi-layer caching (CDN + Redis) with documented invalidation and rate-limiting strategy.',
          'Comprehensive test suite (unit + integration + Playwright E2E) gated via GitHub Actions.',
          'Hardened multi-stage Docker Compose deployment with non-root users, health probes, and observability.',
          'Full System Design case-study README with capacity estimates, DB schema, and scaling diagram.',
        ],
      },
    ],
  },
];
