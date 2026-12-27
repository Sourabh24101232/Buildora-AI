// Phase 1 (Steps 1–6) and Phase 2 (Steps 7–15) of the 31-step Buildora MERN+Full-Stack Roadmap

export const ROADMAP_PART_1 = [
  // ==========================================================================
  // PHASE 1: WEB FOUNDATIONS & VERSION CONTROL (Steps 1–6)
  // ==========================================================================
  {
    id: 'step-1',
    title: 'Step 1: Web Fundamentals & How the Internet Works',
    phase: 1,
    isProject: false,
    chapters: [
      {
        id: 'c-1-1',
        title: 'Lec 1: How the Internet Works',
        topics: [
          { id: 't-1-1', title: 'Clients, Servers, IP Addresses & DNS Resolution', difficulty: 'Beginner', mdFile: 't-1-1.md' },
          { id: 't-1-21', title: 'OSI Model & TCP/IP Stack (Layers Mapped to Web Protocols)', difficulty: 'Intermediate', mdFile: 't-1-21.md' },
          { id: 't-1-2', title: 'TCP 3-Way Handshake, Packets & UDP Overview', difficulty: 'Beginner', mdFile: 't-1-2.md' },
          { id: 't-1-4', title: 'URL Anatomy, Query Strings, Fragments & Percent-Encoding', difficulty: 'Beginner', mdFile: 't-1-4.md' },
        ],
      },
      {
        id: 'c-1-2',
        title: 'Lec 2: HTTP & HTTPS Protocols',
        topics: [
          { id: 't-1-5', title: 'HTTP Request-Response Cycle: HTTP/1.1 vs HTTP/2 vs HTTP/3 (QUIC)', difficulty: 'Beginner', mdFile: 't-1-5.md' },
          { id: 't-1-6', title: 'HTTP Methods, Safety & Idempotency (GET, POST, PUT, PATCH, DELETE)', difficulty: 'Beginner', mdFile: 't-1-6.md' },
          { id: 't-1-7', title: 'HTTP Status Codes & Redirect Semantics (2xx, 3xx, 4xx, 5xx)', difficulty: 'Beginner', mdFile: 't-1-7.md' },
          { id: 't-1-8', title: 'HTTP Headers, Content Negotiation (`Content-Type`) & Cache-Control', difficulty: 'Intermediate', mdFile: 't-1-8.md' },
          { id: 't-1-3', title: 'HTTPS, TLS 1.3 Encryption & Digital Certificates', difficulty: 'Intermediate', mdFile: 't-1-3.md' },
        ],
      },
      {
        id: 'c-1-3',
        title: 'Lec 3: How Browsers Render Pages',
        topics: [
          { id: 't-1-9', title: 'HTML Parsing to DOM & CSS Parsing to CSSOM', difficulty: 'Beginner', mdFile: 't-1-9.md' },
          { id: 't-1-10', title: 'Combining DOM + CSSOM into the Render Tree', difficulty: 'Beginner', mdFile: 't-1-10.md' },
          { id: 't-1-11', title: 'Layout (Reflow), Paint & GPU Compositing Pipeline', difficulty: 'Intermediate', mdFile: 't-1-11.md' },
          { id: 't-1-12', title: 'Critical Rendering Path & Script Loading (`defer`, `async`, `type="module"`)', difficulty: 'Intermediate', mdFile: 't-1-12.md' },
        ],
      },
      {
        id: 'c-1-4',
        title: 'Lec 4: Web Architecture & Browser Security Basics',
        topics: [
          { id: 't-1-13', title: 'How Frontend, Backend & Databases Connect End-to-End', difficulty: 'Beginner', mdFile: 't-1-13.md' },
          { id: 't-1-22', title: 'Web Server, Application Server, Reverse Proxy, Load Balancer & CDN', difficulty: 'Intermediate', mdFile: 't-1-22.md' },
          { id: 't-1-14', title: 'Rendering Models: CSR vs SSR vs SSG vs Streaming RSC', difficulty: 'Beginner', mdFile: 't-1-14.md' },
          { id: 't-1-15', title: 'Same-Origin Policy (SOP) & Cross-Origin Resource Sharing (CORS)', difficulty: 'Beginner', mdFile: 't-1-15.md' },
          { id: 't-1-16', title: 'Browser Sandbox, Origins & Client-Side Storage Overview', difficulty: 'Beginner', mdFile: 't-1-16.md' },
          { id: 't-1-23', title: 'What Happens When You Type a URL in the Browser? (End-to-End Flow)', difficulty: 'Intermediate', mdFile: 't-1-23.md' },
        ],
      },
      {
        id: 'c-1-5',
        title: 'Lec 5: Developer Tooling & Browser Debugging',
        topics: [
          { id: 't-1-19', title: 'Chrome DevTools Deep Debugging (Elements, Console, Network, Lighthouse)', difficulty: 'Beginner', mdFile: 't-1-19.md' },
          { id: 't-1-20', title: 'Bundlers (Vite/Turbopack), Transpilers, ESLint & Prettier Workflow', difficulty: 'Beginner', mdFile: 't-1-20.md' },
        ],
      },
    ],
  },
  {
    id: 'step-2',
    title: 'Step 2: Terminal, Git & GitHub',
    phase: 1,
    isProject: false,
    chapters: [
      {
        id: 'c-2-1',
        title: 'Lec 1: Command Line & Environment Basics',
        topics: [
          { id: 't-2-1', title: 'Terminal vs Shell, Navigation, Searching, Pipes & Redirection', difficulty: 'Beginner', mdFile: 't-1-17.md' },
          { id: 't-2-2', title: '`PATH`, Exit Codes, Environment Variables (`.env` vs `.env.example`)', difficulty: 'Beginner' },
          { id: 't-2-3', title: 'TCP Ports & Diagnosing `EADDRINUSE` Process Conflicts', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-2-2',
        title: 'Lec 2: Git Core Concepts',
        topics: [
          { id: 't-2-4', title: 'Version Control & Distributed Architecture (Snapshots vs Diffs)', difficulty: 'Beginner' },
          { id: 't-2-5', title: 'Working Directory, Staging Area & Local Repository', difficulty: 'Beginner' },
          { id: 't-2-6', title: 'Daily Workflow: `init`, `status`, `add`, `commit`, `log` & `diff`', difficulty: 'Beginner' },
          { id: 't-2-7', title: '`.gitignore` & Conventional Commit Message Standards', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-2-3',
        title: 'Lec 3: Branching, Merging & Conflict Resolution',
        topics: [
          { id: 't-2-8', title: '`git branch`, `git switch`/`checkout` & `git merge` (Fast-Forward vs 3-Way)', difficulty: 'Beginner' },
          { id: 't-2-9', title: '`git rebase` vs `git merge` & Keeping History Clean', difficulty: 'Intermediate' },
          { id: 't-2-10', title: 'Resolving Merge Conflicts Safely', difficulty: 'Intermediate' },
          { id: 't-2-11', title: '`git stash`, `git restore`, `git reset` (`soft`/`mixed`/`hard`) & `git revert`', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-2-4',
        title: 'Lec 4: GitHub Collaboration Workflows',
        topics: [
          { id: 't-2-12', title: 'Remotes (`origin`, `clone`, `fetch`, `pull` & `push`)', difficulty: 'Beginner' },
          { id: 't-2-13', title: 'Forks, Pull Requests (PRs), Code Reviews & Branch Protection', difficulty: 'Intermediate' },
          { id: 't-2-14', title: 'GitHub Issues, Releases & README Documentation', difficulty: 'Beginner' },
        ],
      },
    ],
  },
  {
    id: 'step-3',
    title: 'Step 3: HTML5',
    phase: 1,
    isProject: false,
    chapters: [
      {
        id: 'c-3-1',
        title: 'Lec 1: HTML Basics & Document Anatomy',
        topics: [
          { id: 't-3-1', title: '`<!DOCTYPE html>`, `html`, `head` & `body` Anatomy', difficulty: 'Beginner' },
          { id: 't-3-2', title: 'Meta Tags (Charset, Viewport, SEO & Open Graph)', difficulty: 'Beginner' },
          { id: 't-3-3', title: 'Elements, Attributes, Block vs Inline, Comments & Entities', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-3-2',
        title: 'Lec 2: Text, Lists, Links & Navigation',
        topics: [
          { id: 't-3-4', title: 'Headings (`h1`–`h6`), Paragraphs, Text Formatting & Quotations', difficulty: 'Beginner' },
          { id: 't-3-5', title: 'Ordered, Unordered & Description Lists (`ol`, `ul`, `dl`)', difficulty: 'Beginner' },
          { id: 't-3-6', title: 'Hyperlinks (`a`), Relative vs Absolute Paths, Anchors, `target` & `rel`', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-3-3',
        title: 'Lec 3: Images, Media & Embedded Content',
        topics: [
          { id: 't-3-7', title: '`img`, `alt`, Explicit Dimensions & Lazy Loading', difficulty: 'Beginner' },
          { id: 't-3-8', title: 'Responsive Images (`picture`, `srcset` & `sizes`)', difficulty: 'Intermediate' },
          { id: 't-3-9', title: '`audio`, `video`, `track`, `iframe` & Inline `svg` Basics', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-3-4',
        title: 'Lec 4: Tables & Forms',
        topics: [
          { id: 't-3-10', title: 'Accessible Data Tables (`thead`, `tbody`, `tfoot`, `scope`, `rowspan`/`colspan`)', difficulty: 'Beginner' },
          { id: 't-3-11', title: 'Form Structure (`action`, `method`, `enctype`, `label`, `fieldset`, `legend`)', difficulty: 'Beginner' },
          { id: 't-3-12', title: 'Input Types, `select`, `textarea`, `datalist` & `button`', difficulty: 'Beginner' },
          { id: 't-3-13', title: 'Native HTML5 Validation (`required`, `pattern`, `min`/`max`, Constraint API)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-3-5',
        title: 'Lec 5: Semantic HTML5 & Accessibility (A11y)',
        topics: [
          { id: 't-3-14', title: 'Semantic Landmarks (`header`, `nav`, `main`, `section`, `article`, `aside`, `footer`)', difficulty: 'Beginner' },
          { id: 't-3-15', title: 'Keyboard Navigation, Tab Order & Skip-to-Content Links', difficulty: 'Intermediate' },
          { id: 't-3-16', title: 'ARIA Roles, States & Properties (Native HTML First)', difficulty: 'Intermediate' },
          { id: 't-3-17', title: 'Native Interactive Primitives (`dialog`, `details`/`summary` & `template`)', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-4',
    title: 'Step 4: Mini Project 1 - Semantic Web',
    phase: 1,
    isProject: true,
    platformNotes:
      'Use semantic landmarks with zero generic `div` soup, validate with W3C HTML Validator, pair every `input` with an explicit `label`, include skip-to-content navigation, and commit cleanly to GitHub.',
    choices: [
      {
        key: 'choice-1',
        title: 'Accessible Engineer Portfolio & Resume',
        difficulty: 'Beginner',
        specs: [
          'Zero generic `div` soup — use semantic `header`, `nav`, `main`, `article`, `aside`, and `footer` landmarks.',
          'Single `h1` and sequential `h1`–`h4` heading hierarchy with zero W3C HTML Validator errors.',
          'Skip-to-main-content keyboard link visible on focus and full keyboard-only navigation.',
          'Accessible skills/experience `table` using `caption`, `thead`, and `th` with `scope`.',
          'Contact form with explicit `label` pairings, `fieldset`/`legend`, and native HTML5 validation.',
          'Complete metadata (`description`, `canonical`, Open Graph tags, and clean Git commit history).',
        ],
      },
      {
        key: 'choice-2',
        title: 'Semantic Tech Blog & Article Archive',
        difficulty: 'Intermediate',
        specs: [
          'Multi-view semantic archive using `article`, `time` (`datetime`), and breadcrumb `nav`.',
          'Embedded Schema.org JSON-LD `TechArticle` structured data on every article page.',
          'Responsive images using `picture`/`srcset` with explicit `width` and `height`.',
          'Native `dialog` subscribe/search modal and `details`/`summary` FAQ section.',
          'Complete Open Graph and Twitter Card metadata for rich link previews.',
          'Verified keyboard accessibility, skip links, and meaningful `alt` attributes throughout.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Static Product Documentation Hub',
        difficulty: 'Advanced',
        specs: [
          'Multi-page static docs built with native `dialog`, `details`/`summary`, and `template` primitives.',
          'Accessible API parameter tables, `code`/`kbd` semantics, and keyboard-navigable sidebar TOC.',
          'Zero-JS progressive enhancement: every page readable and navigable with JS disabled.',
          'WCAG 2.1 AA landmarks, ARIA live regions where appropriate, and clean focus management.',
          'Structured JSON-LD (`TechArticle` + `BreadcrumbList`) and canonical tags across pages.',
          'Clean GitHub workflow with `.gitignore`, atomic commits, and README documentation.',
        ],
      },
    ],
  },
  {
    id: 'step-5',
    title: 'Step 5: CSS3 & Responsive Design',
    phase: 1,
    isProject: false,
    chapters: [
      {
        id: 'c-5-1',
        title: 'Lec 1: CSS Basics, Selectors & Cascade',
        topics: [
          { id: 't-5-1', title: 'Inline, Internal & External CSS Architecture', difficulty: 'Beginner' },
          { id: 't-5-2', title: 'Simple, Combinator, Attribute, Pseudo-Class & Pseudo-Element Selectors', difficulty: 'Beginner' },
          { id: 't-5-3', title: 'Cascade, Inheritance & Specificity Calculation', difficulty: 'Intermediate' },
          { id: 't-5-4', title: 'Colors (`HEX`, `RGB`, `HSL`), Backgrounds, Borders & Gradients', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-5-2',
        title: 'Lec 2: Box Model, Units & Typography',
        topics: [
          { id: 't-5-5', title: 'Content, Padding, Border, Margin & `box-sizing: border-box`', difficulty: 'Beginner' },
          { id: 't-5-6', title: 'Margin Collapsing & `overflow` Control', difficulty: 'Beginner' },
          { id: 't-5-7', title: 'CSS Units (`px`, `%`, `em`, `rem`, `vw`, `vh`, `ch`, `clamp()`)', difficulty: 'Beginner' },
          { id: 't-5-8', title: 'Web Fonts, `font-weight`, `line-height`, Text Styling & Truncation', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-5-3',
        title: 'Lec 3: Display, Positioning & Stacking',
        topics: [
          { id: 't-5-9', title: 'Display Modes (`block`, `inline`, `inline-block`, `none`)', difficulty: 'Beginner' },
          { id: 't-5-10', title: 'Positioning (`static`, `relative`, `absolute`, `fixed`, `sticky`)', difficulty: 'Beginner' },
          { id: 't-5-11', title: 'Stacking Contexts & `z-index` Debugging', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-5-4',
        title: 'Lec 4: Flexbox Layout',
        topics: [
          { id: 't-5-12', title: 'Main Axis vs Cross Axis & Container Properties', difficulty: 'Beginner' },
          { id: 't-5-13', title: 'Flex Item Properties (`flex-grow`, `flex-shrink`, `flex-basis`, `align-self`, `order`)', difficulty: 'Beginner' },
          { id: 't-5-14', title: 'Production Flexbox Patterns (Navbars, Centering, Card Rows & `min-width: 0`)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-5-5',
        title: 'Lec 5: CSS Grid Layout',
        topics: [
          { id: 't-5-15', title: 'Explicit vs Implicit Grid, `fr`, `minmax()`, `repeat()` & `auto-fit`/`auto-fill`', difficulty: 'Beginner' },
          { id: 't-5-16', title: 'Grid Placement (`grid-column`, `grid-row`, `grid-template-areas`)', difficulty: 'Intermediate' },
          { id: 't-5-17', title: 'Grid Alignment, Grid vs Flexbox & `subgrid` Overview', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-5-6',
        title: 'Lec 6: Responsive Design & Modern CSS',
        topics: [
          { id: 't-5-18', title: 'Mobile-First Design & Breakpoint Strategy', difficulty: 'Beginner' },
          { id: 't-5-19', title: 'Media Queries (`@media`) & Container Queries (`@container`)', difficulty: 'Intermediate' },
          { id: 't-5-20', title: 'CSS Custom Properties (Variables) & Dark/Light Theming', difficulty: 'Beginner' },
          { id: 't-5-21', title: 'Transforms, Transitions, Keyframe Animations & `prefers-reduced-motion`', difficulty: 'Intermediate' },
          { id: 't-5-22', title: 'Contrast, `:focus-visible` Rings & Responsive Media (`aspect-ratio`, `object-fit`)', difficulty: 'Beginner' },
        ],
      },
    ],
  },
  {
    id: 'step-6',
    title: 'Step 6: Mini Project 2 - Responsive UI',
    phase: 1,
    isProject: true,
    platformNotes:
      'Ensure zero horizontal overflow from 320px to 1920px, apply fluid `clamp()` typography, use CSS Grid + Flexbox intentionally, add Light/Dark custom-property theming, and honor `prefers-reduced-motion`.',
    choices: [
      {
        key: 'choice-1',
        title: 'Responsive E-Commerce Product Catalog Grid',
        difficulty: 'Beginner',
        specs: [
          'Fluid responsive layout from 320px to 1920px with zero horizontal scrollbars.',
          'Product grid using CSS Grid `repeat(auto-fit, minmax())` without media-query bloat.',
          'Flexbox card alignment for badges, prices, and action buttons with `min-width: 0`.',
          'Global `box-sizing: border-box` and CSS custom property design tokens.',
          'Consistent thumbnails with `aspect-ratio` and `object-fit: cover`.',
          'Visible `:focus-visible` keyboard rings on every filter pill and card button.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Multi-Column Media Reader with Sticky Sidebar & Theme Toggle',
        difficulty: 'Intermediate',
        specs: [
          'Named `grid-template-areas` layout reflowing cleanly across mobile, tablet, and desktop.',
          'Sticky header navigation and responsive sidebar drawer with smooth CSS transitions.',
          'Fluid typography via `clamp()` and readable `65ch` prose column width.',
          'CSS `subgrid` alignment keeping multi-column titles, excerpts, and metadata aligned.',
          'Light/Dark theme tokens driven by `:root` and `[data-theme]` custom properties.',
          'Component-scoped `@container` queries adapting story cards inside narrow sidebars.',
        ],
      },
      {
        key: 'choice-3',
        title: 'SaaS Analytics Dashboard Layout Matrix',
        difficulty: 'Advanced',
        specs: [
          'CSS `@layer` cascade structure, logical properties, and WCAG-compliant dark/light contrast.',
          'Multi-zone CSS Grid + `subgrid` matrix aligning nested KPI cards, tables, and chart panels.',
          'Container-query (`@container`) metric widgets adapting automatically between stacked and row modes.',
          'Sticky table headers and clean horizontal scroll wrappers on small screens.',
          'GPU-composited transitions (`transform`, `opacity`) guarded by `prefers-reduced-motion`.',
          'Clean semantic HTML foundation paired with organized modular CSS files.',
        ],
      },
    ],
  },

  // ==========================================================================
  // PHASE 2: JAVASCRIPT, TYPESCRIPT, REACT & TAILWIND (Steps 7–15)
  // ==========================================================================
  {
    id: 'step-7',
    title: 'Step 7: JavaScript Fundamentals',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-7-1',
        title: 'Lec 1: Setup, Variables & Data Types',
        topics: [
          { id: 't-7-1', title: 'JS Engines & Running JS in Browser vs Node.js', difficulty: 'Beginner' },
          { id: 't-7-2', title: '`var`, `let`, `const` & Block / Function / Global Scope', difficulty: 'Beginner' },
          { id: 't-7-3', title: 'Primitive Types vs Reference Types & Memory Model', difficulty: 'Beginner' },
          { id: 't-7-4', title: '`typeof`, Type Conversion & Coercion (`==` vs `===`, Truthy/Falsy)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-7-2',
        title: 'Lec 2: Operators, Control Flow & Loops',
        topics: [
          { id: 't-7-5', title: 'Operators, Short-Circuiting, Nullish Coalescing (`??`) & Optional Chaining (`?.`)', difficulty: 'Beginner' },
          { id: 't-7-6', title: 'Conditional Flow (`if`/`else`, `switch` & Ternary Operator)', difficulty: 'Beginner' },
          { id: 't-7-7', title: 'Loops (`for`, `while`, `do...while`, `for...of`, `for...in`, `break`/`continue`)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-7-3',
        title: 'Lec 3: Functions & Scope',
        topics: [
          { id: 't-7-8', title: 'Function Declarations, Expressions, Arrow Functions & IIFE', difficulty: 'Beginner' },
          { id: 't-7-9', title: 'Default Parameters, Rest Parameters & Return Semantics', difficulty: 'Beginner' },
          { id: 't-7-10', title: 'Execution Context, Call Stack, Hoisting & Temporal Dead Zone (TDZ)', difficulty: 'Intermediate' },
          { id: 't-7-11', title: 'Lexical Scope, Closures, Debounce, Throttle & Memoization', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-7-4',
        title: 'Lec 4: Strings, Numbers, Math, Date & Regex',
        topics: [
          { id: 't-7-12', title: 'Template Literals & String Methods (`slice`, `split`, `replace`, `trim`, `includes`)', difficulty: 'Beginner' },
          { id: 't-7-13', title: 'Number Precision, `NaN`, `Infinity` & `Math` Helpers', difficulty: 'Beginner' },
          { id: 't-7-14', title: '`Date` & `Intl` Formatting Basics', difficulty: 'Beginner' },
          { id: 't-7-15', title: 'Regular Expressions Basics (`test`, `match`, `replace`)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-7-5',
        title: 'Lec 5: Arrays, Objects, Maps & Sets',
        topics: [
          { id: 't-7-16', title: 'Mutating vs Non-Mutating Array Methods (`push`, `pop`, `splice`, `slice`)', difficulty: 'Beginner' },
          { id: 't-7-17', title: 'Higher-Order Array Methods (`map`, `filter`, `reduce`, `find`, `some`, `every`, `sort`)', difficulty: 'Beginner' },
          { id: 't-7-18', title: 'Object Operations, Destructuring & Spread/Rest Operators', difficulty: 'Beginner' },
          { id: 't-7-19', title: 'Shallow vs Deep Copy (`structuredClone`) & Reference Bugs', difficulty: 'Intermediate' },
          { id: 't-7-20', title: '`Map`, `Set`, `WeakMap`, `WeakSet` & JSON (`parse`/`stringify`)', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-8',
    title: 'Step 8: Advanced JavaScript, DOM & Async Programming',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-8-1',
        title: 'Lec 1: `this`, Prototypes & OOP',
        topics: [
          { id: 't-8-1', title: '`this` Binding Rules (Default, Implicit, Explicit, `new` & Arrow Functions)', difficulty: 'Intermediate' },
          { id: 't-8-2', title: 'Explicit Binding with `call()`, `apply()` & `bind()`', difficulty: 'Intermediate' },
          { id: 't-8-3', title: 'Prototypes, Prototype Chain & Prototypal Inheritance', difficulty: 'Intermediate' },
          { id: 't-8-4', title: 'ES6 Classes, Constructors, Getters/Setters, Static & Private Fields (`#`)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-8-2',
        title: 'Lec 2: DOM Manipulation & Browser Events',
        topics: [
          { id: 't-8-5', title: 'Selecting & Traversing DOM Nodes (`querySelector`, `querySelectorAll`)', difficulty: 'Beginner' },
          { id: 't-8-6', title: '`textContent` vs `innerText` vs `innerHTML` (and XSS Safety)', difficulty: 'Beginner' },
          { id: 't-8-7', title: 'Attributes, `classList`, Creating/Removing Nodes & `DocumentFragment`', difficulty: 'Beginner' },
          { id: 't-8-8', title: 'Event Listeners, Bubbling vs Capturing, `stopPropagation` & `preventDefault`', difficulty: 'Intermediate' },
          { id: 't-8-9', title: 'Event Delegation Pattern for Dynamic Lists', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-8-3',
        title: 'Lec 3: Event Loop & Asynchronous JavaScript',
        topics: [
          { id: 't-8-10', title: 'Sync vs Async Execution & Single-Threaded Concurrency Model', difficulty: 'Beginner' },
          { id: 't-8-11', title: 'Call Stack, Web APIs, Microtask Queue vs Macrotask Queue', difficulty: 'Advanced' },
          { id: 't-8-12', title: 'Callbacks, Callback Hell & Inversion of Control', difficulty: 'Beginner' },
          { id: 't-8-13', title: 'Promises Lifecycle, Chaining & Error Propagation', difficulty: 'Intermediate' },
          { id: 't-8-14', title: 'Promise Combinators (`Promise.all`, `allSettled`, `race`, `any`)', difficulty: 'Intermediate' },
          { id: 't-8-15', title: '`async`/`await` & `try`/`catch`/`finally` Patterns', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-8-4',
        title: 'Lec 4: Network Requests, Modules & Polyfills',
        topics: [
          { id: 't-8-16', title: '`fetch()` API, Headers, JSON Bodies & `AbortController`', difficulty: 'Intermediate' },
          { id: 't-8-17', title: 'Error Types, Custom Errors & Global Rejection Handling', difficulty: 'Intermediate' },
          { id: 't-8-18', title: 'ES Modules (`import`/`export`, Named vs Default & Dynamic `import()`)', difficulty: 'Beginner' },
          { id: 't-8-19', title: 'Currying, Composition & Classic Interview Polyfills (`map`, `bind`, `Promise.all`)', difficulty: 'Advanced' },
        ],
      },
      {
        id: 'c-8-5',
        title: 'Lec 5: Browser APIs & JS Performance',
        topics: [
          { id: 't-8-20', title: '`localStorage`, `sessionStorage`, Cookies & `IntersectionObserver`', difficulty: 'Beginner' },
          { id: 't-8-21', title: '`setTimeout`, `setInterval` & `requestAnimationFrame`', difficulty: 'Intermediate' },
          { id: 't-8-22', title: 'Memory Leaks & Garbage Collection Basics', difficulty: 'Advanced' },
        ],
      },
    ],
  },
  {
    id: 'step-9',
    title: 'Step 9: Major Project 1 - Interactive JS App',
    phase: 2,
    isProject: true,
    platformNotes:
      'Manage UI state from a single clean ES module, guard every async `fetch()` boundary with loading/error/`AbortController` handling, use event delegation, sanitize dynamic DOM text with `textContent`, and persist state in `localStorage`.',
    choices: [
      {
        key: 'choice-1',
        title: 'Real-Time Weather & Currency Converter',
        difficulty: 'Beginner',
        specs: [
          'Live public API integration via `fetch()` + `async`/`await` with explicit loading and error UI.',
          'Debounced city/currency search inputs preventing redundant network requests.',
          'In-flight request cancellation with `AbortController` when users switch queries quickly.',
          'Safe DOM rendering via `textContent` (zero raw unsanitized `innerHTML` injection).',
          'Favorite cities/currencies persisted cleanly inside `localStorage`.',
          'Responsive accessible layout built with semantic HTML5 and CSS3.',
        ],
      },
      {
        key: 'choice-2',
        title: 'Kanban Task Board with Drag-and-Drop & Local Storage',
        difficulty: 'Intermediate',
        specs: [
          'Single-source-of-truth state module driving column rendering and counters.',
          'Event delegation handling add, edit, move, and delete actions cleanly across dynamic cards.',
          'Accessible drag-and-drop plus keyboard-friendly column move controls.',
          'Search, priority filter, and undo-delete toast powered by pure array methods.',
          'Durable JSON persistence in `localStorage` with corrupted-state recovery.',
          'Clean modular ES Modules structure with zero global namespace pollution.',
        ],
      },
      {
        key: 'choice-3',
        title: 'Quiz, Flashcard & Analytics Engine',
        difficulty: 'Advanced',
        specs: [
          'Timed quiz runner with pause/resume, keyboard shortcuts, and streak tracking.',
          'Spaced-repetition flashcard review queue persisted in `localStorage`.',
          'Score breakdown charts/bars computed with pure `map`/`filter`/`reduce` pipelines.',
          'Custom error handling, import/export JSON decks with schema checks, and zero memory leaks.',
          'Throttled window/scroll handlers and `IntersectionObserver` lazy rendering for large decks.',
          'Clean modular ES architecture with documented state transitions.',
        ],
      },
    ],
  },
  {
    id: 'step-10',
    title: 'Step 10: TypeScript Fundamentals',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-10-1',
        title: 'Lec 1: Core Type System',
        topics: [
          { id: 't-10-1', title: 'Why TypeScript, `tsconfig.json` & `strict: true` Mode', difficulty: 'Beginner' },
          { id: 't-10-2', title: 'Primitives, Arrays, Tuples, Enums, `any`, `unknown`, `void` & `never`', difficulty: 'Beginner' },
          { id: 't-10-3', title: 'Type Inference, Union, Intersection & Literal Types', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-10-2',
        title: 'Lec 2: Objects, Interfaces, Types & Narrowing',
        topics: [
          { id: 't-10-4', title: '`interface` vs `type`, Optional/Readonly Props & Index Signatures', difficulty: 'Beginner' },
          { id: 't-10-5', title: 'Type Narrowing (`typeof`, `instanceof`, `in`, Discriminated Unions & Predicates)', difficulty: 'Intermediate' },
          { id: 't-10-6', title: 'Type Assertions & Avoiding Unsafe `as` Casts', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-10-3',
        title: 'Lec 3: Functions, Generics & Utility Types',
        topics: [
          { id: 't-10-7', title: 'Typing Functions, Overloads & Async Return Types', difficulty: 'Intermediate' },
          { id: 't-10-8', title: 'Generics (`<T>`, Constraints `extends` & Default Type Params)', difficulty: 'Intermediate' },
          { id: 't-10-9', title: 'Utility Types (`Partial`, `Required`, `Pick`, `Omit`, `Record`, `Readonly`, `ReturnType`, `Awaited`)', difficulty: 'Intermediate' },
          { id: 't-10-10', title: 'Typing API Contracts, DOM Elements & Event Handlers', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-11',
    title: 'Step 11: React.js Core',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-11-1',
        title: 'Lec 1: React Fundamentals & Setup',
        topics: [
          { id: 't-11-1', title: 'SPA vs MPA, Virtual DOM, Reconciliation & Fiber Overview', difficulty: 'Beginner' },
          { id: 't-11-2', title: 'Project Setup with Vite (`src/` Folder Architecture)', difficulty: 'Beginner' },
          { id: 't-11-3', title: 'JSX Rules, Expressions, Fragments & Conditional Rendering', difficulty: 'Beginner' },
          { id: 't-11-4', title: 'Rendering Lists & Why Stable Unique `key` Props Matter', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-11-2',
        title: 'Lec 2: Components, Props & Composition',
        topics: [
          { id: 't-11-5', title: 'Functional Components & Pure Rendering Rules', difficulty: 'Beginner' },
          { id: 't-11-6', title: 'Props, `children`, Defaults & Composition Over Inheritance', difficulty: 'Beginner' },
          { id: 't-11-7', title: 'Lifting State Up & Unidirectional Data Flow', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-11-3',
        title: 'Lec 3: State & Events',
        topics: [
          { id: 't-11-8', title: '`useState`, State Batching, Updater Functions & Immutability', difficulty: 'Beginner' },
          { id: 't-11-9', title: 'Handling Events & Controlled vs Uncontrolled Inputs', difficulty: 'Beginner' },
          { id: 't-11-10', title: 'Thinking in React (UI as a Function of State)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-11-4',
        title: 'Lec 4: Side Effects & Core Hooks',
        topics: [
          { id: 't-11-11', title: '`useEffect` Dependency Array, Cleanup Functions & Stale Closures', difficulty: 'Intermediate' },
          { id: 't-11-12', title: 'When NOT to Use `useEffect` (Derived State & Event Handlers)', difficulty: 'Intermediate' },
          { id: 't-11-13', title: '`useRef` (DOM Refs & Mutable Values Without Re-Renders)', difficulty: 'Intermediate' },
          { id: 't-11-14', title: '`useId`, `useReducer` & Building Reusable Custom Hooks', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-11-5',
        title: 'Lec 5: Error Handling & Boundaries',
        topics: [
          { id: 't-11-15', title: 'Error Boundaries & Graceful Fallback UIs', difficulty: 'Intermediate' },
          { id: 't-11-16', title: 'Suspense Basics & Strict TypeScript Patterns in React', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-12',
    title: 'Step 12: React Routing, Forms, Data Fetching & State Management',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-12-1',
        title: 'Lec 1: Client-Side Routing (`React Router`)',
        topics: [
          { id: 't-12-1', title: 'Routes, `Link`, `NavLink`, `Outlet` & Nested Layouts', difficulty: 'Beginner' },
          { id: 't-12-2', title: 'Dynamic Params (`useParams`), Query Strings (`useSearchParams`) & Navigation', difficulty: 'Beginner' },
          { id: 't-12-3', title: 'Protected Routes, Route Guards & 404 Fallback Pages', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-12-2',
        title: 'Lec 2: Forms & Validation',
        topics: [
          { id: 't-12-4', title: 'Multi-Field Controlled Forms & Submission States', difficulty: 'Beginner' },
          { id: 't-12-5', title: '`react-hook-form` + Schema Validation (`Zod` / `Yup`)', difficulty: 'Intermediate' },
          { id: 't-12-6', title: 'Accessible Inline Validation & Error Announcements', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-12-3',
        title: 'Lec 3: API Integration & Server State',
        topics: [
          { id: 't-12-7', title: 'Fetching with `fetch`/`axios`, Interceptors & Request Cancellation', difficulty: 'Intermediate' },
          { id: 't-12-8', title: 'Loading, Error, Empty & Optimistic UI States', difficulty: 'Intermediate' },
          { id: 't-12-9', title: 'Server-State Caching with TanStack Query (`useQuery`, `useMutation`, Invalidation)', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-12-4',
        title: 'Lec 4: Global State Management',
        topics: [
          { id: 't-12-10', title: 'Prop Drilling vs Context API (`createContext`, `useContext` & Re-Render Pitfalls)', difficulty: 'Intermediate' },
          { id: 't-12-11', title: 'Redux Toolkit (Store, Slices, Reducers, Async Thunks & Selectors)', difficulty: 'Intermediate' },
          { id: 't-12-12', title: 'Zustand Overview & Choosing Local vs Server vs Global State', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-13',
    title: 'Step 13: Tailwind CSS',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-13-1',
        title: 'Lec 1: Utility-First Setup & Core Styling',
        topics: [
          { id: 't-13-1', title: 'Installing & Configuring Tailwind CSS in a React + Vite Project', difficulty: 'Beginner' },
          { id: 't-13-2', title: 'Spacing, Sizing, Typography, Colors & Border/Shadow Utilities', difficulty: 'Beginner' },
          { id: 't-13-3', title: 'Responsive Prefixes (`sm:`, `md:`, `lg:`, `xl:`) & State Variants (`hover:`, `focus-visible:`, `group-hover:`)', difficulty: 'Beginner' },
        ],
      },
      {
        id: 'c-13-2',
        title: 'Lec 2: Layouts, Theming & Component Design Systems',
        topics: [
          { id: 't-13-4', title: 'Flexbox & Grid Layouts with Tailwind Utilities', difficulty: 'Beginner' },
          { id: 't-13-5', title: 'Dark/Light Theming via CSS Variables & `@theme` Tokens', difficulty: 'Intermediate' },
          { id: 't-13-6', title: 'Arbitrary Values, Conditional Helpers (`clsx`/`cn`) & Reusable UI Primitives', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-14',
    title: 'Step 14: React Performance, Patterns & Frontend Testing',
    phase: 2,
    isProject: false,
    chapters: [
      {
        id: 'c-14-1',
        title: 'Lec 1: Performance Optimization',
        topics: [
          { id: 't-14-1', title: 'React DevTools Profiler & Diagnosing Wasted Re-Renders', difficulty: 'Intermediate' },
          { id: 't-14-2', title: '`React.memo`, `useMemo` & `useCallback` (When to Use vs Avoid)', difficulty: 'Intermediate' },
          { id: 't-14-3', title: 'Code Splitting (`React.lazy`, `Suspense`) & List Virtualization', difficulty: 'Advanced' },
        ],
      },
      {
        id: 'c-14-2',
        title: 'Lec 2: Component Design Patterns',
        topics: [
          { id: 't-14-4', title: 'Compound Components & Extracting Clean Custom Hooks', difficulty: 'Intermediate' },
          { id: 't-14-5', title: 'Feature-Based Folder Architecture for Scalable React Apps', difficulty: 'Intermediate' },
          { id: 't-14-6', title: 'Modals, Drawers, Portals (`createPortal`) & Focus Accessibility', difficulty: 'Intermediate' },
        ],
      },
      {
        id: 'c-14-3',
        title: 'Lec 3: Frontend Testing',
        topics: [
          { id: 't-14-7', title: 'Testing Pyramid (Unit, Integration & E2E)', difficulty: 'Beginner' },
          { id: 't-14-8', title: 'Unit & Component Tests with Vitest/Jest + React Testing Library', difficulty: 'Intermediate' },
          { id: 't-14-9', title: 'Mocking APIs (`MSW`) & E2E Smoke Testing with Playwright', difficulty: 'Intermediate' },
        ],
      },
    ],
  },
  {
    id: 'step-15',
    title: 'Step 15: Major Project 2 - React & Tailwind App',
    phase: 2,
    isProject: true,
    platformNotes:
      'Enforce `strict: true` TypeScript across components and hooks, style cleanly with Tailwind design tokens, cover critical flows with React Testing Library tests, avoid unnecessary re-renders, and keep routes responsive and accessible.',
    choices: [
      {
        key: 'choice-1',
        title: 'Type-Safe Task & Habit Tracker',
        difficulty: 'Beginner',
        specs: [
          'Strict TypeScript interfaces across state, props, and custom hooks with zero `any`.',
          'Multi-view navigation via React Router (`Today`, `Habits`, `Stats`, `404`).',
          'Responsive Light/Dark UI built with Tailwind CSS design tokens.',
          'Validated task creation/editing form using `react-hook-form` and Zod.',
          'Persistent `localStorage` hook handling corrupted data gracefully.',
          'At least 5 meaningful Vitest + React Testing Library tests passing.',
        ],
      },
      {
        key: 'choice-2',
        title: 'E-Commerce Storefront UI with Cart & Checkout',
        difficulty: 'Intermediate',
        specs: [
          'Nested React Router layouts with URL-synced search, category, and sort query params.',
          'Global shopping cart and wishlist managed cleanly with Redux Toolkit or Zustand.',
          'Multi-step checkout form validated with `react-hook-form` + Zod and accessible errors.',
          'Tailwind responsive catalog grid, drawer cart modal, and consistent dark/light tokens.',
          'Route-level code splitting via `React.lazy` + `Suspense` with Error Boundary fallback.',
          'Component/integration tests covering add-to-cart, filtering, and checkout validation.',
        ],
      },
      {
        key: 'choice-3',
        title: 'SaaS Analytics & Issue Tracker UI',
        difficulty: 'Advanced',
        specs: [
          'Feature-based TypeScript + React architecture with compound reusable UI components.',
          'Server-state caching, pagination, and optimistic updates powered by TanStack Query.',
          'Mocked REST layer via MSW enabling realistic loading, latency, and error states.',
          'Memoized expensive views verified with React DevTools Profiler and list virtualization.',
          'Tailwind design-token system with keyboard-accessible modals/drawers and command palette.',
          'Vitest + RTL tests plus a Playwright E2E smoke test covering core user flows.',
        ],
      },
    ],
  },
];
