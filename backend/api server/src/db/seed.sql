-- Website Buildora Database Seed (Auto-generated with full GFG-aligned Markdown notes)
BEGIN;

INSERT INTO site_settings (key, value) VALUES
('home_hero', '{"badge":"PRODUCTION MERN & FULL-STACK CURRICULUM","headlineMain":"Move from Passive Reading to","headlineAccent":"Verified Code.","subheadline":"Follow a 31-step MERN & full-stack engineering sequence with complete GFG-aligned reference notes, interactive project checklists, and automated repository audits."}'::jsonb),
('home_metrics', '[{"value":"31 Steps","label":"Structured Path"},{"value":"77 Lectures","label":"Core Modules"},{"value":"262 Topics","label":"Official Notes"},{"value":"11 Builds","label":"Project Audits"}]'::jsonb),
('home_reference_note', '{"standardTitle":"CSS Grid vs Flexbox Layout Mechanics","standardBody":"Use Flexbox for 1D dynamic content distribution along a single axis. Use CSS Grid when establishing explicit 2D matrix layout boundaries."}'::jsonb),
('workspace_header', '{"kicker":"STRUCTURED CURRICULUM PATHWAY","title":"Workspace","quote":"\"Someone will smile because of something you built from scratch...\"","description":"A 31-step GFG-aligned MERN & full-stack pathway across web fundamentals, Git, HTML5, CSS3, JavaScript, TypeScript, React, Tailwind CSS, Node.js, Express, MongoDB, PostgreSQL, Auth/Security, Real-Time/Redis, Next.js, Docker, CI/CD, and System Design."}'::jsonb)
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();

DELETE FROM curriculum_steps;

INSERT INTO curriculum_steps (id, title, phase, is_project, platform_notes, order_index) VALUES
('step-1', 'Step 1: Web Fundamentals & How the Internet Works', 1, FALSE, '', 1),
('step-2', 'Step 2: Terminal, Git & GitHub', 1, FALSE, '', 2),
('step-3', 'Step 3: HTML5', 1, FALSE, '', 3),
('step-4', 'Step 4: Mini Project 1 - Semantic Web', 1, TRUE, 'Use semantic landmarks with zero generic `div` soup, validate with W3C HTML Validator, pair every `input` with an explicit `label`, include skip-to-content navigation, and commit cleanly to GitHub.', 4),
('step-5', 'Step 5: CSS3 & Responsive Design', 1, FALSE, '', 5),
('step-6', 'Step 6: Mini Project 2 - Responsive UI', 1, TRUE, 'Ensure zero horizontal overflow from 320px to 1920px, apply fluid `clamp()` typography, use CSS Grid + Flexbox intentionally, add Light/Dark custom-property theming, and honor `prefers-reduced-motion`.', 6),
('step-7', 'Step 7: JavaScript Fundamentals', 2, FALSE, '', 7),
('step-8', 'Step 8: Advanced JavaScript, DOM & Async Programming', 2, FALSE, '', 8),
('step-9', 'Step 9: Major Project 1 - Interactive JS App', 2, TRUE, 'Manage UI state from a single clean ES module, guard every async `fetch()` boundary with loading/error/`AbortController` handling, use event delegation, sanitize dynamic DOM text with `textContent`, and persist state in `localStorage`.', 9),
('step-10', 'Step 10: TypeScript Fundamentals', 2, FALSE, '', 10),
('step-11', 'Step 11: React.js Core', 2, FALSE, '', 11),
('step-12', 'Step 12: React Routing, Forms, Data Fetching & State Management', 2, FALSE, '', 12),
('step-13', 'Step 13: Tailwind CSS', 2, FALSE, '', 13),
('step-14', 'Step 14: React Performance, Patterns & Frontend Testing', 2, FALSE, '', 14),
('step-15', 'Step 15: Major Project 2 - React & Tailwind App', 2, TRUE, 'Enforce `strict: true` TypeScript across components and hooks, style cleanly with Tailwind design tokens, cover critical flows with React Testing Library tests, avoid unnecessary re-renders, and keep routes responsive and accessible.', 15),
('step-16', 'Step 16: Node.js Runtime & Core Modules', 3, FALSE, '', 16),
('step-17', 'Step 17: Mini Project 3 - Node.js CLI & Streams Tool', 3, TRUE, 'Use non-blocking `fs/promises` and backpressure-aware `stream.pipeline()`, return non-zero exit codes on failures, and avoid loading arbitrarily large files into memory with `readFileSync`.', 17),
('step-18', 'Step 18: Express.js & RESTful API Design', 3, FALSE, '', 18),
('step-19', 'Step 19: Mini Project 4 - Express REST API', 3, TRUE, 'Enforce strict router/controller/service separation, validate every request boundary with Zod, return accurate HTTP status codes, centralize error handling, and ship an exportable Postman collection.', 19),
('step-20', 'Step 20: MongoDB & Mongoose ODM', 3, FALSE, '', 20),
('step-21', 'Step 21: Mini Project 5 - MongoDB & Mongoose Backend', 3, TRUE, 'Index every frequent filter and sort key, verify key queries with `.explain("executionStats")`, avoid unbounded embedded arrays, and power analytics via MongoDB aggregation pipelines.', 21),
('step-22', 'Step 22: SQL & PostgreSQL Essentials', 3, FALSE, '', 22),
('step-23', 'Step 23: Mini Project 6 - SQL & PostgreSQL Relational API', 3, TRUE, 'Use parameterized SQL or Prisma everywhere, enforce integrity with foreign keys and `CHECK` constraints, wrap multi-step writes in explicit transactions, and prove index usage with `EXPLAIN ANALYZE`.', 23),
('step-24', 'Step 24: Full-Stack MERN Integration, Authentication & Security', 3, FALSE, '', 24),
('step-25', 'Step 25: Real-Time Communication, Media Uploads & Redis Caching', 3, FALSE, '', 25),
('step-26', 'Step 26: Major Project 3 - Full-Stack MERN App', 3, TRUE, 'Combine authenticated REST APIs, server-enforced RBAC, validated media uploads, secure `HttpOnly` cookie or refresh-token flows, Redis caching/rate limiting, and real-time updates across React and Express.', 26),
('step-27', 'Step 27: Next.js (App Router & Full-Stack React)', 4, FALSE, '', 27),
('step-28', 'Step 28: Mini Project 7 - Next.js Full-Stack App', 4, TRUE, 'Enable `strict: true` in `tsconfig.json`, keep secrets and database queries strictly in server modules, validate every Route Handler / Server Action with Zod, and optimize SEO metadata and images.', 28),
('step-29', 'Step 29: Backend Testing, Docker, CI/CD & Cloud Deployment', 4, FALSE, '', 29),
('step-30', 'Step 30: System Design Basics for MERN Freshers', 4, FALSE, '', 30),
('step-31', 'Step 31: Major Project 4 - Production Full-Stack Capstone', 4, TRUE, 'Ship a live deployed repository with strict TypeScript, indexed DB persistence, automated unit/integration/E2E tests in GitHub Actions, multi-stage Docker Compose setup, structured logging, and a System Design diagram in `README.md`.', 31);

INSERT INTO curriculum_chapters (id, step_id, title, order_index) VALUES
('c-1-1', 'step-1', 'Lec 1: How the Internet Works', 1),
('c-1-2', 'step-1', 'Lec 2: HTTP & HTTPS Protocols', 2),
('c-1-3', 'step-1', 'Lec 3: How Browsers Render Pages', 3),
('c-1-4', 'step-1', 'Lec 4: Web Architecture & Browser Security Basics', 4),
('c-1-5', 'step-1', 'Lec 5: Developer Tooling & Browser Debugging', 5),
('c-2-1', 'step-2', 'Lec 1: Command Line & Environment Basics', 1),
('c-2-2', 'step-2', 'Lec 2: Git Core Concepts', 2),
('c-2-3', 'step-2', 'Lec 3: Branching, Merging & Conflict Resolution', 3),
('c-2-4', 'step-2', 'Lec 4: GitHub Collaboration Workflows', 4),
('c-3-1', 'step-3', 'Lec 1: HTML Basics & Document Anatomy', 1),
('c-3-2', 'step-3', 'Lec 2: Text, Lists, Links & Navigation', 2),
('c-3-3', 'step-3', 'Lec 3: Images, Media & Embedded Content', 3),
('c-3-4', 'step-3', 'Lec 4: Tables & Forms', 4),
('c-3-5', 'step-3', 'Lec 5: Semantic HTML5 & Accessibility (A11y)', 5),
('c-5-1', 'step-5', 'Lec 1: CSS Basics, Selectors & Cascade', 1),
('c-5-2', 'step-5', 'Lec 2: Box Model, Units & Typography', 2),
('c-5-3', 'step-5', 'Lec 3: Display, Positioning & Stacking', 3),
('c-5-4', 'step-5', 'Lec 4: Flexbox Layout', 4),
('c-5-5', 'step-5', 'Lec 5: CSS Grid Layout', 5),
('c-5-6', 'step-5', 'Lec 6: Responsive Design & Modern CSS', 6),
('c-7-1', 'step-7', 'Lec 1: Setup, Variables & Data Types', 1),
('c-7-2', 'step-7', 'Lec 2: Operators, Control Flow & Loops', 2),
('c-7-3', 'step-7', 'Lec 3: Functions & Scope', 3),
('c-7-4', 'step-7', 'Lec 4: Strings, Numbers, Math, Date & Regex', 4),
('c-7-5', 'step-7', 'Lec 5: Arrays, Objects, Maps & Sets', 5),
('c-8-1', 'step-8', 'Lec 1: `this`, Prototypes & OOP', 1),
('c-8-2', 'step-8', 'Lec 2: DOM Manipulation & Browser Events', 2),
('c-8-3', 'step-8', 'Lec 3: Event Loop & Asynchronous JavaScript', 3),
('c-8-4', 'step-8', 'Lec 4: Network Requests, Modules & Polyfills', 4),
('c-8-5', 'step-8', 'Lec 5: Browser APIs & JS Performance', 5),
('c-10-1', 'step-10', 'Lec 1: Core Type System', 1),
('c-10-2', 'step-10', 'Lec 2: Objects, Interfaces, Types & Narrowing', 2),
('c-10-3', 'step-10', 'Lec 3: Functions, Generics & Utility Types', 3),
('c-11-1', 'step-11', 'Lec 1: React Fundamentals & Setup', 1),
('c-11-2', 'step-11', 'Lec 2: Components, Props & Composition', 2),
('c-11-3', 'step-11', 'Lec 3: State & Events', 3),
('c-11-4', 'step-11', 'Lec 4: Side Effects & Core Hooks', 4),
('c-11-5', 'step-11', 'Lec 5: Error Handling & Boundaries', 5),
('c-12-1', 'step-12', 'Lec 1: Client-Side Routing (`React Router`)', 1),
('c-12-2', 'step-12', 'Lec 2: Forms & Validation', 2),
('c-12-3', 'step-12', 'Lec 3: API Integration & Server State', 3),
('c-12-4', 'step-12', 'Lec 4: Global State Management', 4),
('c-13-1', 'step-13', 'Lec 1: Utility-First Setup & Core Styling', 1),
('c-13-2', 'step-13', 'Lec 2: Layouts, Theming & Component Design Systems', 2),
('c-14-1', 'step-14', 'Lec 1: Performance Optimization', 1),
('c-14-2', 'step-14', 'Lec 2: Component Design Patterns', 2),
('c-14-3', 'step-14', 'Lec 3: Frontend Testing', 3),
('c-16-1', 'step-16', 'Lec 1: Node.js Architecture & Package Ecosystem', 1),
('c-16-2', 'step-16', 'Lec 2: Core Modules (`fs`, `path`, `os`, `events`, `crypto`)', 2),
('c-16-3', 'step-16', 'Lec 3: Buffers, Streams & Backpressure', 3),
('c-16-4', 'step-16', 'Lec 4: Raw HTTP Server & Process Management', 4),
('c-18-1', 'step-18', 'Lec 1: Express Fundamentals & Routing', 1),
('c-18-2', 'step-18', 'Lec 2: Middleware Architecture', 2),
('c-18-3', 'step-18', 'Lec 3: RESTful API Design & Validation', 3),
('c-20-1', 'step-20', 'Lec 1: NoSQL & MongoDB Fundamentals', 1),
('c-20-2', 'step-20', 'Lec 2: CRUD Operations & Query Operators', 2),
('c-20-3', 'step-20', 'Lec 3: Schema Design & Data Modeling', 3),
('c-20-4', 'step-20', 'Lec 4: Indexing & Query Performance', 4),
('c-20-5', 'step-20', 'Lec 5: Aggregation Pipeline & Transactions', 5),
('c-22-1', 'step-22', 'Lec 1: Relational Modeling & Normalization', 1),
('c-22-2', 'step-22', 'Lec 2: SQL Queries, Joins & Analytics', 2),
('c-22-3', 'step-22', 'Lec 3: Transactions, ACID, Indexing & Node Integration', 3),
('c-24-1', 'step-24', 'Lec 1: Connecting React Frontend to Express Backend', 1),
('c-24-2', 'step-24', 'Lec 2: Authentication & Authorization', 2),
('c-24-3', 'step-24', 'Lec 3: Web Security (OWASP Top 10)', 3),
('c-25-1', 'step-25', 'Lec 1: Real-Time Web (SSE & WebSockets)', 1),
('c-25-2', 'step-25', 'Lec 2: File & Media Uploads', 2),
('c-25-3', 'step-25', 'Lec 3: Redis Caching & Background Jobs', 3),
('c-27-1', 'step-27', 'Lec 1: App Router, Layouts & Navigation', 1),
('c-27-2', 'step-27', 'Lec 2: Server vs Client Components & Rendering', 2),
('c-27-3', 'step-27', 'Lec 3: Route Handlers, Server Actions & Security', 3),
('c-29-1', 'step-29', 'Lec 1: Backend & Integration Testing', 1),
('c-29-2', 'step-29', 'Lec 2: Docker & Containerization', 2),
('c-29-3', 'step-29', 'Lec 3: CI/CD, Cloud Deployment & Observability', 3),
('c-30-1', 'step-30', 'Lec 1: Scalability & Distributed Foundations', 1),
('c-30-2', 'step-30', 'Lec 2: Reliability & High-Level Design Patterns', 2),
('c-30-3', 'step-30', 'Lec 3: End-to-End MERN System Design Case Studies', 3);

INSERT INTO curriculum_topics (id, chapter_id, title, difficulty, platform_notes, content_format, ai_summary, source_status, last_verified_at, order_index) VALUES
('t-1-1', 'c-1-1', 'Clients, Servers, IP Addresses & DNS Resolution', 'Beginner', '## Overview

Modern web communication follows the **client-server model**. Your browser, mobile app, or CLI tool acts as the **client** requesting resources, while a remote computer running server software listens on a network address and returns data. Because computers route traffic using numeric **IP addresses** rather than readable names, the **Domain Name System (DNS)** translates domain names like `example.com` into IP addresses before any connection begins.

For the full request sequence from typing a URL to pixels on screen, jump to [What Happens When You Type a URL in the Browser](topic://t-1-23).

---

## Client-Server Architecture

- **Client:** Initiates requests (renders UI, parses responses, stores session state).
- **Server:** Always-on machine listening on a specific IP address and port (processes logic, reads databases, sends responses).
- **Request-Response Pair:** Every interaction starts with a client request and ends with a server response over a transport protocol such as [TCP or UDP](topic://t-1-2).

---

## IP Addresses (IPv4 vs IPv6)

Every device connected to an IP network receives a logical address so routers can forward packets across networks.

| Feature | IPv4 | IPv6 |
| --- | --- | --- |
| Address size | 32 bits (~4.3 billion addresses) | 128 bits (~3.4 × 10³⁸ addresses) |
| Format | Dotted decimal (`192.0.2.1`) | Colon hexadecimal (`2001:db8::1`) |
| NAT needed? | Commonly used to conserve addresses | Rarely needed for address exhaustion |
| Broadcast support | Yes | Replaced by multicast |

### Special IP Ranges You Should Know
- **Loopback (`127.0.0.1` / `::1`):** Points to your own machine (`localhost`). Traffic never leaves the host network stack.
- **Private IPv4 ranges:** `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16` (used inside home/office/VPC networks and mapped externally via NAT).
- **Public IP:** Globally routable address assigned to internet-facing servers and routers.

---

## DNS Resolution Step-by-Step

DNS is a **distributed, hierarchical, cached** lookup system—not a single central server.

```text
Browser Cache -> OS Cache / hosts file -> Router Cache
       |
       v (cache miss)
Recursive DNS Resolver (ISP / 8.8.8.8 / 1.1.1.1)
       |
       +--> 1. Root Nameserver (.)       -> returns TLD NS for .com
       +--> 2. TLD Nameserver (.com)      -> returns Authoritative NS for example.com
       +--> 3. Authoritative Nameserver   -> returns IP address (e.g. 93.184.216.34)
```

### Recursive vs Iterative Queries
- **Recursive query:** Your computer asks the DNS resolver for the final IP address and expects the resolver to do all the legwork until it returns an answer (or error).
- **Iterative query:** The resolver asks Root/TLD servers; each responds with either the answer or a **referral** to the next server down the hierarchy.

---

## Essential DNS Record Types

| Record | Purpose | Example |
| --- | --- | --- |
| `A` | Maps a domain to an IPv4 address | `example.com -> 93.184.216.34` |
| `AAAA` | Maps a domain to an IPv6 address | `example.com -> 2606:2800:220:1:...` |
| `CNAME` | Alias pointing one domain name to another | `www.example.com -> example.com` |
| `MX` | Routes email for the domain | `mail.example.com` (with priority) |
| `TXT` | Arbitrary text (SPF, DKIM, domain verification) | `"v=spf1 include:_spf.google.com ~all"` |
| `NS` | Declares authoritative nameservers for the zone | `ns1.example-dns.net` |

### What Is TTL (Time To Live)?
Every DNS record includes a **TTL** in seconds specifying how long resolvers and browsers may cache the mapping before re-querying.
- **High TTL** (e.g., `86400s`): Faster lookups and lower DNS traffic, slower propagation when IPs change.
- **Low TTL** (e.g., `60s`): Fast failover during migrations or outages, slightly higher query volume.

---

## Practical Debugging Commands

```bash
# Inspect DNS resolution and see TTL/records
nslookup example.com
dig example.com A +short
dig example.com MX

# Test loopback / hosts resolution
ping localhost
```

---

## Interview Takeaways

- **Why DNS runs over UDP (port 53) primarily:** Single small query/response fits in one packet without [TCP 3-way handshake](topic://t-1-2) overhead; DNS switches to **TCP port 53** for zone transfers or responses larger than classic UDP limits (DNSSEC/many records).
- **Why you cannot put a `CNAME` on the zone apex (`example.com`):** A `CNAME` cannot coexist with required apex records like `NS` and `SOA` (cloud providers use `ALIAS`/`ANAME` flattening to work around this).
- **DNS caching layers:** Browser, OS (`hosts` file), router, ISP recursive resolver—explain each layer when asked about latency or stale deployments.
- **DNS does not carry your HTTP traffic:** DNS only returns the IP address; actual webpage transfer happens next via TCP/UDP and [HTTP](topic://t-1-5).', 'markdown', 'Client-server architecture, IPv4 vs IPv6, public/private/loopback IPs, hierarchical DNS lookup (Browser/OS/Router cache -> Recursive Resolver -> Root -> TLD -> Authoritative), iterative vs recursive queries, DNS record types (A, AAAA, CNAME, MX, TXT, NS), and TTL.', 'gfg_aligned', NOW(), 1),
('t-1-21', 'c-1-1', 'OSI Model & TCP/IP Stack (Layers Mapped to Web Protocols)', 'Intermediate', '## Overview

Layered networking models break complex internet communication into clean, independent responsibilities. When your browser sends an [HTTP request](topic://t-1-5), each layer wraps the data with its own header (**encapsulation**) on the sender side and strips it (**decapsulation**) on the receiver side.

Interviews routinely ask you to map web protocols to both the **7-layer OSI conceptual model** and the **4-layer TCP/IP practical model**.

---

## OSI Model vs TCP/IP Stack

| OSI Layer | Name | PDU (Data Unit) | TCP/IP Equivalent | Web Protocols & Devices |
| --- | --- | --- | --- | --- |
| 7 | Application | Data | Application | HTTP, HTTPS, DNS, SMTP, WebSocket |
| 6 | Presentation | Data | Application | TLS/SSL encryption, gzip/brotli, JSON/UTF-8 |
| 5 | Session | Data | Application | Session setup/teardown, logical dialog control |
| 4 | Transport | Segment (TCP) / Datagram (UDP) | Transport | [TCP, UDP](topic://t-1-2), QUIC, ports (`80`, `443`) |
| 3 | Network | Packet | Internet | IPv4, IPv6, ICMP, Routers |
| 2 | Data Link | Frame | Network Access | Ethernet, Wi-Fi (802.11), MAC addresses, Switches |
| 1 | Physical | Bits | Network Access | Fiber optics, copper cables, radio signals |

---

## Encapsulation Flow (Sender -> Receiver)

```text
Sender                                         Receiver
[Application Data]                             [Application Data]
  -> [TCP Header | Data] (Segment)               <- strip TCP header
  -> [IP Header | TCP | Data] (Packet)           <- strip IP header
  -> [Ethernet Header | IP | TCP | Data | FCS]   <- strip Frame header/trailer
  -> 0101100101101... (Bits on wire)             -> receive bits
```

---

## Why Layered Separation Matters

1. **Modularity:** Upgrading Wi-Fi (Layer 2) or switching from IPv4 to IPv6 (Layer 3) does not require rewriting your HTTP API (Layer 7).
2. **Debugging clarity:**
   - `ping` checks Layer 3 reachability (ICMP).
   - `curl` / Network tab inspects Layer 7 [HTTP status codes and headers](topic://t-1-7).
   - `ECONNREFUSED` indicates Layer 4 port isn''t listening.
3. **Security placement:** [TLS](topic://t-1-3) encrypts payload bytes above TCP so routers at Layer 3 can still read IP headers to forward packets without reading your password.

---

## Interview Takeaways

- **MAC address vs IP address:** MAC addresses (Layer 2) identify hardware hops inside a local network segment and change at every router hop; IP addresses (Layer 3) identify logical source/destination end-to-end across the internet.
- **L4 vs L7 Load Balancers:** An L4 [load balancer](topic://t-1-22) routes strictly by IP + TCP port (fast, blind to URLs/cookies); an L7 load balancer terminates HTTP/TLS and routes by path (`/api`), headers, or hostnames.
- **OSI is a reference model; TCP/IP is what runs the internet:** Mention that OSI separates Application/Presentation/Session cleanly, while TCP/IP merges them into one Application layer.', 'markdown', '7-layer OSI model vs 4-layer TCP/IP stack, PDUs (Data, Segment, Packet, Frame, Bits), encapsulation/decapsulation, and mapping web protocols (HTTP, TLS, DNS, TCP, UDP, IP, Ethernet) to their exact layers.', 'gfg_aligned', NOW(), 2),
('t-1-2', 'c-1-1', 'TCP 3-Way Handshake, Packets & UDP Overview', 'Beginner', '## Overview

Once [DNS](topic://t-1-1) gives your browser the server''s IP address, the **Transport Layer** moves bytes between specific application **ports** on the client and server. The two foundational protocols are **TCP** (reliable, ordered) and **UDP** (fast, minimal overhead).

---

## TCP 3-Way Handshake (Connection Setup)

Before transmitting application data over TCP, both endpoints synchronize sequence numbers in **1 round trip (1-RTT)** from the client''s perspective:

```text
Client                                 Server
  | ---- SYN (seq = x) --------------> |   (1) Client requests connection
  | <--- SYN-ACK (seq = y, ack = x+1)- |   (2) Server agrees & sends its seq
  | ---- ACK (ack = y+1) ------------> |   (3) Connection ESTABLISHED
  | ==== Data transfer begins =======> |
```

- **Why 3 steps instead of 2?** Both sides must verify they can both **send and receive**, and both must exchange initial sequence numbers (`ISN`) to prevent duplicate/delayed packets from corrupting a new connection.

### TCP 4-Way Connection Teardown
Closing a TCP connection is full-duplex—each direction closes independently:
1. Client sends `FIN`.
2. Server responds with `ACK` (half-closed; server can still finish sending).
3. Server sends `FIN`.
4. Client responds with `ACK` and enters `TIME_WAIT` briefly to ensure delayed packets clear and the server receives the final `ACK`.

---

## How TCP Guarantees Reliability

- **Sequence numbers & reassembly:** Large responses are split into numbered segments and ordered accurately at the receiver.
- **Acknowledgments (ACK) & retransmission:** Unacknowledged segments trigger timeouts or fast retransmit after duplicate ACKs.
- **Checksums:** Detects bit-level corruption in transit.
- **Flow control (Receiver-driven):** Uses the advertised sliding window (`rwnd`) so a fast sender never overwhelms a slow receiver''s buffer.
- **Congestion control (Network-driven):** Uses mechanisms like Slow Start and Congestion Avoidance (`cwnd`) so senders do not flood intermediate routers.

---

## TCP vs UDP Comparison

| Feature | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (3-way handshake) | Connectionless (no handshake) |
| Reliability | Guaranteed delivery & retransmission | Best-effort (packets may drop) |
| Ordering | Strict byte-stream ordering | No ordering guarantee |
| Overhead / Header | 20–60 bytes | 8 bytes |
| Speed / Latency | Higher setup and recovery latency | Lower latency |
| Congestion & flow control | Built-in | Handled by application/protocol if needed |
| Typical uses | HTTP/1.1, HTTP/2, SSH, databases, email | DNS queries, live video/VoIP, gaming, QUIC ([HTTP/3](topic://t-1-5)) |

---

## Head-of-Line (HOL) Blocking in TCP

Because TCP guarantees **in-order delivery**, if packet #2 drops while packets #3, #4, and #5 arrive safely, the OS holds #3–#5 in a buffer until #2 is retransmitted. That stalls every multiplexed stream sharing the same TCP socket—the exact problem QUIC over UDP solves in [HTTP/3](topic://t-1-5).

---

## Interview Takeaways

- **Flow control vs congestion control:** Flow control protects the **receiver**; congestion control protects the **network**.
- **Does UDP mean "useless for reliable apps"?** No—modern protocols like **QUIC (used in HTTP/3)** build reliability, encryption, and independent stream recovery right on top of UDP.
- **SYN Flood attack:** Sending massive numbers of `SYN` packets without completing `ACK` exhausts server half-open connection queues (mitigated with **SYN cookies** and rate limiting).
- **Port numbers:** IP identifies the **host**; TCP/UDP port (0–65535) identifies the **process** on that host.', 'markdown', 'TCP vs UDP trade-offs, 3-way handshake (SYN, SYN-ACK, ACK), sequence/acknowledgment numbers, 4-way teardown (FIN/ACK), flow control vs congestion control, retransmission, and real-world use cases.', 'gfg_aligned', NOW(), 3),
('t-1-4', 'c-1-1', 'URL Anatomy, Query Strings, Fragments & Percent-Encoding', 'Beginner', '## Overview

A **URL (Uniform Resource Locator)** is the exact web address specifying both *what* resource you want and *how* to reach it. Before your browser performs [DNS resolution](topic://t-1-1) or opens a [TCP connection](topic://t-1-2), it parses the URL into structured components.

---

## URI vs URL vs URN

| Term | Meaning | Example |
| --- | --- | --- |
| **URI** (Identifier) | Umbrella term identifying any resource by name or location | Both URLs and URNs |
| **URL** (Locator) | Identifies a resource **and** specifies how/where to access it | `https://example.com/docs?page=2` |
| **URN** (Name) | Identifies a resource persistently by name without location | `urn:isbn:978-0134685991` |

---

## Full URL Anatomy

```text
https://api.example.com:443/v1/users/profile?tab=activity&sort=desc#settings
\___/   \_____________/ \_/\_______________/ \_____________________/ \______/
scheme       host       port     path             query string       fragment
```

| Part | Role | Sent to Server? |
| --- | --- | --- |
| **Scheme (`https`)** | Protocol used (`http`, `https`, `ws`, `wss`, `mailto`) | Determines transport |
| **Host (`api.example.com`)** | Domain name (resolved via DNS) or IP address | Yes (`Host` header) |
| **Port (`:443`)** | Target process port (omitted when using scheme default) | Used for TCP socket |
| **Path (`/v1/users/profile`)** | Logical resource endpoint on the server | Yes (HTTP request line) |
| **Query (`?tab=activity&sort=desc`)** | Key-value parameters for filtering/pagination | Yes (HTTP request line) |
| **Fragment (`#settings`)** | Client-side anchor or SPA state marker | **No — stays in browser** |

### Common Standard Ports
- `80` — HTTP
- `443` — HTTPS
- `22` — SSH
- `53` — DNS
- `5432` — PostgreSQL
- `6379` — Redis
- `27017` — MongoDB

---

## Percent-Encoding (`encodeURI` vs `encodeURIComponent`)

URLs only allow a safe subset of ASCII characters. Reserved characters (`?`, `&`, `=`, `/`, `#`, spaces) must be percent-encoded (for example, a space becomes `%20`).

```javascript
const query = ''c++ & node.js?'';

// encodeURI preserves URL structure chars like :, /, ?, &, =
encodeURI(`https://example.com/search?q=${query}`);
// -> "https://example.com/search?q=c++%20&%20node.js?"  (BROKEN query string!)

// encodeURIComponent encodes a single parameter value safely
`https://example.com/search?q=${encodeURIComponent(query)}`;
// -> "https://example.com/search?q=c%2B%2B%20%26%20node.js%3F" (SAFE!)
```

---

## Interview Takeaways

- **Why is `#fragment` never sent to the server?** It is strictly a browser instruction (scrolling to an element ID or client routing). Never expect backend middleware to read `#token=...`.
- **Origin vs URL:** The **Origin** used by [Same-Origin Policy & CORS](topic://t-1-15) is strictly `(scheme, host, port)`—paths, queries, and fragments do **not** change the origin.
- **Query string gotcha:** Always pass dynamic search values through `URLSearchParams` or `encodeURIComponent()` to prevent broken parameters or parameter injection.', 'markdown', 'URI vs URL vs URN, full URL anatomy (scheme, authority, host, port, path, query, fragment), common ports (80, 443, 22, 5432), client-only fragments, percent-encoding, and encodeURI vs encodeURIComponent.', 'gfg_aligned', NOW(), 4),
('t-1-5', 'c-1-2', 'HTTP Request-Response Cycle: HTTP/1.1 vs HTTP/2 vs HTTP/3 (QUIC)', 'Beginner', '## Overview

**HTTP (Hypertext Transfer Protocol)** is the application-layer protocol clients and servers use to exchange web pages, JSON APIs, images, and streams. HTTP is **stateless** by design—the server does not automatically remember previous requests from the same client. Continuity (logins, carts) is layered on top using [cookies, tokens, or sessions](topic://t-1-16).

---

## Anatomy of an HTTP Request & Response

```http
GET /api/topics/t-1-5 HTTP/1.1
Host: api.example.com
Accept: application/json
Authorization: Bearer <token>
```

```http
HTTP/1.1 200 OK
Content-Type: application/json; charset=utf-8
Cache-Control: private, max-age=60

{ "id": "t-1-5", "title": "HTTP Protocol Mechanics" }
```

- **Request:** Start line (`Method + Path + Version`) + [Headers](topic://t-1-8) + blank line + optional Body.
- **Response:** Status line (`Version + Status Code + Reason`) + Headers + blank line + optional Body.

---

## Evolution: HTTP/1.1 vs HTTP/2 vs HTTP/3 (QUIC)

| Feature | HTTP/1.1 | HTTP/2 | HTTP/3 |
| --- | --- | --- | --- |
| Transport protocol | [TCP](topic://t-1-2) | TCP | **QUIC over UDP** |
| Framing | Plain text | **Binary framing** (streams & frames) | Binary framing over QUIC |
| Parallel requests per connection | Sequential (requires ~6 parallel TCP sockets per origin) | **Multiplexing** (many streams over 1 TCP connection) | **Independent multiplexed streams** |
| Header compression | None (repeated verbose headers) | **HPACK** | **QPACK** |
| Handshake latency | TCP + TLS (2–3 RTT) | TCP + TLS 1.3 (2 RTT) | **1-RTT (0-RTT resumption)** |
| Head-of-Line (HOL) blocking | **Application + Transport** | **Transport-layer HOL only** | **Eliminated across streams** |
| Encryption | Optional (`http://`) | Effectively required (TLS) | **Mandatory** (TLS 1.3 built into QUIC) |

### Persistent Connections (`keep-alive`)
- HTTP/1.0 opened and closed a fresh TCP connection per image/CSS/JS file (huge latency).
- HTTP/1.1 introduced persistent connections (`Connection: keep-alive`) by default so multiple sequential requests reuse one TCP socket.

### Why HTTP/2 Still Hits Head-of-Line Blocking
In HTTP/2, dozens of CSS, JS, and API streams share **one** TCP connection. If one TCP packet containing a slice of `hero.png` drops, TCP holds back **all** other streams behind it until the missing packet arrives.

### How HTTP/3 (QUIC) Fixes It
- Runs over **UDP** with built-in packet recovery, flow control, and [TLS 1.3](topic://t-1-3).
- Each stream recovers independently—a dropped packet in `hero.png` never blocks `app.js`.
- **Connection migration:** Uses a `Connection ID` rather than just `(IP, port)`, so switching from Wi-Fi to 5G doesn''t drop your session.

---

## Interview Takeaways

- **Stateless vs Stateful:** HTTP itself is stateless; cookies/JWTs/server sessions provide statefulness.
- **Why developers used "domain sharding" in HTTP/1.1—and stopped in HTTP/2:** HTTP/1.1 browsers capped ~6 TCP connections per domain, so sites split assets across `cdn1.`, `cdn2.`. In HTTP/2, one multiplexed connection is faster and avoids extra DNS/TCP/TLS handshakes.
- **Note on HTTP/2 Server Push:** Widely deprecated and removed in modern browsers due to cache-efficiency issues; replaced by `103 Early Hints` and `<link rel="preload">` ([resource hints](topic://t-1-12)).
- **Methods & status codes:** Deep dive next into [HTTP Methods](topic://t-1-6) and [HTTP Status Codes](topic://t-1-7).', 'markdown', 'Stateless HTTP request/response message format, keep-alive connections, application-layer vs transport-layer head-of-line blocking, HTTP/2 binary framing, multiplexing, HPACK, server push deprecation, and HTTP/3 over QUIC/UDP.', 'gfg_aligned', NOW(), 1),
('t-1-6', 'c-1-2', 'HTTP Methods, Safety & Idempotency (GET, POST, PUT, PATCH, DELETE)', 'Beginner', '## Overview

**HTTP methods** (sometimes called HTTP verbs) express the intended action on a target resource. Understanding **safety**, **idempotency**, and **cacheability** separates clean REST API design from buggy endpoints that create duplicate orders on network retries.

---

## Core Definitions

- **Safe:** Read-only operation. Must **not** intentionally modify server state (e.g., `GET`, `HEAD`, `OPTIONS`).
- **Idempotent:** Calling the exact same request **1 time or 10 times** leaves the server in the **exact same final state** (note: response codes like `200` vs `404` on a repeated `DELETE` may differ, but server state is identical).
- **Cacheable:** Responses may be stored and reused by browsers/CDNs under [Cache-Control](topic://t-1-8) rules.

---

## HTTP Methods Reference Matrix

| Method | Purpose | Request Body? | Safe? | Idempotent? | Cacheable? |
| --- | --- | --- | --- | --- | --- |
| `GET` | Fetch a representation of a resource | No (avoid) | Yes | Yes | Yes |
| `HEAD` | Same as `GET`, but headers only (no body) | No | Yes | Yes | Yes |
| `POST` | Submit data / create a new resource / trigger action | Yes | No | **No** | Rarely |
| `PUT` | **Replace** an entire resource (or upsert at known URL) | Yes | No | **Yes** | No |
| `PATCH` | **Partially update** specific fields of a resource | Yes | No | Not guaranteed* | No |
| `DELETE` | Remove the specified resource | Rarely | No | **Yes** | No |
| `OPTIONS` | Query allowed methods / [CORS preflight](topic://t-1-15) | No | Yes | Yes | No |
| `TRACE` | Echo back request for diagnostic debugging | No | Yes | Yes | No |
| `CONNECT` | Open a tunnel (used by HTTPS proxies) | No | No | No | No |

*\*`PATCH` can be idempotent (`{ "status": "done" }`) or non-idempotent (`{ "incrementLikes": 1 }`), depending on payload design.*

---

## Classic Interview Comparisons

### `GET` vs `POST`
- `GET` parameters live in the **URL query string** (visible in logs/browser history, length-limited by browsers/proxies, bookmarkable). Never put passwords or sensitive tokens in a `GET` URL.
- `POST` sends payloads inside the **request body** (not logged in URLs, supports large JSON/multipart file uploads, creates side effects).

### `PUT` vs `PATCH`
Suppose a user record is `{ "id": 1, "name": "Asha", "role": "student" }`:
- **`PUT /users/1` with `{ "name": "Asha Verma" }`:** Replaces the entire record—omitted fields like `role` may be reset/cleared to defaults/null.
- **`PATCH /users/1` with `{ "name": "Asha Verma" }`:** Updates only `name` and preserves `role: "student"`.

---

## Real-World Retries & Idempotency Keys

Mobile users tap "Pay Now" twice on flaky 4G, or a load balancer retries a timed-out `POST`. Because `POST` is **not** idempotent, double charges happen unless you accept an **`Idempotency-Key` header** on the backend:
1. Client generates a UUID per checkout attempt.
2. Server stores the key + response atomically inside the database transaction.
3. Duplicate requests with the same key return the **original** result instead of charging twice.

---

## Interview Takeaways

- **All safe methods are idempotent**, but not all idempotent methods are safe (`PUT` and `DELETE` modify state yet remain idempotent).
- **`OPTIONS` is automatic in browsers:** You will see it constantly in DevTools Network tab during [CORS preflight requests](topic://t-1-15).
- **`HEAD` use case:** Checking if a large download exists, checking `Content-Length`, or validating `ETag`/`Last-Modified` without transferring megabytes.', 'markdown', 'Safe vs idempotent vs cacheable HTTP methods, GET vs POST, PUT vs PATCH, HEAD/OPTIONS/TRACE/CONNECT, and practical REST CRUD semantics.', 'gfg_aligned', NOW(), 2),
('t-1-7', 'c-1-2', 'HTTP Status Codes & Redirect Semantics (2xx, 3xx, 4xx, 5xx)', 'Beginner', '## Overview

Every [HTTP response](topic://t-1-5) includes a 3-digit **status code** telling the client (and proxies, caches, and search crawlers) whether the request succeeded, redirected, failed because of the client, or failed on the server.

| Class | Category | Meaning |
| --- | --- | --- |
| `1xx` | Informational | Request received, processing continues |
| `2xx` | Success | Request received, understood, and accepted |
| `3xx` | Redirection | Further action or cached reuse needed |
| `4xx` | Client Error | Problem with the caller''s request, auth, or URL |
| `5xx` | Server Error | Valid request, backend/upstream failed |

---

## High-Priority Status Codes You Must Know

### `1xx` & `2xx` — Informational & Success
- **`101 Switching Protocols`:** Upgrading HTTP to WebSocket.
- **`103 Early Hints`:** Lets the browser start preloading critical CSS/fonts before the final response finishes.
- **`200 OK`:** Standard success (GET/PUT/PATCH).
- **`201 Created`:** New resource created successfully (typically after `POST`; pair with `Location` header).
- **`204 No Content`:** Success with **no response body** (common for `DELETE` or saving toggles).

### `3xx` — Redirection & Cache Reuse
| Code | Name | Preserves Method (e.g. `POST`)? | Cached by default? | Typical Use |
| --- | --- | --- | --- | --- |
| `301` | Moved Permanently | Historically may switch to `GET` | Yes | Permanent SEO domain/URL move |
| `302` | Found (Temporary) | Historically may switch to `GET` | No | Temporary redirect |
| `304` | Not Modified | N/A | Reuses cached copy | Conditional [ETag / `If-None-Match`](topic://t-1-8) match |
| `307` | Temporary Redirect | **Strictly preserves method & body** | No | Temporary API redirect |
| `308` | Permanent Redirect | **Strictly preserves method & body** | Yes | Permanent API endpoint move |

### `4xx` — Client Errors
- **`400 Bad Request`:** Malformed JSON, missing required field, invalid query format.
- **`401 Unauthorized`:** Missing or invalid **authentication** ("Who are you? Log in first.").
- **`403 Forbidden`:** Caller is authenticated, but lacks **authorization/permission** ("I know who you are, but you can''t access admin routes.").
- **`404 Not Found`:** Route or resource does not exist (also used intentionally instead of `403` to hide private resource existence).
- **`409 Conflict`:** State conflict (e.g., duplicate email signup, stale optimistic-lock version).
- **`422 Unprocessable Entity`:** Valid JSON syntax, but fails business/schema validation rules.
- **`429 Too Many Requests`:** Rate limit exceeded (include `Retry-After` header).

### `5xx` — Server Errors
- **`500 Internal Server Error`:** Unhandled exception or generic server failure.
- **`502 Bad Gateway`:** A [reverse proxy / load balancer](topic://t-1-22) received an **invalid or crashed** response from an upstream app server.
- **`503 Service Unavailable`:** Server temporarily overloaded, down for maintenance, or restarting.
- **`504 Gateway Timeout`:** Proxy/load balancer waited too long for the upstream app server/database to respond.

---

## Frontend `fetch()` Gotcha

```javascript
const res = await fetch(''/api/topics/unknown'');

// fetch() ONLY rejects on network failure / aborted request — NOT on 404 or 500!
if (!res.ok) {
  // res.ok is true strictly when 200 <= res.status <= 299
  throw new Error(`Request failed: HTTP ${res.status}`);
}
```

---

## Interview Takeaways

- **`401` vs `403`:** `401` = **Authentication** failure; `403` = **Authorization** failure. (Think: `401` missing ID badge; `403` badge works for floor 2, denied on floor 9.)
- **`502` vs `503` vs `504`:** `502` = proxy got a bad/broken response from upstream; `503` = server is overloaded/down for maintenance; `504` = upstream timed out.
- **Never return `200 OK` with `{ "error": true }` in REST APIs:** It breaks browser caches, HTTP monitoring alerts, CDN behavior, and `res.ok` checks.', 'markdown', '1xx–5xx status code families, critical codes (200, 201, 204, 301, 302, 304, 307, 308, 400, 401, 403, 404, 409, 422, 429, 500, 502, 503, 504), 401 vs 403, 301 vs 302 vs 307 vs 308, and 502 vs 503 vs 504.', 'gfg_aligned', NOW(), 3),
('t-1-8', 'c-1-2', 'HTTP Headers, Content Negotiation (`Content-Type`) & Cache-Control', 'Intermediate', '## Overview

**HTTP headers** are case-insensitive key-value metadata lines sent with every request and response. They drive **content negotiation**, **caching**, **compression**, **authentication**, and **[browser security](topic://t-1-15)** without polluting the message body.

---

## Categories of HTTP Headers

- **Request headers:** Client metadata & preferences (`Host`, `Accept`, `Accept-Encoding`, `Authorization`, `User-Agent`, `Cookie`, `If-None-Match`).
- **Response headers:** Server policy & instructions (`Set-Cookie`, `Cache-Control`, `ETag`, `Location`, `Strict-Transport-Security`, `Access-Control-Allow-Origin`).
- **Representation headers:** Describe the body format/size (`Content-Type`, `Content-Length`, `Content-Encoding`, `Content-Language`).

---

## Content Negotiation & Compression

Clients advertise what they can understand, and servers respond with the best match:

```http
# Client request
Accept: application/json
Accept-Encoding: br, gzip

# Server response
Content-Type: application/json; charset=utf-8
Content-Encoding: br
Vary: Accept-Encoding
```

- **`Content-Type`:** Tells the receiver how to parse raw body bytes (`application/json`, `text/html`, `multipart/form-data`).
- **`Content-Encoding`:** Compression algorithm applied in transit (**Brotli `br`** generally compresses text assets smaller than `gzip`).
- **`Vary`:** Tells CDNs/proxies to cache separate copies per header value (e.g., `Vary: Accept-Encoding` ensures a client without Brotli never receives Brotli bytes).

---

## `Cache-Control` Directives Deep Dive

`Cache-Control` controls **where** a response may be cached and **for how long**.

| Directive | Meaning | When to Use |
| --- | --- | --- |
| `public` | Any cache (browser **and** shared CDNs/proxies) may store it | Public CSS/JS/images |
| `private` | **Only** the user''s browser may store it (no shared CDNs) | Personalized API responses |
| `no-store` | **Never** store anywhere on disk or cache | Passwords, bank data, sensitive PII |
| `no-cache` | May store, **must revalidate** with server before reusing | HTML entry points, mutable API data |
| `max-age=N` | Fresh for `N` seconds in browser & shared caches | Static assets or short-lived APIs |
| `s-maxage=N` | Overrides `max-age` strictly for **shared caches (CDNs)** | Edge caching dynamic pages |
| `immutable` | Asset URL content will never change before `max-age` expires | Content-hashed bundles (`app.a83f1c.js`) |

### Production Caching Strategy
- **Hashed JS/CSS/images (`app.9f2b1.js`):** `Cache-Control: public, max-age=31536000, immutable` (1 year, zero re-downloads).
- **HTML document (`index.html`):** `Cache-Control: no-cache` (always validates so users receive the newest bundle hashes immediately).
- **Sensitive user JSON:** `Cache-Control: no-store` (or `private, no-cache`).

---

## Conditional Requests: `ETag` & `304 Not Modified`

An **`ETag`** is a version fingerprint (hash) generated by the server for a response:

```text
1st Request:   GET /api/curriculum
1st Response:  200 OK  |  ETag: "v42-9c8a"  |  [250 KB JSON body]

2nd Request:   GET /api/curriculum  |  If-None-Match: "v42-9c8a"
2nd Response:  304 Not Modified     |  [0-byte body — browser reuses cache!]
```

This avoids transferring unchanged payloads across the network while guaranteeing freshness.

---

## Interview Takeaways

- **`no-cache` does NOT mean "don''t cache":** It means **"cache, but revalidate with the origin (`ETag`/`Last-Modified`) before serving."** **`no-store`** is the directive that forbids storing completely.
- **Why forgetting `Vary: Origin` breaks CORS:** A CDN caching `Access-Control-Allow-Origin: https://a.com` without `Vary: Origin` will accidentally serve `a.com`''s CORS header to `b.com`.
- **`Content-Length` vs `Transfer-Encoding: chunked`:** `chunked` lets servers stream responses (like SSE or SSR HTML) when total byte length isn''t known upfront.', 'markdown', 'Request, response, and representation headers, Content-Type/Accept negotiation, gzip/brotli compression, Cache-Control directives (public, private, no-cache, no-store, max-age, s-maxage, immutable), ETag/If-None-Match 304 validation, and Vary.', 'gfg_aligned', NOW(), 4),
('t-1-3', 'c-1-2', 'HTTPS, TLS 1.3 Encryption & Digital Certificates', 'Intermediate', '## Overview

**HTTPS** is [HTTP](topic://t-1-5) running inside **TLS (Transport Layer Security)** encryption (historically called SSL). Plain HTTP transmits headers, cookies, and request bodies in readable text, making them trivial to inspect or modify on public networks.

HTTPS provides three core security guarantees:
1. **Confidentiality (Encryption):** Eavesdroppers cannot read payloads.
2. **Integrity:** Attackers cannot silently alter bytes in transit (authenticated encryption / MAC).
3. **Authentication:** Digital certificates prove the server actually controls the domain you requested.

---

## Symmetric vs Asymmetric Encryption

TLS uses **both** types together because each excels at a different job:

| Property | Asymmetric (Public/Private Key) | Symmetric (Single Shared Key) |
| --- | --- | --- |
| Keys used | Public key (shared) + Private key (secret) | One shared secret session key |
| Speed | Computationally slow | Very fast (hardware-accelerated) |
| Role in TLS | Identity verification & secure key agreement | Encrypting all actual HTTP traffic |

---

## X.509 Certificates & Certificate Authorities (CA)

How does your browser trust a server''s public key?
1. The server generates a key pair and submits a Certificate Signing Request (CSR) to a trusted **Certificate Authority (CA)**.
2. After verifying domain ownership, the CA signs an **X.509 digital certificate** containing the domain name (SAN/CN), public key, expiry dates, and CA signature.
3. Operating systems and browsers ship with a pre-installed **Root CA trust store**.
4. During the TLS handshake, the browser validates the **chain of trust**: `Leaf Server Cert -> Intermediate CA -> Trusted Root CA`, plus domain match, expiration, and revocation status.

---

## TLS 1.2 vs TLS 1.3 Handshake

```text
TLS 1.3 (1-RTT Handshake — modern standard)
Client                                     Server
  | --- ClientHello + KeyShare (ECDH) ---> |
  | <-- ServerHello + KeyShare + Cert +    |
  |     CertificateVerify + Finished ----- |
  | --- Finished + Encrypted HTTP Req ---> |
```

| Aspect | TLS 1.2 | TLS 1.3 |
| --- | --- | --- |
| Full handshake round trips | **2-RTT** | **1-RTT** (0-RTT resumption supported) |
| Legacy insecure ciphers | Optional (RSA key exchange, SHA-1, CBC) | **Removed** (forward secrecy mandatory via ECDHE) |
| Perfect Forward Secrecy (PFS) | Optional | **Guaranteed** (ephemeral keys per session) |
| Handshake encryption | Mostly plaintext after initial messages | Encrypted immediately after `ServerHello` |

---

## HSTS & Mixed Content

- **HSTS (`Strict-Transport-Security`):** Response header instructing the browser to automatically upgrade future requests for that domain from `http://` to `https://` for `max-age` seconds—blocking SSL-stripping downgrade attacks.
- **Mixed Content:** When an `https://` page attempts to load `http://` subresources. Browsers **block active mixed content** (`<script>`, `fetch`, stylesheets) because injected HTTP code compromises the entire secure page.

---

## Interview Takeaways

- **Does HTTPS hide which domain you visit?** No—DNS lookups and the TLS **SNI (Server Name Indication)** extension still reveal the hostname unless encrypted DNS/ECH is used. HTTPS encrypts the **path, query parameters, headers, cookies, and body**.
- **Does HTTPS prevent SQL injection or XSS?** No—TLS only secures **data in transit**, not vulnerable backend/frontend code.
- **Why does TLS 1.3 enforce ephemeral Diffie-Hellman (ECDHE)?** For **Perfect Forward Secrecy**: even if a server''s long-term private key is stolen later, recorded past traffic cannot be decrypted.
- **Default ports:** HTTP = `80`, HTTPS = `443`.', 'markdown', 'How HTTPS wraps HTTP inside TLS for confidentiality, integrity, and authentication; symmetric vs asymmetric encryption; X.509 certificates and CA chain of trust; TLS 1.2 (2-RTT) vs TLS 1.3 (1-RTT/0-RTT); HSTS and mixed content.', 'gfg_aligned', NOW(), 5),
('t-1-9', 'c-1-3', 'HTML Parsing to DOM & CSS Parsing to CSSOM', 'Beginner', '## Overview

Once the [HTTP response](topic://t-1-5) begins streaming HTML bytes back to your device, the browser''s **rendering engine** (Blink in Chrome/Edge, Gecko in Firefox, WebKit in Safari) converts raw text into two in-memory tree structures: the **DOM** and the **CSSOM**.

---

## High-Level Browser Architecture

Modern browsers use a **multi-process architecture** for stability and [sandboxing](topic://t-1-16):
- **Browser Process:** Coordinates UI chrome (address bar, tabs), bookmarks, and navigation.
- **Renderer Process (isolated per site/tab):** Runs the HTML/CSS parsers, layout engine, and JavaScript engine (e.g., V8). If one tab crashes, other tabs keep running.
- **Network Process:** Manages DNS, TCP/TLS sockets, HTTP caching, and CORS checks.
- **GPU Process:** Composites painted layers onto the physical screen.

---

## HTML Parsing -> DOM (Document Object Model)

HTML is parsed **incrementally** as bytes arrive over the network—the browser does not wait for the entire file before starting:

```text
Raw Bytes -> Characters (UTF-8) -> Tokens (<html>, <p>) -> Node Objects -> DOM Tree
```

```html
<!doctype html>
<html>
  <head>
    <link rel="stylesheet" href="/styles.css" />
  </head>
  <body>
    <main>
      <h1>Hello</h1>
      <p>Browser parsing</p>
    </main>
  </body>
</html>
```

```text
Document
 └── html
      ├── head
      │    └── link (stylesheet)
      └── body
           └── main
                ├── h1 ("Hello")
                └── p  ("Browser parsing")
```

---

## CSS Parsing -> CSSOM (CSS Object Model)

CSS follows the exact same tokenization pipeline to produce the **CSSOM**, a tree of resolved style rules where child nodes inherit/cascade styles from parent rules:

```text
body { font-size: 16px; }
body p { color: #a1a1aa; }
```

### Why CSS Is Render-Blocking
Unlike HTML (which parses incrementally), **CSS is render-blocking**. A later rule at the bottom of a stylesheet can override an earlier rule (`p { color: red }` → `p { color: green }`). Rendering before the CSSOM finishes would cause **FOUC (Flash of Unstyled Content)** and wasted layout recalculations.

### The Preload Scanner
Even when a classic `<script>` tag pauses the main HTML parser ([script loading](topic://t-1-12)), a lightweight background **preload scanner** scans ahead in the raw HTML stream and starts downloading referenced `<link>`, `<img>`, and `<script>` URLs in parallel.

---

## Interview Takeaways

- **DOM vs HTML:** HTML is the static text sent over the network; the **DOM** is the live in-memory tree (JavaScript can mutate it, and browsers automatically fix malformed markup when building the DOM).
- **CSS does not block HTML parsing**, *unless* a synchronous `<script>` follows it (the browser pauses that script until CSSOM finishes, because JS might read computed styles!). That makes CSS indirectly **parser-blocking via scripts**.
- **Optimize CSSOM build time:** Keep critical CSS small, place `<link rel="stylesheet">` inside `<head>`, and use media queries (`media="print"`) so non-matching stylesheets do **not** block initial render.
- **Next stage:** [Combining DOM + CSSOM into the Render Tree](topic://t-1-10).', 'markdown', 'Browser core components and multi-process architecture, bytes -> characters -> tokens -> nodes -> DOM pipeline, CSSOM construction, why CSS is render-blocking, FOUC, and the preload scanner.', 'gfg_aligned', NOW(), 1),
('t-1-10', 'c-1-3', 'Combining DOM + CSSOM into the Render Tree', 'Beginner', '## Overview

After building the [DOM and CSSOM](topic://t-1-9), the browser merges both trees into the **Render Tree**. The Render Tree contains **only the nodes required to visually draw the page**, along with their final computed styles.

```text
DOM Tree  +  CSSOM Tree  ==>  Render Tree (visible nodes + computed styles)
```

---

## What Gets Excluded vs Included?

The browser walks the DOM starting from `document` and attaches matching CSSOM rules:

- **Excluded from Render Tree:**
  - Non-visual metadata elements: `<head>`, `<meta>`, `<link>`, `<script>`, `<style>`, `<title>`.
  - Any element (and its entire subtree) styled with `display: none`.
- **Included in Render Tree:**
  - Every visible DOM element with computed box styles.
  - CSS pseudo-elements like `::before` and `::after` (even though they do **not** exist in the DOM!).

---

## Crucial Interview Comparison: Hiding Elements

| CSS Property | In DOM? | In Render Tree? | Occupies Layout Space? | Triggers Reflow? | Screen Reader / Focus |
| --- | --- | --- | --- | --- | --- |
| `display: none` | Yes | **No** | **No** | Yes | Hidden from both |
| `visibility: hidden` | Yes | **Yes** | **Yes** (empty box) | Repaint only | Hidden from both |
| `opacity: 0` | Yes | **Yes** | **Yes** | Composite only* | Still focusable & clickable |

*\*When promoted cleanly on its own compositor layer ([Layout, Paint & Compositing](topic://t-1-11)).*

---

## Practical Example

```html
<style>
  .gone { display: none; }
  .invisible { visibility: hidden; }
  .faded { opacity: 0; }
</style>

<div class="gone">Excluded from Render Tree</div>
<div class="invisible">In Render Tree, invisible empty space</div>
<div class="faded">In Render Tree, transparent & clickable</div>
```

- A dropdown hidden with `display: none` collapses to zero height and causes neighboring elements to move when toggled.
- A button hidden with `opacity: 0` can still accidentally receive keyboard Tab focus or mouse clicks unless you also add `pointer-events: none` or remove it from focus order.

---

## Interview Takeaways

- **Is the Render Tree a 1:1 mirror of the DOM?** No—non-visible nodes (`<head>`, `display: none`) are omitted, while generated pseudo-elements (`::before`/`::after`) are **added**, and positioned/wrapped text nodes can map to multiple render boxes.
- **Why `display: none` is often cheaper than `visibility: hidden` for large off-screen subtrees:** Excluded nodes skip layout and paint geometry calculations altogether until displayed.
- **Next stage:** [Layout (Reflow), Paint & GPU Compositing Pipeline](topic://t-1-11).', 'markdown', 'How DOM + CSSOM merge into the Render Tree with visible nodes only, excluded elements (head, script, meta, display: none), display: none vs visibility: hidden vs opacity: 0, and pseudo-elements.', 'gfg_aligned', NOW(), 2),
('t-1-11', 'c-1-3', 'Layout (Reflow), Paint & GPU Compositing Pipeline', 'Intermediate', '## Overview

Once the [Render Tree](topic://t-1-10) is ready, the browser executes three stages to turn abstract nodes into real screen pixels: **Layout (Reflow)** → **Paint (Rasterization)** → **Composite**.

```text
Render Tree -> Layout (Geometry) -> Paint (Pixels / Layers) -> Composite (GPU Merge)
```

---

## The Three Rendering Pipeline Stages

### 1. Layout (Reflow)
Calculates the **exact geometric coordinates and size** (`x`, `y`, `width`, `height`) of every visible box relative to the viewport.
- **Relative units** (`%`, `em`, `rem`, `vw`, `flex`, `grid`) are resolved into concrete pixel values here.
- Changing one element''s geometry can cascade to children, siblings, or ancestors—making reflow **CPU-expensive**.

### 2. Paint (Rasterization)
Fills actual pixels for each box: text glyphs, colors, borders, shadows, images, and outlines. Work is split into **draw records** and rasterized onto bitmaps inside stacked **layers**.

### 3. Composite
The **GPU process** combines separate painted layers in correct z-order onto the screen (handling transforms, opacity fades, scrolling, and clipping without re-running Layout or Paint).

---

## Cost of Mutating CSS Properties

| CSS Change | Layout (Reflow) | Paint | Composite | Relative Cost |
| --- | --- | --- | --- | --- |
| `width`, `height`, `top`, `left`, `margin`, `padding`, `font-size`, `display` | **Yes** | **Yes** | **Yes** | **Highest** |
| `background-color`, `color`, `border-color`, `box-shadow`, `visibility` | No | **Yes** | **Yes** | Medium |
| `transform`, `opacity` (on compositor layer) | **No** | **No** | **Yes (GPU)** | **Lowest (60/120fps)** |

### The 16.6ms Frame Budget
At **60fps**, the browser has only **16.6ms** per frame (`1000ms / 60`) to run JavaScript, Style, Layout, Paint, and Composite combined. At **120fps**, that shrinks to **8.3ms**. Heavy reflows blow past this budget and cause visible stuttering (**jank**).

---

## Layout Thrashing (Classic Performance Bug)

**Layout thrashing** happens when JavaScript alternates **writing** styles and **reading** geometric properties inside a loop, forcing synchronous reflows on every iteration:

```javascript
// BAD: forces synchronous reflow on EVERY loop iteration
for (const card of cards) {
  const h = card.offsetHeight; // READ (forces layout flush!)
  card.style.height = `${h + 10}px`; // WRITE (invalidates layout!)
}

// GOOD: batch all READs first, then all WRITEs
const heights = cards.map((card) => card.offsetHeight);
cards.forEach((card, i) => {
  card.style.height = `${heights[i] + 10}px`;
});
```

### Properties That Trigger Forced Synchronous Reflow on Read
`offsetWidth`, `offsetHeight`, `offsetTop`, `clientWidth`, `scrollTop`, `getBoundingClientRect()`, `getComputedStyle()`.

---

## Safe GPU Animation Pattern

```css
/* Avoid animating top/left/margin-top */
.card:hover {
  transform: translateY(-4px); /* GPU composite only */
  opacity: 0.96;
}
```

Use `will-change: transform` **sparingly**—promoting too many elements to compositor layers wastes GPU memory!

---

## Interview Takeaways

- **Reflow always triggers repaint, but repaint does NOT trigger reflow.**
- **Why `transform: translateX(100px)` beats `left: 100px`:** `transform` skips both Layout and Paint and executes on the GPU compositor thread.
- **DevTools check:** Measure real layout/paint bottlenecks using the **Performance** panel ([Chrome DevTools](topic://t-1-19)).', 'markdown', 'Layout (reflow), paint (rasterization), and GPU compositing stages, cost comparison, triggers for reflow vs repaint, layout thrashing fixes, 60fps 16.6ms frame budget, and animating transform/opacity safely.', 'gfg_aligned', NOW(), 3),
('t-1-12', 'c-1-3', 'Critical Rendering Path & Script Loading (`defer`, `async`, `type="module"`)', 'Intermediate', '## Overview

The **Critical Rendering Path (CRP)** is the minimum sequence of steps required to convert HTML, CSS, and JavaScript into the **first painted pixels** on screen:

```text
HTML -> DOM     \
                 +-> Render Tree -> Layout -> Paint -> Composite
CSS  -> CSSOM   /
```

JavaScript can **block** this pipeline because JS may call `document.write()`, mutate the DOM, or read computed styles from the CSSOM.

---

## Script Loading: Default vs `async` vs `defer` vs `type="module"`

```text
HTML parsing:  █████                  █████   (Default <script>)
Fetch / Exec:       [fetch][exec]

HTML parsing:  ████████   █████████████████   (<script async>)
Fetch / Exec:     [fetch][exec]

HTML parsing:  ████████████████████████████   (<script defer> / type="module")
Fetch / Exec:     [fetch]                  [exec] -> DOMContentLoaded
```

| Attribute | Downloads In Parallel? | Pauses HTML Parsing? | Execution Timing | Order Preserved? |
| --- | --- | --- | --- | --- |
| `<script src="...">` | No (blocks parser) | **Yes** (fetch + exec) | Immediately on encounter | Yes |
| `<script async>` | Yes | **Yes** (during execution) | ASAP after download finishes | **No** (race order) |
| `<script defer>` | Yes | **No** | After HTML parses, before `DOMContentLoaded` | **Yes** (document order) |
| `<script type="module">` | Yes | **No** (`defer` by default!) | After HTML parses, before `DOMContentLoaded` | **Yes** |

### Which Should You Use?
- **`defer` (or `type="module"`):** Best default for application scripts placed in `<head>`—parallel download with zero parser stall and guaranteed execution order.
- **`async`:** Strictly for standalone, order-independent third-party scripts (analytics, ads, chat widgets).
- Note: `async` and `defer` have **no effect** on inline `<script>` tags without a `src` attribute (except `type="module"` which still defers inline modules).

---

## `DOMContentLoaded` vs `load` Event

| Event | Fires When |
| --- | --- |
| **`DOMContentLoaded`** | HTML is completely parsed into the DOM and all **`defer` / module scripts** have finished executing (does **not** wait for images/stylesheets to finish unless blocking scripts). |
| **`load`** | Everything on the page—images, fonts, iframes, external stylesheets—has finished loading. |

---

## Resource Hints That Speed Up the CRP

```html
<!-- 1. Early DNS lookup for a third-party domain -->
<link rel="dns-prefetch" href="https://fonts.gstatic.com" />

<!-- 2. Early DNS + TCP + TLS handshake (saves 1-3 RTT) -->
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />

<!-- 3. High-priority fetch for a critical resource needed on THIS page -->
<link rel="preload" href="/hero.avif" as="image" fetchpriority="high" />

<!-- 4. Low-priority background fetch for a likely NEXT navigation -->
<link rel="prefetch" href="/dashboard.js" />
```

---

## Interview Takeaways

- **Why `<script>` was historically placed at the bottom of `<body>`:** To prevent blocking HTML parsing above it. Today, `<script defer src="...">` inside `<head>` is **faster** because downloading starts earlier on line 5 instead of waiting until the end of the file!
- **Does `defer` wait for CSS?** If the deferred script reads computed styles after parsing, browsers ensure stylesheets are available before executing scripts.
- **How `async` causes subtle bugs:** If `app.js` and `lib.js` both use `async`, whichever finishes downloading first executes first—causing `ReferenceError` on slow networks when `app.js` arrives before `lib.js`.', 'markdown', 'Optimizing the Critical Rendering Path, parser-blocking scripts vs defer vs async vs type=module execution timelines, DOMContentLoaded vs load events, and resource hints (dns-prefetch, preconnect, preload, prefetch).', 'gfg_aligned', NOW(), 4),
('t-1-13', 'c-1-4', 'How Frontend, Backend & Databases Connect End-to-End', 'Beginner', '## Overview

Production full-stack web applications separate concerns across a **three-tier (N-tier) architecture**:

1. **Presentation Tier (Frontend):** Runs inside the user''s browser—renders HTML/CSS/JS UI, validates UX inputs, and calls backend APIs.
2. **Application Tier (Backend):** Runs on trusted servers—authenticates callers, enforces authorization/business rules, integrates external services, and queries the database.
3. **Data Tier (Database):** Persists structured/unstructured state durably on disk with ACID transactions, indexes, and backups.

---

## End-to-End Request Lifecycle

```text
[Browser / Frontend]
    |  HTTPS PATCH /api/progress/topics/t-1-13  (JSON body + Bearer token)
    v
[Edge / Reverse Proxy / Load Balancer]   (see topic://t-1-22)
    |
    v
[Backend API Server]
    1. Verify identity token (401 if invalid)
    2. Check role & ownership (403 if forbidden)
    3. Validate request payload schema (400 / 422 if malformed)
    4. Run business logic + parameterized SQL query
    |
    v
[Database (PostgreSQL / MongoDB)]
    |  Durable commit + updated row
    v
[Backend] -- HTTP 200 OK (JSON) --> [Frontend updates UI state]
```

To see the network infrastructure sitting in front of the backend, jump to [Web Server, Application Server, Reverse Proxy, Load Balancer & CDN](topic://t-1-22).

---

## Responsibility Boundary Matrix

| Responsibility | Frontend | Backend | Database |
| --- | --- | --- | --- |
| UI rendering, accessibility, UX feedback | **Yes** | SSR HTML only | No |
| Client-side form validation (instant UX) | **Yes** | — | — |
| Security validation & authorization | **Never trust alone** | **Mandatory** | Row-level policies (optional defense) |
| Secret API keys & DB credentials | **Never expose** | **Yes (env vars)** | — |
| Data integrity constraints (`UNIQUE`, `FK`, `CHECK`) | No | App checks | **Source of truth** |

---

## Why Frontend Validation Alone Is Never Enough

Anyone can open DevTools, copy your request as `curl`, or use Postman to bypass disabled buttons, hidden admin routes, and JavaScript `if` checks:

```bash
curl -X DELETE https://api.example.com/api/admin/users/42 \
  -H "Authorization: Bearer <student-token>"
```

That is why **every security boundary**—authentication (`401`), authorization (`403`), rate limiting (`429`), and schema validation (`400`/`422`)—must execute on the backend server.

---

## API Contracts & Serialization

- Frontend and backend communicate via well-defined **contracts** (typically REST + JSON over [HTTPS](topic://t-1-3)).
- Consistent status codes ([HTTP Status Codes](topic://t-1-7)) and structured error envelopes allow frontends to handle errors predictably instead of parsing human strings.

---

## Interview Takeaways

- **Why not let browsers connect directly to PostgreSQL?** Exposes database credentials, bypasses business rules/authorization, breaks connection pooling, and opens the DB directly to public attack traffic.
- **Stateless backend servers enable horizontal scaling:** Keeping session state in databases/Redis/JWTs instead of in-memory RAM allows any server behind a [load balancer](topic://t-1-22) to handle any user''s request.
- **Data integrity belongs in both layers:** Check in backend code for friendly messages; enforce `UNIQUE`/`NOT NULL`/`CHECK` constraints in the DB to prevent race-condition bugs.', 'markdown', 'Multi-tier web application architecture separating client/frontend, backend API/business logic, and database persistence, request lifecycle trace, REST/JSON contract boundaries, and server-side validation rules.', 'gfg_aligned', NOW(), 1),
('t-1-22', 'c-1-4', 'Web Server, Application Server, Reverse Proxy, Load Balancer & CDN', 'Intermediate', '## Overview

In real production architectures, user traffic rarely hits your Node.js/Python process directly. Between the browser and your [application code](topic://t-1-13) sit **web servers**, **reverse proxies**, **load balancers**, and **CDNs**.

```text
User Browser
   |
   +--> Static assets (.js, .css, images) --> [CDN Edge Server]
   |
   +--> Dynamic API / SSR requests ---------> [Reverse Proxy / Load Balancer]
                                                  |       |       |
                                                [App 1] [App 2] [App 3]
                                                  \       |       /
                                                    [Database / Cache]
```

---

## Web Server vs Application Server

| Aspect | Web Server (e.g., Nginx, Apache, Caddy) | Application Server (e.g., Node.js, Gunicorn, Tomcat) |
| --- | --- | --- |
| Primary job | Serve static files, terminate TLS, compress responses, proxy HTTP | Execute dynamic business logic, auth, DB queries, APIs |
| Concurrency | Optimized for thousands of lightweight static/I/O connections | Executes app runtime code (CPU + I/O) |
| Typical placement | Front edge facing the internet | Behind the web server / reverse proxy |

---

## Forward Proxy vs Reverse Proxy

- **Forward Proxy** sits in front of **clients** (hides the client''s IP from the internet; used for corporate firewalls, filtering, caching outbound requests).
- **Reverse Proxy** sits in front of **servers** (hides backend IPs from clients). It provides:
  - **TLS Termination** (decrypts [HTTPS](topic://t-1-3) at the edge so backend nodes avoid extra CPU work).
  - **Caching & Compression** (`gzip`/`brotli`).
  - **Security** (rate limiting, WAF rules, DDoS shielding, security headers).
  - **Single Entrypoint Routing** (`/api/*` → Express, `/` → Next.js).

---

## Load Balancing

A **load balancer** distributes incoming requests across multiple healthy backend instances to achieve **scalability**, **high availability**, and **zero-downtime deployments**.

### Common Load Balancing Algorithms
| Algorithm | How It Picks a Server | Best For |
| --- | --- | --- |
| **Round Robin** | Cycles sequentially (`S1 -> S2 -> S3 -> S1`) | Identical servers with uniform requests |
| **Weighted Round Robin** | Sends more traffic to higher-capacity servers | Mixed hardware specs |
| **Least Connections** | Picks server with fewest active connections | Variable-duration requests (uploads, SSE, long queries) |
| **IP Hash** | Hashes client IP to pin user to one server | Simple sticky routing (less resilient when nodes resize) |

### Health Checks
Load balancers periodically probe endpoints like `GET /api/health`. If an instance stops responding (`5xx` or timeout), it is automatically removed from rotation until healthy again.

### L4 vs L7 Load Balancers
- **L4 (Transport Layer — [OSI Layer 4](topic://t-1-21)):** Routes packets using IP + TCP/UDP port only. Ultra-fast, cannot inspect URLs or headers.
- **L7 (Application Layer — [OSI Layer 7](topic://t-1-21)):** Parses HTTP. Can route `/api` vs `/static`, inspect cookies/JWTs, terminate TLS, and apply rate limits.

---

## CDN (Content Delivery Network)

A **CDN** is a globally distributed network of **edge servers (PoPs)** located close to end users.
- Serves **static assets** (hashed JS/CSS, images, fonts, video) from the nearest city instead of crossing continents to your origin server.
- Cuts latency drastically, reduces origin server bandwidth/load, and absorbs DDoS spikes.
- Controlled strictly via [HTTP `Cache-Control`, `ETag`, and `Vary` headers](topic://t-1-8).

---

## Interview Takeaways

- **Reverse proxy vs Load balancer:** A load balancer distributes traffic across *multiple* backend servers; a reverse proxy can sit in front of *even one* server (Nginx commonly plays both roles).
- **Sticky sessions pitfall:** Pinning a user to one server via session affinity breaks load distribution and drops logins on server crash—prefer stateless JWTs or a shared Redis session store.
- **Why CDNs use `s-maxage`:** Lets the CDN cache responses at the edge for hours while instructing browsers (`max-age`) to validate more frequently.', 'markdown', 'Web server vs application server, forward proxy vs reverse proxy, load balancing algorithms (round robin, least connections, IP hash), health checks, and CDN edge caching for static/global traffic.', 'gfg_aligned', NOW(), 2),
('t-1-14', 'c-1-4', 'Rendering Models: CSR vs SSR vs SSG vs Streaming RSC', 'Beginner', '## Overview

Rendering models define **where** and **when** HTML is generated for a webpage—on the developer''s build server (**SSG**), per request on the backend (**SSR**), or inside the user''s browser via JavaScript (**CSR**). Understanding the trade-offs directly explains performance metrics like **TTFB**, **FCP**, **SEO**, and **hydration**.

---

## SPA vs MPA

- **MPA (Multi-Page Application):** Every link click sends a full HTTP navigation returning a fresh server-rendered HTML document (classic websites).
- **SPA (Single-Page Application):** Browser loads one HTML shell and intercepts link clicks with JavaScript, swapping views dynamically using JSON API calls without full page reloads.

---

## Rendering Models Comparison

| Aspect | CSR (Client-Side Rendering) | SSR (Server-Side Rendering) | SSG (Static Site Generation) | ISR (Incremental Static Regeneration) |
| --- | --- | --- | --- | --- |
| Where HTML builds | User''s browser (via JS) | Origin server **per request** | **Build time** (once per deploy) | Build time + background revalidation |
| First HTML payload | Nearly empty `<div id="root">` | Complete HTML with real data | Complete pre-built HTML | Complete cached HTML |
| **TTFB** (Time to First Byte) | Very fast (static shell) | Slower (waits for DB/API per req) | **Fastest** ([CDN](topic://t-1-22) edge) | **Fastest** (CDN cache) |
| **FCP** (First Contentful Paint) | Slow (waits for JS download + API fetch) | **Fast** (real content visible immediately) | **Fastest** | **Fastest** |
| **SEO** | Weaker (crawlers must run JS) | **Strong** | **Strong** | **Strong** |
| Server load | Low (static host + JSON APIs) | High (renders every hit) | Minimal | Low |
| Personalized / real-time data | Excellent | Excellent | Poor (without client fetch) | Good (periodic staleness OK) |
| Best use cases | Dashboards, logged-in tools | Personalized feeds, dynamic e-commerce | Docs, blogs, marketing pages | Large catalogs, news sites |

---

## What Is Hydration?

In **SSR** and **SSG**, the browser receives real HTML first so users can *see* the page right away—but static HTML alone has no JavaScript click handlers attached yet.

1. Browser paints server-sent HTML immediately (fast FCP).
2. Browser downloads the JS bundle (`defer` / module script — see [Critical Rendering Path](topic://t-1-12)).
3. **Hydration** executes: the frontend framework walks the existing server DOM, attaches event listeners, and restores client state **without** throwing away and rebuilding the HTML nodes.

> **Interactive gap:** Between initial paint and completed hydration, buttons may look ready but ignore clicks (measured by **INP / TTI**).

---

## Streaming & Server Components (Brief Overview)

Modern full-stack frameworks extend SSR by **streaming** the page shell instantly while slow data sections arrive progressively over the same HTTP response—and running non-interactive data-fetching components strictly on the server so zero bytes of their code ship to the browser bundle.

---

## Interview Takeaways

- **CSR vs SSR trade-off:** CSR optimizes **after-load interactivity** and low server rendering cost; SSR optimizes **initial paint speed (FCP)**, low-end mobile devices, and **SEO** at the cost of higher server CPU and slower TTFB.
- **Why SSR isn''t always faster end-to-end:** If the server waits 1.2s on slow database queries before returning the first HTML byte, TTFB suffers—unless you cache or stream.
- **Hydration mismatch bug:** Happens when HTML produced on the server differs from the client''s first render (e.g., calling `Math.random()`, `Date.now()`, or reading `localStorage` during initial render).', 'markdown', 'SPA vs MPA, Client-Side Rendering (CSR), Server-Side Rendering (SSR), Static Site Generation (SSG), ISR, hydration mechanics, and TTFB/FCP/SEO trade-offs comparison table.', 'gfg_aligned', NOW(), 3),
('t-1-15', 'c-1-4', 'Same-Origin Policy (SOP) & Cross-Origin Resource Sharing (CORS)', 'Beginner', '## Overview

Browsers protect users from malicious tabs using the **Same-Origin Policy (SOP)**. **CORS (Cross-Origin Resource Sharing)** is the standard [HTTP header](topic://t-1-8) mechanism allowing a server to explicitly opt in and permit specific external origins to read its responses.

---

## What Is an "Origin"?

An origin is strictly the **3-tuple**: **`(scheme, host, port)`**.

Compared against **`https://example.com:443/app`**:

| URL | Same Origin? | Reason |
| --- | --- | --- |
| `https://example.com/settings` | **Yes** | Same scheme, host, default port `443` |
| `http://example.com/settings` | **No** | Different scheme (`http` vs `https`) |
| `https://api.example.com/data` | **No** | Different subdomain/host |
| `https://example.com:8443/data` | **No** | Different port (`8443` vs `443`) |

---

## Same-Origin Policy (SOP)

Without SOP, opening an attacker''s page in Tab 2 could silently run `fetch("https://yourbank.com/api/balance", { credentials: "include" })` using your active session cookies and steal the JSON response.

- **SOP blocks scripts from *reading* cross-origin responses** (DOM access in cross-origin iframes, `fetch`/`XHR` responses, [storage buckets](topic://t-1-16)).
- Note: Browsers still allow *embedding* certain cross-origin media (`<img>`, `<script>`, `<link rel="stylesheet">`), though JS cannot inspect raw response pixels/bytes without CORS.

---

## CORS: Simple Requests vs Preflight (`OPTIONS`)

### 1. Simple Request
Uses safe methods (`GET`, `HEAD`, `POST`) with only simple headers and standard `Content-Type` (`application/x-www-form-urlencoded`, `multipart/form-data`, or `text/plain`).
- Browser sends the request directly and attaches `Origin: https://frontend.example.com`.
- Browser **allows JS to read the response** *only* if the server returns:
  `Access-Control-Allow-Origin: https://frontend.example.com` (or `*`).

### 2. Preflighted Request (Most Modern APIs!)
Triggered whenever a request uses:
- Methods like `PUT`, `PATCH`, `DELETE`, **or**
- Custom headers like `Authorization`, `X-Visitor-Id`, **or**
- `Content-Type: application/json`.

```text
Browser                                    API Server
  | --- OPTIONS /api/progress -----------> |  (Preflight check!)
  |     Origin: https://app.com            |
  |     Access-Control-Request-Method: PATCH
  |     Access-Control-Request-Headers: content-type, authorization
  |                                        |
  | <-- 204 No Content ------------------- |
  |     Access-Control-Allow-Origin: https://app.com
  |     Access-Control-Allow-Methods: GET, POST, PATCH, DELETE
  |     Access-Control-Allow-Headers: Content-Type, Authorization
  |     Access-Control-Max-Age: 86400      |  (Cache preflight!)
  |                                        |
  | --- PATCH /api/progress -------------> |  (Actual request!)
  | <-- 200 OK + Allow-Origin header ----- |
```

---

## Key CORS Response Headers

| Header | Purpose |
| --- | --- |
| `Access-Control-Allow-Origin` | Exact allowed origin (or `*` for public unauthenticated APIs) |
| `Access-Control-Allow-Methods` | Allowed HTTP methods |
| `Access-Control-Allow-Headers` | Allowed custom request headers |
| `Access-Control-Allow-Credentials` | Set `true` when sending cookies/auth credentials |
| `Access-Control-Expose-Headers` | Lets JS read non-safelisted response headers (e.g., `ETag`) |
| `Access-Control-Max-Age` | Seconds the browser may cache the preflight result |

---

## Critical Gotchas

1. **Wildcard `*` CANNOT be used with `credentials: true`:** When cookies or credentials are included, the server must echo an **exact** validated origin (`https://app.com`), never `*`.
2. **CORS is enforced strictly by BROWSERS:** Tools like `curl`, Postman, and server-to-server requests ignore CORS completely. **CORS is NOT authentication or API security!**
3. **Include `Vary: Origin`:** If your server echoes dynamic origins, add `Vary: Origin` so CDNs don''t serve one origin''s CORS header to another.
4. **Why the request still runs sometimes on a CORS error:** On a *simple* request, the server actually executes the request and returns `200 OK`—the **browser** simply hides the response body from your JS code!

---

## Interview Takeaways

- **How to fix a CORS error properly:** Fix the **server** response headers (allow the exact frontend origin + methods + headers + handle `OPTIONS`), **not** by installing browser extensions or switching to `mode: "no-cors"` (which yields an unreadable opaque response).
- **Local dev setup:** `http://localhost:3000` → `http://localhost:5000` is cross-origin because **ports differ**.', 'markdown', 'Origin definition (scheme, host, port), Same-Origin Policy protections, CORS simple requests vs OPTIONS preflight requests, key Access-Control-* headers, credentials wildcard restriction, and why curl/Postman bypass CORS.', 'gfg_aligned', NOW(), 4),
('t-1-16', 'c-1-4', 'Browser Sandbox, Origins & Client-Side Storage Overview', 'Beginner', '## Overview

Every browser tab runs inside an OS-level **sandboxed process**—website JavaScript cannot arbitrarily read your hard drive, inspect other tabs'' memory, or make OS syscalls. All client-side storage APIs are **strictly isolated per [Origin](topic://t-1-15)** `(scheme, host, port)`.

---

## Client-Side Storage Comparison Matrix

| Feature | Cookies | `localStorage` | `sessionStorage` | `IndexedDB` |
| --- | --- | --- | --- | --- |
| Capacity | ~4 KB per cookie | ~5–10 MB | ~5–10 MB | Hundreds of MB+ |
| Expiration | Configurable (`Max-Age`/`Expires`) | **Never** (until cleared) | **When tab/window closes** | Persistent |
| Sent to server automatically? | **Yes (every matching HTTP request)** | No | No | No |
| Accessible via JS? | Unless `HttpOnly` | Yes (`window.localStorage`) | Yes (`window.sessionStorage`) | Yes (async API) |
| Data types | Strings | Strings | Strings | Structured objects, blobs, indexes |
| Thread blocking | Sync | **Synchronous** | **Synchronous** | **Asynchronous** (non-blocking) |
| Shared across tabs (same origin)? | Yes | **Yes** | **No** (per tab) | Yes |
| Ideal use | Auth sessions, preferences | UI theme, draft cache | Multi-step tab wizard state | Offline apps, large local caches |

---

## Cookie Security Flags (Must Know for Interviews!)

```http
Set-Cookie: session=abc123; HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=604800
```

| Flag | Protection |
| --- | --- |
| **`HttpOnly`** | Blocks JavaScript (`document.cookie`) from reading the cookie—protects session tokens against **XSS theft**. |
| **`Secure`** | Cookie is transmitted **only** over [HTTPS](topic://t-1-3)—never over plaintext HTTP. |
| **`SameSite=Lax`** | Sent on same-site requests + top-level GET navigations, **withheld** on cross-site POST/fetch—strong baseline **CSRF** protection. |
| **`SameSite=Strict`** | Withheld on **all** cross-site navigations (strongest CSRF protection, slightly hurts UX from external links). |
| **`SameSite=None; Secure`** | Sent on cross-site requests (requires `Secure`; used for embedded widgets/SSO flows). |

---

## XSS vs CSRF Risk When Storing Auth Tokens

| Storage Choice | Vulnerable to XSS Token Theft? | Vulnerable to CSRF? |
| --- | --- | --- |
| `localStorage` / `sessionStorage` | **YES** (any injected script reads it directly!) | No (not auto-sent) |
| Cookie (`HttpOnly; Secure; SameSite=Lax`) | **Mitigated** (JS cannot read token; XSS can still act as user while on page) | **Mitigated** by `SameSite` (+ CSRF token for defense-in-depth) |

---

## Quick Usage Rules

```javascript
// Safe for harmless UI preferences
localStorage.setItem(''theme'', ''dark'');

// JSON serialization required for Web Storage
localStorage.setItem(''filters'', JSON.stringify({ phase: ''all'' }));
const filters = JSON.parse(localStorage.getItem(''filters'') || ''{}'');
```

- Because `localStorage` is **synchronous**, avoid storing huge JSON blobs that block the main thread during startup.
- Remember: `sessionStorage` is isolated **per tab**—duplicating a tab clones it once, then both diverge.

---

## Interview Takeaways

- **Why cookies hurt performance if misused:** Every cookie attached to a domain travels on **every** matching HTTP request (including API calls and static assets unless served from a cookieless domain/CDN).
- **Where should JWT/session tokens live?** Prefer **`HttpOnly; Secure; SameSite=Lax`** cookies over `localStorage` whenever XSS is a threat model.
- **Data stored client-side is untrusted:** Users can edit cookies, `localStorage`, and `IndexedDB` freely in DevTools → Application tab ([Chrome DevTools](topic://t-1-19)).', 'markdown', 'Browser process sandboxing and origin isolation, Cookies vs localStorage vs sessionStorage vs IndexedDB comparison matrix, HttpOnly/Secure/SameSite cookie flags, and XSS/CSRF storage risks.', 'gfg_aligned', NOW(), 5),
('t-1-23', 'c-1-4', 'What Happens When You Type a URL in the Browser? (End-to-End Flow)', 'Intermediate', '## Overview

*"What happens when you type a URL in the browser and press Enter?"* is the single most common **end-to-end SDE-1 interview question** because it connects networking, security, backend architecture, and browser rendering into one coherent pipeline.

Click any internal link below to jump straight to that step''s deep-dive inside Buildora.

---

## Complete Step-by-Step Pipeline

```text
[1. URL Parse] -> [2. HSTS / Cache] -> [3. DNS Lookup] -> [4. TCP Handshake]
       -> [5. TLS Handshake] -> [6. HTTP Request] -> [7. LB / Server / DB]
       -> [8. HTTP Response] -> [9. DOM / CSSOM / Render Tree]
       -> [10. Layout / Paint / Composite] -> [11. JS Execution & APIs]
```

### Stage 1: Parse the URL
The browser parses `https://example.com/workspace?phase=1#top` into **scheme** (`https`), **host** (`example.com`), **default port** (`443`), **path** (`/workspace`), **query** (`?phase=1`), and **client-only fragment** (`#top`).
→ Deep dive: [URL Anatomy, Query Strings, Fragments & Percent-Encoding](topic://t-1-4)

### Stage 2: Check HSTS & Browser Cache
- Checks **HSTS** preload/cache list to force `https://` even if you typed `http://`.
- Checks the browser HTTP cache for a fresh entry matching `Cache-Control` (`max-age`/`immutable`). If fresh, it skips the network entirely!
→ Deep dive: [HTTP Headers & `Cache-Control`](topic://t-1-8)

### Stage 3: DNS Resolution (Domain → IP)
If the IP isn''t cached, the browser checks:
1. Browser cache
2. OS cache & `hosts` file
3. Router cache
4. ISP / Public Recursive Resolver → **Root** → **TLD (`.com`)** → **Authoritative Nameserver** → IP address (`A`/`AAAA` record).
→ Deep dive: [Clients, Servers, IP Addresses & DNS Resolution](topic://t-1-1)

### Stage 4: TCP 3-Way Handshake (or QUIC for HTTP/3)
Opens a reliable transport socket on port `443` via `SYN` → `SYN-ACK` → `ACK` (1-RTT). Over [HTTP/3](topic://t-1-5), QUIC combines transport + encryption setup over UDP.
→ Deep dive: [TCP 3-Way Handshake, Packets & UDP Overview](topic://t-1-2)

### Stage 5: TLS Handshake (HTTPS Encryption)
Server presents its **X.509 certificate**; browser validates the **CA chain of trust** and domain match; both negotiate ephemeral symmetric session keys (**1-RTT in TLS 1.3**).
→ Deep dive: [HTTPS, TLS 1.3 Encryption & Digital Certificates](topic://t-1-3)

### Stage 6: Send the HTTP Request
The browser builds an encrypted request: `GET /workspace?phase=1 HTTP/2` plus `Host`, `Accept`, `Accept-Encoding`, matching [cookies](topic://t-1-16), and conditional validators like `If-None-Match`.
→ Deep dive: [HTTP Methods](topic://t-1-6) & [HTTP/1.1 vs HTTP/2 vs HTTP/3](topic://t-1-5)

### Stage 7: Edge / Load Balancer / Backend / Database
1. Requests hit the nearest **[CDN](topic://t-1-22)** or **reverse proxy / load balancer**.
2. TLS terminates and traffic routes to a healthy application server.
3. The backend validates auth, runs business logic, queries the database, and generates HTML or JSON.
→ Deep dive: [Frontend, Backend & Databases](topic://t-1-13) & [Load Balancer & CDN](topic://t-1-22)

### Stage 8: Receive the HTTP Response
Server sends status code (`200 OK`, `304 Not Modified`, `301`, `404`, `500`), headers (`Content-Type`, `Content-Encoding: br`, `Cache-Control`), and streamed body bytes.
→ Deep dive: [HTTP Status Codes](topic://t-1-7)

### Stage 9: Parse HTML/CSS & Build the Render Tree
As soon as the first HTML bytes arrive, the browser builds the **DOM** incrementally, fetches render-blocking CSS to build the **CSSOM**, and merges visible nodes into the **Render Tree**.
→ Deep dive: [DOM & CSSOM](topic://t-1-9) & [Render Tree](topic://t-1-10)

### Stage 10: Layout, Paint & GPU Composite
Calculates exact geometry (**Layout/Reflow**), fills pixels (**Paint**), and merges layers on the GPU (**Composite**).
→ Deep dive: [Layout (Reflow), Paint & GPU Compositing Pipeline](topic://t-1-11)

### Stage 11: Script Execution, Hydration & Sub-Requests
- Deferred/module scripts run after parsing before `DOMContentLoaded` ([Script Loading](topic://t-1-12)).
- In [SSR/SSG apps](topic://t-1-14), frameworks **hydrate** event listeners onto the rendered HTML.
- Subsequent cross-origin API `fetch()` calls obey [SOP & CORS](topic://t-1-15).

---

## How to Structure a Crisp 2-Minute Interview Answer

1. Start with **URL parsing + Cache/HSTS** (shows performance awareness).
2. Walk the network layers concisely (**DNS → TCP → TLS → HTTP**; mention OSI mapping if asked — [OSI & TCP/IP](topic://t-1-21)).
3. Briefly cover **CDN / Load Balancer → App Server → DB**.
4. Finish strong with the **Critical Rendering Path** (**DOM + CSSOM → Render Tree → Layout → Paint → Composite → JS/Hydration**).
5. End with one optimization lever (e.g., `preconnect`, `immutable` caching, HTTP/3, or `defer`).', 'markdown', 'Complete SDE-1 interview walkthrough tracing every stage from typing a URL to pixels on screen: URL parsing, HSTS/cache check, DNS lookup, TCP 3-way handshake, TLS handshake, HTTP request, load balancer/server processing, HTTP response, DOM/CSSOM/Render Tree/Layout/Paint/Composite, and JS execution.', 'gfg_aligned', NOW(), 6),
('t-1-19', 'c-1-5', 'Chrome DevTools Deep Debugging (Elements, Console, Network, Lighthouse)', 'Beginner', '## Overview

**Chrome DevTools** is the built-in debugging, networking, and performance suite inside Chromium browsers (open with `F12` or `Ctrl+Shift+I` / `Cmd+Option+I`). Mastering it cuts debugging time from hours to minutes—and lets you verify every [HTTP](topic://t-1-5) and [Critical Rendering Path](topic://t-1-12) concept on live apps.

---

## Core Panels Every Engineer Must Master

| Panel | Primary Debugging Tasks |
| --- | --- |
| **Elements** | Inspect live [DOM](topic://t-1-9), edit CSS rules, check **Computed** box model, spot Grid/Flex overlays, inspect accessibility tree |
| **Console** | Inspect runtime errors/stack traces, run quick JS expressions, filter warnings/logs |
| **Sources** | Set breakpoints, conditional breakpoints, watch expressions, step through call stack (`F10`/`F11`) |
| **Network** | Inspect [HTTP methods](topic://t-1-6), [status codes](topic://t-1-7), [headers](topic://t-1-8), [CORS preflights](topic://t-1-15), payloads, and waterfall timing |
| **Application** | View/edit [Cookies, `localStorage`, `sessionStorage`, `IndexedDB`](topic://t-1-16), and Service Workers |
| **Performance** | Record flamegraphs to spot long JS tasks, forced [reflows / layout thrashing](topic://t-1-11), and dropped frames |
| **Lighthouse** | Automated audits for Performance, Accessibility, Best Practices, and SEO |

---

## Reading the Network Waterfall Timing

Click any request in **Network → Timing** to see where latency actually went:

```text
Queueing -> DNS Lookup -> Initial Connection (TCP) -> SSL (TLS)
         -> Request Sent -> Waiting (TTFB) -> Content Download
```

- **High DNS / TCP / TLS time:** Missing connection reuse or missing `preconnect` ([resource hints](topic://t-1-12)).
- **High TTFB (Waiting for server response):** Slow backend API, unindexed DB query, or cold start—**not** a frontend bundle issue!
- **High Content Download:** Oversized image/JSON payload or missing `gzip`/`brotli` compression.
- **Always enable during debugging:** `Disable cache` (to test real loads) and `Preserve log` (to catch redirect chains like `302` or login bounces).

### Network & Device Throttling
Use **Network → Slow 3G / Fast 4G** and **Device Toolbar** (`Ctrl+Shift+M`) to test real mobile CPUs, viewports (320px–1920px), and horizontal overflow before shipping.

---

## Lighthouse & Core Web Vitals

| Metric | Measures | Good Target |
| --- | --- | --- |
| **LCP** (Largest Contentful Paint) | Loading speed of largest above-the-fold element | `<= 2.5s` |
| **INP** (Interaction to Next Paint) | Input responsiveness after clicks/taps/keystrokes | `<= 200ms` |
| **CLS** (Cumulative Layout Shift) | Unexpected visual jumping during load | `<= 0.1` |

---

## Debugging Node.js With Chrome DevTools

DevTools isn''t limited to frontend code! Run your backend with the inspector flag and open `chrome://inspect`:

```bash
node --inspect src/server.js       # Attach debugger anytime
node --inspect-brk src/server.js   # Pause on line 1 before startup
```

You get full breakpoints, async stack traces, CPU flamegraphs, and heap snapshots for memory leak hunting.

---

## Interview Takeaways

- **How do you diagnose a slow page?** Open **Network** first (check waterfall TTFB vs download size vs blocking CSS/JS), then **Performance** (spot long JS tasks or forced reflows), then **Lighthouse** (LCP/INP/CLS breakdown).
- **Why Console `console.log(obj)` sometimes lies:** Logging a live object reference displays its *later mutated state* when you expand it in DevTools—use breakpoints or `structuredClone(obj)` when inspecting mutating state.
- **Quick CORS check:** Filter **Fetch/XHR**, look for the paired `OPTIONS` request, and inspect `Access-Control-Allow-Origin` on the **Headers** tab.', 'markdown', 'Elements DOM/box model debugging, Console logging & stack traces, Sources breakpoints, Network waterfall timing (DNS/TCP/TLS/TTFB/Download), throttling, Application storage panel, Lighthouse Core Web Vitals (LCP, INP, CLS), and node --inspect.', 'gfg_aligned', NOW(), 1),
('t-1-20', 'c-1-5', 'Bundlers (Vite/Turbopack), Transpilers, ESLint & Prettier Workflow', 'Beginner', '## Overview

Modern web apps are authored across hundreds of modular TypeScript, JSX, and CSS files—not a single giant `script.js`. **Build tools** transform, optimize, and verify that code before browsers download and run it.

```text
Source (.ts, .tsx, .css, assets)
   -> Transpiler (SWC / Babel / tsc)   [convert modern syntax/JSX/TS -> JS]
   -> Bundler (Vite / Rollup / Turbopack) [resolve imports, tree-shake, split, minify]
   -> Production Dist (.js, .css + source maps, content-hashed filenames)
```

---

## Why Bundlers Exist

Even with [HTTP/2 and HTTP/3](topic://t-1-5) multiplexing, shipping hundreds of raw unbundled modules creates deep import waterfalls, lacks dead-code elimination, and cannot run raw `.ts`/`.tsx` files directly in browsers.

### Key Optimizations Bundlers Perform
- **Tree-shaking:** Eliminates unused ES module exports from the final bundle (`import { debounce } from ''lib''`).
- **Code splitting:** Breaks the app into smaller lazy-loaded chunks per route so users only download code needed for the current page.
- **Minification:** Strips whitespace/comments and shortens local variable names to shrink transfer bytes.
- **Asset hashing:** Outputs filenames like `app.9f2b1c.js` enabling safe 1-year `immutable` [HTTP caching](topic://t-1-8).
- **Source maps (`.map`):** Map minified production line/column errors back to readable original TypeScript/JSX lines inside [DevTools](topic://t-1-19).

---

## Traditional Bundlers vs Vite (Modern Dev Experience)

| Aspect | Traditional (Webpack-style) | Vite |
| --- | --- | --- |
| Dev startup | Bundles the entire app before starting server | Starts instantly; serves **native ES modules** on demand |
| Dependency pre-bundling | Bundler JS pipeline | **esbuild** (written in Go — orders of magnitude faster) |
| Hot Module Replacement (HMR) | Rebuilds dependency subtree | Updates only the edited module cleanly |
| Production build | Webpack bundle | **Rollup** (or Rolldown/Turbopack ecosystem) for heavily optimized chunks |

---

## Transpiler vs Compiler vs Bundler

- **Transpiler (Babel, SWC):** Translates source code to another syntax level (e.g., TypeScript/JSX/ES2025 → browser-compatible ES2020 JavaScript). Note: SWC/esbuild **strip** TypeScript types for speed without full type-checking—still run `tsc --noEmit`!
- **Bundler (Vite/Rollup, Webpack, Turbopack):** Resolves dependency graphs across files and produces optimized output bundles.

---

## ESLint vs Prettier (Code Quality Workflow)

| Tool | Purpose | Example Checks |
| --- | --- | --- |
| **ESLint** | **Static code analysis** (catches bugs, unsafe patterns, bad practices) | Unused variables, missing React hook deps, unreachable code, `eqeqeq` |
| **Prettier** | **Opinionated code formatter** (consistent visual style) | Line width, quotes, semicolons, indentation, trailing commas |

> **Best practice:** Let **Prettier** own all formatting rules and **ESLint** own correctness/logic rules (using `eslint-config-prettier` to disable conflicting style rules) so teammates never waste PR reviews debating tabs vs spaces.

---

## Interview Takeaways

- **Why Vite dev mode is faster than production mode:** In dev, browsers execute native ES modules directly with on-demand transforms (`esbuild`); in production, code is still bundled/tree-shaken/minified to minimize waterfalls and payload sizes.
- **Does Vite/SWC/esbuild type-check TypeScript?** **No**—they only transpile (erase types). Run `npx tsc --noEmit` in CI/pre-commit to guarantee type safety.
- **Never expose raw source maps publicly if your source is proprietary** (upload them privately to error trackers like Sentry instead).', 'markdown', 'Why bundlers exist, native ESM vs bundled production assets, Vite dev server (esbuild) vs Rollup production build, transpilation (Babel/SWC), minification, tree-shaking, code splitting, source maps, and ESLint vs Prettier.', 'gfg_aligned', NOW(), 2),
('t-2-1', 'c-2-1', 'Terminal vs Shell, Navigation, Searching, Pipes & Redirection', 'Beginner', '## Overview

The **CLI (Command Line Interface)** lets engineers inspect files, run build scripts, manage Git, test APIs, and debug running servers reproducibly without clicking through menus.

### Terminal vs Shell
- **Terminal:** The window/emulator app displaying text and capturing keystrokes (Windows Terminal, iTerm2, VS Code integrated terminal).
- **Shell:** The program inside the terminal that parses and executes commands (`PowerShell`, `bash`, `zsh`).

---

## Essential Commands Cheat Sheet

| Task | Bash / Zsh (macOS / Linux) | PowerShell (Windows) |
| --- | --- | --- |
| Print working directory | `pwd` | `Get-Location` (`pwd`) |
| List files | `ls -la` | `Get-ChildItem -Force` (`ls`) |
| Change directory | `cd path/to/dir` | `Set-Location path/to/dir` (`cd`) |
| Search text inside files | `grep -rn "pattern" src/` | `Select-String -Path "src\*" -Pattern "pattern"` |
| Print file contents | `cat file.txt` | `Get-Content file.txt` |
| Inspect HTTP endpoint | `curl -i https://example.com` | `curl.exe -i https://example.com` |
| Find process on port `5000` | `lsof -i :5000` | `netstat -ano | findstr :5000` |
| Terminate a process by PID | `kill -9 <PID>` | `Stop-Process -Id <PID> -Force` |

---

## How `PATH` Resolution & Exit Codes Work

- **`PATH` environment variable:** Ordered list of directories the shell searches when you type a command like `node` or `git`. Running `which node` (Linux/macOS) or `where.exe node` (Windows) reveals the exact executable path.
- **Exit codes:** Every command returns an integer when it finishes:
  - **`0`** = Success.
  - **Non-zero (`1`, `2`, `127`, ...)** = Error (CI/CD pipelines stop immediately on non-zero exit codes).
- **Chaining operators:**
  - `cmd1 && cmd2` — runs `cmd2` **only if** `cmd1` succeeds (exit `0`).
  - `cmd1 | cmd2` — pipes stdout of `cmd1` into stdin of `cmd2`.
  - `cmd > out.txt` — redirects stdout to file (`>>` appends; `2>&1` merges stderr into stdout).

---

## Environment Variables & Secrets

Environment variables configure apps cleanly across local, staging, and production without hardcoding secrets into source code:

```bash
# Never commit .env files to Git! Add .env to .gitignore and share .env.example
PORT=5000
NODE_ENV=development
DATABASE_URL=postgresql://...
```

---

## TCP Ports & Fixing `EADDRINUSE`

A **port** (0–65535) identifies a listening process on your machine (paired with an [IP address](topic://t-1-1)). Only **one** process may bind a given `(interface, port)` pair at once.

When you see **`Error: listen EADDRINUSE: address already in use :::5000`**:
1. Find the lingering PID bound to port `5000` (`lsof -i :5000` or `netstat -ano | findstr :5000`).
2. Stop that process cleanly (or start your app on another port).

---

## Interview Takeaways

- **Why `EADDRINUSE` happens:** Another dev server or background process is still bound to the exact port.
- **Difference between `>` and `|`:** `>` writes output to a **file**; `|` streams output into **another command**.
- **Never commit `.env`:** Secrets belong in ignored local `.env` files or cloud secret managers—never inside Git commits or client-side frontend bundles.', 'markdown', 'Terminal vs Shell, Navigation, Searching, Pipes & Redirection — essential concepts, commands, and interview takeaways.', 'gfg_aligned', NOW(), 1),
('t-2-2', 'c-2-1', '`PATH`, Exit Codes, Environment Variables (`.env` vs `.env.example`)', 'Beginner', '## Overview

To run dev servers, build scripts, and CI pipelines reliably, you need to know **where** the shell finds commands, **how** processes signal success or failure, and **how** apps load config safely. Building on [terminal and shell basics](topic://t-2-1), this note covers `PATH`, exit codes, and `.env` vs `.env.example`.

---

## How `PATH` Resolution Works

When you type `node` or `git`, the shell scans directories in `PATH` **in order** and runs the first match:

```text
node app.js
  |
  v
Split $PATH by '':'' (Linux/macOS) or '';'' (Windows)
  |-- /usr/local/bin/node?  (found -> execute)
  `-- end of list           (exit 127: command not found)
```

```bash
# Bash / Zsh
echo "$PATH"
which node

# PowerShell (Windows)
$env:PATH -split '';''
where.exe node
```

Version managers like `nvm` prepend their folder to `PATH` so the chosen Node version overrides any global install.

---

## Exit Codes & Chaining

Every command returns an integer status code when it exits:

| Code | Meaning | Typical Trigger |
| --- | --- | --- |
| `0` | Success | Completed cleanly |
| `1` | General error | Uncaught error, failed test |
| `2` | Bad CLI usage | Invalid flag or syntax |
| `126` | Permission denied | File not executable (`chmod +x`) |
| `127` | Command not found | Missing from `PATH` |
| `130` | Interrupted (`Ctrl+C`) | `SIGINT` (`128 + 2`) |

```bash
echo $?          # Bash / Zsh last exit code
$LASTEXITCODE    # PowerShell native command exit code
npm test && npm run build   # build runs ONLY if tests exit 0
```

In [CI/CD pipelines](topic://t-29-7), any non-zero exit code halts the job immediately.

---

## `.env` vs `.env.example`

| File | Commit to Git? | Contents |
| --- | --- | --- |
| `.env` | **No** (add to [`.gitignore`](topic://t-2-7)) | Real local secrets & credentials |
| `.env.example` | **Yes** | Required keys with placeholder values |

```bash
# .env.example (safe to commit)
PORT=5000
NODE_ENV=development
DATABASE_URL=postgresql://user:pass@localhost:5432/app_db
JWT_SECRET=replace-with-random-string
```

```bash
# Load in Node.js:
node --env-file=.env server.js   # read via process.env.PORT ?? 5000
```

Never expose server secrets in frontend bundles (`VITE_*`); see [environment config safety](topic://t-24-2).

---

## Interview Takeaways

- **First match wins in `PATH`:** Exit `127` usually means a binary is missing, not in `PATH`, or the terminal needs restarting.
- **`&&` vs `;`:** `&&` short-circuits on non-zero exit; `;` runs the next command unconditionally.
- **Leaked `.env`:** Deleting it in a new commit leaves it in Git history—**rotate the secret immediately** and scrub history if needed.
- **Scope:** `export VAR=val` applies only to the current shell and its child processes.', 'markdown', 'How shells resolve executables via PATH order, inspecting binaries (which/where.exe), standard process exit codes (0, 1, 2, 126, 127, 130), command chaining (&&), and safe runtime configuration separating ignored .env secrets from committed .env.example templates.', 'gfg_aligned', NOW(), 2),
('t-2-3', 'c-2-1', 'TCP Ports & Diagnosing `EADDRINUSE` Process Conflicts', 'Beginner', '## Overview

A **TCP port** (0–65535) lets one machine run multiple networked services (API, database, Redis, Vite) on a single [IP address](topic://t-1-1). IP routes packets to the **host**; the port routes them to the **process**. This note covers port ranges, interface binding, and fixing `EADDRINUSE` conflicts.

---

## Port Ranges & Binding Interfaces

| Range | Category | Examples |
| --- | --- | --- |
| `0–1023` | Well-known | `22` (SSH), `80` (HTTP), `443` (HTTPS) |
| `1024–49151` | Registered / app defaults | `3000` (React/Node), `5000` (API), `5173` (Vite), `5432` (Postgres), `6379` (Redis), `27017` (Mongo) |
| `49152–65535` | Ephemeral (client) | OS-assigned outbound [TCP ports](topic://t-1-2) |

- **`127.0.0.1` (`localhost`):** Loopback only—accessible solely from the local machine.
- **`0.0.0.0` (`::` IPv6):** Listens on all interfaces (needed inside Docker so host traffic can forward in).

---

## Why `EADDRINUSE` Happens

An OS allows only **one** listening socket per `(IP interface, protocol, port)`. Starting a second server on the same port throws:

```text
Error: listen EADDRINUSE: address already in use :::5000
```

Common causes: an unstopped dev server, two apps sharing port `3000`/`5000`, a lingering `TIME_WAIT` socket, or an OS/Docker service already bound there (e.g., AirPlay Receiver on macOS port `5000`).

---

## Diagnosing & Fixing `EADDRINUSE`

```text
EADDRINUSE on :5000 -> 1. Find PID -> 2. Inspect process -> 3. Stop cleanly (or switch PORT)
```

| Action | macOS / Linux (Bash/Zsh) | Windows (PowerShell) |
| --- | --- | --- |
| Find PID on `5000` | `lsof -nP -iTCP:5000 -sTCP:LISTEN` | `netstat -ano \| findstr :5000` |
| Inspect process | `ps -p <PID> -o pid,comm,args` | `Get-Process -Id <PID>` |
| Graceful stop (`SIGTERM`) | `kill <PID>` | `Stop-Process -Id <PID>` |
| Force kill (`SIGKILL`) | `kill -9 <PID>` | `Stop-Process -Id <PID> -Force` |
| Alternate port | `PORT=5001 npm run dev` | `$env:PORT=5001; npm run dev` |

```bash
# Modern Linux check (faster than netstat)
ss -ltnp | grep :5000
```

Prefer `kill <PID>` before `kill -9 <PID>` so Node can close DB pools and in-flight requests cleanly (see [graceful shutdown](topic://t-16-13)).

---

## Interview Takeaways

- **IP vs Port:** IP identifies the **host/interface**; port identifies the **listening process**.
- **Why avoid `kill -9` first:** `SIGKILL` cannot be caught, skipping cleanup handlers and risking orphaned connections.
- **Sharing a port:** Two TCP processes can bind the same port only on **different IPs** (or with `SO_REUSEPORT` / cluster workers).
- **Always use `process.env.PORT`:** Lets cloud hosts assign ports dynamically (see [env vars](topic://t-2-2)).', 'markdown', 'TCP port ranges (well-known, registered, ephemeral), loopback (127.0.0.1) vs wildcard (0.0.0.0) binding, why EADDRINUSE occurs, and cross-platform diagnosis/resolution using lsof, ss, netstat, graceful SIGTERM vs SIGKILL, and parameterized PORT config.', 'gfg_aligned', NOW(), 3),
('t-2-4', 'c-2-2', 'Version Control & Distributed Architecture (Snapshots vs Diffs)', 'Beginner', '## Overview

A **Version Control System (VCS)** tracks code changes over time so teams can collaborate, audit decisions, and roll back safely. **Git** is a **Distributed VCS (DVCS)** designed for speed, data integrity, and offline-first workflows.

---

## Local vs Centralized vs Distributed VCS

| Model | Examples | History Location | Offline Work | Single Point of Failure |
| --- | --- | --- | --- | --- |
| Local | RCS, copies | Single machine | Yes | High |
| Centralized | SVN, Perforce | One central server | Limited | Yes |
| Distributed | **Git**, Mercurial | Full clone per developer | Yes | Low (every clone is a backup) |

Nearly every Git command (`commit`, `diff`, `log`, `branch`) runs locally against disk until you [sync with a remote](topic://t-2-12).

---

## Snapshots, Not Diffs

Older tools like SVN store a base file plus a chain of **deltas (diffs)**. Git stores a stream of **snapshots**—if a file is unchanged, Git links to the previously stored blob instead of duplicating it:

```text
Diff-based (SVN):
  v1 [A, B, C]  -->  +delta(B)  -->  +delta(A, C)

Snapshot-based (Git):
  C1: [ A1 | B1 | C1 ]
  C2: [ A1*| B2 | C1*]   (* reference to existing unchanged blob)
  C3: [ A2 | B2*| C2 ]
```

---

## Git''s Object Model (Inside `.git/`)

Git uses a content-addressable database keyed by **SHA-1** (40-hex-char) hashes (with optional SHA-256 support):

| Object | Stores |
| --- | --- |
| **Blob** | Raw file contents (no filename) |
| **Tree** | Directory mapping names & permissions to blobs/sub-trees |
| **Commit** | Root tree, parent hash(es), author, timestamp, message |
| **Annotated Tag** | Named immutable pointer to a commit with metadata |

```text
Commit (a1b2c3) --parent--> Commit (00f9e1)
     |
     v
  Root Tree
   |-- index.html -> Blob (9f4c...)
   `-- src/       -> Tree (31ab...) -> app.js -> Blob (7d20...)
```

```bash
# Inspect any Git object directly
git cat-file -t HEAD
git cat-file -p HEAD
```

Commits form a **Directed Acyclic Graph (DAG)**. A branch is just a 41-byte file holding a commit hash, and `HEAD` points to the active branch (or directly to a commit when **detached**).

---

## Interview Takeaways

- **Why Git branching is instant:** Creating a branch writes a 41-byte pointer file—no files are copied.
- **Snapshots vs diffs:** Git stores **snapshots** and computes diffs **on demand** for `git diff` / `git show`.
- **Blob vs Tree:** Filenames live in **trees**, not blobs—renaming a file reuses the exact same blob hash.
- **Integrity:** Changing a single bit changes the hash, making silent corruption impossible.', 'markdown', 'Local vs centralized (SVN) vs distributed (Git) VCS, snapshot-based storage with deduplicated blob pointers vs delta chains, SHA-1/SHA-256 content-addressable objects (blob, tree, commit, tag), commit DAG, and HEAD pointers.', 'gfg_aligned', NOW(), 1),
('t-2-5', 'c-2-2', 'Working Directory, Staging Area & Local Repository', 'Beginner', '## Overview

Every local Git command moves changes between **three areas**: the Working Directory, the Staging Area (Index), and the Local Repository. Knowing these boundaries makes `git add`, `git diff`, and `git commit` completely predictable.

---

## The Three Local Areas (+ Remote)

```text
+-------------------+  git add   +---------------+  git commit  +----------------+  git push  +--------+
| Working Directory | ---------> | Staging Area  | -----------> | Local Repo     | ---------> | Remote |
| (files on disk)   | <--------- | (.git/index)  | <----------- | (.git/objects) | <--------- | origin |
+-------------------+  restore   +---------------+ reset --mixed+----------------+ git fetch  +--------+
                                       ^
                      git restore --staged (unstage)
```

| Area | Location | Purpose |
| --- | --- | --- |
| **Working Directory** | Project folder | Checked-out files, local edits & untracked files |
| **Staging Area (Index)** | `.git/index` | Exact snapshot queued for the **next** commit |
| **Local Repository** | `.git/objects/` | Permanent committed DAG of snapshots |

---

## File Lifecycle States

```text
[Untracked] --(git add)--> [Staged] --(git commit)--> [Unmodified]
                              ^                            |
                              |                         (edit)
                              `-------(git add)------- [Modified]
```

- **Untracked:** New file never staged (and not excluded by [`.gitignore`](topic://t-2-7)).
- **Unmodified:** Matches `HEAD` identically.
- **Modified:** Tracked file changed on disk, not yet staged.
- **Staged:** Marked via `git add` for the upcoming commit.

---

## Why the Staging Area Matters

It lets you craft **atomic, focused commits** instead of dumping every edited file together:

```bash
# Commit auth validation and README fix separately
git add src/auth.js
git commit -m "feat(auth): validate password length"

git add README.md
git commit -m "docs: fix local setup typo"

# Stage specific lines/hunks inside a single file
git add -p src/auth.js
```

### Diff Comparisons by Area
- `git diff` → **Working Directory** vs **Staging Area** (unstaged).
- `git diff --staged` → **Staging Area** vs **`HEAD`** (ready to commit).
- `git diff HEAD` → **Working Directory** vs **`HEAD`** (all tracked edits).

### Removing & Renaming
- `git rm file.txt` deletes from disk **and** stages deletion.
- `git rm --cached .env` untracks from Git while keeping your local file.
- `git mv old.js new.js` renames and stages in one step.

---

## Interview Takeaways

- **Empty `git diff` after `git add`:** Working tree and index now match—use `git diff --staged` to inspect queued changes.
- **Both staged AND modified:** Editing a file after `git add` leaves the old version staged and new edits unstaged; `git commit` records only the staged snapshot.
- **Unstaging safely:** `git restore --staged <file>` keeps disk edits intact (see [undoing changes](topic://t-2-11)).', 'markdown', 'Git''s three local areas (Working Directory, Staging Area/Index, Local Repository) plus remote sync, four file lifecycle states (untracked, modified, staged, unmodified), crafting atomic commits with git add -p, diff comparisons across areas, and git rm --cached.', 'gfg_aligned', NOW(), 2),
('t-2-6', 'c-2-2', 'Daily Workflow: `init`, `status`, `add`, `commit`, `log` & `diff`', 'Beginner', '## Overview

Daily Git work centers on six commands: `init`, `status`, `add`, `commit`, `log`, and `diff`. Together they move changes cleanly across Git''s [three local areas](topic://t-2-5) and let you inspect every line of history.

---

## One-Time Identity Setup

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --list --show-origin
```

Precedence (highest wins): **Local** (`.git/config`) > **Global** (`~/.gitconfig`) > **System**.

---

## Core Commands Reference

| Command | Purpose | Key Flags |
| --- | --- | --- |
| `git init` | Creates `.git/` in current folder | `-b main` |
| `git status` | Shows branch, staged, modified & untracked | `-s` (compact) |
| `git add <path>` | Stages snapshot into Index | `-p`, `-u`, `.` |
| `git commit -m "msg"` | Commits staged snapshot | `--amend` |
| `git log` | Shows commit history from `HEAD` | `--oneline --graph --decorate -n 10` |
| `git diff` | Shows line-by-line patch diffs | `--staged`, `--stat`, `HEAD~1..HEAD` |

---

## End-to-End Local Workflow

```bash
mkdir my-api && cd my-api
git init -b main
echo "console.log(''ready'');" > server.js

git add server.js
git status -s            # A  server.js
git diff --staged        # verify exact changes before committing
git commit -m "feat: add initial server entry point"

git log --oneline --graph --decorate
git show HEAD            # metadata + diff of latest commit
```

---

## Reading `git diff` & Filtering `git log`

```diff
--- a/server.js
+++ b/server.js
@@ -1,2 +1,3 @@
-console.log(''ready'');
+const port = process.env.PORT || 5000;
+console.log(`Server on ${port}`);
```

`@@ -1,2 +1,3 @@` means lines 1–2 in the old file became lines 1–3 in the new file (`-` removed, `+` added).

```bash
git log -p -n 2                    # diffs of last 2 commits
git log --grep="fix" --oneline     # search commit messages
git log -S "JWT_SECRET" --oneline  # find commits adding/removing a string
git log -- src/auth.js             # history of one file
```

---

## Interview Takeaways

- **`git add .` vs `git add -u`:** `.` stages new, modified, and deleted files in the subtree; `-u` stages **only** already-tracked files.
- **`git commit -a -m` pitfall:** Auto-stages tracked modifications only—**never** includes new untracked files.
- **`git commit --amend`:** Safe on **unpushed local commits**; avoid on shared branches because it changes the commit SHA.
- **Short status (`git status -s`):** Column 1 = staged, Column 2 = unstaged (`MM file.js` means both staged and edited again).', 'markdown', 'Git identity configuration precedence, end-to-end daily workflow with init/status/add/commit/log/diff/show, reading unified diff hunks, git add . vs -u, commit -a/-amend cautions, and filtering history with git log.', 'gfg_aligned', NOW(), 3),
('t-2-7', 'c-2-2', '`.gitignore` & Conventional Commit Message Standards', 'Beginner', '## Overview

Clean repositories keep **generated artifacts and secrets** out of Git via `.gitignore`, and keep commit logs readable and automation-ready with **Conventional Commits**.

---

## How `.gitignore` Works

`.gitignore` uses glob patterns to tell Git which **untracked** files to skip during `git status` and `git add`.

### Standard Node.js / Full-Stack `.gitignore`
```gitignore
node_modules/
.env
.env.local
.env.*.local
dist/
build/
.next/
coverage/
*.log
.DS_Store
```

| Pattern | Matches |
| --- | --- |
| `node_modules/` | Any `node_modules` directory at any depth |
| `/dist/` | Only `dist/` at the **repo root** |
| `*.log` | Any `.log` file anywhere |
| `!important.log` | Negation—re-includes an ignored file |

### Already-Tracked Files Gotcha
Adding a file to `.gitignore` does **not** untrack it if it was already committed. Remove it from the index without deleting it locally:

```bash
git rm --cached .env
git commit -m "chore: stop tracking local .env"

# Debug which rule ignores a path
git check-ignore -v dist/bundle.js
```

> Removing `.env` in a new commit does **not** erase it from past commits—rotate leaked secrets immediately (see [env vars](topic://t-2-2)).

---

## Conventional Commits Standard

```text
<type>(<optional scope>)<!>: <short imperative description>

[optional body: explain WHY]
[optional footer: BREAKING CHANGE: ... / Closes #42]
```

| Type | Meaning | SemVer Bump |
| --- | --- | --- |
| `feat` | New user-facing feature | `MINOR` (`1.x.0`) |
| `fix` | Production bug fix | `PATCH` (`1.0.x`) |
| `docs` | Documentation only | None |
| `style` | Formatting only (no logic change) | None |
| `refactor` | Code restructure, same behavior | None |
| `perf` | Performance improvement | `PATCH` |
| `test` | Adding/updating tests | None |
| `chore` / `ci` | Tooling, deps, workflows | None |

Add `!` (e.g., `feat(api)!: rename field`) or a `BREAKING CHANGE:` footer for a **`MAJOR`** bump (`x.0.0`). See [SemVer basics](topic://t-16-1).

```text
Good: feat(auth): enforce 12-char password minimum
Good: fix(orders): prevent duplicate retry charges
Bad:  fixed stuff
```

---

## Interview Takeaways

- **Why ignore `node_modules/`?** Thousands of platform-specific files bloat Git; lockfiles (`package-lock.json` / `pnpm-lock.yaml`) reproduce exact versions cleanly.
- **Imperative mood:** Write `"add validation"`, matching Git''s own generated messages.
- **`git rm --cached` vs `git rm`:** `--cached` removes from the **index only**; plain `git rm` deletes from **both** index and disk.
- **Why use Conventional Commits?** Powers automated changelogs, SemVer releases, and faster incident log scans.', 'markdown', 'Node.js/full-stack .gitignore patterns, negation and root anchoring rules, untracking already-committed files via git rm --cached, debugging ignores with git check-ignore -v, and Conventional Commits types mapped to SemVer bumps.', 'gfg_aligned', NOW(), 4),
('t-2-8', 'c-2-3', '`git branch`, `git switch`/`checkout` & `git merge` (Fast-Forward vs 3-Way)', 'Beginner', '## Overview

Branches isolate features, fixes, and experiments without breaking `main`. In Git, a branch is just a **movable pointer** to a commit hash—making branching nearly instant.

---

## Creating & Switching Branches

Modern Git prefers **`git switch`** (branches) and **`git restore`** (files) over the overloaded `git checkout`.

| Task | Modern Command | Legacy Equivalent |
| --- | --- | --- |
| List local / all branches | `git branch` / `-a` | same |
| Create branch (stay put) | `git branch feat/login` | same |
| Switch branch | `git switch feat/login` | `git checkout feat/login` |
| Create & switch | `git switch -c feat/login` | `git checkout -b feat/login` |
| Previous branch | `git switch -` | `git checkout -` |
| Delete merged / unmerged | `git branch -d` / `-D` | same |

```bash
git switch main && git pull origin main
git switch -c feat/user-profile
```

---

## Merging: Fast-Forward vs 3-Way Merge

Switch to the **target** branch (`main`) and run `git merge feat/login`.

### 1. Fast-Forward (Linear)
When `main` has **no new commits** since branching, Git simply slides `main` forward—no merge commit created:

```text
Before:  A --- B (main)
                \
                 C --- D (feat/login)

After:   A --- B --- C --- D (main, feat/login)
```

### 2. 3-Way Merge (Merge Commit)
When **both** branches have new commits, Git compares the **common ancestor** (`B`), `main` (`E`), and `feat/login` (`D`), creating merge commit **`M`** with **two parents**:

```text
Before:  A --- B --- E (main)
                \
                 C --- D (feat/login)

After:   A --- B --- E ------- M (main)
                \             /
                 C --- D ----'' (feat/login)
```

### Key `git merge` Flags

| Flag | Behavior |
| --- | --- |
| `--ff-only` | Merge only if fast-forward; otherwise abort |
| `--no-ff` | Always create a merge commit (preserves branch grouping) |
| `--squash` | Combine branch changes into one unstaged/staged set on target |
| `--abort` | Cancel a conflicted merge and restore prior state |

---

## Interview Takeaways

- **Fast-forward vs 3-way:** Fast-forward slides a pointer; 3-way compares **base + ours + theirs** and records a **two-parent** commit.
- **`git switch` vs `git checkout`:** `switch` touches only branches, avoiding accidental file overwrites.
- **`-d` vs `-D`:** `-d` blocks deleting unmerged work; `-D` force-deletes regardless.
- **Finding the common ancestor:** Git walks the commit [DAG](topic://t-2-4) to locate the merge base (`git merge-base main feat/login`).', 'markdown', 'Lightweight branch pointers, modern git switch vs legacy git checkout, safe (-d) vs forced (-D) branch deletion, fast-forward vs 3-way merge commits, common-ancestor merge base, and --ff-only/--no-ff/--squash/--abort flags.', 'gfg_aligned', NOW(), 1),
('t-2-9', 'c-2-3', '`git rebase` vs `git merge` & Keeping History Clean', 'Intermediate', '## Overview

Both `git merge` and `git rebase` integrate changes across branches, but with very different history shapes. Picking the right one—and respecting the **Golden Rule of Rebasing**—keeps team history readable and safe.

---

## Visual Comparison

Suppose `feat/auth` branched from `B`, and `main` moved ahead to `E`:

```text
git merge main (preserves branch topology):
  A --- B --- E ------- M (main)
         \             /
          C --- D ----'' (feat/auth)

git switch feat/auth && git rebase main (linear replay):
  A --- B --- E --- C'' --- D'' (feat/auth)
```

Rebase lifts `C` and `D` and **replays** them onto `E`, creating **new commits (`C''`, `D''`) with new SHA hashes**.

---

## `git rebase` vs `git merge`

| Aspect | `git merge` | `git rebase` |
| --- | --- | --- |
| History | Non-linear (merge commits) | Linear (clean top-to-bottom log) |
| Rewrites SHAs? | **No** (append-only) | **Yes** (`C` → `C''`, `D` → `D''`) |
| Conflicts | Resolved **once** | Resolved **per replayed commit** |
| Safe on shared branches? | **Yes** | **No!** |

---

## Interactive Rebase (`git rebase -i`)

Clean up messy local WIP commits before opening a [Pull Request](topic://t-2-13):

```bash
git rebase -i HEAD~3
```

```text
pick   8f1a2b3 feat(cart): add quantity selector
squash 9c4d5e6 wip: fix off-by-one bug
fixup  2a7b8c9 typo in aria-label
```

- `pick` keeps commit; `reword` edits message; `squash` folds & merges messages; `fixup` folds & drops message; `drop` removes commit.
- Recover or bail out mid-rebase with `git rebase --continue` or `git rebase --abort`.

---

## The Golden Rule of Rebasing

> **Never rebase commits already pushed to a shared branch** (like `main`).

Because rebase rewrites hashes, force-pushing over shared work breaks teammates'' clones. Safe workflow: rebase your **private** feature branch onto `main` (push with `git push --force-with-lease`), then land via **Squash & Merge** or merge commit.

---

## Interview Takeaways

- **`--force-with-lease` vs `--force`:** `--force-with-lease` aborts if someone else pushed newer remote commits since your last fetch.
- **Why conflicts repeat in rebase:** Commits replay one by one, so multiple commits touching the same lines conflict separately.
- **Squash vs Rebase:** `rebase` moves commits to a new base; `squash` merges multiple commits into one.
- **Undo a bad rebase:** Check `git reflog` for the pre-rebase hash and reset back.', 'markdown', 'Comparing non-linear git merge vs linear commit-replaying git rebase, SHA rewriting trade-offs, interactive rebase (pick/reword/squash/fixup/drop), Golden Rule of Rebasing, --force-with-lease safety, and reflog recovery.', 'gfg_aligned', NOW(), 2),
('t-2-10', 'c-2-3', 'Resolving Merge Conflicts Safely', 'Intermediate', '## Overview

A **merge conflict** occurs when two branches change the **same lines** of a file (or one deletes a file the other edited) and Git cannot safely auto-merge. Conflicts pause `merge`, `rebase`, `pull`, `cherry-pick`, or `stash pop` until you resolve them manually.

---

## Anatomy of Conflict Markers

```javascript
<<<<<<< HEAD
const TIMEOUT_MS = 5000;
const RETRIES = 2;
=======
const TIMEOUT_MS = 8000;
const RETRIES = 3;
>>>>>>> feat/resilient-fetch
```

| Marker | Meaning |
| --- | --- |
| `<<<<<<< HEAD` … `=======` | **Ours:** current branch (⚠️ during `rebase`, `HEAD` is the **upstream** branch!) |
| `=======` … `>>>>>>> branch` | **Theirs:** incoming branch (during `rebase`, your **replayed commit**) |
| `\|\|\|\|\|\|\|` *(optional)* | Common ancestor base shown when `merge.conflictstyle = zdiff3` |

```bash
# Recommended one-time config to show common-ancestor context
git config --global merge.conflictstyle zdiff3
```

---

## Safe 5-Step Resolution Workflow

```text
1. git status                -> list every conflicted file
2. Open files / Merge Editor -> understand BOTH intents
3. Edit final code           -> delete ALL <<<, ===, >>> markers
4. Run tests & build         -> catch silent semantic breakages
5. git add <file>            -> commit (merge) or --continue (rebase)
```

```bash
# Keep one full side when genuinely intended
git checkout --ours config.js
git checkout --theirs config.js

# Verify zero leftover conflict markers
git diff --check

# Finish operation (or bail out cleanly)
git commit               # completes merge
git rebase --continue    # completes rebase step
git merge --abort        # cancels merge safely
```

---

## Common Conflict Scenarios

| Type | Best Fix |
| --- | --- |
| `both modified` | Combine intended logic, remove markers, `git add` |
| Modify / Delete | Decide to keep (`git add`) or remove (`git rm`) |
| Lockfile (`package-lock.json`) | Never hand-edit! Accept one side, then re-run `npm install` |
| Semantic (no markers!) | Compiles cleanly but breaks logic—always run tests after merging |

---

## Interview Takeaways

- **Why `ours`/`theirs` flips in `git rebase`:** Rebase checks out upstream first and replays your commits on top, so `ours` is upstream and `theirs` is your commit.
- **Hidden hazard:** Even conflict-free merges can introduce **semantic bugs** (e.g., renamed helper still called elsewhere)—always run lint/typecheck/tests.
- **Preventing big conflicts:** Sync often, keep PRs small, and avoid mixing reformatting with logic changes.
- **Safe escape hatch:** `git merge --abort` or `git rebase --abort` restores your exact pre-operation state.', 'markdown', 'When conflicts arise, reading HEAD/ours vs theirs markers (and why they flip during rebase), zdiff3 common-ancestor style, 5-step resolution workflow, handling lockfile and semantic conflicts, git diff --check, and aborting safely.', 'gfg_aligned', NOW(), 3),
('t-2-11', 'c-2-3', '`git stash`, `git restore`, `git reset` (`soft`/`mixed`/`hard`) & `git revert`', 'Intermediate', '## Overview

Undoing work safely in Git depends on **which area** holds your change ([Working Directory, Staging Area, or Commit History](topic://t-2-5)) and whether it has already been **pushed to teammates**.

---

## Quick Decision Map

```text
Shelve messy WIP to switch branches?    -->  git stash
Discard unstaged file edits?            -->  git restore <file>
Unstage file (keep edits on disk)?      -->  git restore --staged <file>
Undo LOCAL unpushed commits?            -->  git reset --soft / --mixed / --hard
Undo a PUSHED shared commit safely?     -->  git revert <commit>
```

---

## `git stash` & `git restore`

```bash
# Stash (LIFO stack of uncommitted WIP)
git stash push -u -m "wip: navbar"   # -u includes untracked files
git stash list
git stash pop                        # apply & remove top stash (apply keeps it)

# Restore (working tree & index)
git restore src/app.js               # discard unstaged edits (irreversible!)
git restore --staged src/app.js      # unstage, KEEP edits on disk
```

---

## `git reset` Modes (Local History Only)

`git reset` moves the current branch pointer backward (e.g., `HEAD~1`):

| Mode | `HEAD` | Staging Area | Working Directory | Typical Use |
| --- | --- | --- | --- | --- |
| `--soft` | Moves back | **Kept** | **Kept** | Squash/reword recent commits |
| `--mixed` *(default)* | Moves back | **Reset** | **Kept** | Re-stage & split messy commit |
| `--hard` | Moves back | **Reset** | **Reset** (⚠️ wipes edits) | Discard commits & tracked changes |

```bash
git reset --soft HEAD~1
git reset HEAD~1            # --mixed
git reset --hard HEAD~1     # untracked files remain; use git clean -nd/-fd separately
```

---

## `git revert` (Safe for Shared Branches)

Instead of rewriting history, `git revert` appends a **new commit** containing the inverse patch:

```text
Before: A --- B --- C (bad) --- D (main)
After:  A --- B --- C (bad) --- D --- C⁻¹ (new commit on main)
```

```bash
git revert <commit-hash>
git revert -m 1 <merge-hash>   # keep parent 1 (main) when reverting a merge
```

---

## Interview Takeaways

- **`reset` vs `revert`:** `reset` moves the branch pointer (rewrites history—local only); `revert` creates an inverse commit (safe on `main`).
- **Recovering after `git reset --hard`:** Run **`git reflog`**, grab the old commit SHA, and restore it with `git reset --hard <hash>` before garbage collection.
- **Mental model for reset modes:** `--soft` resets **1 layer** (`HEAD`), `--mixed` resets **2 layers** (`HEAD` + index), `--hard` resets **all 3** (`HEAD` + index + working tree).
- **Reverting a merge commit:** Pass `-m 1` so Git knows which mainline parent to keep.', 'markdown', 'Decision guide for undoing Git work across layers: shelving WIP edits with git stash, unstaging/discarding with git restore, git reset --soft/--mixed/--hard on local history, reflog recovery, and safe inverse commits via git revert (-m 1 for merges).', 'gfg_aligned', NOW(), 4),
('t-2-12', 'c-2-4', 'Remotes (`origin`, `clone`, `fetch`, `pull` & `push`)', 'Beginner', '## Overview

Because Git is [distributed](topic://t-2-4), local work happens offline and syncs with hosts like GitHub via **remotes**. A remote is simply a named URL bookmark—by convention, the default remote is **`origin`**.

---

## Local, Remote-Tracking & Remote Branches

```text
+---------------+    git push    +---------------+
| Local Branch  | -------------> |  Remote Repo  |
|    (main)     |                | (origin/main) |
+---------------+                +---------------+
        ^                                |
        | merge/rebase                   | git fetch
        `------------------+-------------+
                           v
                  [ origin/main ]   (read-only local snapshot)

           git pull  =  git fetch  +  git merge (or --rebase)
```

`origin/main` updates **only** when you run `fetch`, `pull`, or `push`.

---

## Core Remote Commands

| Command | Network? | Updates Working Files? | Purpose |
| --- | --- | --- | --- |
| `git clone <url>` | Yes | Creates folder & checks out | Copies full repo & configures `origin` |
| `git remote -v` | No | No | Lists remote names & fetch/push URLs |
| `git fetch origin` | Yes | **No** (safe) | Downloads commits, updates `origin/*` |
| `git pull origin main` | Yes | **Yes** | Fetches **and** integrates into branch |
| `git pull --rebase` | Yes | **Yes** | Fetches **and** replays local commits |
| `git push -u origin <br>` | Yes | No | Uploads commits & links upstream (`-u`) |

---

## Setup, Auth & Safe Inspection

```bash
# Link a local repo to GitHub
git remote add origin https://github.com/<user>/<repo>.git
git branch -M main
git push -u origin main        # future syncs: just `git push` / `git pull`

# Fork workflow: track original repo as `upstream`
git remote add upstream https://github.com/<owner>/<repo>.git
git fetch upstream && git merge upstream/main

# Preview incoming commits before merging
git fetch origin
git log --oneline main..origin/main
git diff main..origin/main

# Delete remote branch & prune stale local refs
git push origin --delete feat/old-ui
git fetch --prune
```

**Auth:** HTTPS uses a **Personal Access Token (PAT)** / credential manager; SSH (`git@github.com:...`) uses a public/private key pair with no repeated token prompts.

---

## Interview Takeaways

- **`fetch` vs `pull`:** `fetch` safely downloads commits into `origin/*` without modifying local files; `pull` = `fetch` + `merge` (or `rebase`).
- **Why `push` fails with `non-fast-forward`:** Remote has commits you don''t have yet—`fetch` and integrate (`merge`/`rebase`) first.
- **What `-u` (`--set-upstream`) does:** Links local and remote branches so bare `git push`/`git pull` work and `git status` shows ahead/behind counts.
- **`origin` is a convention, not a keyword:** Teams often pair `origin` (fork) with `upstream` (source repo).', 'markdown', 'Local vs remote-tracking (origin/*) vs remote branches, clone/remote/fetch/pull/push semantics, git pull = fetch + merge/rebase, HTTPS PAT vs SSH keys, upstream fork remotes, inspecting incoming commits safely, and pruning stale refs.', 'gfg_aligned', NOW(), 1),
('t-2-13', 'c-2-4', 'Forks, Pull Requests (PRs), Code Reviews & Branch Protection', 'Intermediate', '## Overview

Teams protect `main` by proposing changes through **Pull Requests (PRs)**, validating them with CI and **Code Reviews**, and enforcing **Branch Protection Rules** before anything merges.

---

## Feature Branch vs Fork Workflow

| Workflow | Best For | Flow |
| --- | --- | --- |
| **Feature Branch** | Core team (write access) | Clone → push `feat/*` to `origin` → open PR to `main` |
| **Fork & PR** | Open-source / external | Fork → clone fork → add `upstream` → push to fork → PR across repos |

```text
[Upstream Repo] --(Fork)--> [Your Fork: origin] --(Clone)--> [Local]
      ^                                                         |
      `------------------(Open Pull Request)--------------------''
```

---

## Pull Request Lifecycle

1. Branch from up-to-date `main`; keep PRs focused (ideally < 300–400 lines).
2. Push and open a PR referencing related [Issues](topic://t-2-14) (`Closes #42`).
3. Summarize **What**, **Why**, and **How tested** (screenshots for UI, output for APIs).
4. Pass automated CI checks (lint, typecheck, tests, build — see [GitHub Actions](topic://t-29-7)).
5. Iterate on code review feedback; merge and delete the feature branch.

---

## GitHub PR Merge Strategies

| Strategy | History on `main` | Best When |
| --- | --- | --- |
| **Merge commit** | All branch commits + merge commit `M` | Full branch topology matters |
| **Squash & merge** *(popular)* | **One clean commit** per PR | Clean linear `main` despite messy WIP commits |
| **Rebase & merge** | All PR commits replayed linearly | Branch commits are already atomic & clean |

---

## Code Reviews & Branch Protection

- **Authors:** Self-review your diff first, remove debug logs, explain tricky trade-offs.
- **Reviewers:** Check **correctness, edge cases, security, and tests**—let linters handle style.
- **Branch Protection (`Settings → Rules / Branches`):**
  - Require a Pull Request (blocks direct `git push origin main`).
  - Require 1–2 approvals (dismiss stale approvals on new pushes).
  - Require green CI status checks & up-to-date base branch.
  - Block force pushes and branch deletion on `main`.

---

## Interview Takeaways

- **Fork vs Clone:** `clone` copies a repo **locally**; `fork` creates an independent copy on **your GitHub account**.
- **Why Squash & Merge is widely used:** Condenses messy PR iteration into one commit on `main`, making `git revert` trivial.
- **Why avoid huge PRs:** 2,000-line diffs get skimmed ("LGTM rubber-stamping"), letting bugs slip through.
- **Never disable protection rules casually:** Automated CI + reviews prevent broken deploys and silent regressions.', 'markdown', 'Feature-branch vs Fork & PR workflows, high-signal PR lifecycle and descriptions, merge vs squash-and-merge vs rebase-and-merge strategies, constructive code review practices, and enforcing CI/approvals with GitHub branch protection rules.', 'gfg_aligned', NOW(), 2),
('t-2-14', 'c-2-4', 'GitHub Issues, Releases & README Documentation', 'Beginner', '## Overview

Clean code needs clear tracking, versioned milestones, and fast onboarding. **GitHub Issues** track work, **Git Tags & Releases** mark immutable versions, and **`README.md`** gets teammates running your project in minutes.

---

## GitHub Issues & Linking

Issues track bugs, features, and tasks with labels, assignees, milestones, and templates (`.github/ISSUE_TEMPLATE/`):

| Label | Purpose |
| --- | --- |
| `bug` | Reproducible defect |
| `enhancement` | New feature or improvement |
| `good first issue` | Small task for new contributors |
| `priority:high` | Release-blocking or critical |

Use closing keywords inside a [PR description](topic://t-2-13) or commit footer to auto-close tickets upon merge to the default branch:

```text
Closes #42   |   Fixes #108   |   Resolves #15
```

Good bug reports include: **expected behavior**, **actual behavior**, **reproduction steps**, and **environment** (OS, Node version, stack trace).

---

## Git Tags & Releases

A **tag** pins an immutable commit—typically using [SemVer](topic://t-16-1) (`MAJOR.MINOR.PATCH`).

| Type | Contents | Use For |
| --- | --- | --- |
| **Lightweight** | Commit pointer only | Temporary local bookmarks |
| **Annotated (`-a`)** | Author, date, message, optional signature | **Official releases** (`v1.0.0`) |

```bash
git tag -a v1.0.0 -m "Release v1.0.0: initial REST API"
git push origin v1.0.0
git tag -l "v*" && git show v1.0.0
```

A **GitHub Release** wraps a tag with formatted release notes (often generated from [Conventional Commits](topic://t-2-7)), downloadable artifacts, and an optional pre-release flag (`v2.0.0-beta.1`).

---

## High-Signal `README.md` Blueprint

```markdown
# Project Name
One-line summary of what the app does.

## Features & Tech Stack
Key capabilities + React, TypeScript, Express, PostgreSQL.

## Local Setup
1. `git clone https://github.com/<user>/<repo>.git`
2. `npm install`
3. `cp .env.example .env` (never commit real secrets!)
4. `npm run dev`

## Scripts & Architecture
`npm test`, `npm run build`, folder overview, and key endpoints.
```

---

## Interview Takeaways

- **Tag vs Branch:** A **branch** advances with every new commit; a **tag** stays frozen on one commit forever.
- **Annotated vs Lightweight tags:** Always use **`git tag -a`** for releases so CI tools and `git describe` have full metadata.
- **Closing keywords caveat:** `Closes #42` auto-closes only when merged into the **default branch** (`main`).
- **Why README quality matters:** Clear setup steps, screenshots, and `.env.example` docs immediately signal engineering maturity.', 'markdown', 'Structuring GitHub Issues with labels, templates, and auto-closing keywords (Closes #42), lightweight vs annotated Git tags (git tag -a), publishing GitHub Releases with SemVer notes, and writing a quick-start portfolio-grade README.md.', 'gfg_aligned', NOW(), 3),
('t-3-1', 'c-3-1', '`<!DOCTYPE html>`, `html`, `head` & `body` Anatomy', 'Beginner', '## Overview

Every HTML5 document follows a strict, predictable skeleton that instructs the browser which parsing mode to use, supplies machine-readable metadata, and defines the visible content tree parsed into the [DOM](topic://t-1-9).

---

## Core Document Anatomy

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Buildora — Learn Web Development</title>
    <link rel="stylesheet" href="/styles.css" />
    <script src="/app.js" defer></script>
  </head>
  <body>
    <header>
      <h1>Welcome to Buildora</h1>
    </header>
    <main>
      <p>Structured, interview-ready engineering notes.</p>
    </main>
  </body>
</html>
```

### Key Top-Level Elements

| Element | Purpose | Rendered Visually? |
| :--- | :--- | :--- |
| `<!DOCTYPE html>` | Triggers **standards mode** instead of legacy quirks mode | No (parser directive) |
| `<html>` | Root element wrapping the entire document; holds `lang` | Container only |
| `<head>` | Holds metadata, `<title>`, `<meta>`, `<link>`, `<style>`, `<script>` | No |
| `<body>` | Contains all visible content and [semantic landmarks](topic://t-3-14) | Yes |

---

## Why `<!DOCTYPE html>` Matters

The doctype is **not** an HTML tag—it is a case-insensitive preamble placed on line 1 before any characters or comments.

| Parsing Mode | Trigger | Effect |
| :--- | :--- | :--- |
| **Standards Mode** | `<!DOCTYPE html>` | Full modern HTML5 & CSS box-model compliance |
| **Quirks Mode** | Missing or malformed doctype | Emulates 1990s browser bugs (broken box model, odd table sizing) |
| **Almost Standards Mode** | Certain legacy HTML4/XHTML doctypes | Minor legacy vertical sizing for images inside table cells |

---

## The `lang` Attribute & `<head>` Ordering

- Always set `<html lang="en">` (or the document''s primary BCP 47 language code). Screen readers use it to select the right pronunciation voice, and search engines/translators rely on it.
- Inside `<head>`, place `<meta charset="UTF-8">` **first** (within the first 1024 bytes) so the parser knows how to decode characters before hitting `<title>` or scripts.
- Place render-critical `<link rel="stylesheet">` tags in `<head>` and load scripts with [`defer` or `type="module"`](topic://t-1-12) so parsing is never stalled.
- The `<title>` text appears in the browser tab, bookmarks, history, and search-engine result titles (aim for 50–60 characters).
- For details on SEO and viewport tags inside `<head>`, see [Meta Tags](topic://t-3-2).

---

## Interview Takeaways

- **Only one `<html>`, `<head>`, and `<body>`** belong in a valid HTML document. Browsers auto-insert missing ones during DOM construction, but omitting them hurts maintainability and validation.
- **No leading whitespace or comments** before `<!DOCTYPE html>`—in older browsers, extra text before the doctype could accidentally trigger quirks mode.
- **Quirks vs Standards mode** is a classic interview check: always verify `document.compatMode` (`"CSS1Compat"` = standards mode, `"BackCompat"` = quirks mode).
- **`<head>` elements are excluded from the Render Tree** ([DOM + CSSOM](topic://t-1-10)); they shape behavior, styling, SEO, and accessibility rather than painting pixels.', 'markdown', 'HTML5 document skeleton, <!DOCTYPE html> standards mode vs quirks mode (document.compatMode), lang attribute, head metadata ordering, title, and body vs Render Tree visibility.', 'gfg_aligned', NOW(), 1),
('t-3-2', 'c-3-1', 'Meta Tags (Charset, Viewport, SEO & Open Graph)', 'Beginner', '## Overview

`<meta>` tags live inside the [`<head>`](topic://t-3-1) and supply **metadata about the document** to browsers, search crawlers, and social platforms. They are void elements (no closing tag) and never render on the page.

---

## Essential Document `<meta>` Tags

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <!-- 1. Character encoding (place within first 1024 bytes) -->
    <meta charset="UTF-8" />

    <!-- 2. Responsive mobile viewport -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <!-- 3. SEO & canonical -->
    <title>HTML5 Meta Tags Guide | Buildora</title>
    <meta name="description" content="Learn charset, viewport, SEO, and Open Graph meta tags." />
    <meta name="robots" content="index, follow" />
    <link rel="canonical" href="https://example.com/html/meta-tags" />

    <!-- 4. Open Graph & Twitter Card -->
    <meta property="og:title" content="HTML5 Meta Tags Guide" />
    <meta property="og:description" content="Reference for charset, viewport, SEO, and link previews." />
    <meta property="og:type" content="article" />
    <meta property="og:image" content="https://example.com/og-meta.png" />
    <meta name="twitter:card" content="summary_large_image" />
    <meta name="theme-color" content="#0f172a" />
  </head>
  <body></body>
</html>
```

---

## Category Comparison

| Category | Attribute Pattern | Consumer | Primary Impact |
| :--- | :--- | :--- | :--- |
| **Encoding** | `charset="UTF-8"` | Browser HTML parser | Prevents garbled text (mojibake) across languages/emoji |
| **Viewport** | `name="viewport"` | Mobile browsers | Maps CSS pixels to device width instead of zooming out a 980px canvas |
| **SEO** | `name="description"`, `name="robots"` | Search crawlers | Controls snippet text and indexing/link-following directives |
| **Open Graph** | `property="og:*"` | Slack, LinkedIn, Discord, WhatsApp | Renders rich preview card (title, summary, image, URL) |
| **Twitter Card** | `name="twitter:card"` | X / Twitter | Sets compact vs large-image social preview layout |

---

## Common Pitfalls & Best Practices

- **Never disable zoom** (`user-scalable=no` or `maximum-scale=1.0`)—it breaks WCAG accessibility.
- **`meta name="keywords"` is obsolete** and ignored by modern search engines.
- **Canonical URLs (`<link rel="canonical">`)** prevent duplicate-content issues from query params.
- **Use absolute `og:image` URLs** (typically `1200×630` px) so crawlers fetch them reliably.
- **HTTP headers win** over `<meta http-equiv>` ([HTTP Headers](topic://t-1-8)).

---

## Interview Takeaways

- **Why `width=device-width, initial-scale=1.0`?** Without it, mobile browsers pretend the viewport is ~980px wide and shrink the entire layout, breaking responsive CSS media queries.
- **Does `meta description` directly boost search rank?** Not directly as a ranking signal, but it strongly influences **click-through rate (CTR)** in search results.
- **`noindex` vs `robots.txt`:** `robots.txt` stops crawling; `<meta name="robots" content="noindex">` prevents a crawled page from appearing in search indexes.
- **UTF-8 first:** Declaring `charset="UTF-8"` early avoids re-parsing and protects against encoding-based XSS edge cases.', 'markdown', 'Essential <meta> tags including UTF-8 charset, responsive viewport rules, SEO description/robots/canonical tags, theme-color, Open Graph, and Twitter Card metadata.', 'gfg_aligned', NOW(), 2),
('t-3-3', 'c-3-1', 'Elements, Attributes, Block vs Inline, Comments & Entities', 'Beginner', '## Overview

HTML documents are trees of **elements** configured by **attributes**, laid out by default as **block**, **inline**, or **void** nodes, and supplemented by **comments** and **character entities** for reserved or special symbols.

---

## Elements & Attributes

An HTML **element** usually consists of an opening tag, content, and a closing tag. **Attributes** live inside the opening tag as `name="value"` pairs (or boolean attributes without a value).

```html
<!-- Standard element with attributes -->
<a href="/docs" class="nav-link" data-section="html">HTML Docs</a>

<!-- Boolean attributes: presence means true; omit to mean false -->
<input type="email" name="email" required disabled />

<!-- Void elements: cannot have children or closing tags -->
<img src="/logo.png" alt="Buildora logo" width="120" height="40" />
<br />
<hr />
```

> **Note:** `disabled="false"` still **disables** the control! For boolean attributes, only **absence** means false.

### Global Attributes
`id` (unique DOM identifier), `class` (styling hook), `data-*` (JS `element.dataset`), `hidden`, `title`, `tabindex`, `lang`, `dir`, and `aria-*`.

---

## Block vs Inline

| Behavior | Block Elements | Inline Elements |
| :--- | :--- | :--- |
| **Line break** | Starts on a new line | Flows within the current line |
| **Default width** | Fills parent width | Fits content width |
| **`width` / `height`** | Respected | Ignored |
| **Vertical margin** | Respected | Ignored |
| **Examples** | `<div>`, `<p>`, `<section>`, `<h1>`, `<ul>` | `<span>`, `<a>`, `<strong>`, `<em>`, `<code>` |

CSS can override any element''s default [display mode](topic://t-5-9) with `display: block | inline | inline-block | flex | grid`.

---

## Comments & HTML Entities

HTML **comments** (`<!-- ... -->`) are ignored during rendering but remain **visible in View Source**—never store secrets, API keys, or internal credentials inside HTML comments.

**HTML entities** escape characters that have special meaning to the parser or aren''t easy to type:

| Entity | Output | Why Use It |
| :--- | :--- | :--- |
| `&lt;` / `&gt;` | `<` / `>` | Display literal HTML tags without breaking markup |
| `&amp;` | `&` | Literal ampersand in text or attribute values |
| `&quot;` / `&#39;` | `"` / `''` | Literal quotes inside HTML attributes |
| `&nbsp;` | Non-breaking space | Prevent unwanted line breaks (e.g., `10&nbsp;px`) |
| `&copy;` | `©` | Copyright symbol |

```html
<p>Use <code>&lt;strong&gt;</code> for important text &amp; avoid secrets in comments.</p>
<!-- Developer note: footer copyright -->
<p>&copy; 2026 Buildora</p>
```

---

## Interview Takeaways

- **Tag vs Element:** A tag is the markup token (`<p>` or `</p>`); an element is the complete unit (opening tag + content + closing tag, or a void element).
- **HTML is case-insensitive** for tag and attribute names, though lowercase is the universal HTML5 convention.
- **Escaping prevents bugs and XSS:** Rendering untrusted user input containing `<` or `>` without entity escaping enables HTML injection ([`textContent` vs `innerHTML`](topic://t-8-6)).
- **Prefer semantic elements** over generic `<div>` and `<span>` whenever meaning exists ([Semantic Landmarks](topic://t-3-14)).', 'markdown', 'Tags vs elements, global and boolean attributes, void elements, block vs inline layout differences, HTML comments security note, and HTML character entities for escaping.', 'gfg_aligned', NOW(), 3),
('t-3-4', 'c-3-2', 'Headings (`h1`–`h6`), Paragraphs, Text Formatting & Quotations', 'Beginner', '## Overview

HTML text elements communicate **hierarchy, emphasis, quotation, and inline semantics**—not visual size. Screen readers, search engines, and browsers rely on clean heading outlines and meaningful inline tags to parse document structure.

---

## Headings (`<h1>`–`<h6>`) & Paragraphs

HTML provides six heading levels. Use headings strictly to represent document **outline**, never just to make text larger or smaller.

```html
<article>
  <h1>Complete Guide to HTML5</h1>
  <p>HTML structures content for browsers, crawlers, and assistive tech.</p>

  <h2>Document Structure</h2>
  <p>Every page starts with a single root element and proper metadata.</p>

  <h3>Semantic Headings</h3>
  <p>Never skip levels (e.g., jumping from <code>h2</code> straight to <code>h4</code>).</p>
</article>
```

- Prefer **one `<h1>` per page** matching the primary page topic (especially for SEO and screen-reader clarity).
- Use CSS (`font-size`) to control visual scale; use heading rank (`h1`–`h6`) for structural hierarchy.

---

## Semantic vs Presentational Text Formatting

| Semantic Tag | Presentational Equivalent | Meaning | Default Style |
| :--- | :--- | :--- | :--- |
| `<strong>` | `<b>` | Strong importance / urgency (screen readers stress it) | Bold |
| `<em>` | `<i>` | Linguistic stress / emphasis | Italic |
| `<mark>` | — | Highlighted reference / search match | Yellow highlight |
| `<small>` | — | Side comments, disclaimers, fine print | Smaller text |
| `<del>` / `<ins>` | — | Deleted / inserted revision text | Strikethrough / Underline |
| `<code>` / `<kbd>` / `<pre>` | — | Code snippet / keyboard input / preformatted whitespace | Monospace |
| `<sub>` / `<sup>` | — | Subscript (`H₂O`) / superscript (`x²`) | Lower / raised |
| `<abbr title="...">` | — | Abbreviation with full expansion tooltip | Dotted underline |

> Use `<b>` and `<i>` only when visual distinction carries **no extra importance** (e.g., ship names, foreign words, technical terms).

---

## Quotations & Citations

```html
<!-- Block quotation with machine-readable source URL -->
<blockquote cite="https://example.com/rfc">
  <p>Be conservative in what you send, be liberal in what you accept.</p>
  <footer>— <cite>Postel''s Law</cite></footer>
</blockquote>

<!-- Inline quotation (browser inserts quotation marks automatically) -->
<p>As the guide states, <q>semantics come before styling.</q></p>

<!-- Abbreviation and machine-readable timestamp -->
<p>
  Updated on <time datetime="2026-12-27">December 27, 2026</time> for
  <abbr title="HyperText Markup Language">HTML</abbr> learners.
</p>
```

---

## Interview Takeaways

- **`<strong>` vs `<b>` and `<em>` vs `<i>`:** A classic frontend question. Visually they often match, but `<strong>` and `<em>` convey **semantic meaning** read differently by screen readers and interpreted by crawlers.
- **Heading outline rules:** Keep levels sequential (`h1 → h2 → h3`) because screen-reader users frequently jump through a page by heading list.
- **`<br>` vs `<p>`:** Use `<p>` for separate paragraphs (and CSS `margin` for spacing); reserve `<br>` for actual line breaks inside content like postal addresses or poetry.
- **Whitespace collapsing:** HTML collapses consecutive spaces, tabs, and newlines into a single space—use `<pre>` (or CSS `white-space`) when exact formatting matters.', 'markdown', 'Document heading hierarchy (h1-h6), semantic vs presentational formatting (strong vs b, em vs i), code/kbd/pre/time/abbr tags, blockquote/q/cite quotations, and whitespace collapsing.', 'gfg_aligned', NOW(), 1),
('t-3-5', 'c-3-2', 'Ordered, Unordered & Description Lists (`ol`, `ul`, `dl`)', 'Beginner', '## Overview

HTML provides three dedicated list types for grouping related items: **unordered (`<ul>`)**, **ordered (`<ol>`)**, and **description lists (`<dl>`)**. Choosing the right list improves screen-reader announcements (e.g., *"list, 4 items"*) and document clarity.

---

## Comparing the Three List Types

| List Element | Child Elements | Meaning | Typical Use Case |
| :--- | :--- | :--- | :--- |
| `<ul>` | `<li>` | Order does **not** matter | Navigation menus, feature bullets, tags |
| `<ol>` | `<li>` | Sequence **matters** | Recipes, step-by-step instructions, rankings |
| `<dl>` | `<dt>` + `<dd>` | Term-definition / key-value pairs | Glossaries, FAQs, product specs, metadata |

---

## Code Examples

```html
<!-- Unordered list (order independent) -->
<nav aria-label="Primary">
  <ul>
    <li><a href="/">Home</a></li>
    <li><a href="/roadmap">Roadmap</a></li>
    <li><a href="/projects">Projects</a></li>
  </ul>
</nav>

<!-- Ordered list with HTML5 numbering controls -->
<ol type="1" start="3" reversed>
  <li>Write semantic HTML</li>
  <li>Add responsive CSS</li>
  <li>Layer progressive JavaScript</li>
</ol>

<!-- Description list (terms & definitions) -->
<dl>
  <dt>DOM</dt>
  <dd>Live in-memory tree representation of an HTML document.</dd>

  <dt>CSSOM</dt>
  <dd>Structured tree of resolved style rules for rendering.</dd>
</dl>
```

### Nested Lists
A nested list must be placed **inside a parent `<li>`**, never directly as a sibling child of `<ul>` or `<ol>`:

```html
<ul>
  <li>
    Frontend
    <ul>
      <li>HTML5</li>
      <li>CSS3</li>
      <li>JavaScript</li>
    </ul>
  </li>
  <li>Backend</li>
</ul>
```

---

## Key Attributes & Accessibility Notes

- `<ol>` supports:
  - `start="n"` — starts numbering at integer `n`.
  - `reversed` — boolean attribute counting downward.
  - `type="1" | "a" | "A" | "i" | "I"` — marker style (CSS `list-style-type` is preferred for presentation, except when numbering carries legal/outline meaning).
- In `<dl>`, **one `<dt>` can map to multiple `<dd>` elements**, and multiple `<dt>` terms can share a single `<dd>`. Wrapping a `<dt>`/`<dd>` pair inside a `<div>` is valid in HTML5 for CSS Grid/Flex styling.
- Even when you remove bullets visually with `list-style: none`, some Safari/VoiceOver combinations drop list semantics on `<ul>` outside `<nav>`—be aware when testing [accessibility](topic://t-3-16).

---

## Interview Takeaways

- **Only `<li>` (or `<script>`/`<template>`)** may be direct children of `<ul>` and `<ol>`. Placing a `<div>` or nested `<ul>` directly inside `<ul>` is invalid HTML.
- **When to use `<dl>` instead of `<table>`?** Use `<dl>` for simple key-value metadata, glossaries, or name/value specs; use [`<table>`](topic://t-3-10) for multi-column tabular datasets comparing rows and columns.
- **Navigation links belong in `<ul>` inside `<nav>`:** Screen readers announce the count of links and let users skip the entire navigation block cleanly.', 'markdown', 'Unordered (ul), ordered (ol with start/reversed/type), and description lists (dl/dt/dd), valid list nesting inside li, navigation list semantics, and dl vs table.', 'gfg_aligned', NOW(), 2),
('t-3-6', 'c-3-2', 'Hyperlinks (`a`), Relative vs Absolute Paths, Anchors, `target` & `rel`', 'Beginner', '## Overview

The anchor element (`<a>`) powers the hypertext web by linking documents, sections within a page, downloadable files, email addresses, and phone numbers. Using correct URL formats, `target`, and `rel` attributes prevents broken paths, poor accessibility, and security leaks.

---

## Path Types & Special Link Schemes

| Type | Example | Resolves Relative To |
| :--- | :--- | :--- |
| **Absolute URL** | `https://example.com/docs/html` | Full external origin ([URL Anatomy](topic://t-1-4)) |
| **Root-relative path** | `/docs/html` | Current site''s origin root |
| **Document-relative path** | `./forms.html` or `../index.html` | Current page''s directory |
| **Same-page fragment** | `#pricing` | Element with `id="pricing"` (never sent to server) |
| **Email / Phone** | `mailto:hi@example.com`, `tel:+15551234567` | OS mail / dialer app |
| **Download link** | `<a href="/cv.pdf" download="resume.pdf">` | Same-origin file download |

```html
<!-- Same-page jump link -->
<a href="#faq">Jump to FAQ</a>

<!-- External link opening safely in a new tab -->
<a
  href="https://example.com/spec"
  target="_blank"
  rel="noopener noreferrer"
>
  HTML Living Standard (opens in new tab)
</a>

<!-- Downloadable asset -->
<a href="/guides/html-cheatsheet.pdf" download>Download Cheatsheet (PDF)</a>

<!-- Section target -->
<section id="faq">
  <h2>Frequently Asked Questions</h2>
</section>
```

---

## `target` & `rel` Security Attributes

| Attribute / Value | Behavior | Why It Matters |
| :--- | :--- | :--- |
| `target="_self"` | Default; loads in current tab | Keeps browser history and Back button natural |
| `target="_blank"` | Opens in a new tab/window | Warn users visually/via text for accessibility |
| `rel="noopener"` | Blocks `window.opener` access | Prevents **reverse tabnabbing** and separates browsing context |
| `rel="noreferrer"` | Implies `noopener` + strips `Referer` header | Protects URL privacy (e.g., tokens in query strings) |
| `rel="nofollow"` | Hints crawlers not to endorse target | Used for untrusted/user-generated links |
| `rel="sponsored"` / `ugc` | Marks paid or user-generated links | Accurate SEO link attribution |

> Modern browsers imply `noopener` on `target="_blank"`, though writing `rel="noopener noreferrer"` explicitly remains best practice.

---

## Link Text & `<a>` vs `<button>`

- **Descriptive text:** Prefer *"Read the forms guide"* over *"Click here"* for screen-reader clarity.
- **Rule of thumb:** `<a>` **navigates** (URL/scroll); `<button>` **acts** (submit, modal, delete).

---

## Interview Takeaways

- **Reverse tabnabbing:** Without `noopener`, a newly opened tab can use `window.opener.location` to silently redirect the original tab to a phishing page.
- **`download` attribute limitation:** Only works reliably for **same-origin** URLs (or `blob:`/`data:` URLs). For cross-origin files, browsers ignore `download` unless the server sets `Content-Disposition: attachment` ([HTTP Headers](topic://t-1-8)).
- **Fragments stay client-side:** Everything after `#` in `href="/guide#tables"` is processed by the browser and is never transmitted in the HTTP request line.
- **Empty `href=""` vs `#`:** Do not use `<a href="#">` as a fake button—it scrolls to the top and lacks native keyboard Space activation. Use `<button type="button">` instead.', 'markdown', 'Anchor element path types (absolute, root-relative, document-relative, fragments, mailto/tel, download), target=_blank with rel=noopener noreferrer against tabnabbing, and a vs button rules.', 'gfg_aligned', NOW(), 3),
('t-3-7', 'c-3-3', '`img`, `alt`, Explicit Dimensions & Lazy Loading', 'Beginner', '## Overview

Images are often the heaviest assets on a web page. Proper `<img>` markup combines **accessible `alt` descriptions**, **explicit dimensions** to prevent layout shifts (CLS), and **native loading/decoding hints** for strong [Core Web Vitals](topic://t-1-19).

---

## Production-Ready `<img>` & `<figure>`

```html
<!-- Above-the-fold hero image (LCP candidate): load eagerly with high priority -->
<img
  src="/images/hero-banner.webp"
  alt="Developer reviewing semantic HTML layout in a modern editor"
  width="1200"
  height="630"
  fetchpriority="high"
  decoding="sync"
/>

<!-- Below-the-fold image inside a semantic figure -->
<figure>
  <img
    src="/images/dom-tree.webp"
    alt="Diagram showing html branching into head and body DOM nodes"
    width="800"
    height="450"
    loading="lazy"
    decoding="async"
  />
  <figcaption>Figure 1: Simplified DOM tree built from parsed HTML.</figcaption>
</figure>

<!-- Purely decorative image: empty alt tells screen readers to skip it -->
<img src="/images/wave-divider.svg" alt="" width="1440" height="80" />
```

---

## Core `<img>` Attributes

| Attribute | Purpose | Recommended Practice |
| :--- | :--- | :--- |
| `src` | Image URL (absolute or relative) | Prefer modern formats (`WebP`, `AVIF`) over heavy PNG/JPEG |
| `alt` | Fallback text for screen readers & broken images | Concise, functional description; `alt=""` for decorative images |
| `width` / `height` | Intrinsic pixel ratio hints | Always set to reserve space before download completes |
| `loading` | `"eager"` (default) vs `"lazy"` | Use `"lazy"` below the fold; **never** on the LCP hero image |
| `decoding` | `"sync"`, `"async"`, or `"auto"` | `"async"` lets decoding happen off the main paint path |
| `fetchpriority` | `"high"`, `"low"`, `"auto"` | `"high"` boosts the hero/LCP image in the network queue |

---

## Writing Effective `alt` Text

- **Informative images:** Describe meaning, not *"image of..."* or filenames.
- **Functional images:** Describe the **action** (e.g., `alt="Search"`).
- **Decorative images:** Set `alt=""` (empty, **not omitted**).
- **Complex diagrams:** Pair short `alt` with `<figcaption>` or surrounding prose.

---

## Preventing Cumulative Layout Shift (CLS)

Without `width` and `height`, browsers reserve `0×0` px until download finishes, jumping content downward ([Layout/Reflow](topic://t-1-11)). Intrinsic dimensions let browsers reserve the exact aspect ratio immediately—even with `max-width: 100%; height: auto;` ([Responsive Media](topic://t-5-22)).

---

## Interview Takeaways

- **`alt=""` vs missing `alt`:** `alt=""` marks an image as decorative and hides it from the accessibility tree; missing `alt` is an accessibility violation that causes screen readers to announce the image URL.
- **Why avoid `loading="lazy"` on above-the-fold images?** It delays fetching until layout discovers the image is in view, directly hurting **LCP (Largest Contentful Paint)**.
- **`<figure>` and `<figcaption>`** semantically bind an image (or code block/diagram) to its caption; use them whenever the caption explains the media.
- **For multiple resolutions or art direction**, upgrade `<img>` to [`<picture>`, `srcset`, and `sizes`](topic://t-3-8).', 'markdown', 'Accessible img markup with alt text best practices (decorative alt="" vs missing alt), explicit width/height for CLS prevention, figure/figcaption, loading=lazy vs LCP fetchpriority=high, and decoding.', 'gfg_aligned', NOW(), 1),
('t-3-8', 'c-3-3', 'Responsive Images (`picture`, `srcset` & `sizes`)', 'Intermediate', '## Overview

Sending a `2400px` desktop hero image to a `360px` phone wastes bandwidth and slows rendering. HTML5 solves responsive image delivery natively through **`srcset` + `sizes`** (resolution switching) and **`<picture>`** (art direction & modern format fallbacks).

---

## Resolution Switching (`srcset` + `sizes`)

Use `srcset` with **width descriptors (`w`)** when the *same* image is served at different sizes, and tell the browser how wide the image will render via `sizes`.

```html
<img
  src="/img/course-800.jpg"
  srcset="
    /img/course-400.jpg 400w,
    /img/course-800.jpg 800w,
    /img/course-1200.jpg 1200w
  "
  sizes="(max-width: 640px) 100vw, (max-width: 1024px) 50vw, 33vw"
  alt="Responsive web layout preview"
  width="800"
  height="500"
  loading="lazy"
/>
```

### How the Browser Chooses
1. Reads the matching CSS width from `sizes` (e.g., `50vw` on a `1000px` viewport = `500px`).
2. Multiplies by the device pixel ratio (DPR, e.g., `2×` Retina = `1000px` needed).
3. Picks the smallest `srcset` candidate that meets or exceeds `1000px` (`course-1200.jpg`).

For fixed-size icons or logos, use **pixel density descriptors (`1x`, `2x`)** instead of `sizes`:

```html
<img
  src="/img/logo-1x.png"
  srcset="/img/logo-1x.png 1x, /img/logo-2x.png 2x"
  alt="Buildora"
  width="140"
  height="36"
/>
```

---

## Art Direction & Format Fallbacks (`<picture>`)

Use `<picture>` when you need **different crops/aspect ratios** per breakpoint or **next-gen image formats** (`AVIF` → `WebP` → `JPEG` fallback).

```html
<picture>
  <!-- Modern format sources (first supported wins) -->
  <source type="image/avif" srcset="/img/hero.avif" />
  <source type="image/webp" srcset="/img/hero.webp" />

  <!-- Art direction: portrait crop on narrow mobile screens -->
  <source
    media="(max-width: 640px)"
    srcset="/img/hero-mobile.jpg"
    width="640"
    height="800"
  />

  <!-- Mandatory fallback <img> holds alt, loading, and styling -->
  <img
    src="/img/hero-desktop.jpg"
    alt="Buildora interactive coding workspace"
    width="1200"
    height="600"
  />
</picture>
```

---

## `srcset` + `sizes` vs `<picture>`

| Feature | `img` (`srcset` + `sizes`) | `<picture>` + `<source>` |
| :--- | :--- | :--- |
| **Primary Goal** | Resolution switching (bandwidth saving) | Art direction (different crop) & format fallbacks |
| **Who Decides?** | Browser picks best candidate using DPR & cache | Strict first-match rule on `type` and `media` |
| **Same Aspect Ratio?** | Yes (same image scaled) | Can serve totally different images/crops |
| **Fallback `<img>` Needed?** | It *is* the `<img>` | Yes—must always be the last child |

---

## Interview Takeaways

- **Why is `sizes` required with `w` descriptors?** During HTML parsing, the [preload scanner](topic://t-1-9) downloads images *before* CSS finishes loading—so without `sizes`, the browser assumes `100vw` and may over-download.
- **Order matters inside `<picture>`:** The browser picks the **first** `<source>` whose `media` and `type` match and ignores the rest—list `AVIF` before `WebP`, and narrower/specific `media` queries before broader ones.
- **Always style the inner `<img>`, not `<picture>`:** `<picture>` is merely a wrapper/selector; layout, `alt`, `loading`, and `object-fit` belong on the `<img>`.', 'markdown', 'Resolution switching using srcset width (w) descriptors and sizes, pixel density (1x/2x) descriptors, picture + source for art direction and AVIF/WebP format fallbacks, and preload scanner implications.', 'gfg_aligned', NOW(), 2),
('t-3-9', 'c-3-3', '`audio`, `video`, `track`, `iframe` & Inline `svg` Basics', 'Beginner', '## Overview

HTML5 eliminates legacy plugins by providing native **`<audio>`**, **`<video>`**, and **`<track>`** media elements, **`<iframe>`** for isolated document embedding, and **inline `<svg>`** for crisp, styleable vector graphics.

---

## Native `<video>`, `<audio>` & Accessible Captions (`<track>`)

```html
<video
  controls
  width="800"
  height="450"
  poster="/media/lesson-thumb.webp"
  preload="metadata"
>
  <source src="/media/lesson.webm" type="video/webm" />
  <source src="/media/lesson.mp4" type="video/mp4" />
  <track
    kind="captions"
    src="/media/lesson-en.vtt"
    srclang="en"
    label="English"
    default
  />
  Your browser does not support embedded HTML5 video.
</video>

<audio controls preload="none">
  <source src="/media/podcast.ogg" type="audio/ogg" />
  <source src="/media/podcast.mp3" type="audio/mpeg" />
  Your browser does not support HTML5 audio.
</audio>
```

### Key Media Attributes
- `controls` — native playback bar.
- `preload="none" | "metadata" | "auto"` — `"metadata"` fetches duration/dimensions only.
- `autoplay muted playsinline loop` — browsers block unmuted `autoplay`; `muted` allows silent loops.
- `<track>` — WebVTT captions/subtitles (`kind="captions" | "subtitles"`).

---

## Embedding Content (`<iframe>`)

```html
<iframe
  src="https://example.com/embed/demo"
  title="Interactive HTML5 demo"
  width="640"
  height="360"
  loading="lazy"
  sandbox="allow-scripts"
  referrerpolicy="no-referrer"
></iframe>
```

| Attribute | Effect |
| :--- | :--- |
| `title` | Required accessible name for screen readers |
| `sandbox` | Restricts scripts, forms, popups, and top navigation |
| `loading="lazy"` | Defers off-screen iframe loading |
| `referrerpolicy` | Limits URL info leaked to embedded origin |

> Target sites can block framing via `X-Frame-Options` or CSP `frame-ancestors` ([Same-Origin Policy](topic://t-1-15)).

---

## Inline `<svg>` Basics

Unlike raster images (`PNG`/`JPEG`), `<svg>` draws mathematically defined vectors that stay sharp at any zoom level and can be styled or animated with CSS/JS.

```html
<!-- Decorative icon: hide from screen readers -->
<svg
  width="24"
  height="24"
  viewBox="0 0 24 24"
  fill="none"
  stroke="currentColor"
  stroke-width="2"
  aria-hidden="true"
>
  <path d="M5 12h14M12 5l7 7-7 7" />
</svg>
```

---

## Inline `<svg>` vs `<img src="icon.svg">`

| Trait | Inline `<svg>` | `<img src="icon.svg">` |
| :--- | :--- | :--- |
| **CSS `color` / `currentColor`** | Full access | Cannot style internal paths |
| **JS / Hover interaction** | Individual shapes interactive | Treated as a single image |
| **Browser caching** | Not cached separately | Cached cleanly across pages |
| **DOM size** | Increases DOM nodes | Keeps DOM lightweight |

---

## Interview Takeaways

- **Why do muted videos autoplay while unmuted ones fail?** Browser autoplay policies protect users from unexpected audio until a user gesture occurs.
- **Always avoid combining `sandbox="allow-scripts allow-same-origin"` on untrusted content**—it allows the embedded page to remove its own `sandbox` attribute!
- **`viewBox` is the SVG coordinate system:** Changing `width`/`height` scales the vector cleanly while keeping proportions defined by `viewBox="minX minY width height"`.
- **Standalone informative SVGs** need `role="img"` and a `<title>` child (or `aria-label`); decorative icons next to text should use `aria-hidden="true"`.', 'markdown', 'Native HTML5 video/audio elements, autoplay muted policies, WebVTT track captions, secure sandboxed iframes, and inline SVG vs img src trade-offs including viewBox and accessibility.', 'gfg_aligned', NOW(), 3),
('t-3-10', 'c-3-4', 'Accessible Data Tables (`thead`, `tbody`, `tfoot`, `scope`, `rowspan`/`colspan`)', 'Beginner', '## Overview

HTML `<table>` elements exist strictly for **two-dimensional tabular data**—comparing records across rows and columns. Never use tables for page layout (use CSS Flexbox or Grid instead). Proper structural tags and `scope` attributes allow screen readers to announce the exact row and column header for every data cell.

---

## Complete Accessible Table Example

```html
<table>
  <caption>Frontend Bundle Budget (Production Build)</caption>
  <colgroup>
    <col />
    <col span="2" class="numeric" />
  </colgroup>
  <thead>
    <tr>
      <th scope="col">Asset Type</th>
      <th scope="col">Raw Size</th>
      <th scope="col">Gzipped</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">HTML Document</th>
      <td>14 KB</td>
      <td>4 KB</td>
    </tr>
    <tr>
      <th scope="row">CSS Stylesheet</th>
      <td>48 KB</td>
      <td>10 KB</td>
    </tr>
    <tr>
      <th scope="row">App Bundle (JS)</th>
      <td>160 KB</td>
      <td>52 KB</td>
    </tr>
  </tbody>
  <tfoot>
    <tr>
      <th scope="row">Total</th>
      <td>222 KB</td>
      <td>66 KB</td>
    </tr>
  </tfoot>
</table>
```

---

## Structural Elements Reference

| Element | Role | Accessibility / Layout Benefit |
| :--- | :--- | :--- |
| `<caption>` | Table title (first child of `<table>`) | Gives screen-reader users an instant summary before entering cells |
| `<thead>` | Column header group | Repeats automatically at the top of printed pages; aids sticky CSS headers |
| `<tbody>` | Main data rows (multiple allowed) | Separates core dataset from headers and summaries |
| `<tfoot>` | Totals / summary rows | Semantically marks aggregate footer rows |
| `<th scope="col">` | Column header cell | Associates cells below it with that column heading |
| `<th scope="row">` | Row header cell | Associates cells across the row with that record label |
| `<td>` | Standard data cell | Holds actual row/column intersection values |

---

## Spanning Cells (`colspan` & `rowspan`)

Use `colspan` to merge horizontally across columns and `rowspan` to merge vertically across rows:

```html
<table>
  <thead>
    <tr>
      <th rowspan="2" scope="col">Track</th>
      <th colspan="2" scope="colgroup">Duration</th>
    </tr>
    <tr>
      <th scope="col">Core</th>
      <th scope="col">Projects</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Frontend</th>
      <td>6 weeks</td>
      <td>3 weeks</td>
    </tr>
  </tbody>
</table>
```

- When a header spans multiple columns, pair it with `scope="colgroup"` (or `scope="rowgroup"` for vertical row groups).
- For highly complex irregular grids where `scope` is ambiguous, assign unique `id`s on `<th>` cells and reference them via the `headers="col-id row-id"` attribute on `<td>`.

---

## Interview Takeaways

- **Why `scope` instead of just `<b>` or styled `<td>`?** Screen readers announce *"App Bundle (JS), Gzipped: 52 KB"* as users navigate cell-by-cell with arrow keys—without `<th scope="...">`, data cells become meaningless isolated numbers.
- **`<tfoot>` placement:** In modern HTML5, `<tfoot>` goes **after `<tbody>`** (matching visual reading order).
- **Responsive tables on mobile:** Wrap `<table>` in a horizontally scrollable container (`overflow-x: auto`) rather than breaking table semantics into generic `<div>` blocks.
- **For simple key-value lists**, prefer [`<dl>`](topic://t-3-5) over a two-column table.', 'markdown', 'Semantic data tables using caption, colgroup, thead, tbody, tfoot, th scope (col/row/colgroup), rowspan/colspan merging, headers attribute for complex grids, and responsive scroll wrappers.', 'gfg_aligned', NOW(), 1),
('t-3-11', 'c-3-4', 'Form Structure (`action`, `method`, `enctype`, `label`, `fieldset`, `legend`)', 'Beginner', '## Overview

The `<form>` element collects user input and submits it to a server endpoint (or JavaScript handler). Clean form markup specifies **where** and **how** data is sent (`action`, `method`, `enctype`), pairs every control with an accessible **`<label>`**, and groups related fields with **`<fieldset>`** and **`<legend>`**.

---

## Complete Accessible Form Structure

```html
<form action="/api/profile" method="post" enctype="multipart/form-data">
  <fieldset>
    <legend>Account Details</legend>

    <div>
      <label for="full-name">Full Name</label>
      <input
        id="full-name"
        name="fullName"
        type="text"
        autocomplete="name"
        required
      />
    </div>

    <div>
      <label for="email">Email Address</label>
      <input
        id="email"
        name="email"
        type="email"
        autocomplete="email"
        required
      />
    </div>

    <div>
      <label for="avatar">Profile Picture</label>
      <input id="avatar" name="avatar" type="file" accept="image/*" />
    </div>
  </fieldset>

  <fieldset>
    <legend>Notification Preference</legend>
    <label>
      <input type="radio" name="notify" value="email" checked />
      Email
    </label>
    <label>
      <input type="radio" name="notify" value="none" />
      None
    </label>
  </fieldset>

  <button type="submit">Save Profile</button>
</form>
```

---

## `method` & `enctype` Reference

| `method` | Where Data Goes | Best Use Case |
| :--- | :--- | :--- |
| **`get`** | URL query string (`?q=html&page=2`) | Search, filters, bookmarkable reads ([HTTP GET](topic://t-1-6)) |
| **`post`** | HTTP request body | Login, signup, mutations, creating records, file uploads |

| `enctype` (for `POST`) | Format | When Required |
| :--- | :--- | :--- |
| `application/x-www-form-urlencoded` | Key-value URL-encoded pairs | Default for standard text forms |
| `multipart/form-data` | Boundary-separated binary chunks | **Mandatory** for `<input type="file">` uploads |
| `text/plain` | Unencoded raw text | Debugging only (never for production APIs) |

---

## Why `name`, `<label>`, and `<fieldset>` Matter

- **`name`:** Controls without `name` are omitted from the submitted payload.
- **`<label for="id">`:** Expands click area and announces the field name to screen readers (preferred over wrapping).
- **`<fieldset>` + `<legend>`:** Groups related fields (like radios) so screen readers read the group prompt aloud.
- **`autocomplete`:** Tokens like `email`, `current-password`, and `new-password` enable safe autofill.

---

## Interview Takeaways

- **`id` vs `name`:** `id` targets the DOM element; `name` is the **payload key** sent to the server.
- **Missing `enctype="multipart/form-data"`:** Sends only the filename instead of file bytes.
- **Avoid `method="get"` for secrets:** Query strings leak into history, logs, and `Referer` headers.
- **JS submission:** Listen to `submit` on `<form>` and call `event.preventDefault()` ([DOM Events](topic://t-8-8)).', 'markdown', 'HTML form attributes (action, GET vs POST method, multipart/form-data enctype for uploads), id vs name, explicit label pairings, fieldset/legend grouping, autocomplete tokens, and submit interception.', 'gfg_aligned', NOW(), 2),
('t-3-12', 'c-3-4', 'Input Types, `select`, `textarea`, `datalist` & `button`', 'Beginner', '## Overview

HTML5 expanded form controls with semantic input types, mobile keyboard hints, searchable dropdown hints (`<datalist>`), multi-line text inputs (`<textarea>`), and unambiguous `<button>` types—reducing custom JavaScript while improving mobile usability.

---

## Common HTML5 Input Types

| `type` | Built-In Behavior / UI | Mobile Keyboard Hint |
| :--- | :--- | :--- |
| `text` | Single-line text (default) | Standard |
| `email` | Email syntax check | `@` and `.` |
| `password` | Masked characters | Standard |
| `url` | Requires URL scheme | `/` and `.com` |
| `tel` | Phone number | Dial pad |
| `number` | Numeric (`min`/`max`/`step`) | Numeric |
| `range` | Draggable slider | Slider |
| `date` / `time` | Native date/time picker | OS picker |
| `search` | Clear (`×`) button | Search key |
| `checkbox` / `radio` | Multi / single selection | Native toggle |
| `file` | File chooser (`accept`, `multiple`) | File/camera |
| `hidden` | Invisible submitted value | None |

> Use `type="text" inputmode="numeric"` for OTPs/ZIP codes so leading zeros stay intact.

---

## `<select>`, `<textarea>`, `<datalist>` & `<button>`

```html
<form action="/apply" method="post">
  <!-- Dropdown with option groups -->
  <label for="role">Target Role</label>
  <select id="role" name="role" required>
    <option value="">Select a role…</option>
    <optgroup label="Engineering">
      <option value="frontend">Frontend Engineer</option>
      <option value="fullstack">Full-Stack Engineer</option>
    </optgroup>
    <optgroup label="Design">
      <option value="uiux">UI/UX Designer</option>
    </optgroup>
  </select>

  <!-- Free text with autocomplete suggestions -->
  <label for="city">City</label>
  <input id="city" name="city" list="city-options" />
  <datalist id="city-options">
    <option value="Bengaluru"></option>
    <option value="Hyderabad"></option>
    <option value="Pune"></option>
  </datalist>

  <!-- Multi-line text input (avoid stray spaces between tags!) -->
  <label for="bio">Short Bio</label>
  <textarea id="bio" name="bio" rows="4" maxlength="300"></textarea>

  <!-- Always declare explicit button type -->
  <button type="button" id="preview-btn">Preview</button>
  <button type="reset">Clear</button>
  <button type="submit">Submit Application</button>
</form>
```

---

## `<select>` vs `<datalist>`

| Feature | `<select>` | `<input>` + `<datalist>` |
| :--- | :--- | :--- |
| **Custom user values allowed?** | No (fixed list only) | Yes (suggestions + free typing) |
| **Search/filter while typing?** | Minimal type-ahead | Built-in filtering dropdown |
| **Styling consistency** | Customizable with modern CSS/appearance | Native OS popup (limited styling) |

---

## Interview Takeaways

- **Default `<button>` trap:** Inside a `<form>`, a `<button>` with no `type` defaults to **`type="submit"`**. Always write `type="button"` on non-submit actions (like modal toggles or "Add row") to prevent accidental page reloads.
- **`disabled` vs `readonly`:** Both block editing, **but** a `disabled` control is skipped from Tab order *and* **omitted from form submission**, whereas `readonly` stays focusable and *is* submitted.
- **`<textarea>` uses its inner text as initial value**, not a `value` attribute—avoid accidental whitespace/newlines between `<textarea>` and `</textarea>`.
- **Never use `placeholder` as a substitute for `<label>`:** Placeholders disappear when typing and often fail color-contrast checks.', 'markdown', 'Semantic HTML5 input types and mobile inputmode hints, select/optgroup vs datalist, textarea inner text defaults, disabled vs readonly semantics, and explicit button types.', 'gfg_aligned', NOW(), 3),
('t-3-13', 'c-3-4', 'Native HTML5 Validation (`required`, `pattern`, `min`/`max`, Constraint API)', 'Intermediate', '## Overview

HTML5 includes a built-in **Constraint Validation API** that validates form inputs natively before submission—no heavy regex libraries required for common rules. Remember: client-side validation improves **UX**; **server-side validation** is always mandatory for security.

---

## Declarative HTML5 Validation Attributes

| Attribute | Applies To | Constraint Enforced |
| :--- | :--- | :--- |
| `required` | Text, select, checkbox, radio, file | Field cannot be empty / unchecked |
| `minlength` / `maxlength` | Text-like inputs, `textarea` | Character count bounds |
| `min` / `max` / `step` | `number`, `range`, `date`, `time` | Value bounds and allowed increments |
| `pattern` | Text, email, url, tel, password | Anchored RegExp match (`^(?:...)$`) |
| `type="email"` / `"url"` | Email / URL inputs | Native syntax check |
| `novalidate` | `<form>` | Disables browser popups so custom accessible JS UI handles errors |

```html
<form id="signup-form" novalidate>
  <label for="username">Username</label>
  <input
    id="username"
    name="username"
    type="text"
    required
    minlength="3"
    maxlength="20"
    pattern="[a-zA-Z0-9_]+"
    aria-describedby="username-error"
  />
  <p id="username-error" class="error" aria-live="polite"></p>

  <label for="age">Age</label>
  <input id="age" name="age" type="number" min="18" max="120" required />

  <button type="submit">Create Account</button>
</form>
```

---

## JavaScript Constraint Validation API

You can inspect browser validity state and set custom messages (such as matching passwords) cleanly in JS:

```javascript
const form = document.getElementById(''signup-form'');
const username = document.getElementById(''username'');
const errorEl = document.getElementById(''username-error'');

form.addEventListener(''submit'', (event) => {
  // Custom domain rule beyond declarative attributes
  if (username.value.toLowerCase() === ''admin'') {
    username.setCustomValidity(''The username "admin" is reserved.'');
  } else {
    username.setCustomValidity(''''); // MUST reset when valid!
  }

  if (!form.checkValidity()) {
    event.preventDefault();
    username.setAttribute(''aria-invalid'', ''true'');
    errorEl.textContent = username.validationMessage;
    username.focus();
  } else {
    username.removeAttribute(''aria-invalid'');
    errorEl.textContent = '''';
  }
});
```

### Key `element.validity` Flags
- `valid` — passes all constraints.
- `valueMissing` (`required`), `typeMismatch` (`email`/`url`), `patternMismatch` (`pattern`).
- `tooShort` / `tooLong` (`minlength`/`maxlength`), `rangeUnderflow` / `rangeOverflow` (`min`/`max`).
- `customError` — set via `setCustomValidity(...)`.

---

## Accessible Styling & Feedback

Use CSS `:user-invalid` (avoids flashing red before user interaction), set `aria-invalid="true"`, and link error text with `aria-describedby` ([Accessible Inline Validation](topic://t-12-6)).

---

## Interview Takeaways

- **Reset `setCustomValidity('''')`:** A non-empty custom message keeps the field permanently invalid until cleared.
- **`checkValidity()` vs `reportValidity()`:** Both return a boolean; `reportValidity()` also displays the browser''s native tooltip and focuses the first invalid control.
- **Server-side validation is mandatory:** HTML rules are easily bypassed via DevTools or `curl`.
- **`pattern` is implicitly anchored** (`^(?:...)$`)—the entire string must match.', 'markdown', 'Declarative HTML5 validation attributes, anchored pattern regexes, novalidate with Constraint Validation API (checkValidity, reportValidity, setCustomValidity, ValidityState), :user-invalid styling, and server-side security.', 'gfg_aligned', NOW(), 4),
('t-3-14', 'c-3-5', 'Semantic Landmarks (`header`, `nav`, `main`, `section`, `article`, `aside`, `footer`)', 'Beginner', '## Overview

Semantic HTML5 replaces anonymous `<div>` soup with meaningful **landmark and content-sectioning elements**. Screen readers build a landmark navigation menu from these tags, search engines understand page structure better, and code becomes self-documenting.

---

## Semantic Page Skeleton

```html
<body>
  <header>
    <a href="/">Buildora</a>
    <nav aria-label="Primary navigation">
      <ul>
        <li><a href="/courses">Courses</a></li>
        <li><a href="/docs">Docs</a></li>
      </ul>
    </nav>
  </header>

  <main id="main-content">
    <article>
      <header>
        <h1>Understanding Semantic Landmarks</h1>
        <p>Published <time datetime="2026-12-27">Dec 27, 2026</time></p>
      </header>

      <section aria-labelledby="why-heading">
        <h2 id="why-heading">Why Semantics Matter</h2>
        <p>Assistive technology jumps directly between landmark regions.</p>
      </section>
    </article>

    <aside aria-label="Related articles">
      <h2>Further Reading</h2>
      <ul>
        <li><a href="/a11y/aria">ARIA First Rules</a></li>
      </ul>
    </aside>
  </main>

  <footer>
    <p>&copy; 2026 Buildora</p>
  </footer>
</body>
```

---

## Landmark Element Comparison

| Element | Implicit ARIA Role | Meaning & Usage Rule |
| :--- | :--- | :--- |
| `<header>` | `banner` (when top-level) | Introductory masthead or article/section header |
| `<nav>` | `navigation` | Major navigation link blocks (use `aria-label` when >1 `<nav>`) |
| `<main>` | `main` | Primary unique page content (**one visible `<main>` per page**) |
| `<article>` | `article` | Self-contained, syndicatable content (blog post, card, comment) |
| `<section>` | `region` (only if labeled) | Thematic grouping, almost always paired with a heading |
| `<aside>` | `complementary` | Tangentially related content (sidebar, callout, ads) |
| `<footer>` | `contentinfo` (when top-level) | Copyright, contact, legal links, or article meta footer |

---

## `<article>` vs `<section>` vs `<div>`

- **Can it stand alone in an RSS feed or another site?** → **`<article>`**.
- **Is it a thematic chapter/group inside a larger document (with a heading)?** → **`<section>`**.
- **Is it purely for CSS layout/styling (flexbox wrapper, grid container) with zero meaning?** → **`<div>`**.

> `<header>` and `<footer>` only act as page-level `banner` / `contentinfo` landmarks when placed as direct children of `<body>` (not nested inside `<article>`, `<section>`, or `<main>`).

---

## Interview Takeaways

- **Why avoid `div` soup?** Screen-reader users can press shortcuts (like `D` in NVDA or Rotor in VoiceOver) to jump straight to `main`, `navigation`, or `complementary` landmarks—`<div>` hides all of that structure.
- **Multiple `<nav>` elements must be distinguished** with `aria-label="Primary"`, `aria-label="Breadcrumb"`, or `aria-label="Footer"` so users know which menu they''re entering.
- **`<section>` without a heading or `aria-label`/`aria-labelledby`** is **not** exposed as a landmark region—it degrades to a generic wrapper.
- **SEO & Reader Modes:** Browsers'' Reader View and search crawlers prioritize text inside `<main>` and `<article>` while deprioritizing `<nav>` and `<footer>` boilerplate.', 'markdown', 'HTML5 landmark roles (banner, navigation, main, article, region, complementary, contentinfo), article vs section vs div decision rules, labeling multiple nav elements, and screen-reader landmark navigation.', 'gfg_aligned', NOW(), 1),
('t-3-15', 'c-3-5', 'Keyboard Navigation, Tab Order & Skip-to-Content Links', 'Intermediate', '## Overview

Millions of users navigate the web using **only a keyboard** (`Tab`, `Shift+Tab`, `Enter`, `Space`, `Arrow` keys, and `Escape`)—including screen-reader users, people with motor impairments, and power users. Clean **DOM tab order**, visible **focus indicators**, and **skip links** make keyboard navigation effortless.

---

## Skip-to-Content Link Pattern

Pages with large navbars force keyboard users to press `Tab` through dozens of links on every page load. A **skip link** placed as the very first focusable element solves this cleanly:

```html
<body>
  <a href="#main-content" class="skip-link">Skip to main content</a>

  <header>
    <nav aria-label="Primary">
      <!-- many navigation links -->
    </nav>
  </header>

  <main id="main-content" tabindex="-1">
    <h1>Dashboard</h1>
    <p>Primary content begins here.</p>
  </main>
</body>
```

```css
.skip-link {
  position: absolute;
  top: -100%;
  left: 1rem;
  z-index: 1000;
  padding: 0.75rem 1rem;
  background: #0f172a;
  color: #ffffff;
}

.skip-link:focus {
  top: 1rem; /* Revealed visually only when keyboard-focused */
}
```

> Setting `tabindex="-1"` on `<main>` ensures Safari/older browsers actually move keyboard focus to the landmark—not just scroll visually.

---

## Understanding `tabindex` Values

| Value | Focusable via `Tab`? | Focusable via JS `.focus()`? | Recommendation |
| :--- | :--- | :--- | :--- |
| **Native controls** (`a[href]`, `button`, `input`, `select`, `textarea`) | Yes (natural DOM order) | Yes | **Best option**—free Enter/Space handling |
| `tabindex="0"` | Yes (in DOM order) | Yes | Custom interactive widgets (paired with ARIA & key handlers) |
| `tabindex="-1"` | No (skipped by `Tab`) | Yes | Programmatic focus targets (skip link destination, modals, error summaries) |
| `tabindex="1+"` (positive) | Yes (forced before `0`) | Yes | **Anti-pattern**—breaks natural DOM reading order |

---

## Focus Styling & Keyboard Interaction Rules

- **Never write `outline: none` without a replacement!** Removing the focus ring leaves keyboard users completely blind to where they are. Use [`:focus-visible`](topic://t-5-22) so focus rings appear for keyboard navigation without distracting mouse clicks:

```css
:focus-visible {
  outline: 3px solid #38bdf8;
  outline-offset: 2px;
}
```

- **Avoid `display: none` or `visibility: hidden` on the skip link**—both remove it from the Tab order entirely.
- **Keep DOM order aligned with visual order:** Reordering items aggressively with CSS `order` or `flex-direction: row-reverse` causes focus to jump unpredictably across the screen.
- **For custom modals**, trap focus inside while open and restore focus to the trigger button on close—or prefer the native [`<dialog>` element](topic://t-3-17), which handles this automatically.

---

## Interview Takeaways

- **Why is positive `tabindex` (`tabindex="2"`) considered harmful?** It creates two separate tab lists—positive values first, then everything else—so adding one new component breaks the entire page''s keyboard order.
- **`<div onclick="...">` fails keyboard accessibility:** It isn''t focusable and ignores `Enter`/`Space`. Always use `<button>` or `<a>`.
- **`tabindex="-1"` vs `disabled`:** `tabindex="-1"` skips Tab navigation while remaining clickable and JS-focusable; `disabled` completely blocks interaction and focus.
- **Related reading:** [ARIA Roles & States](topic://t-3-16) and [Modals & Focus Accessibility](topic://t-14-6).', 'markdown', 'Skip-to-main-content link implementation with main tabindex=-1, tabindex=0 vs -1 vs positive anti-pattern, visible :focus-visible rings, DOM vs visual order, and keyboard accessibility pitfalls.', 'gfg_aligned', NOW(), 2),
('t-3-16', 'c-3-5', 'ARIA Roles, States & Properties (Native HTML First)', 'Intermediate', '## Overview

**WAI-ARIA** (Accessible Rich Internet Applications) supplies **roles, states, and properties** to the browser''s accessibility tree when native HTML alone cannot describe a complex widget (like tabs, comboboxes, or live toast alerts). The golden rule: **No ARIA is better than bad ARIA.**

---

## The First Rule of ARIA: Native HTML First

Always choose a semantic HTML element before reaching for `role=""`. Native elements give you keyboard support, focus management, and accessibility tree mappings for free.

| Don''t Write (Fragile) | Write Instead (Native) |
| :--- | :--- |
| `<div role="button" tabindex="0">Save</div>` | `<button type="button">Save</button>` |
| `<span role="link" onclick="...">Docs</span>` | `<a href="/docs">Docs</a>` |
| `<div role="heading" aria-level="2">FAQ</div>` | `<h2>FAQ</h2>` |
| `<div role="main">...</div>` | `<main>...</main>` |

---

## Core ARIA Categories

1. **Roles** — *What* it is (`dialog`, `alert`, `tablist`, `tab`, `tabpanel`).
2. **Properties** — Relationships (`aria-label`, `aria-labelledby`, `aria-describedby`, `aria-controls`).
3. **States** — Dynamic JS flags (`aria-expanded`, `aria-selected`, `aria-checked`, `aria-invalid`, `aria-current`).

```html
<!-- Accessible icon-only button -->
<button type="button" aria-label="Close navigation menu">
  <svg width="20" height="20" viewBox="0 0 24 24" aria-hidden="true">
    <path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" />
  </svg>
</button>

<!-- Disclosure toggle communicating expanded state -->
<button
  type="button"
  aria-expanded="false"
  aria-controls="filter-panel"
>
  Filters
</button>
<div id="filter-panel" hidden>
  <!-- filter controls -->
</div>

<!-- Dynamic status announcement (screen reader reads without moving focus) -->
<div role="status" aria-live="polite">
  Saved 3 changes.
</div>
```

---

## Key Comparison: Naming & Live Regions

| Attribute | Behavior / Precedence | Use Case |
| :--- | :--- | :--- |
| `aria-labelledby="id"` | References visible text element(s) (**highest priority**) | Card/dialog titles, sections with visible headings |
| `aria-label="..."` | Hidden accessible name string | Icon-only buttons, duplicate `<nav>` landmarks |
| `aria-describedby="id"` | Adds extra hint/error read *after* the name | Form helper text, [validation errors](topic://t-3-13) |
| `aria-live="polite"` | Announces updates when screen reader is idle | Search counts, "Saved!" toast notifications |
| `aria-live="assertive"` | Interrupts current speech immediately | Urgent errors, session expiry warnings |

---

## Critical Pitfalls

- **ARIA changes semantics, NOT behavior.** `role="button"` on a `<div>` does not add Tab focus or `Enter`/`Space` keys.
- **Never put `aria-hidden="true"` on focusable elements** or their ancestors.
- **Avoid redundant roles** (`<nav role="navigation">`, `<button role="button">`).
- Use `aria-current="page"` for the active nav link.

---

## Interview Takeaways

- **Accessible name order:** `aria-labelledby` > `aria-label` > native label (`<label>`, visible text, `alt`).
- **Accessibility Tree:** Built from DOM + ARIA and read by screen readers.
- **`role="alert"` vs `role="status"`:** `alert` = `assertive` (interrupts); `status` = `polite` (waits until idle).
- **Prefer native primitives** like [`<dialog>` and `<details>`](topic://t-3-17) over hand-rolled ARIA widgets.', 'markdown', 'First rule of ARIA (native HTML first), roles vs properties vs states, accessible name precedence (aria-labelledby > aria-label > native), polite vs assertive live regions, and common ARIA mistakes.', 'gfg_aligned', NOW(), 3),
('t-3-17', 'c-3-5', 'Native Interactive Primitives (`dialog`, `details`/`summary` & `template`)', 'Intermediate', '## Overview

HTML5 provides native interactive primitives—**`<dialog>`**, **`<details>`/`<summary>`**, and **`<template>`**—that replace custom modal, accordion, and DOM-cloning scripts with built-in keyboard accessibility and top-layer rendering.

---

## Native Modal & Non-Modal Dialogs (`<dialog>`)

Calling `.showModal()` promotes `<dialog>` to the browser''s **top layer** (immune to parent `z-index` or `overflow: hidden` bugs), adds a styleable `::backdrop`, traps focus inside, closes on `Escape`, and restores focus on close.

```html
<button id="open-modal" type="button">Delete Account</button>

<dialog id="confirm-dialog" aria-labelledby="dialog-title">
  <h2 id="dialog-title">Confirm Deletion</h2>
  <form method="dialog">
    <button value="cancel">Cancel</button>
    <button value="confirm">Confirm</button>
  </form>
</dialog>

<script>
  const dialog = document.getElementById(''confirm-dialog'');
  open-modal.addEventListener(''click'', () => dialog.showModal());
  dialog.addEventListener(''close'', () => console.log(dialog.returnValue));
</script>
```

> Using `<form method="dialog">` closes the dialog cleanly without an HTTP request and sets `dialog.returnValue` to the clicked button''s `value`.

---

## Zero-JS Accordions (`<details>` & `<summary>`)

```html
<details name="faq" open>
  <summary>Do I need JavaScript for this accordion?</summary>
  <p>No—browsers handle toggle clicks, Enter/Space keys, and screen-reader state.</p>
</details>

<details name="faq">
  <summary>How does the shared name attribute help?</summary>
  <p>Matching <code>name="faq"</code> turns the group into an exclusive accordion.</p>
</details>
```

- Always place `<summary>` as the **first child** of `<details>`.
- Listen to the `toggle` event in JS if you need analytics or lazy content loading.

---

## Inert Blueprints (`<template>`)

Content inside `<template>` is **parsed and validated** by the browser, yet remains **inert**—it does not render, run `<script>` tags, or fetch `<img>` URLs until explicitly cloned into the live DOM.

```html
<template id="card-tpl">
  <article class="card">
    <h3 class="card-title"></h3>
    <p class="card-body"></p>
  </article>
</template>

<div id="feed"></div>

<script>
  const tpl = document.getElementById(''card-tpl'');
  const clone = tpl.content.cloneNode(true);
  clone.querySelector(''.card-title'').textContent = ''Semantic HTML5'';
  clone.querySelector(''.card-body'').textContent = ''Safe, fast DOM templating.'';
  document.getElementById(''feed'').appendChild(clone);
</script>
```

---

## Primitive Comparison

| Element | Replaces | Native Advantage |
| :--- | :--- | :--- |
| `<dialog>` | Custom JS modal | Top-layer `::backdrop`, Escape key, focus trap & return |
| `<details>`/`<summary>` | Custom accordion | Zero-JS toggle, keyboard & `aria-expanded` state |
| `<template>` | Hidden HTML strings | Inert fragment cloning with safe [`textContent`](topic://t-8-6) |

---

## Interview Takeaways

- **`show()` vs `showModal()`:** `show()` is non-modal (no backdrop); `showModal()` uses the top layer, traps focus, and handles `Escape`.
- **Why `<template>` beats hidden `<div>`s:** `display: none` still executes scripts and fetches images; `<template>` stays inert until `tpl.content.cloneNode(true)`.
- **Exclusive accordions:** Matching `name` on sibling `<details>` closes others automatically.
- **SPA alternative:** For React portals, see [Modals, Portals & Focus Accessibility](topic://t-14-6).', 'markdown', 'Native <dialog> (show vs showModal, ::backdrop, form method=dialog, returnValue), zero-JS <details>/<summary> exclusive accordions via name, and inert <template> cloning with cloneNode.', 'gfg_aligned', NOW(), 4),
('t-5-1', 'c-5-1', 'Inline, Internal & External CSS Architecture', 'Beginner', '## Overview

CSS (Cascading Style Sheets) separates visual presentation from [HTML structure](topic://t-3-1). There are three ways to attach CSS to an HTML document—**Inline**, **Internal (`<style>`)**, and **External (`<link>`)**—and choosing the right architecture directly impacts maintainability, caching, and the [Critical Rendering Path](topic://t-1-12).

```text
External Stylesheet  ──►  Cached across pages, reusable, cleanest separation
Internal <style>     ──►  Single-page overrides or critical above-the-fold CSS
Inline style="..."   ──►  Highest author specificity; avoid except dynamic JS values
```

---

## Comparison of the Three Attachment Methods

| Method | Location | Scope | Caching | Specificity | Best Use Case |
| --- | --- | --- | --- | --- | --- |
| **External** | `.css` via `<link rel="stylesheet">` | Multi-page | Cached | Normal | Production apps |
| **Internal** | `<style>` in `<head>` | Single page | Not shared | Normal | Critical CSS, emails |
| **Inline** | `style=""` attribute | One node | None | `1,0,0,0`* | Dynamic JS values |

*\*Only overridden by `!important` declarations (see [Cascade, Inheritance & Specificity](topic://t-5-3)).*

---

## Practical Examples

### External CSS (Recommended Default)

```html
<head>
  <link rel="stylesheet" href="/css/reset.css">
  <link rel="stylesheet" href="/css/tokens.css">
  <link rel="stylesheet" href="/css/components.css">
</head>
```

### Internal & Inline CSS

```html
<style>
  .alert { padding: 0.75rem 1rem; border-radius: 6px; }
</style>

<!-- Acceptable inline use: dynamic runtime percentage -->
<div class="progress-bar" style="width: 68%;"></div>
```

---

## Organizing External CSS Architecture

As projects grow beyond one stylesheet, split CSS predictably so later layers override earlier ones cleanly:

```text
styles/
├── 01-reset.css       # Box-sizing reset & normalized defaults
├── 02-tokens.css      # :root custom properties (colors, spacing, type)
├── 03-layout.css      # Page grid, containers, header/footer
├── 04-components.css  # Buttons, cards, modals, badges
└── 05-utilities.css   # Single-purpose helpers (.sr-only, .text-muted)
```

Modern CSS also supports `@layer` to lock this cascade order explicitly regardless of import timing.

### Why Avoid `@import` Inside CSS?

Using `@import url("tokens.css");` inside another `.css` file forces the browser to download and parse the parent stylesheet before discovering the child stylesheet, creating **serial request waterfalls** that delay [CSSOM construction](topic://t-1-9). Always prefer parallel `<link rel="stylesheet">` tags (or a bundler like [Vite](topic://t-1-20)).

---

## Interview Takeaways

- **Why is external CSS preferred in production?** Browsers cache the `.css` file once across every route, teams maintain one source of truth, and HTML payloads stay small and readable.
- **Does CSS block rendering?** Yes—browsers delay painting until external CSS finishes downloading and builds the CSSOM to prevent a Flash of Unstyled Content (FOUC).
- **When is internal `<style>` actually good in production?** Inlining small **critical CSS** for above-the-fold content eliminates an extra network round trip on initial paint, while non-critical stylesheets load asynchronously.
- **Next topic:** [Simple, Combinator, Attribute, Pseudo-Class & Pseudo-Element Selectors](topic://t-5-2).', 'markdown', 'Comparison of inline, internal (<style>), and external (<link>) CSS attachment methods, caching and specificity trade-offs, modular stylesheet ordering, @layer hint, and why CSS @import waterfalls hurt rendering performance.', 'gfg_aligned', NOW(), 1),
('t-5-2', 'c-5-1', 'Simple, Combinator, Attribute, Pseudo-Class & Pseudo-Element Selectors', 'Beginner', '## Overview

CSS selectors target exact DOM nodes so you can apply styles cleanly without cluttering HTML with extra classes. Mastering all five selector families—**Simple**, **Combinator**, **Attribute**, **Pseudo-Class**, and **Pseudo-Element**—is essential for writing lean stylesheets and calculating [specificity](topic://t-5-3) accurately.

```text
Browser Selector Matching:  RIGHT  ◄──  LEFT
Example: nav ul li a  ==>  find <a>, check parent <li>, check ancestor <ul>, check <nav>
```

---

## Core Selector Families

| Family | Syntax Examples | Matches |
| --- | --- | --- |
| **Simple** | `p`, `.card`, `#hero`, `*` | Element tag, class, unique ID, or every element |
| **Grouping** | `h1, h2, h3` | Multiple selectors sharing declarations |
| **Combinator** | `A B`, `A > B`, `A + B`, `A ~ B` | Relationships between elements in the DOM tree |
| **Attribute** | `[type="email"]`, `[href^="https"]` | Presence or pattern match on HTML attributes |
| **Pseudo-Class** | `:hover`, `:focus-visible`, `:nth-child(2n)`, `:is()` | Element state, tree position, or logical match |
| **Pseudo-Element** | `::before`, `::after`, `::placeholder`, `::selection` | Virtual sub-part or generated box inside an element |

---

## Combinators & Attribute Selectors

```css
.nav a { color: inherit; }                        /* Descendant */
.menu > li { display: inline-block; }             /* Direct child */
h2 + p { margin-top: 0.25rem; }                   /* Adjacent sibling */
h2 ~ p { color: #334155; }                        /* General sibling */

input[type="email"] { border-color: #2563eb; }    /* Exact attr */
a[href$=".pdf"]::after { content: " (PDF)"; }     /* Ends with */
[class*="btn-"] { cursor: pointer; }              /* Substring */
a[href^="mailto:"] { font-style: italic; }        /* Starts with */
```

---

## Pseudo-Classes vs Pseudo-Elements

```css
/* Pseudo-classes (:): state, position, logic */
.btn:hover { background: #1d4ed8; }
tr:nth-child(even) { background: #f8fafc; }
.card:has(img) { display: grid; }                 /* Parent selector */
:is(h1, h2, h3) { line-height: 1.2; }             /* Highest arg specificity */
:where(h1, h2, h3) { margin-block: 0; }           /* Zero specificity */

/* Pseudo-elements (::): virtual sub-boxes */
.required::after { content: " *"; color: #dc2626; }
input::placeholder { color: #94a3b8; }
```

Pseudo-elements `::before`/`::after` do **not** exist in the DOM, yet appear in the [Render Tree](topic://t-1-10) when `content` is set (even `""`).

---

## `:nth-child()` vs `:nth-of-type()`

- `p:nth-child(2)` matches only if the 2nd child of the parent **is** a `<p>`.
- `p:nth-of-type(2)` skips other tags and matches the 2nd `<p>` sibling.

---

## Interview Takeaways

- **Single colon `:` vs double colon `::`:** Pseudo-classes (`:`) represent states/positions; pseudo-elements (`::`) style virtual sub-parts. CSS3 uses `::` to distinguish them clearly.
- **How does `:where()` differ from `:is()`?** Both group selectors cleanly, but `:where()` always adds **zero** specificity, while `:is()` takes the specificity of its most specific argument.
- **Do browsers match selectors left-to-right or right-to-left?** Right-to-left, so overly deep descendant chains like `.page .main .list li a` waste matching work and bloat specificity.
- **Next topic:** [Cascade, Inheritance & Specificity Calculation](topic://t-5-3).', 'markdown', 'Right-to-left selector matching, all CSS selector families (simple, grouping, combinators, attribute matching, pseudo-classes including :is()/:where()/:has(), pseudo-elements ::before/::after), and :nth-child vs :nth-of-type.', 'gfg_aligned', NOW(), 2),
('t-5-3', 'c-5-1', 'Cascade, Inheritance & Specificity Calculation', 'Intermediate', '## Overview

When multiple CSS rules target the same element and property, the browser resolves the winner deterministically using the **Cascade** algorithm—combining **Origin & Importance**, **Cascade Layers (`@layer`)**, **Specificity**, and **Source Order**—while **Inheritance** supplies values for properties left unset.

```text
Conflict Resolution Order (Highest ──► Lowest Priority):
1. Origin + !important  (User-Agent !important > User !important > Author !important)
2. Normal Origin        (Author > User > User-Agent browser defaults)
3. Cascade Layer        (Unlayered author styles beat @layer; later @layer beats earlier)
4. Specificity Tuple    (Inline, ID, Class/Attr/Pseudo-Class, Type/Pseudo-Element)
5. Source Order         (Last rule parsed wins on an exact tie)
```

---

## Specificity Scoring System `(a, b, c, d)`

Specificity is compared **column-by-column** from left to right—it never carries over (eleven classes `(0,0,11,0)` still lose to one ID `(0,1,0,0)`).

| Selector | `(Inline, ID, Class/Attr/:ps, Type/::pe)` | Notes |
| --- | --- | --- |
| `*`, `:where(...)`, combinators (`>`, `+`, `~`) | `(0, 0, 0, 0)` | Add zero specificity |
| `p`, `div::before`, `h1` | `(0, 0, 0, 1)`–`(0, 0, 0, 2)` | Elements & pseudo-elements |
| `.card`, `[type="text"]`, `:hover` | `(0, 0, 1, 0)` | Classes, attributes, pseudo-classes |
| `ul.nav > li:hover` | `(0, 0, 2, 2)` | 2 classes/pseudo + 2 elements |
| `#header .logo` | `(0, 1, 1, 0)` | 1 ID + 1 class |
| `style="color: red;"` | `(1, 0, 0, 0)` | Inline style attribute |
| `color: blue !important;` | Overrides normal rules | Only beaten by higher-specificity `!important` |

```css
/* (0, 1, 0, 1) — WINS */
#nav a { color: #0f172a; }

/* (0, 0, 3, 1) — loses despite appearing later and having 3 classes */
.header .nav .link a { color: #ef4444; }
```

**Tip:** Inside `:is()`, `:not()`, and `:has()`, the selector adopts the specificity of its **most specific argument**. Inside `:where()`, specificity is always `(0, 0, 0, 0)`.

---

## Inheritance & Control Keywords

- **Inherited:** `color`, `font-family`, `font-size`, `line-height`, `text-align`, `visibility`, `cursor`.
- **Not inherited:** `margin`, `padding`, `border`, `width`, `height`, `background`, `display`, `position`.

```css
.button {
  color: inherit;      /* Take parent value */
  border: initial;     /* Reset to CSS spec default */
  all: unset;          /* inherit if inheritable, else initial */
  display: revert;     /* Roll back to browser default */
}
```

---

## Cascade Control with `@layer`

```css
@layer reset, base, components, utilities;
@layer reset { button { all: unset; } }
@layer components { .btn { padding: 0.5rem 1rem; background: #2563eb; color: #fff; } }
```

Because `components` follows `reset`, `.btn` wins without `!important` or IDs. Unlayered CSS always beats layered CSS.

---

## Interview Takeaways

- **Does 10 classes ever beat 1 ID?** No. Specificity is a tuple comparison `(a, b, c, d)`, not a base-10 sum.
- **Why avoid `!important`?** It breaks normal cascade predictability and forces developers to escalate with more `!important` declarations; reserve it only for accessibility overrides or intentional utility helpers.
- **What is the difference between `initial` and `unset`?** `initial` always resets to the spec default; `unset` behaves like `inherit` for inherited properties and `initial` for non-inherited ones.
- **Next topic:** [Colors, Backgrounds, Borders & Gradients](topic://t-5-4).', 'markdown', 'Full CSS Cascade conflict resolution order (origin/!important, @layer, specificity tuple, source order), non-carrying specificity scoring, inherited vs non-inherited properties, inherit/initial/unset/revert, and @layer control.', 'gfg_aligned', NOW(), 3),
('t-5-4', 'c-5-1', 'Colors (`HEX`, `RGB`, `HSL`), Backgrounds, Borders & Gradients', 'Beginner', '## Overview

CSS3 gives you precise control over visual surfaces—colors with transparency, layered backgrounds, crisp borders, and resolution-independent gradients. Picking the right color format and border/background properties makes [theming](topic://t-5-20) and [accessibility contrast](topic://t-5-22) much easier to maintain.

---

## Color Formats Compared

| Format | Syntax Example | Alpha Syntax | Best For |
| --- | --- | --- | --- |
| **Named** | `rebeccapurple`, `transparent` | N/A | Quick prototypes (`currentColor` is great for icons!) |
| **HEX** | `#2563eb`, `#2563eb80` | 8-digit (`#RRGGBBAA`) | Compact brand palette constants |
| **RGB** | `rgb(37 99 235 / 0.8)` | `/ alpha` (modern syntax) | Programmatic colors & screen mixing |
| **HSL** | `hsl(221 83% 53% / 0.9)` | `/ alpha` | Building light/dark tints by adjusting Lightness (`L`) |
| **OKLCH** | `oklch(0.62 0.21 255)` | `/ alpha` | Perceptually uniform modern palettes |

`currentColor` inherits the element''s computed `color` property—ideal for keeping inline SVG icons and borders synchronized with text.

---

## Backgrounds & Gradients

Multiple backgrounds stack **top-to-bottom** (first declared renders on top):

```css
.hero {
  background-color: #0f172a;                    /* Fallback if image fails */
  background-image:
    linear-gradient(135deg, rgb(15 23 42 / 0.85), rgb(37 99 235 / 0.55)),
    url("/images/hero.webp");
  background-size: cover;                       /* Fill box, crop excess */
  background-position: center;
  background-repeat: no-repeat;
}

.orb {
  background: radial-gradient(circle at 30% 30%, #60a5fa, #1e3a8a 70%);
}

.progress-ring {
  border-radius: 50%;
  background: conic-gradient(#22c55e 0% 72%, #e2e8f0 72% 100%);
}
```

### `background-size: cover` vs `contain`

- `cover` scales the image to fill the entire container completely (may clip edges).
- `contain` scales the image so the entire image fits inside the container (may leave empty letterbox space).

---

## Borders, `border-radius` & `outline`

| Property | Affects Box Layout? | Respects `border-radius`? | Primary Purpose |
| --- | --- | --- | --- |
| `border` | **Yes** (adds size unless `border-box`) | Yes | Structural edges, dividers, pill shapes |
| `outline` | **No** (never shifts layout) | Yes (modern browsers) | Keyboard focus indicators ([`:focus-visible`](topic://t-5-22)) |
| `box-shadow` | **No** | Yes | Elevation, rings, and soft glow |

```css
.card {
  border: 1px solid hsl(214 32% 91%);
  border-radius: 12px;
  box-shadow: 0 4px 16px rgb(15 23 42 / 0.08);
}

.badge-pill {
  border-radius: 9999px;                        /* Always forms a clean pill */
}

.circle-avatar {
  width: 48px;
  height: 48px;
  border-radius: 50%;
}
```

---

## Interview Takeaways

- **Why is HSL (or OKLCH) easier for design systems than HEX?** You can shift lightness or saturation mathematically to generate hover, disabled, and dark-mode shades while keeping the same hue.
- **Why use `outline` instead of `border` for focus states?** `outline` does not occupy space in the Box Model, preventing layout jitter when users Tab across elements.
- **Are CSS gradients images?** Yes—gradients are generated as `background-image` values, which is why they can be layered with `url(...)` images and need no extra HTTP request.
- **Next topic:** [Content, Padding, Border, Margin & `box-sizing: border-box`](topic://t-5-5).', 'markdown', 'HEX, RGB, HSL, OKLCH, and currentColor formats, layered backgrounds, linear/radial/conic gradients, background-size cover vs contain, border vs outline vs box-shadow, and border-radius pill/circle patterns.', 'gfg_aligned', NOW(), 4),
('t-5-5', 'c-5-2', 'Content, Padding, Border, Margin & `box-sizing: border-box`', 'Beginner', '## Overview

Every rendered HTML element is treated by CSS as a rectangular box made of four concentric layers: **Content**, **Padding**, **Border**, and **Margin**. Understanding how `box-sizing` computes final dimensions prevents broken grids, overflowing sidebars, and alignment bugs.

```text
+---------------------------------------------------+
|                      Margin                       |  (transparent, outside border)
|  +---------------------------------------------+  |
|  |                   Border                    |  |  (visible edge)
|  |  +---------------------------------------+  |  |
|  |  |                Padding                |  |  |  (shares background color)
|  |  |  +---------------------------------+  |  |  |
|  |  |  |             Content             |  |  |  |  (text, images, children)
|  |  |  +---------------------------------+  |  |  |
|  |  +---------------------------------------+  |  |
|  +---------------------------------------------+  |
+---------------------------------------------------+
```

---

## `content-box` vs `border-box`

Suppose a card has `width: 300px; padding: 20px; border: 5px solid #0f172a; margin: 16px;`.

| `box-sizing` Value | Formula for Rendered Box Width | Final Box Width | Total Space Including Margin |
| --- | --- | --- | --- |
| `content-box` *(default)* | `width + 2×padding + 2×border` | **`350px`** | `382px` |
| `border-box` *(recommended)* | `width` (padding & border fit inside) | **`300px`** (content shrinks to `250px`) | `332px` |

Because `content-box` unexpectedly expands a `width: 100%` box as soon as you add padding or a border, almost every modern stylesheet begins with the universal `border-box` reset:

```css
*,
*::before,
*::after {
  box-sizing: border-box;
}
```

Including `::before` and `::after` ensures generated pseudo-elements obey the same predictable sizing math.

---

## Padding vs Margin & Shorthand Order

Both accept 1–4 values clockwise from the top:

```css
.box {
  padding: 16px;                 /* All 4 sides */
  padding: 12px 24px;            /* Vertical (top/bottom) | Horizontal (left/right) */
  padding: 8px 16px 12px;        /* Top | Left+Right | Bottom */
  margin: 0 auto 24px auto;      /* Top | Right | Bottom | Left (centers block horizontally) */
}
```

- **Padding** sits *inside* the border, inherits the element''s background, cannot be negative, and expands the clickable hit area of links/buttons.
- **Margin** sits *outside* the border, is always transparent, accepts **negative values** (e.g., overlapping badges), and can collapse vertically ([Margin Collapsing & Overflow](topic://t-5-6)).

### Logical Properties (RTL-Friendly)

Modern CSS adds writing-mode-aware equivalents: `margin-inline: auto` (`left`/`right`), `padding-block: 1rem` (`top`/`bottom`), and `inline-size` / `block-size`.

---

## Interview Takeaways

- **Which box-model layers show the element''s `background-color`?** Content, padding, and border area (if border is dashed/transparent)—**never** margin.
- **Why does `margin: 0 auto` fail to center some elements?** It only centers elements that generate a block box with an explicit width smaller than their parent; inline elements or `width: auto` blocks fill available width or ignore auto horizontal margins.
- **Does `box-sizing: border-box` include margin inside `width`?** No—margin always lives outside the calculated box width.
- **Next topic:** [Margin Collapsing & `overflow` Control](topic://t-5-6).', 'markdown', 'Box model concentric layers ASCII diagram, content-box vs border-box math comparison, universal reset including pseudo-elements, padding vs margin differences, shorthand clock order, and logical spacing properties.', 'gfg_aligned', NOW(), 1),
('t-5-6', 'c-5-2', 'Margin Collapsing & `overflow` Control', 'Beginner', '## Overview

In normal block layout, adjacent vertical margins do not always add up—they **collapse** into a single margin equal to the larger value. Meanwhile, `overflow` dictates what happens when an element''s content exceeds its constrained box dimensions. Both concepts frequently trip up frontend candidates during CSS debugging interviews.

```text
Block A: margin-bottom: 30px
                │
                ├──► Collapsed Gap = max(30px, 20px) = 30px   (NOT 50px!)
                │
Block B: margin-top: 20px
```

---

## When Vertical Margins Collapse

1. **Adjacent Siblings:** Two stacked `<p>` tags with `margin-bottom: 24px` and `margin-top: 16px` produce a **`24px`** gap.
2. **Parent and First/Last Child:** If a parent has no border, padding, inline content, or Block Formatting Context (BFC) separating it, the child''s top margin escapes *outside* the parent.
3. **Empty Blocks:** An empty `<div>` with `margin-top: 20px; margin-bottom: 15px;` collapses its own margins into `20px`.
4. **Negative Margins:** Two positive margins take `max(a, b)`. Two negative margins take the most negative. One positive and one negative **sum** (e.g., `30px + (-10px) = 20px`).

### How to Prevent Margin Collapsing

- Create a **new Block Formatting Context (BFC)** using `display: flow-root` (cleanest modern fix!), `overflow: hidden`/`auto`, or `display: flex` / `grid` on the parent.
- Add even a `1px` `border` or `padding` between parent and child.
- Better yet, prefer **`gap`** inside Flexbox/Grid or single-direction vertical margins (`margin-top` or `margin-bottom` only).

---

## `overflow` Control Compared

| Value | Exceeds Box? | Scrollbar Shown? | Clips Content? | Best Use Case |
| --- | --- | --- | --- | --- |
| `visible` *(default)* | Spills outside box | No | No | Tooltips, dropdowns, badges |
| `hidden` | Hidden at edge | No (JS can scroll) | Yes | Image crops, rounded cards |
| `clip` | Hidden at edge | No (no scroll container!) | Yes | Clipping without breaking `position: sticky` |
| `scroll` | Scrollable inside box | Always visible | Yes | Fixed-height panes |
| `auto` | Scrollable inside box | Only when content overflows | Yes | Responsive tables & chat panes |

```css
/* Prevent parent-child margin collapse cleanly without clipping tooltips */
.section {
  display: flow-root;
}

/* Responsive table wrapper preventing page-level horizontal scroll */
.table-scroll {
  overflow-x: auto;
  max-width: 100%;
}

/* Clip decoration safely while preserving sticky descendants */
.card-shell {
  overflow: clip;
  border-radius: 12px;
}
```

---

## Interview Takeaways

- **Do horizontal margins ever collapse?** No—only **vertical** block margins collapse in normal flow. Margins inside **Flexbox** and **Grid** containers never collapse either.
- **Why does `overflow: hidden` break `position: sticky` inside a child?** `overflow: hidden` creates a scroll container that captures the sticky element; switching to **`overflow: clip`** clips overflow without creating a scroll container.
- **How do you quickly diagnose accidental horizontal overflow?** Inspect elements in [Chrome DevTools](topic://t-1-19) or check which box exceeds `document.documentElement.clientWidth` (often caused by fixed widths, unbreakable URLs, or `100vw` including a vertical scrollbar).
- **Next topic:** [CSS Units (`px`, `%`, `em`, `rem`, `vw`, `vh`, `ch`, `clamp()`)](topic://t-5-7).', 'markdown', 'Vertical margin collapsing scenarios (siblings, parent-child, empty blocks, negative margins), preventing collapse with BFC/flow-root/gap, and overflow comparison (visible, hidden, clip, scroll, auto) including sticky preservation.', 'gfg_aligned', NOW(), 2),
('t-5-7', 'c-5-2', 'CSS Units (`px`, `%`, `em`, `rem`, `vw`, `vh`, `ch`, `clamp()`)', 'Beginner', '## Overview

Choosing the right CSS unit is the foundation of accessible, responsive interfaces. Units fall into two groups: **absolute** (`px`) and **relative** (`%`, `em`, `rem`, `vw`, `vh`, `ch`), supplemented by modern math functions like `clamp()` that eliminate rigid breakpoint jumps.

---

## CSS Units Reference Table

| Unit | Type | Relative To | Best Used For |
| --- | --- | --- | --- |
| `px` | Absolute | CSS reference pixel | Hairline `1px` borders, subtle shadows, crisp radii |
| `%` | Relative | Containing block''s dimension (or parent font-size for `font-size`) | Fluid column widths, responsive containers |
| `em` | Relative | Parent''s `font-size` (for `font-size`); **element''s own** `font-size` (for `padding`/`margin`) | Button padding that scales with its own text |
| `rem` | Relative | Root `<html>` `font-size` (default `16px`) | Typography, spacing scales, predictable sizing |
| `vw` / `vh` | Viewport | 1% of viewport width / height | Hero bands, full-bleed sections *(watch `100vh` mobile bug!)* |
| `dvh` / `svh` | Dynamic VP | Dynamic / small mobile viewport height | Full-height mobile screens (avoids bar clipping) |
| `ch` | Font-relative | Width of `"0"` glyph in current font | Readable prose (`max-width: 65ch`) |

---

## The Compounding `em` Trap vs `rem`

```css
/* Nested ul with 1.2em compounds: 19.2px → 23px → 27.6px */
ul { font-size: 1.2em; }

/* rem always references <html> (16px default) — zero compounding */
.heading { font-size: 1.5rem; }
.prose   { max-width: 65ch; }
```

Never lock `html { font-size: 10px; }` or `px` body fonts—respecting user font-size settings keeps `rem` accessible.

---

## Fluid Sizing with `clamp()`, `min()` & `max()`

`clamp(min, preferred, max)` smoothly interpolates between a minimum and maximum bound with zero media queries:

```text
clamp(1.75rem,  1rem + 3vw,  3.5rem)
      ▲          ▲            ▲
   Floor      Fluid middle   Ceiling
```

```css
/* Fluid hero headline scaling smoothly from mobile (28px) to desktop (56px) */
.hero-title {
  font-size: clamp(1.75rem, 1rem + 3vw, 3.5rem);
  line-height: 1.1;
}

/* Centered container: 100% minus 2rem gutter, capped at 1200px */
.container {
  width: min(100% - 2rem, 1200px);
  margin-inline: auto;
}

/* Safe full-height hero on mobile Safari & Chrome */
.full-screen {
  min-height: 100svh;
}
```

### Why Avoid `width: 100vw`?

On desktops with visible vertical scrollbars, `100vw` includes the scrollbar width (~15px), causing an annoying horizontal scrollbar. Use `width: 100%` for normal containers instead.

---

## Interview Takeaways

- **`em` vs `rem` in one sentence:** `em` scales relative to the parent (for `font-size`) or the element itself (for box properties) and compounds when nested; `rem` always scales relative to the root `<html>` font size.
- **Why include a `rem` component inside `clamp()`''s preferred value (e.g., `1rem + 2vw`)?** Pure `vw` fonts ignore browser zoom (`Ctrl +`) and user font-size settings; adding `rem` keeps the text zoomable (WCAG).
- **What fixes the mobile `100vh` jump when the URL bar collapses?** Modern viewport units **`100dvh`** (dynamic) or **`100svh`** (small/safe minimum viewport).
- **Next topic:** [Web Fonts, `font-weight`, `line-height`, Text Styling & Truncation](topic://t-5-8).', 'markdown', 'Absolute vs relative CSS units reference table, em compounding trap vs rem, mobile dynamic viewport units (dvh/svh), ch prose readability, fluid clamp()/min()/max() sizing, and why width: 100vw causes scrollbars.', 'gfg_aligned', NOW(), 3),
('t-5-8', 'c-5-2', 'Web Fonts, `font-weight`, `line-height`, Text Styling & Truncation', 'Beginner', '## Overview

Typography drives most of a web app''s visual clarity and perceived polish. Controlling **web font loading**, **`font-weight`**, **unitless `line-height`**, **readability constraints**, and **graceful truncation** ensures crisp text across screens without layout shifts.

---

## Web Fonts & Preventing Invisible Text (FOIT)

Load only the weights you actually need, use `.woff2` for best compression, and set `font-display: swap` so fallback system text renders immediately while the custom font downloads:

```css
@font-face {
  font-family: "Inter";
  src: url("/fonts/inter-var.woff2") format("woff2");
  font-weight: 100 900;               /* Variable font: 1 file, all weights */
  font-style: normal;
  font-display: swap;                 /* Show fallback immediately (prevents FOIT) */
}

body {
  font-family: "Inter", system-ui, -apple-system, sans-serif;
  font-size: 1rem;
  line-height: 1.6;                   /* Unitless! Scales per element font-size */
  color: #0f172a;
}
```

| `font-display` | Behavior While Loading | Risk |
| --- | --- | --- |
| `swap` | Shows fallback immediately, swaps when ready | Minor shift (FOUT) |
| `block` | Hides text briefly (~3s), then swaps | Invisible text (FOIT) |
| `optional` | Uses custom font only if fast/cached | Skips custom font on 3G |

---

## Core Typographic Controls

- **`font-weight`:** Standard numeric values `400` (regular), `500` (medium), `600` (semibold), `700` (bold). Variable fonts accept continuous values across their axis.
- **Unitless `line-height`:** Always prefer `line-height: 1.5` instead of `24px` or `150%`. Percentages compute on the parent and inherit the *fixed pixel height* into huge child headings, causing overlapping lines.
- **Readability rules:** Keep prose to `45–75ch` (`max-width: 65ch`), tighten `letter-spacing` slightly on large display headings (`-0.02em`), and avoid `text-align: justify` on narrow mobile screens (creates awkward rivers of whitespace).
- **`font-variant-numeric: tabular-nums`:** Gives every digit equal width so dashboard numbers and timers never jitter horizontally as values update.

---

## Single-Line & Multi-Line Text Truncation

```css
/* Single-line ellipsis (element must have constrained width or min-width: 0) */
.truncate {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

/* Multi-line clamp (e.g., max 3 lines in card summary) */
.line-clamp-3 {
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* Prevent long URLs or tokens from blowing out a card width */
.wrap-safe {
  overflow-wrap: anywhere;
}
```

---

## Interview Takeaways

- **Why is unitless `line-height: 1.5` superior to `line-height: 150%`?** Unitless values inherit as a *multiplier*, so every descendant multiplies by its own `font-size`. Percent or `px` values pass down a resolved fixed height, squeezing larger child headings.
- **What three properties are required for single-line ellipsis truncation?** `white-space: nowrap`, `overflow: hidden`, and `text-overflow: ellipsis`—plus a constrained width (inside Flexbox, remember `min-width: 0`!).
- **FOIT vs FOUT:** FOIT hides text until the font loads (bad UX on slow networks); FOUT flashes fallback text briefly via `font-display: swap` and keeps content readable immediately.
- **Next topic:** [Display Modes (`block`, `inline`, `inline-block`, `none`)](topic://t-5-9).', 'markdown', '@font-face WOFF2 variable fonts, font-display strategies (swap vs block vs optional, FOIT vs FOUT), unitless line-height inheritance, tabular-nums, single-line ellipsis truncation, multi-line line-clamp, and overflow-wrap.', 'gfg_aligned', NOW(), 4),
('t-5-9', 'c-5-3', 'Display Modes (`block`, `inline`, `inline-block`, `none`)', 'Beginner', '## Overview

The `display` property defines how an element participates in normal document flow—specifically its **outer box type** (how it sits beside siblings) and **inner layout mode** (how it arranges children, such as `flex` or `grid`). Mastering `block`, `inline`, `inline-block`, and `none` prevents classic width/height and alignment surprises.

```text
block:        [────────── Line 1 ──────────]
              [────────── Line 2 ──────────]

inline:       [span] [a] [strong] (flows like text inside a line)

inline-block: [box 1] [box 2] (flows inline, YET honors width/height/padding!)
```

---

## Core Display Modes Compared

| Property | Starts on New Line? | Respects `width` / `height`? | Vertical `margin` / `padding`? | In [Render Tree](topic://t-1-10)? | Default Examples |
| --- | --- | --- | --- | --- | --- |
| `block` | Yes | Yes | Yes (full effect) | Yes | `<div>`, `<p>`, `<section>`, `<h1>` |
| `inline` | No | **No** (content-sized) | Margin: **no**; Padding: visual only (doesn''t push lines) | Yes | `<span>`, `<a>`, `<strong>`, `<em>` |
| `inline-block` | No | **Yes** | **Yes** | Yes | Custom badges, icon chips, buttons |
| `none` | Removed | N/A | N/A | **No** (zero space) | Hidden dropdowns, closed panels |

Modern layout modes:
- `display: flex` / `inline-flex` — 1D axis layout ([Flexbox](topic://t-5-12)).
- `display: grid` / `inline-grid` — 2D row + column layout ([CSS Grid](topic://t-5-15)).
- `display: flow-root` — Block box that creates a fresh BFC (prevents [margin collapsing](topic://t-5-6)).
- `display: contents` — Removes the wrapper''s own box while letting children participate directly in the parent grid/flex.

---

## Practical Example

```css
/* Turning inline nav links into generous clickable targets */
.nav-link {
  display: inline-block;
  padding: 0.5rem 0.75rem;
  min-height: 44px;                 /* Comfortable mobile tap target */
}

/* Note: replaced elements like <img> behave like inline-block visually */
img {
  display: block;                   /* Removes tiny descender whitespace below image! */
  max-width: 100%;
}
```

### Why Do Inline Images Have a Tiny 3–4px Gap Underneath?

Because `<img>` defaults to `inline`, it sits on the **text baseline** leaving room below for descenders (`g`, `p`, `y`). Setting `display: block` on images eliminates that mysterious bottom gap instantly.

---

## Interview Takeaways

- **Why do `width` and `height` do nothing on a `<span>`?** `<span>` defaults to `display: inline`, whose box dimensions are driven strictly by its content. Switch to `inline-block`, `block`, or `flex` to size it.
- **`display: inline-block` whitespace quirk:** Line breaks between HTML `inline-block` elements render as a ~4px space (like a word space). Modern layouts avoid this completely with `display: flex` and `gap`.
- **`display: none` vs `visibility: hidden` vs `opacity: 0`:** Only `display: none` removes the element from the Render Tree and collapses its layout space; see [Render Tree](topic://t-1-10) for the full comparison.
- **Next topic:** [Positioning (`static`, `relative`, `absolute`, `fixed`, `sticky`)](topic://t-5-10).', 'markdown', 'Block vs inline vs inline-block vs none comparison matrix, modern outer/inner display modes (flex, grid, flow-root, contents), inline-block whitespace quirk, and fixing baseline descender gaps under images.', 'gfg_aligned', NOW(), 1),
('t-5-10', 'c-5-3', 'Positioning (`static`, `relative`, `absolute`, `fixed`, `sticky`)', 'Beginner', '## Overview

CSS `position` controls whether an element stays inside normal document flow or moves relative to its own box, a positioned ancestor, or the browser viewport. Combined with inset properties (`top`, `right`, `bottom`, `left` or logical `inset`), it powers badges, modals, tooltips, and sticky navigation headers.

---

## All Five `position` Values Compared

| Value | In Flow? | Containing Block (Offset Reference) | `top`/`z-index`? | Typical Use Case |
| --- | --- | --- | --- | --- |
| `static` *(default)* | Yes | Normal flow | **No** | Standard content |
| `relative` | **Yes** | Own normal position | Yes | Minor nudge; anchor for `absolute` |
| `absolute` | **No** | Nearest non-`static` ancestor | Yes | Corner badges, menus |
| `fixed` | **No** | Browser viewport* | Yes | Modals, banners, FABs |
| `sticky` | **Yes** | Nearest scrolling ancestor (parent bounds) | Yes | Sticky headers, TOC |

*\*Quirk: An ancestor with `transform`, `filter`, `perspective`, or `will-change: transform` becomes the containing block for **`fixed`** descendants instead of the viewport!*

---

## Visual Anchor Pattern (`relative` Parent + `absolute` Child)

```text
+------------ .card (position: relative) ------------+
|                                     ( [3] )        |  ◄── .badge (position: absolute;
|   Product Title                     top: -8px;     |       right: -8px;)
|   ₹1,499                            right: -8px;   |
+----------------------------------------------------+
```

```css
/* Badge anchored strictly to card corner */
.card {
  position: relative;
}
.badge {
  position: absolute;
  top: -8px;
  right: -8px;
}

/* Sticky navbar pinned smoothly under scroll threshold */
.site-header {
  position: sticky;
  top: 0;                               /* REQUIRED threshold! */
  z-index: 20;
  background: #fff;
}

/* Full-screen modal backdrop */
.modal-backdrop {
  position: fixed;
  inset: 0;                             /* Shorthand: top/right/bottom/left: 0 */
  display: grid;
  place-items: center;
  background: rgb(15 23 42 / 0.6);
}
```

---

## Why `position: sticky` Commonly Fails to Stick

1. **Missing offset threshold:** You *must* specify at least one of `top`, `bottom`, `left`, or `right` (usually `top: 0`).
2. **Ancestor has `overflow: hidden` / `auto`:** That ancestor captures scrolling; switch it to `overflow: clip` if you only wanted visual clipping.
3. **Parent height equals child height:** A sticky element can never travel beyond its parent container''s boundary.
4. **Flex/Grid child stretched full height:** Add `align-self: start` so the sticky sidebar is shorter than the scrolling column beside it.

---

## Interview Takeaways

- **If you set `position: relative; top: 20px;`, do sibling elements move up?** No—the element''s original box footprint stays reserved in normal flow; only its visual paint shifts.
- **What happens if an `absolute` element has NO positioned ancestor?** It positions itself relative to the **initial containing block** (viewport-sized root rectangle at top of page) and scrolls with the document.
- **Why does my `position: fixed` modal suddenly scroll inside a section?** Check ancestors for `transform`, `filter`, or `contain: paint`—they hijack the `fixed` containing block.
- **Next topic:** [Stacking Contexts & `z-index` Debugging](topic://t-5-11).', 'markdown', 'All five position values compared by normal flow and containing block, relative parent + absolute child anchor pattern, transform/filter hijacking fixed position, inset shorthand, and debugging common sticky failures.', 'gfg_aligned', NOW(), 2),
('t-5-11', 'c-5-3', 'Stacking Contexts & `z-index` Debugging', 'Intermediate', '## Overview

`z-index` looks simple—"higher number appears on top"—yet it is one of the most frequent sources of confusing CSS bugs. That happens because `z-index` is only compared **within the same Stacking Context**. A child with `z-index: 9999` can still render *behind* a sibling''s box with `z-index: 2` if their parents form separate stacking contexts.

```text
Root Stacking Context
├── Parent A  (z-index: 1, creates context)
│   └── Modal (z-index: 9999)   ◄── trapped INSIDE Parent A (layer 1)!
└── Parent B  (z-index: 2, creates context)
    └── Card  (z-index: 1)      ◄── Parent B (layer 2) BEATS all of Parent A!
```

---

## Paint Order Inside One Stacking Context (Back ──► Front)

1. Stacking context root''s background & borders
2. Child stacking contexts with **negative `z-index`** (most negative farthest back)
3. Non-positioned block elements (DOM order)
4. Non-positioned inline elements & text (DOM order)
5. Positioned / flex / grid elements with `z-index: auto` or `0` (DOM order)
6. Child stacking contexts with **positive `z-index`** (lowest to highest)

---

## What Creates a New Stacking Context?

Developers often trigger a stacking context *accidentally* without using `z-index`:

| Trigger | Context? | Common Surprise |
| --- | --- | --- |
| `<html>` root | Yes | Base page context |
| Positioned + `z-index` ≠ `auto` | Yes | Traps inner modals |
| `position: fixed` / `sticky` | Yes | Isolates without `z-index` |
| `opacity` < `1` | **Yes** | Fading hides dropdowns |
| `transform`, `filter`, `clip-path` | **Yes** | Hover scale traps tooltip |
| `isolation: isolate` | **Yes** | Clean zero-side-effect isolation |
| Flex/Grid child + `z-index` ≠ `auto` | Yes | Works with `position: static` |

---

## Practical Debugging & Clean Layer Scale

```css
/* Define semantic z-index tokens instead of magic 99999 numbers */
:root {
  --z-base: 0;
  --z-sticky: 20;
  --z-dropdown: 30;
  --z-backdrop: 40;
  --z-modal: 50;
  --z-toast: 60;
}

/* Isolate a component''s internal overlapping badges cleanly */
.avatar-group {
  isolation: isolate;               /* Prevents negative z-index leaking behind page */
}
.avatar-group img:first-child { z-index: 2; position: relative; }
.avatar-group img:last-child  { z-index: 1; position: relative; margin-left: -10px; }
```

**Debugging recipe when `z-index: 9999` fails:**
1. Walk *up* the DOM tree in [Chrome DevTools](topic://t-1-19) from the trapped element.
2. Spot the ancestor that creates a stacking context (`opacity < 1`, `transform`, `position + z-index`, `sticky`).
3. Either remove the unnecessary trigger, hoist the modal/portal to `<body>`, or use the native HTML `<dialog>` element (renders in the **top layer**, above *every* stacking context!).

---

## Interview Takeaways

- **Does `z-index` work on `position: static` elements?** Generally **no**—except when the element is a direct **Flexbox** or **CSS Grid** item.
- **Why does `opacity: 0.99` change which dropdown appears on top?** Any `opacity < 1` creates a new stacking context, reordering that parent relative to siblings.
- **Best modern tool for avoiding stacking-context wars:** `isolation: isolate` for contained components, a small semantic `--z-*` token scale, and native `<dialog>`/Popover API top-layer promotion for overlays.
- **Next topic:** [Main Axis vs Cross Axis & Flexbox Container Properties](topic://t-5-12).', 'markdown', 'Why z-index 9999 loses across stacking contexts, 6-layer paint order, implicit stacking context triggers (opacity < 1, transform, filter, sticky), isolation: isolate, semantic z-index token scale, and native <dialog> top layer.', 'gfg_aligned', NOW(), 3),
('t-5-12', 'c-5-4', 'Main Axis vs Cross Axis & Container Properties', 'Beginner', '## Overview

**Flexbox (Flexible Box Layout)** is a **one-dimensional (1D)** layout system designed to distribute space and align items along a single axis—either horizontally (row) or vertically (column). Nearly every alignment rule in Flexbox boils down to knowing which way the **Main Axis** and **Cross Axis** point.

```text
flex-direction: row (default)            flex-direction: column
──────────────────── Main Axis ────►     │      Cross Axis ─────►
[ Item 1 ]  [ Item 2 ]  [ Item 3 ]       │  [ Item 1 ]
    │                                    │  [ Item 2 ]
    ▼ Cross Axis                         ▼ Main Axis
```

---

## Core Flex Container Properties

Applying `display: flex` to a parent turns all direct children into **flex items** inside a flex formatting context (margins do not collapse).

| Property | Values | Controls |
| --- | --- | --- |
| `flex-direction` | `row` *(default)*, `row-reverse`, `column`, `column-reverse` | Direction of the **Main Axis** |
| `flex-wrap` | `nowrap` *(default)*, `wrap`, `wrap-reverse` | Whether items wrap onto new lines when tight |
| `flex-flow` | `<direction> <wrap>` (e.g., `row wrap`) | Shorthand for direction + wrap |
| `justify-content` | `flex-start`, `center`, `flex-end`, `space-between`, `space-around`, `space-evenly` | Alignment & spacing along the **Main Axis** |
| `align-items` | `stretch` *(default)*, `flex-start`, `center`, `flex-end`, `baseline` | Single-line alignment along the **Cross Axis** |
| `align-content` | `stretch`, `flex-start`, `center`, `space-between`, etc. | Distribution of **multiple wrapped lines** (no effect on 1 line!) |
| `gap` | `<row-gap> <column-gap>` (e.g., `1rem`, `0.5rem 1rem`) | Clean gutters between items (no outer edge gap!) |

---

## `space-between` vs `space-around` vs `space-evenly`

```text
space-between:  [A]     [B]     [C]   (edges flush, equal inner gaps)
space-around:     [A]    [B]    [C]   (outer gap = half of inner gap)
space-evenly:    [A]   [B]   [C]      (ALL gaps—outer and inner—are identical)
```

---

## Practical Example

```css
.toolbar {
  display: flex;
  flex-wrap: wrap;                  /* Prevents overflow on narrow screens */
  justify-content: space-between;   /* Main axis spacing */
  align-items: center;              /* Cross axis vertical centering */
  gap: 0.75rem 1rem;                /* Clean spacing without negative-margin hacks */
}

/* Switching direction flips which property centers horizontally vs vertically! */
.centered-column {
  display: flex;
  flex-direction: column;
  justify-content: center;          /* NOW vertical! */
  align-items: center;              /* NOW horizontal! */
}
```

---

## Interview Takeaways

- **Does `justify-content` always mean horizontal alignment?** No—it *always* aligns along the **Main Axis**. When `flex-direction: column`, `justify-content` controls **vertical** alignment and `align-items` controls **horizontal** alignment.
- **`align-items` vs `align-content`:** `align-items` positions items inside *each* line; `align-content` only kicks in when `flex-wrap: wrap` creates **two or more lines** and free cross-axis space exists.
- **Why prefer `gap` over `margin-right` between flex items?** `gap` applies *only between* items—no trailing gap on the last item, and it automatically works across wrapped rows.
- **Next topic:** [Flex Item Properties (`flex-grow`, `flex-shrink`, `flex-basis`, `align-self`, `order`)](topic://t-5-13).', 'markdown', '1D Flexbox axes diagram (row vs column), container properties (flex-direction, flex-wrap, flex-flow, justify-content, align-items, align-content, gap), and visual comparison of space-between/around/evenly.', 'gfg_aligned', NOW(), 1),
('t-5-13', 'c-5-4', 'Flex Item Properties (`flex-grow`, `flex-shrink`, `flex-basis`, `align-self`, `order`)', 'Beginner', '## Overview

While container properties establish axes and wrapping, **flex item properties** dictate how individual children grow into extra space, shrink when crowded, set their ideal starting size, override cross-axis alignment, or reorder visually. Understanding the **`flex` shorthand** (`grow shrink basis`) is a classic frontend interview check.

```text
flex: <flex-grow>  <flex-shrink>  <flex-basis>
          ▲              ▲             ▲
      share extra    share deficit  starting size
        space           space       before flex
```

---

## Core Flex Item Properties

| Property | Default | Effect |
| --- | --- | --- |
| `flex-grow` | `0` | Proportion of **free space** this item absorbs (does not expand if `0`) |
| `flex-shrink` | `1` | Proportion by which this item **shrinks** if the line overflows (`0` keeps fixed size) |
| `flex-basis` | `auto` | Starting main-axis size before growing/shrinking (overrides `width` in `row`, `height` in `column`) |
| `align-self` | `auto` | Overrides parent''s `align-items` for just this one item |
| `order` | `0` | Changes **visual** order only (negative allowed; default DOM order = `0`) |

---

## Decoding the `flex` Shorthand (Exam Favorite!)

| Shorthand | Expanded Longhand | Meaning |
| --- | --- | --- |
| `flex: initial` *(default)* | `0 1 auto` | Sizes to content; can shrink, will NOT grow |
| `flex: 1` | **`1 1 0%`** | Ignores content width; shares space **equally** among siblings |
| `flex: auto` | `1 1 auto` | Starts from content size, then shares leftover space |
| `flex: none` | `0 0 auto` | Completely rigid; neither grows nor shrinks (great for icons/buttons) |

### Worked Space-Distribution Example

Container width: **`600px`**, no gap. Two items:
- Item A: `flex: 1 0 100px`
- Item B: `flex: 2 0 100px`

1. Reserve initial `flex-basis`: `100 + 100 = 200px`.
2. Remaining free space: `600 - 200 = 400px`.
3. Total `flex-grow`: `1 + 2 = 3`.
4. Item A gets `100 + (1/3 × 400) = 233.3px`. Item B gets `100 + (2/3 × 400) = 366.7px`.

```css
.sidebar {
  flex: 0 0 240px;                  /* Fixed 240px, never squishes */
}
.main-content {
  flex: 1;                          /* 1 1 0% — fills all remaining width */
  min-width: 0;                     /* Allows inner text/tables to shrink safely */
}
.cta-action {
  align-self: flex-end;             /* Overrides container align-items */
}
```

---

## Warning About `order` & Accessibility

`order` rearranges **pixels**, **never the DOM**. Screen readers and keyboard `Tab` navigation ([Keyboard Navigation](topic://t-3-15)) still follow the underlying HTML source order—creating confusing focus jumps if abused. Reserve `order` for subtle visual tweaks rather than restructuring core page content.

---

## Interview Takeaways

- **Difference between `flex: 1` and `flex: auto`:** `flex: 1` sets `flex-basis: 0%` so items split the container into **equal widths** regardless of text length; `flex: auto` sets `flex-basis: auto`, giving longer-text items more starting width first.
- **How do you stop a fixed sidebar icon or avatar from getting squished inside a flex row?** Set **`flex-shrink: 0`** (or `flex: none`).
- **Does `flex-basis` override `width` in a `row` container?** Yes—`flex-basis` takes priority along the main axis, though `min-width` and `max-width` still enforce final bounds.
- **Next topic:** [Production Flexbox Patterns (Navbars, Centering, Card Rows & `min-width: 0`)](topic://t-5-14).', 'markdown', 'Flex item sizing properties, decoding flex shorthand (initial, 1, auto, none), worked free-space distribution math example, align-self overrides, and accessibility warning on visual order reordering.', 'gfg_aligned', NOW(), 2),
('t-5-14', 'c-5-4', 'Production Flexbox Patterns (Navbars, Centering, Card Rows & `min-width: 0`)', 'Intermediate', '## Overview

Knowing individual Flexbox properties is half the skill—the other half is applying clean, bug-free **production patterns**: responsive navbars, true centering, equal-height card rows with pinned footers, sticky-footer app shells, and solving the notorious **`min-width: 0` overflow bug**.

---

## Pattern 1: Navbar with Auto-Margin Split

Using `margin-left: auto` (or `margin-inline-start: auto`) inside a flex row pushes all following items to the far end cleanly—no extra wrapper `<div>` needed.

```text
[ Logo ]  [ Docs ]  [ Pricing ]  ◄── margin-left: auto ──►  [ Log in ] [ Sign up ]
```

```css
.navbar {
  display: flex;
  align-items: center;
  gap: 1.25rem;
}
.navbar .auth-actions {
  margin-inline-start: auto;        /* Pushes auth group to the right edge */
  display: flex;
  gap: 0.5rem;
}
```

---

## Pattern 2: Centering & Sticky-Footer Shell

```css
.empty-state {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 240px;
}

.app-shell {
  display: flex;
  flex-direction: column;
  min-height: 100svh;
}
.app-shell > main { flex: 1; }      /* Pushes footer to bottom */
```

---

## Pattern 3: Equal-Height Cards with Pinned Footer

```text
+---------------+  +---------------+  +---------------+
| Short title   |  | Multi-line    |  | Title         |
| Body text.    |  | Card title    |  | Body text.    |
| [ Buy Now ]   |  | [ Buy Now ]   |  | [ Buy Now ]   | ◄─ margin-top: auto
+---------------+  +---------------+  +---------------+
```

```css
.card { display: flex; flex-direction: column; height: 100%; }
.card-footer { margin-top: auto; }  /* Pins CTA to bottom */
```

---

## Pattern 4: Fixing the `min-width: 0` Overflow Bug

Flex items default to **`min-width: auto`**, preventing them from shrinking narrower than long unbreakable content (URLs, tables, `nowrap` headings)—breaking ellipsis truncation and causing horizontal scroll.

```css
.file-row { display: flex; align-items: center; gap: 0.75rem; }
.file-row__name {
  flex: 1;
  min-width: 0;                     /* Overrides default min-width: auto */
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.file-row__badge { flex-shrink: 0; }
```

| Symptom | Root Cause | Fix |
| --- | --- | --- |
| Ellipsis refuses to clip | Default `min-width: auto` | `min-width: 0` on child |
| Horizontal overflow | Wide child (URL/`<pre>`) | `min-width: 0` + `overflow-wrap: anywhere` |
| Squished avatar/icon | Default `flex-shrink: 1` | `flex-shrink: 0` |
| Last wrapping card stretches | `flex-grow: 1` | Use [CSS Grid `auto-fit`](topic://t-5-15) |

---

## Interview Takeaways

- **Why does `text-overflow: ellipsis` break inside a flex item?** Because a flex item''s default `min-width: auto` refuses to shrink below the text''s intrinsic single-line width; adding **`min-width: 0`** fixes it immediately.
- **How do you align one button at the bottom of variable-height cards without `position: absolute`?** Make the card `display: flex; flex-direction: column;` and put `margin-top: auto` on the button/footer.
- **How do you right-align only the last item in a flex navbar?** Apply `margin-left: auto` (or logical `margin-inline-start: auto`) to that item.
- **Next topic:** [Explicit vs Implicit Grid, `fr`, `minmax()`, `repeat()` & `auto-fit`/`auto-fill`](topic://t-5-15).', 'markdown', 'Practical Flexbox recipes: auto-margin navbar split, true centering, sticky-footer app shell, equal-height card rows with pinned footers, and fixing the min-width: 0 overflow/truncation bug.', 'gfg_aligned', NOW(), 3),
('t-5-15', 'c-5-5', 'Explicit vs Implicit Grid, `fr`, `minmax()`, `repeat()` & `auto-fit`/`auto-fill`', 'Beginner', '## Overview

**CSS Grid** is a **two-dimensional (2D)** layout system that controls **rows and columns simultaneously**. Unlike [Flexbox](topic://t-5-12) (which sizes along one axis at a time), CSS Grid lets you define a strict structural skeleton—tracks, gutters, and flexible ranges—and place items into it cleanly.

```text
          Col Line 1      Col Line 2      Col Line 3      Col Line 4
Row Line 1 ┌─────────────┬─────────────────────────────┬─────────────┐
           │   Track 1   │          Track 2            │   Track 3   │  (Explicit)
Row Line 2 ├─────────────┼─────────────────────────────┼─────────────┤
           │   Row 2     │          Row 2              │   Row 2     │  (Implicit)
Row Line 3 └─────────────┴─────────────────────────────┴─────────────┘
```

---

## Explicit vs Implicit Grid

- **Explicit grid:** Rows and columns you declare directly via `grid-template-columns` and `grid-template-rows`.
- **Implicit grid:** Extra tracks the browser automatically generates when more items arrive than explicit cells allow. Control their size with `grid-auto-rows` / `grid-auto-columns` and flow direction with `grid-auto-flow` (`row`, `column`, or `dense`).

```css
.layout {
  display: grid;
  grid-template-columns: 240px 1fr 1fr;   /* Explicit columns */
  grid-template-rows: auto 1fr;           /* Explicit rows */
  grid-auto-rows: minmax(120px, auto);    /* Height of overflow/implicit rows */
  gap: 1rem 1.5rem;                       /* row-gap | column-gap */
}
```

---

## Key Track Sizing Primitives

| Primitive | Example | Meaning |
| --- | --- | --- |
| **`fr` unit** | `1fr 2fr 1fr` | Fraction of **remaining free space** after fixed tracks & `gap` |
| **`repeat()`** | `repeat(12, 1fr)` | Concise way to repeat identical track patterns |
| **`minmax(min, max)`** | `minmax(240px, 1fr)` | Track stays at least `240px`, grows up to `1fr` |
| **`min()` guard** | `minmax(min(260px, 100%), 1fr)` | Prevents overflow even on narrow `240px` containers! |

**Important gotcha:** `1fr` actually behaves like **`minmax(auto, 1fr)`**, so wide inner content can push the track wider than expected. Use **`minmax(0, 1fr)`** whenever you want strictly equal columns (or add `min-width: 0` on the grid item).

---

## `auto-fit` vs `auto-fill` (Interview Favorite)

```css
.catalog {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(260px, 100%), 1fr));
  gap: 1.5rem;
}
```

With **2 cards** inside a **`1200px`** container (`minmax(250px, 1fr)`):

| Keyword | Empty Tracks | Visual Result |
| --- | --- | --- |
| `auto-fill` | Kept (`[C1][C2][ ][ ]`) | Narrow cards, blank right space |
| `auto-fit` | **Collapsed to `0px`** (`[ C1 ][ C2 ]`) | Cards stretch to fill row |

On full rows, both behave identically; they diverge only when items < max columns.

---

## Interview Takeaways

- **Why is `fr` better than `%` for multi-column grids with `gap`?** Three `33.33%` columns *plus* `gap` exceed `100%` and overflow horizontally. `repeat(3, 1fr)` subtracts `gap` *first*, then divides remaining space cleanly.
- **`auto-fit` vs `auto-fill`:** `auto-fit` collapses unused empty tracks so present items stretch across the row; `auto-fill` preserves empty tracks to maintain consistent column widths.
- **How do you stop a `1fr` column from stretching beyond its share due to a wide `<pre>` block?** Replace `1fr` with `minmax(0, 1fr)`.
- **Next topic:** [Grid Placement (`grid-column`, `grid-row`, `grid-template-areas`)](topic://t-5-16).', 'markdown', '2D CSS Grid explicit vs implicit tracks ASCII diagram, fr unit vs %, repeat(), minmax(min(), 1fr) overflow guard, minmax(0, 1fr) equality fix, and auto-fit vs auto-fill behavior on underfilled rows.', 'gfg_aligned', NOW(), 1),
('t-5-16', 'c-5-5', 'Grid Placement (`grid-column`, `grid-row`, `grid-template-areas`)', 'Intermediate', '## Overview

Once your grid tracks exist, CSS Grid offers two clean ways to position items across multiple rows and columns: **Line-Based Placement** (`grid-column`, `grid-row`) for precise spanning, and **Named Template Areas** (`grid-template-areas`) for readable, ASCII-like page skeletons that reflow effortlessly at breakpoints.

---

## Line-Based Placement (`grid-column` & `grid-row`)

Grid lines are **1-indexed** from the start edge and **negative-indexed** from the explicit end edge (`-1` always means the last explicit line!).

```text
Lines:   1        2        3        4   (or -4, -3, -2, -1)
      1  +--------+--------+--------+
         |  Item A (1 / -1)         |   ◄── spans ALL explicit columns!
      2  +--------+-----------------+
         |  Side  |  Main (2 / 4)   |
      3  +--------+-----------------+
```

```css
.banner {
  grid-column: 1 / -1;              /* Start line 1 to last explicit line */
}

.featured-card {
  grid-column: span 2;              /* Span 2 tracks from auto-placed position */
  grid-row: 2 / 4;                  /* Occupy rows 2 and 3 */
}

/* Shorthand: grid-area: row-start / col-start / row-end / col-end */
.overlay-box {
  grid-area: 1 / 1 / 2 / 2;         /* Multiple items CAN occupy the same cell! */
}
```

**Tip:** Overlapping two items in the exact same grid cell (e.g., an image + text caption overlay) often replaces fragile `position: absolute` hacks cleanly!

---

## Named Regions with `grid-template-areas`

`grid-template-areas` lets you draw your layout visually right inside CSS—making mobile-to-desktop reflow immediately readable:

```css
/* Mobile-first single-column stack */
.page {
  display: grid;
  min-height: 100svh;
  gap: 1rem;
  grid-template-columns: 1fr;
  grid-template-rows: auto auto 1fr auto;
  grid-template-areas:
    "header"
    "nav"
    "main"
    "aside"
    "footer";
}

.site-header { grid-area: header; }
.site-nav    { grid-area: nav; }
.site-main   { grid-area: main; }
.site-aside  { grid-area: aside; }
.site-footer { grid-area: footer; }

/* Desktop 3-column Holy Grail layout — zero HTML changes! */
@media (min-width: 1024px) {
  .page {
    grid-template-columns: 220px 1fr 260px;
    grid-template-rows: auto 1fr auto;
    grid-template-areas:
      "header  header  header"
      "nav     main    aside"
      "footer  footer  footer";
  }
}
```

### Rules for `grid-template-areas`

| Rule | Valid? | Notes |
| --- | --- | --- |
| Every named area must form a **single rectangle** | Yes | L-shapes or disconnected cells invalidate the rule |
| Same number of tokens in every row string | Yes | Uneven row lengths break parsing |
| Empty cell marker | `.` (dot) | e.g., `"header header header" ". main ."` |

---

## Interview Takeaways

- **What does `grid-column: 1 / -1` do?** Spans an item across every column of the **explicit** grid regardless of how many columns exist (note: it stops at the end of *explicit* columns, not implicit ones).
- **Can two grid items overlap without `position: absolute`?** Yes—assigning both items to the same cell or overlapping tracks layers them cleanly; control front-to-back order with `z-index`.
- **When choose `grid-template-areas` over line numbers?** Use `grid-template-areas` for macro page shells (dashboards, articles) where visual clarity shines; use `span` / line numbers for card grids and dynamic bento layouts.
- **Next topic:** [Grid Alignment, Grid vs Flexbox & `subgrid` Overview](topic://t-5-17).', 'markdown', 'Line-based placement with positive/negative indices (1 / -1), span keyword, intentional overlapping cells, mobile-to-desktop grid-template-areas Holy Grail layout, and rectangular area syntax rules.', 'gfg_aligned', NOW(), 2),
('t-5-17', 'c-5-5', 'Grid Alignment, Grid vs Flexbox & `subgrid` Overview', 'Intermediate', '## Overview

CSS Grid separates alignment into **track alignment** (positioning the entire grid inside its container) and **item alignment** (positioning items inside their individual cells). Understanding those properties alongside **Grid vs Flexbox** trade-offs and modern **`subgrid`** completes your CSS layout toolkit.

---

## Grid Alignment Properties

```text
Items inside their cells:     justify-items  / align-items
Whole grid inside container:  justify-content / align-content
Single item override:         justify-self   / align-self
```

| Shorthand | Expanded | Use |
| --- | --- | --- |
| `place-items: center` | `align-items` + `justify-items` | Center inside every cell |
| `place-content: center` | `align-content` + `justify-content` | Center entire grid |
| `place-self: end start` | `align-self` + `justify-self` | Pin one item in its cell |

```css
.center-box { display: grid; place-items: center; }
```

---

## Grid vs Flexbox: Choosing the Right Tool

| Criterion | Flexbox ([Step 5 Lec 4](topic://t-5-12)) | CSS Grid |
| --- | --- | --- |
| **Dimensionality** | **1D** — row OR column at a time | **2D** — rows AND columns together |
| **Who drives sizing?** | **Content-first** (items push outward) | **Layout-first** (tracks constrain items) |
| **Cross-row alignment** | Wrapped rows size independently | Strict vertical + horizontal alignment across rows |
| **Item overlap** | Needs negative margins / absolute | Native overlapping cells |
| **Best use cases** | Navbars, button groups, badges, card interiors | Page shells, dashboards, photo galleries, bento grids |

**Real-world rule of thumb:** Use **Grid** for the macro layout matrix and **Flexbox** inside individual components/cells—they compose together seamlessly!

---

## Aligning Nested Cards with `subgrid`

`subgrid` lets a child grid inherit its parent''s exact row/column tracks so uneven card titles, bodies, and buttons align horizontally:

```text
Card 1              Card 2                Card 3
+----------------+  +------------------+  +----------------+
| Title          |  | Very Long Title  |  | Title          | ◄─ Row 1
+----------------+  +------------------+  +----------------+
| Description    |  | Description      |  | Description    | ◄─ Row 2
+----------------+  +------------------+  +----------------+
| [ Read More ]  |  | [ Read More ]    |  | [ Read More ]  | ◄─ Row 3
+----------------+  +------------------+  +----------------+
```

```css
.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 1.5rem;
}
.card {
  display: grid;
  grid-row: span 3;
  grid-template-rows: subgrid;      /* Inherits parent row track sizes */
  gap: 0.75rem;
}
```

---

## Interview Takeaways

- **`justify-items` vs `justify-content` in Grid:** `justify-items` aligns each item *inside its cell*; `justify-content` shifts the *entire group of grid tracks* inside leftover container space.
- **Can Grid replace Flexbox entirely?** Not cleanly—Flexbox excels at intrinsic 1D flow where content defines width (e.g., variable-width tag pills or toolbar links).
- **What problem does `subgrid` solve?** It eliminates jagged, misaligned headings/bodies/footers across adjacent grid cards without brittle fixed `min-height` hacks.
- **Next topic:** [Mobile-First Design & Breakpoint Strategy](topic://t-5-18).', 'markdown', 'All 6 Grid alignment properties and place-* shorthands, Grid vs Flexbox decision matrix (1D content-first vs 2D layout-first), and CSS subgrid for aligning nested card titles, bodies, and footers across rows.', 'gfg_aligned', NOW(), 3),
('t-5-18', 'c-5-6', 'Mobile-First Design & Breakpoint Strategy', 'Beginner', '## Overview

**Mobile-First Design** means writing base CSS for the smallest, simplest screen first (single column, touch-friendly targets, lightweight assets), then **progressively enhancing** layout complexity with `min-width` queries as viewport space grows. It produces smaller, faster, easier-to-debug stylesheets than desktop-first `max-width` overrides.

```text
Mobile-First (Progressive Enhancement)       Desktop-First (Graceful Degradation)
base  = 320px+ single column                 base = 1440px multi-column
  └── @media (min-width: 768px)  2-col         └── @media (max-width: 1023px) undo floats
        └── @media (min-width: 1024px) 3-col         └── @media (max-width: 767px)  undo grid
```

---

## Required Foundation: The Viewport Meta Tag

Without this tag in `<head>` (see [Meta Tags](topic://t-3-2)), mobile browsers pretend the screen is ~980px wide and zoom everything out to tiny unreadable text:

```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

---

## Mobile-First vs Desktop-First Comparison

| Aspect | Mobile-First (`min-width`) | Desktop-First (`max-width`) |
| --- | --- | --- |
| **Base styles** | Simple linear stack (no resets needed) | Complex multi-column layout |
| **Media query job** | **Adds** columns & enhancements | **Undoes/overrides** complex rules |
| **Mobile performance** | Skips parsing unnecessary desktop rules | Mobile devices download & override desktop layout |
| **Framework standard** | Tailwind (`sm:`, `md:`, `lg:`), Bootstrap | Legacy sites retrofitted for mobile |

---

## Content-Driven Breakpoint Strategy

Rather than chasing exact phone model widths (which change every year), set a **small set of semantic breakpoints** where your actual content starts feeling cramped or overly stretched:

| Token | Width | Layout Shift |
| --- | --- | --- |
| Base | `0–639px` | 1-col stack, drawer nav, full-width CTAs |
| `sm` | `640px` (`40rem`) | Large phones, compact 2-up pairs |
| `md` | `768px` (`48rem`) | Tablets: 2-col layouts, expanded nav |
| `lg` | `1024px` (`64rem`) | Laptops: sidebar + main, 3–4 cols |
| `xl` | `1280px` (`80rem`) | Wide desktops: capped reading width |

```css
/* Base: Mobile (< 768px) */
.feature-grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
}

/* Tablet and up */
@media (min-width: 48rem) {
  .feature-grid {
    grid-template-columns: repeat(2, 1fr);
    gap: 1.5rem;
  }
}

/* Desktop and up */
@media (min-width: 64rem) {
  .feature-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}
```

**Tip:** Remember that *many* layouts need zero breakpoints at all when built with fluid primitives like `clamp()`, `min()`, and Grid `repeat(auto-fit, minmax())`!

---

## Interview Takeaways

- **Why is `min-width` preferred over `max-width` in modern CSS?** It avoids overriding complex desktop declarations back to simple stacks, resulting in leaner CSS and matching Tailwind''s mobile-first prefix convention.
- **Should you create breakpoints for specific devices (e.g., iPhone 15 = `393px`)?** No—design **content-driven breakpoints** where typography or cards break visually, and keep the breakpoint count small (3–5 tiers).
- **What happens if you omit `<meta name="viewport">`?** Mobile browsers render inside a virtual ~980px layout viewport and shrink the page down, preventing your mobile media queries from firing.
- **Next topic:** [Media Queries (`@media`) & Container Queries (`@container`)](topic://t-5-19).', 'markdown', 'Progressive enhancement mobile-first CSS (min-width) vs desktop-first (max-width), required viewport meta tag, semantic content-driven breakpoint tiers (sm/md/lg/xl), and combining breakpoints with fluid sizing.', 'gfg_aligned', NOW(), 1),
('t-5-19', 'c-5-6', 'Media Queries (`@media`) & Container Queries (`@container`)', 'Intermediate', '## Overview

**Media Queries (`@media`)** adapt styles to the **entire viewport** or user device preferences (dark mode, reduced motion, pointer precision, print). **Container Queries (`@container`)** adapt a component based on the size of its **parent container**—unlocking truly reusable UI cards that work anywhere from a narrow sidebar to a wide hero slot.

```text
@media     ──►  Measures the WHOLE browser viewport (macro page layout)
@container ──►  Measures the component''s PARENT box (reusable widget layout)
```

---

## `@media` vs `@container` Comparison

| Feature | `@media` Query | `@container` Query |
| --- | --- | --- |
| **Measures** | Browser viewport width/height & user prefs | Nearest ancestor with `container-type` |
| **Best for** | Page shells, navbars, print styles, dark mode | Cards, widgets, sidebars, dashboard tiles |
| **Component reuse** | Rigid (breaks inside narrow sidebar on desktop!) | **Self-contained** (adapts wherever placed) |
| **Setup required** | None (built in) | Parent must set `container-type: inline-size` |

---

## Modern `@media` Syntax & User Preferences

CSS Media Queries Level 4 supports clean **range syntax** (`width >= 768px`) as well as device capability and preference checks:

```css
/* Modern range syntax (equivalent to min-width: 48rem) */
@media (width >= 48rem) {
  .layout { grid-template-columns: 260px 1fr; }
}

/* Respect OS color scheme preference */
@media (prefers-color-scheme: dark) {
  :root { color-scheme: dark; }
}

/* Avoid sticky :hover effects on touchscreens */
@media (hover: hover) and (pointer: fine) {
  .card:hover { transform: translateY(-2px); }
}

/* Clean printer output */
@media print {
  .site-nav, .cookie-banner { display: none; }
}
```

---

## Component-Driven Layouts with `@container`

Imagine one `<article class="story-card">` rendered inside **both** a 300px sidebar and a 900px main column *on the exact same desktop screen*:

```css
/* 1. Declare the containment context on the parent slot (NOT on the card itself!) */
.card-slot {
  container-type: inline-size;      /* Tracks width only (avoid size unless height is fixed) */
  container-name: story;            /* Optional name to target a specific ancestor */
}

/* 2. Default stacked card (narrow slot) */
.story-card {
  display: grid;
  gap: 0.75rem;
}

/* 3. Switch to horizontal split ONLY when THIS slot is >= 480px wide */
@container story (min-width: 480px) {
  .story-card {
    grid-template-columns: 200px 1fr;
    align-items: center;
  }
}
```

### Container Query Units

Inside a container context you also gain `cqi` / `cqb` (1% of container inline/block size), e.g., `font-size: clamp(1rem, 4cqi, 1.75rem)`.

---

## Interview Takeaways

- **Why couldn''t `@media` alone solve reusable card components?** On a 1440px desktop, a card placed inside a 280px sidebar still triggers `@media (min-width: 1024px)` and renders cramped side-by-side columns. `@container` queries measure the *slot width*, not the screen width.
- **Why use `container-type: inline-size` instead of `size`?** `size` forces height containment too, collapsing auto-height parents to `0px`. `inline-size` tracks width safely while keeping natural block height.
- **Note on the rule target:** A `@container` query can style **descendants** of the container—never the container element itself.
- **Next topic:** [CSS Custom Properties (Variables) & Dark/Light Theming](topic://t-5-20).', 'markdown', '@media range syntax, preference/pointer/print queries, reusable component layouts via @container (container-type: inline-size), named containers, and container query units (cqi/cqb).', 'gfg_aligned', NOW(), 2),
('t-5-20', 'c-5-6', 'CSS Custom Properties (Variables) & Dark/Light Theming', 'Beginner', '## Overview

**CSS Custom Properties** (`--token`, read via `var()`) are runtime variables that follow the [Cascade and Inheritance](topic://t-5-3). Unlike Sass variables (compiled away at build time), custom properties live in the DOM—making **Light/Dark theming**, **design tokens**, and **dynamic JS updates** effortless without reloading.

```text
Primitive (--slate-900) ──► Semantic (--color-bg, --color-text) ──► Components
                                  ▲ swapped on [data-theme="dark"]
```

---

## CSS Custom Properties vs Sass Variables

| Feature | CSS Custom Properties (`--var`) | Sass Variables (`$var`) |
| --- | --- | --- |
| **Evaluated** | **Runtime** in the browser | Build/compile time only |
| **Cascade / inheritance** | **Yes** (override per subtree) | No (lexical scope) |
| **Dynamic (`@media` / JS)** | **Yes** (`style.setProperty`) | No |
| **Built-in fallbacks** | Yes (`var(--accent, #2563eb)`) | Manual guards |
| **In `@media` condition?** | **No** (`min-width: var(--bp)` invalid) | Yes |

---

## Light / Dark Theme Architecture

Combine `:root` tokens, OS `prefers-color-scheme`, and an explicit `[data-theme]` override:

```css
:root {
  color-scheme: light;
  --color-bg: #f8fafc;
  --color-surface: #ffffff;
  --color-text: #0f172a;
  --color-border: #e2e8f0;
  --color-accent: #2563eb;
  --radius-md: 10px;
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    color-scheme: dark;
    --color-bg: #0f172a;
    --color-surface: #1e293b;
    --color-text: #f1f5f9;
    --color-border: #334155;
    --color-accent: #60a5fa;
  }
}

:root[data-theme="dark"] {
  color-scheme: dark;
  --color-bg: #0f172a;
  --color-surface: #1e293b;
  --color-text: #f1f5f9;
  --color-border: #334155;
  --color-accent: #60a5fa;
}

.card {
  background: var(--color-surface);
  color: var(--color-text);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}
```

### Fallbacks & Local Scoping

```css
.badge {
  background: var(--badge-bg, var(--color-accent, #2563eb));
}
.badge--danger { --badge-bg: #dc2626; }   /* Scoped override, zero duplication */
```

---

## Interview Takeaways

- **Why set `color-scheme: light dark`?** It automatically themes native scrollbars, `<input type="date">`, checkboxes, and canvas backgrounds alongside your custom tokens.
- **Invalid value vs undefined variable:** With `--color: 42px; color: var(--color, red);`, the fallback `red` is **not** used because `--color` *is* defined; CSS invalidates the declaration at computed-value time and falls back to `inherit`/`initial`.
- **Updating from JS:** `document.documentElement.style.setProperty(''--color-accent'', ''#10b981'')`.
- **Next topic:** [Transforms, Transitions, Keyframe Animations & `prefers-reduced-motion`](topic://t-5-21).', 'markdown', 'Runtime CSS custom properties vs compile-time Sass variables, primitive-to-semantic token architecture, light/dark theming with color-scheme + prefers-color-scheme + [data-theme], var() fallbacks, and JS updates.', 'gfg_aligned', NOW(), 3),
('t-5-21', 'c-5-6', 'Transforms, Transitions, Keyframe Animations & `prefers-reduced-motion`', 'Intermediate', '## Overview

Smooth motion gives users immediate feedback and spatial orientation—**if** it stays at 60fps and respects accessibility. In CSS3, **Transforms** move/scale/rotate elements on the GPU, **Transitions** interpolate between two states (e.g., hover), **Keyframes** orchestrate multi-step loops, and **`prefers-reduced-motion`** protects users sensitive to vestibular motion.

```text
Smooth 60fps Animation Budget:  16.6ms / frame
Safe (Composite only):          transform, opacity, clip-path/filter*
Expensive (Triggers Reflow):    width, height, top, left, margin, padding
```

*(See [Layout, Paint & GPU Compositing Pipeline](topic://t-1-11) for why composited properties stay silky smooth.)*

---

## Transitions vs Keyframe Animations

| Feature | `transition` | `@keyframes` + `animation` |
| --- | --- | --- |
| **Trigger** | State change (`:hover`, `.is-open`, focus) | Auto-runs on load or class toggle |
| **Steps** | 2 states (`from` → `to`) | Arbitrary steps (`0%`, `40%`, `100%`) |
| **Looping / Direction** | Runs once per toggle | Supports `infinite`, `alternate`, `forwards` |
| **Best for** | Buttons, drawers, tooltips, focus rings | Loading spinners, skeletons, toast entrances |

---

## GPU-Friendly CSS Examples

```css
/* Transform + opacity transition (zero layout reflow!) */
.btn {
  transition:
    transform 160ms cubic-bezier(0.2, 0.8, 0.2, 1),
    opacity 160ms ease;
}
.btn:hover {
  transform: translateY(-2px);
}
.btn:active {
  transform: translateY(0) scale(0.98);
}

/* Multi-step spinner animation */
@keyframes spin {
  to { transform: rotate(360deg); }
}
.spinner {
  width: 24px;
  height: 24px;
  border: 3px solid #cbd5e1;
  border-top-color: #2563eb;
  border-radius: 50%;
  animation: spin 0.7s linear infinite;
}

/* Slide-in toast keeping final state with `forwards` */
@keyframes slideIn {
  from { opacity: 0; transform: translateY(12px); }
  to   { opacity: 1; transform: translateY(0); }
}
.toast {
  animation: slideIn 220ms ease-out forwards;
}
```

**Tip on `will-change`:** Use `will-change: transform;` sparingly and only right before heavy animations—applying it to dozens of nodes wastes GPU VRAM.

---

## Mandatory Accessibility: `prefers-reduced-motion`

Some users experience dizziness, nausea, or migraines from parallax scrolling, zooming, or bouncing motion. Always honor their OS setting globally:

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

---

## Interview Takeaways

- **Why animate `transform: translateX()` instead of `left` or `margin-left`?** `left`/`margin-left` force Layout (Reflow) + Paint on every frame on the CPU. `transform` and `opacity` run on the **GPU compositor thread**, keeping animations smooth at 60fps.
- **Does `transform: translateY(20px)` shift neighboring elements?** No—transforms affect only the rendered layer visually; the element''s normal-flow layout box stays untouched.
- **What does `animation-fill-mode: forwards` do?** It retains the final keyframe''s computed styles after the animation completes instead of snapping back to the starting state.
- **Next topic:** [Contrast, `:focus-visible` Rings & Responsive Media (`aspect-ratio`, `object-fit`)](topic://t-5-22).', 'markdown', '60fps compositor budget (transform/opacity vs reflow properties), transitions vs @keyframes animations, animation-fill-mode: forwards, cautious will-change usage, and mandatory prefers-reduced-motion accessibility guard.', 'gfg_aligned', NOW(), 4),
('t-5-22', 'c-5-6', 'Contrast, `:focus-visible` Rings & Responsive Media (`aspect-ratio`, `object-fit`)', 'Beginner', '## Overview

Great responsive CSS is **accessible and visually stable** on every screen. This final topic combines three high-impact production essentials: **WCAG color contrast**, keyboard-friendly **`:focus-visible` rings**, and distortion-free **responsive media** using `aspect-ratio` and `object-fit` to prevent Cumulative Layout Shift (**CLS**).

---

## WCAG Color Contrast Ratios

Insufficient contrast makes text unreadable in sunlight or for users with low vision. Follow WCAG 2.1 AA minimums (check live inside [Chrome DevTools](topic://t-1-19) Elements / Lighthouse):

| Text Type | WCAG AA Minimum | WCAG AAA Target |
| --- | --- | --- |
| Normal body text (`< 24px`, or `< 18.66px` bold) | **`4.5 : 1`** | `7 : 1` |
| Large text (`>= 24px`, or `>= 18.66px` bold) | **`3.0 : 1`** | `4.5 : 1` |
| UI components & focus indicators (buttons, borders, icons) | **`3.0 : 1`** | — |

Never rely on color **alone** to communicate errors or status—pair red error borders with icons and clear text messages.

---

## Keyboard Focus Rings with `:focus-visible`

Removing focus outlines (`outline: none;`) breaks [keyboard navigation](topic://t-3-15) completely. Instead, use **`:focus-visible`** so rings appear cleanly for keyboard `Tab` users without cluttering mouse clicks:

```css
/* Remove mouse-click ring ONLY when :focus-visible is supported */
:focus-visible {
  outline: 3px solid #2563eb;
  outline-offset: 2px;                /* Clean gap between button and focus ring */
}

/* Keep focus ring visually separate from rounded card edges */
.btn:focus-visible {
  border-radius: 6px;
}

/* Accessible visually-hidden utility (keeps text readable by screen readers!) */
.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip-path: inset(50%);
  white-space: nowrap;
  border: 0;
}
```

---

## Responsive Media: `aspect-ratio` & `object-fit`

Reserving frame space before media loads prevents **CLS jumps** (pair with HTML `width`/`height` from [Images & Lazy Loading](topic://t-3-7)):

```css
.card-thumb {
  width: 100%;
  aspect-ratio: 16 / 9;             /* Replaces padding-bottom % hack */
  overflow: hidden;
  border-radius: 8px;
}
.card-thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;                /* Crop cleanly without distortion */
  object-position: center top;
}
```

| `object-fit` | Keeps Ratio? | Fills Box? | Best Use |
| --- | --- | --- | --- |
| `cover` | **Yes** | **Yes** (crops) | Avatars, banners, cards |
| `contain` | **Yes** | No (letterbox) | Logos, diagrams |
| `fill` *(default)* | **No** (distorts) | Yes | Rarely desired |
| `scale-down` | Yes | If larger | Icons avoiding upscaling |

---

## Interview Takeaways

- **Why is `:focus-visible` better than `:focus` for buttons?** `:focus-visible` uses browser heuristics to display a crisp focus outline for keyboard navigation while suppressing distracting rings after mouse clicks—keeping UX and accessibility aligned.
- **Why never write `*:focus { outline: none; }`?** It leaves keyboard-only users completely blind to which control is active (direct WCAG 2.1 failure).
- **How do `aspect-ratio` and `object-fit: cover` work together?** `aspect-ratio` reserves exact frame geometry upfront (zero CLS), while `object-fit: cover` fills that frame cleanly without stretching or squishing the image.
- **Step 5 complete!** Apply every technique next in **Step 6: Mini Project 2 - Responsive UI**.', 'markdown', 'WCAG 2.1 AA/AAA color contrast ratios, keyboard-friendly :focus-visible outlines with outline-offset, accessible .sr-only utility, CLS prevention via aspect-ratio, and object-fit/object-position comparison table.', 'gfg_aligned', NOW(), 5),
('t-7-1', 'c-7-1', 'JS Engines & Running JS in Browser vs Node.js', 'Beginner', '## Overview

JavaScript is a single-threaded, garbage-collected, dynamically typed language run inside a **JavaScript Engine** that parses source code, JIT-compiles hot paths to machine code, and manages memory. While the core language follows **ECMAScript**, the host runtime (**Browser** vs **Node.js**) provides different APIs.

---

## Inside a Modern JS Engine (V8 Pipeline)

Chrome and Node.js run Google''s **V8** engine (Firefox: SpiderMonkey; Safari: JavaScriptCore). Modern engines pair an interpreter with an optimizing JIT compiler:

```text
Source -> Parser (AST) -> Ignition (Bytecode Interpreter)
                                |
                       Hot-path profiling
                                v
                  TurboFan (Optimizing JIT -> Machine Code)
                        (Deoptimizes if types change)
```

1. **Parser:** Builds the **Abstract Syntax Tree (AST)**; syntax errors fail before execution.
2. **Ignition:** Converts AST to bytecode for fast startup.
3. **TurboFan:** Compiles hot functions into native machine code using observed types; **deoptimizes** if assumptions break.

Memory splits into the **Call Stack** (frames/primitives) and **Memory Heap** (objects/closures) — see [Primitive vs Reference Types](topic://t-7-3) and [Execution Context](topic://t-7-10).

---

## Browser vs Node.js Runtime

| Aspect | Browser | Node.js |
| --- | --- | --- |
| **Global object** | `window` (`globalThis`) | `global` (`globalThis`) |
| **Host APIs** | DOM, `document`, `localStorage`, History | `fs`, `path`, `http`, `process`, `Buffer` |
| **Shared APIs** | `fetch`, `URL`, `setTimeout`, `crypto` | Same modern core APIs |
| **Modules** | ES Modules (`<script type="module">`) | ES Modules & CommonJS (`require`) |
| **Security** | Sandboxed (no raw OS/filesystem) | Full OS permissions of process |
| **Script loading** | `<script defer>`, `async`, module ([guide](topic://t-1-12)) | `node app.js` / npm scripts |

---

## Detecting the Runtime with `globalThis`

```javascript
console.log(typeof globalThis); // "object" (ES2020 universal global)

const isBrowser = typeof window !== ''undefined'' && typeof document !== ''undefined'';
const isNode = typeof process !== ''undefined'' && Boolean(process.versions?.node);

console.log({ isBrowser, isNode });
// Node.js: { isBrowser: false, isNode: true }
// Browser: { isBrowser: true, isNode: false }

if (isNode) console.log(''Node:'', process.version);
```

In ES modules, top-level variables stay module-scoped (not on `window`/`global`) and top-level `this` is `undefined`.

---

## Interview Takeaways

- **Compiled or interpreted?** **JIT-compiled**: bytecode runs immediately, hot paths compile to machine code.
- **Hidden classes:** Consistent object shapes let V8 optimize property lookup; adding/deleting keys dynamically triggers deoptimization.
- **Single-threaded ≠ blocking:** The host delegates I/O and timers via the [Event Loop](topic://t-8-11).
- **Use `globalThis`** for portable browser/Node library code.', 'markdown', 'V8 JIT pipeline (Parser/AST -> Ignition bytecode -> TurboFan optimizing compiler & deoptimization), Call Stack vs Memory Heap, Browser vs Node.js runtime APIs, globalThis, and hidden classes.', 'gfg_aligned', NOW(), 1),
('t-7-2', 'c-7-1', '`var`, `let`, `const` & Block / Function / Global Scope', 'Beginner', '## Overview

JavaScript declares variables with `var`, `let`, and `const`, which differ in **scope**, **re-declaration**, **reassignment**, **hoisting/TDZ**, and global attachment. Choosing the right keyword prevents accidental leaks and mutation bugs.

---

## `var` vs `let` vs `const`

| Feature | `var` | `let` | `const` |
| --- | --- | --- | --- |
| **Scope** | Function (or global) | Block (`{ }`) | Block (`{ }`) |
| **Re-declaration** | Allowed (overwrites) | `SyntaxError` | `SyntaxError` |
| **Reassignment** | Allowed | Allowed | `TypeError` |
| **Initializer required** | No (`undefined`) | No (`undefined`) | Yes (`SyntaxError`) |
| **Hoisting & TDZ** | Hoisted as `undefined` | Hoisted (**TDZ**) | Hoisted (**TDZ**) |
| **Global `window` prop** | Yes (classic script) | No | No |

---

## Scope Levels

- **Global:** Outside functions/blocks (module bindings stay private to the module).
- **Function:** `var` ignores `if`/`for`/`while` blocks and belongs to the entire function.
- **Block:** `{ ... }` isolates `let` and `const`.

```javascript
function demoScope() {
  if (true) {
    var leaked = ''function-scoped'';
    let contained = ''block-scoped'';
    console.log(contained); // "block-scoped"
  }
  console.log(leaked); // "function-scoped" (escaped if-block!)
  // console.log(contained); // ReferenceError
}
demoScope();
```

---

## Classic Interview Trap: `var` vs `let` in Loops

```javascript
for (var i = 0; i < 3; i++) {
  setTimeout(() => console.log(''var:'', i), 0);
}
// Output: var: 3, var: 3, var: 3  (single shared binding)

for (let j = 0; j < 3; j++) {
  setTimeout(() => console.log(''let:'', j), 0);
}
// Output: let: 0, let: 1, let: 2  (fresh binding per iteration)
```

Callbacks execute *after* the loop finishes via [closures](topic://t-7-11), so `var` reads the final value `3`.

---

## `const` Binding vs Immutability

`const` locks the **reference binding**, not the object''s internal properties:

```javascript
const user = { name: ''Asha'', role: ''SDE'' };
user.role = ''Senior SDE''; // Allowed!
console.log(user.role);   // "Senior SDE"
// user = {};             // TypeError: Assignment to constant variable

const config = Object.freeze({ retries: 3 });
config.retries = 10;      // Ignored in sloppy mode; TypeError in strict mode
console.log(config.retries); // 3
```

Inner `let`/`const` safely **shadows** an outer variable, whereas shadowing an outer `let` with an inner `var` inside the same function throws `SyntaxError` (**illegal shadowing**).

---

## Interview Takeaways

- **Rule of thumb:** Default to `const`, use `let` when reassigning, and avoid `var`.
- **TDZ:** `let` and `const` *are* hoisted but throw `ReferenceError` if read before declaration ([Hoisting & TDZ](topic://t-7-10)).
- **`const` objects** are still mutable unless frozen or copied immutably ([Shallow vs Deep Copy](topic://t-7-19)).', 'markdown', 'Comparison of var, let, and const across scope, re-declaration, reassignment, hoisting/TDZ, global object attachment, loop closure trap, const binding vs immutability, Object.freeze, and illegal shadowing.', 'gfg_aligned', NOW(), 2),
('t-7-3', 'c-7-1', 'Primitive Types vs Reference Types & Memory Model', 'Beginner', '## Overview

Every JavaScript value is either a **Primitive** (immutable, copied by value) or a **Reference / Object** (mutable, stored on the heap, copied by reference). This split explains most accidental mutation and equality bugs.

---

## 7 Primitives vs Reference Types

| Category | Types | Mutability | Copy Semantics |
| --- | --- | --- | --- |
| **Primitive** | `string`, `number`, `bigint`, `boolean`, `undefined`, `symbol`, `null` | Immutable | By **value** |
| **Reference** | Objects `{}`, arrays `[]`, functions, `Date`, `RegExp`, `Map`, `Set` | Mutable | By **reference** |

Functions are callable objects (`typeof fn === ''function''`); arrays are specialized objects (`Array.isArray([]) === true`).

---

## Stack vs Heap Memory Model

```text
   STACK (bindings)                HEAP (dynamic objects)
+------------------+            +-------------------------+
| a = 10           |            |                         |
| b = 10 (copy)    |            |  0xA1: { name: "Riya" } |
| u1 = 0xA1 -------+----------->|                         |
| u2 = 0xA1 -------+----------->|  (shared reference!)    |
+------------------+            +-------------------------+
```

---

## Value vs Reference in Action

```javascript
// Primitives: independent copies & immutable
let score = 50;
let backup = score;
backup = 99;
console.log(score, backup); // 50 99

// References: shared heap object
const original = { name: ''Riya'', skills: [''JS''] };
const alias = original;
alias.skills.push(''Node'');
console.log(original.skills);     // [''JS'', ''Node''] — mutated!
console.log({ a: 1 } === { a: 1 }); // false (different addresses)
console.log(alias === original);    // true  (same address)
```

---

## Call-by-Sharing in Functions

JS passes all arguments by value—for objects, that copied value is the reference pointer:

```javascript
function update(obj) {
  obj.count += 1;       // Mutates caller''s object
  obj = { count: 999 }; // Rebinds local parameter only
}

const state = { count: 1 };
update(state);
console.log(state.count); // 2 (NOT 999)
```

- **`undefined`:** Default for uninitialized/missing values. **`null`:** Intentional emptiness (`typeof null === ''object''` bug).
- **`Symbol`:** Unique collision-free key. **`BigInt`:** Exact integers beyond `Number.MAX_SAFE_INTEGER`.

---

## Interview Takeaways

- **Autoboxing:** `''hi''.toUpperCase()` works because JS temporarily wraps the primitive in `String`, calls the method, then discards it.
- **Reference equality:** Identical objects/arrays compare `false` with `===` because addresses differ.
- **React state:** Mutating in place keeps the same reference so React may skip re-rendering ([`useState` Immutability](topic://t-11-8)); copy via spread or [deep clone](topic://t-7-19).', 'markdown', '7 primitive types vs reference objects, stack vs heap memory model, copy-by-value vs copy-by-reference, call-by-sharing in functions, null vs undefined, Symbol, BigInt, and primitive autoboxing.', 'gfg_aligned', NOW(), 3),
('t-7-4', 'c-7-1', '`typeof`, Type Conversion & Coercion (`==` vs `===`, Truthy/Falsy)', 'Beginner', '## Overview

JavaScript is dynamically typed and applies **implicit type coercion** across operators. Mastering `typeof`, the **8 falsy values**, and `==` vs `===` eliminates subtle branching and API bugs.

---

## `typeof` Results & Quirks

| Expression | `typeof` | Note |
| --- | --- | --- |
| `''hi''` / `42` / `true` | `''string''` / `''number''` / `''boolean''` | Standard primitives |
| `10n` / `Symbol()` | `''bigint''` / `''symbol''` | ES2020 / ES6 primitives |
| `undefined` / undeclared `x` | `''undefined''` | Safe except inside TDZ |
| `null` | **`''object''`** | Legacy 1995 bug — use `=== null` |
| `[]` / `{}` / `new Date()` | `''object''` | Use `Array.isArray(v)` for arrays |
| `() => {}` / `NaN` | `''function''` / `''number''` | Check `Number.isNaN(v)` ([details](topic://t-7-13)) |

---

## Explicit Conversion vs Implicit Coercion

- `+` favors **strings** if either operand is a string; `-`, `*`, `/` always coerce to **numbers**.

```javascript
console.log(''5'' + 2);              // "52"
console.log(''5'' - 2);              // 3
console.log(true + true);          // 2
console.log(Number(''''));           // 0
console.log(Number(''42px''));       // NaN
console.log(parseInt(''42px'', 10)); // 42 (always pass radix 10)
console.log(Number(null), Number(undefined)); // 0 NaN
```

---

## Truthy vs Falsy Values

Only **8 values** are falsy—everything else (`''0''`, `'' ''`, `[]`, `{}`) is **truthy**:

| The 8 Falsy Values | Surprising Truthy Values |
| --- | --- |
| `false`, `0`, `-0`, `0n`, `''''`, `null`, `undefined`, `NaN` | `''0''`, `'' ''`, `[]`, `{}`, `() => {}`, `new Boolean(false)` |

```javascript
console.log(Boolean(''0''), Boolean([]), Boolean({})); // true true true
console.log([] == false); // true ([] -> "" -> 0 == 0!)
```

---

## `==` vs `===` vs `Object.is()`

| Comparison | `==` | `===` | `Object.is()` |
| --- | --- | --- | --- |
| `''5''` vs `5` | `true` | `false` | `false` |
| `null` vs `undefined` | `true` | `false` | `false` |
| `0` vs `''''` / `false` | `true` | `false` | `false` |
| `NaN` vs `NaN` | `false` | `false` | **`true`** |
| `+0` vs `-0` | `true` | `true` | **`false`** |

```javascript
const val = undefined;
if (val == null) console.log(''null or undefined''); // idiomatic shorthand
console.log(Object.is(NaN, NaN), Object.is(+0, -0)); // true false
```

---

## Interview Takeaways

- **`[] + {}` → `"[object Object]"`:** `[]` coerces to `''''`, `{}` to `''[object Object]''`, and `+` concatenates them.
- **TDZ exception:** `typeof x` is safe on undeclared names, *not* on `let`/`const` inside their [TDZ](topic://t-7-10).
- **Default to `===`** and convert inputs explicitly at API boundaries.', 'markdown', 'typeof quirks (null -> object, NaN -> number, undeclared safety), explicit vs implicit coercion, the 8 falsy values, surprising truthy values, and == vs === vs Object.is().', 'gfg_aligned', NOW(), 4),
('t-7-5', 'c-7-2', 'Operators, Short-Circuiting, Nullish Coalescing (`??`) & Optional Chaining (`?.`)', 'Beginner', '## Overview

JavaScript logical operators return **operand values** (not just booleans) and **short-circuit** to skip unnecessary work. **Nullish coalescing (`??`)** prevents falsy-default bugs, and **optional chaining (`?.`)** safely reads deeply nested properties.

---

## Logical Operators & Short-Circuiting

| Operator | Returns | Typical Use |
| --- | --- | --- |
| `a \|\| b` | First **truthy** operand, else `b` | Fallback (beware `0`, `''''`, `false`) |
| `a && b` | First **falsy** operand, else `b` | Guarded run (`ready && run()`) |
| `a ?? b` | `a` unless `null`/`undefined`, else `b` | Safe default keeping `0`, `''''`, `false` |
| `!!a` | Boolean cast | Explicit truthiness ([Truthy/Falsy](topic://t-7-4)) |

---

## `||` vs `??` (Nullish Coalescing)

```javascript
const port = 0;
const name = '''';

// BUG with ||: overwrites valid falsy values
console.log(port || 3000, name || ''Guest''); // 3000 "Guest"

// SAFE with ??: triggers only on null or undefined
console.log(port ?? 3000, name ?? ''Guest''); // 0 ""
console.log(null ?? ''x'', undefined ?? ''x''); // "x" "x"
```

Mixing `??` directly with `&&` or `||` requires parentheses: `(a || b) ?? c`.

---

## Optional Chaining (`?.`)

`?.` returns `undefined` immediately when the left-hand side is `null` or `undefined`:

```javascript
const user = { profile: { name: ''Kiran'' } };

console.log(user.address?.city ?? ''Unknown''); // "Unknown"
console.log(user.profile?.[''name'']);          // "Kiran"
console.log(user.notify?.(''hi''));             // undefined (no crash)
console.log(user.items?.[0]);                 // undefined
```

`?.` does **not** catch non-functions (e.g., `notify: 42` still throws `TypeError`) and cannot appear on the left side of `=`.

---

## Logical Assignment (ES2021)

```javascript
const opts = { retries: 0, host: null };
opts.retries ||= 3;             // falsy -> 3
opts.retries ??= 5;             // not nullish -> stays 3
opts.host ??= ''localhost'';      // null -> "localhost"
opts.host &&= opts.host.toUpperCase(); // truthy -> "LOCALHOST"
console.log(opts);              // { retries: 3, host: ''LOCALHOST'' }
```

**Precedence snapshot:** `()` → `?. . []` → unary → `**` → `* / %` → `+ -` → `< <= > >=` → `=== !==` → `&&` → `|| / ??` → `?:` → `= / ??=`.

---

## Interview Takeaways

- **Don''t overuse `?.`:** Add it only where `null`/`undefined` is genuinely expected—otherwise it masks real bugs.
- **Classic trap:** `0 || '''' || ''ok''` → `''ok''`, whereas `0 ?? '''' ?? ''ok''` → `0`.
- **Idiomatic pairing:** `obj?.a?.b ?? defaultValue` handles API payloads cleanly.', 'markdown', 'Short-circuit evaluation returning actual operands, || vs ?? (nullish coalescing), optional chaining (?. for properties, dynamic keys, calls), logical assignment (||=, &&=, ??=), and operator precedence.', 'gfg_aligned', NOW(), 1),
('t-7-6', 'c-7-2', 'Conditional Flow (`if`/`else`, `switch` & Ternary Operator)', 'Beginner', '## Overview

Conditional control flow branches execution using `if`/`else`, `switch`, the ternary operator (`? :`), or object/`Map` lookup tables. Picking the clearest form keeps business logic flat and bug-free.

---

## Choosing a Conditional Construct

| Construct | Best For | Comparison | Kind |
| --- | --- | --- | --- |
| `if` / `else` | Ranges, compound logic, guard clauses | Truthy / Falsy | Statement |
| `switch` | One value vs discrete constants | Strict (`===`) | Statement |
| Ternary (`a ? b : c`) | Concise value choice (JSX, `const`) | Truthy / Falsy | Expression |
| Object / `Map` lookup | Data-driven dispatch (no fall-through) | Key equality | Expression |

---

## Guard Clauses (Early Returns)

Flatten nested `if`/`else` chains by returning early on edge cases (relying on [truthy/falsy rules](topic://t-7-4)):

```javascript
function getDiscount(user) {
  if (!user) return 0;
  if (!user.isMember) return 0.05;
  if (user.years >= 3) return 0.2;
  return 0.1;
}
console.log(getDiscount({ isMember: true, years: 4 })); // 0.2
```

---

## `switch`: Strict Matching & Fall-Through

`switch` matches cases using **`===`**. Without `break` or `return`, execution falls through into the next case.

```javascript
function classify(code) {
  switch (code) {
    case 200:
    case 201:
      return ''Success'';       // intentional grouping
    case 400: {
      const msg = ''Bad Req'';  // wrap in { } for case-local let/const!
      return msg;
    }
    case ''200'':
      return ''String 200'';    // distinct because switch uses ===
    default:
      return ''Other'';
  }
}
console.log(classify(201), classify(''200'')); // "Success" "String 200"
```

All `case` branches share **one block scope**, so duplicate `const`/`let` names without `{ }` throw `SyntaxError`.

---

## Ternary Operator & Safe Lookup Tables

```javascript
const access = 20 >= 18 ? ''granted'' : ''denied'';
console.log(access); // "granted"

const ROLE_LABELS = { admin: ''Administrator'', viewer: ''Read-Only'' };
const labelFor = (role) =>
  Object.hasOwn(ROLE_LABELS, role) ? ROLE_LABELS[role] : ''Unknown'';

console.log(labelFor(''admin''), labelFor(''toString'')); // "Administrator" "Unknown"
```

Checking `Object.hasOwn()` (or using a [`Map`](topic://t-7-20)) blocks inherited prototype keys like `''toString''` from matching.

---

## Interview Takeaways

- **`switch` uses `===`:** `case 0:` never matches `''0''` or `false`.
- **Single scope in `switch`:** Wrap `let`/`const` declarations in `{ ... }`.
- **Expression vs statement:** Ternaries produce values directly inside JSX/template literals; `if`/`switch` do not.
- **Keep logic flat:** Prefer early returns and lookup maps over deeply nested ternaries or `if` ladders.', 'markdown', 'Guard clauses with early returns, switch strict (===) matching, fall-through, single block-scope trap in switch cases, ternary expressions vs statements, and safe lookup tables with Object.hasOwn or Map.', 'gfg_aligned', NOW(), 2),
('t-7-7', 'c-7-2', 'Loops (`for`, `while`, `do...while`, `for...of`, `for...in`, `break`/`continue`)', 'Beginner', '## Overview

Loops repeat work until a condition fails or exits early. JavaScript offers classic loops (`for`, `while`, `do...while`) and iteration loops (`for...of`, `for...in`). Knowing which yields **values** vs **keys** avoids common array bugs.

---

## All 5 JavaScript Loops Compared

| Loop | Best For | Iterates Over | `break`/`continue`/`await` |
| --- | --- | --- | --- |
| `for` | Known count or index math | Controlled index | Yes |
| `while` | Unknown count; may run **0 times** | Condition first | Yes |
| `do...while` | Unknown count; runs **≥ 1 time** | Condition last | Yes |
| `for...of` | Arrays, strings, `Map`, `Set` | **Values** (iterables) | Yes |
| `for...in` | Plain object keys | **Enumerable string keys** (+ inherited) | Yes |

Unlike loops, `Array.prototype.forEach()` ignores `break`/`continue` and does **not** pause for `await`.

---

## Classic Loops & Flow Control

- `break` exits the nearest loop immediately; `continue` skips to the next iteration.

```javascript
let sum = 0;
for (let i = 1; i <= 10; i++) {
  if (i % 2 === 0) continue; // skip evens
  sum += i;
  if (sum > 10) break;       // stop early
}
console.log(sum); // 1 + 3 + 5 + 7 = 16

let runs = 0;
do { runs++; } while (runs < 0);
console.log(runs); // 1 (ran once despite false condition)
```

---

## `for...of` vs `for...in`

`for...of` consumes **iterables** (`[Symbol.iterator]`) and yields values. `for...in` walks enumerable string keys—including inherited [prototype](topic://t-8-3) keys—so never use it on arrays.

```javascript
const scores = [10, 20];
scores.extra = ''oops'';

for (const v of scores) console.log(''of:'', v);  // 10, 20
for (const k in scores) console.log(''in:'', k);  // "0", "1", "extra"

// Preferred plain-object iteration: Object.entries() + for...of
const user = { name: ''Dev'', role: ''SDE'' };
for (const [k, v] of Object.entries(user)) {
  console.log(`${k}=${v}`); // "name=Dev", "role=SDE"
}
```

When `for...in` is required, guard with `if (!Object.hasOwn(obj, k)) continue;`.

---

## Interview Takeaways

- **Why avoid `for...in` on arrays?** Keys are strings (`"0"`), extra/inherited keys leak in, and numeric index order isn''t guaranteed for non-index props.
- **`for...of` on `{}` throws:** Plain objects are not iterable—use `Object.keys/values/entries()`.
- **Sequential async:** Always use `for...of` with `await`, never `forEach()`.
- **Loop closure trap:** Declare loop counters with `let`, not `var` ([details](topic://t-7-2)).', 'markdown', 'Comparison of all 5 JS loops, break/continue flow control, for...of (iterable values) vs for...in (enumerable string keys including inherited), Object.hasOwn guards, and why for...of beats forEach for async/early exit.', 'gfg_aligned', NOW(), 3),
('t-7-8', 'c-7-3', 'Function Declarations, Expressions, Arrow Functions & IIFE', 'Beginner', '## Overview

Functions are **first-class citizens** in JavaScript—assignable to variables, passable as arguments, and returnable from other functions. The four primary forms—**Declarations**, **Expressions**, **Arrow Functions**, and **IIFEs**—differ in hoisting, `this`, and `arguments`.

---

## Function Forms Compared

| Feature | Declaration | Expression | Arrow Function |
| --- | --- | --- | --- |
| **Hoisted?** | Full (name + body) | Variable only (`undefined`/TDZ) | Variable only (`undefined`/TDZ) |
| **`this` binding** | Dynamic (call-site) | Dynamic (call-site) | **Lexical** (outer scope) |
| **`arguments`** | Yes | Yes | **No** (use `...args`) |
| **`new` constructor?** | Yes | Yes | **No** (`TypeError`) |
| **Implicit return** | No | No | Yes (no `{ }`) |

---

## Declarations, Expressions & Arrow Functions

```javascript
console.log(add(2, 3)); // 5 (declaration hoisted with body)
function add(a, b) { return a + b; }

// Named expression: aids recursion & stack traces
const fact = function f(n) { return n <= 1 ? 1 : n * f(n - 1); };
console.log(fact(5)); // 120

// Arrow implicit object return MUST wrap { } in ( )
const makeUser = (name) => ({ name, active: true });
console.log(makeUser(''Sara'')); // { name: ''Sara'', active: true }
```

---

## Lexical `this` in Arrow Functions

Arrow functions capture `this` from where they are *defined*, not how they are *called* ([`this` Binding Rules](topic://t-8-1)):

```javascript
const team = {
  name: ''Core'',
  members: [''Ana'', ''Ben''],
  list() {
    return this.members.map((m) => `${this.name}: ${m}`);
  },
  broken: () => this?.name,
};
console.log(team.list());   // [''Core: Ana'', ''Core: Ben'']
console.log(team.broken()); // undefined
```

---

## IIFE (Immediately Invoked Function Expression)

An **IIFE** creates an instant private scope:

```javascript
const counter = (() => {
  let count = 0;
  return { inc: () => ++count, get: () => count };
})();
console.log(counter.inc(), counter.get()); // 1 1
```

Top-level IIFEs are mostly superseded by [ES Modules](topic://t-8-18), though async IIFEs remain handy in classic scripts.

---

## Interview Takeaways

- **Why can''t arrows use `new`?** They lack `[[Construct]]`, `.prototype`, and dynamic `this`.
- **Avoid arrows for:** Object methods using `this`, prototypes, constructors, and DOM handlers needing element `this`.
- **Hoisting:** Function declarations hoist fully; `const fn = () => {}` stays in the [TDZ](topic://t-7-10).', 'markdown', 'First-class functions, hoisting/this/arguments/constructor differences across declarations, expressions, and arrow functions, implicit object-return syntax, lexical this, and IIFE private scoping.', 'gfg_aligned', NOW(), 1),
('t-7-9', 'c-7-3', 'Default Parameters, Rest Parameters & Return Semantics', 'Beginner', '## Overview

Modern JS function signatures rely on **default parameters** (safe missing-argument fallbacks), **rest parameters** (`...args` collecting extra args into a real array), and predictable **return semantics**.

---

## Default Parameters

Defaults activate **only when an argument is omitted or `undefined`**—never for `null`, `0`, `''''`, or `false`:

```javascript
const greet = (name = ''Guest'', retries = 3) => `${name}:${retries}`;
console.log(greet());              // "Guest:3"
console.log(greet(undefined, 0));  // "Guest:0"
console.log(greet(null, 2));       // "null:2" (null skips default!)

// Freshly evaluated per call (safe for mutable defaults)
function append(item, list = []) {
  list.push(item);
  return list;
}
console.log(append(1), append(2)); // [1] [2]

// Earlier params are usable in later defaults
const area = (w, h = w) => w * h;
console.log(area(5)); // 25
```

Defaults cannot reference parameters to their *right* (parameter TDZ throws `ReferenceError`). `fn.length` stops counting at the first default parameter.

---

## Rest (`...args`) vs `arguments`

| Feature | Rest (`...args`) | Legacy `arguments` |
| --- | --- | --- |
| **Type** | True `Array` | Array-like object |
| **Contents** | Remaining un-named args | All passed args |
| **In arrow functions?** | Yes | **No** (`ReferenceError`) |
| **Position rule** | Must be **last** param | N/A |

```javascript
const log = (tag, ...msgs) => `[${tag}] ${msgs.join('' | '')}`;
console.log(log(''INFO'', ''Boot'', ''Port 3000'')); // "[INFO] Boot | Port 3000"

// Rest packs; Spread unpacks (see t-7-18)
console.log(Math.max(...[4, 9, 2])); // 9
```

---

## Return Semantics & ASI Trap

Functions without `return` (or bare `return;`) return `undefined`. Never put a newline immediately after `return` because **Automatic Semicolon Insertion (ASI)** ends the statement:

```javascript
function broken() {
  return // ASI inserts '';'' here!
  { ok: true };
}
function fixed() {
  return { ok: true };
}
console.log(broken(), fixed()); // undefined { ok: true }
```

---

## Interview Takeaways

- **Only `undefined` triggers defaults**—not `null`.
- **Fresh per-call objects:** `list = []` never leaks state across calls.
- **`fn.length`:** `(a, b = 1, c) => {}` has `.length === 1` (rest params also excluded).
- **Prefer `...rest` over `arguments`** — works in arrow functions and supports array methods ([Destructuring & Spread](topic://t-7-18)).', 'markdown', 'Default parameters triggering only on undefined, fresh per-call evaluation, parameter TDZ and fn.length quirks, rest (...args) vs legacy arguments, spread vs rest distinction, and ASI trap after return.', 'gfg_aligned', NOW(), 2),
('t-7-10', 'c-7-3', 'Execution Context, Call Stack, Hoisting & Temporal Dead Zone (TDZ)', 'Intermediate', '## Overview

Each script or function call creates an **Execution Context (EC)** pushed onto the **Call Stack**. Its two-phase lifecycle explains **hoisting**, the **Temporal Dead Zone (TDZ)**, and stack overflow errors.

---

## Two Phases of an Execution Context

1. **Memory Creation Phase (Hoisting):** Scans the scope before line 1 executes:
   - `function` declarations → stored with **full body**.
   - `var` → initialized to `undefined`.
   - `let`, `const`, `class` → allocated **uninitialized** (**TDZ**).
2. **Code Execution Phase:** Assigns values line by line and pushes nested calls onto the LIFO Call Stack.

```text
+--------------------+
| EC: multiply(2, 3) |  <- top (active)
+--------------------+
| EC: calc()         |  <- paused
+--------------------+
| Global EC          |  <- bottom
+--------------------+
```

Infinite recursion exhausts the stack and throws `RangeError: Maximum call stack size exceeded`.

---

## Hoisting Behavior Compared

| Declaration | Access Before Line | Initial State |
| --- | --- | --- |
| `function foo() {}` | Works | Full function |
| `var x = 10` | `undefined` | `undefined` |
| `let y` / `const z` / `class C` | `ReferenceError` | Uninitialized (**TDZ**) |
| `var fn = () => {}` | Calling throws `TypeError` | `undefined` |

```javascript
console.log(greet(), a); // "hi" undefined
// console.log(b);       // ReferenceError: Cannot access ''b'' before initialization

function greet() { return ''hi''; }
var a = 1;
let b = 2;
```

---

## Temporal Dead Zone (TDZ) & Precedence

The **TDZ** spans from entering a block until the `let`/`const`/`class` line runs:

```javascript
let x = ''outer'';
function testTDZ() {
  // Proves inner `let x` IS hoisted — otherwise this would log ''outer''!
  // console.log(x); // ReferenceError
  let x = ''inner'';
  console.log(x); // "inner"
}
testTDZ();

// Function declaration beats var during creation; assignment overwrites at runtime
console.log(typeof val); // "function"
var val = 42;
function val() {}
console.log(typeof val); // "number"
```

---

## Interview Takeaways

- **Do `let`/`const` hoist?** **Yes**—registered in creation phase, left uninitialized in the TDZ (see [`var`, `let`, `const`](topic://t-7-2)).
- **TDZ is temporal, not spatial:** A function defined above `let x` can read `x` if *called* after `x` initializes.
- **Async link:** Queued callbacks run only after the Call Stack clears ([Event Loop](topic://t-8-11)).', 'markdown', 'Two-phase Execution Context lifecycle (memory creation vs execution), LIFO Call Stack and stack overflow, hoisting differences for function/var/let/const/class, TDZ mechanics, and function vs var precedence.', 'gfg_aligned', NOW(), 3),
('t-7-11', 'c-7-3', 'Lexical Scope, Closures, Debounce, Throttle & Memoization', 'Intermediate', '## Overview

**Lexical scope** binds variable visibility by *where code is written*. A **closure** bundles a function with its surrounding lexical environment, keeping outer bindings alive after the outer function returns—powering private state, **debounce**, **throttle**, and **memoization**.

---

## Closures (Live Bindings, Not Snapshots)

```javascript
function makeCounter(start = 0) {
  let count = start;
  return { inc: () => ++count, value: () => count };
}
const c1 = makeCounter(10);
const c2 = makeCounter(0);
console.log(c1.inc(), c1.inc(), c2.inc()); // 11 12 1
```

Because closures hold **live references**, updating an outer variable is visible inside the closure—explaining the `var` loop trap ([`var` vs `let`](topic://t-7-2)) and React [stale closures](topic://t-11-11).

---

## Debounce vs Throttle vs Memoization

| Technique | Rule | Typical Use Case |
| --- | --- | --- |
| **Debounce** | Runs **once after** `delay` ms of silence | Search autocomplete, resize end |
| **Throttle** | Runs **at most once per** `interval` ms | Scroll, mousemove, spam click guard |
| **Memoization** | Caches results by input args | Expensive pure/recursive functions |

```javascript
// 1. Debounce
function debounce(fn, delay) {
  let timer;
  return function (...args) {
    clearTimeout(timer);
    timer = setTimeout(() => fn.apply(this, args), delay);
  };
}

// 2. Throttle
function throttle(fn, interval) {
  let last = 0;
  return function (...args) {
    const now = Date.now();
    if (now - last >= interval) {
      last = now;
      return fn.apply(this, args);
    }
  };
}

// 3. Memoize (use nested Map/WeakMap for non-JSON keys)
function memoize(fn) {
  const cache = new Map();
  return function (...args) {
    const key = JSON.stringify(args);
    if (cache.has(key)) return cache.get(key);
    const res = fn.apply(this, args);
    cache.set(key, res);
    return res;
  };
}

const sq = memoize((n) => n * n);
console.log(sq(12), sq(12)); // 144 (computed), 144 (cached)
```

---

## Interview Takeaways

- **Why `fn.apply(this, args)`?** Preserves call-site `this` when wrapping object methods ([`this` Binding](topic://t-8-1)).
- **Memory leak risk:** Long-lived closures retain referenced outer objects and prevent GC ([Memory Leaks](topic://t-8-22)).
- **Debounce vs Throttle:** Debounce waits for *inactivity*; throttle caps the *execution rate*.
- **Related:** [Call Stack & Hoisting](topic://t-7-10), [`Map`](topic://t-7-20), and [Currying/Polyfills](topic://t-8-19).', 'markdown', 'Lexical scoping, closures capturing live bindings, private state factories, and runnable implementations of debounce, throttle, and memoize preserving this via apply(), plus closure memory considerations.', 'gfg_aligned', NOW(), 4),
('t-7-12', 'c-7-4', 'Template Literals & String Methods (`slice`, `split`, `replace`, `trim`, `includes`)', 'Beginner', '## Overview

Strings are **immutable UTF-16 character sequences**—every string method returns a *new* string without changing the original. Combining **template literals** with core methods covers parsing, formatting, and cleanup concisely.

---

## Template Literals & Tagged Templates

Backticks support multiline text, `${expr}` interpolation, and **tagged templates** (custom processors used for safe escaping or SQL/GraphQL helpers):

```javascript
const user = ''Meera'', items = 3;
console.log(`${user}: ${items} ${items === 1 ? ''item'' : ''items''}`);
// "Meera: 3 items"

function escapeHtml(strings, ...vals) {
  return strings.reduce(
    (out, s, i) => out + s + String(vals[i] ?? '''').replaceAll(''<'', ''&lt;''),
    ''''
  );
}
console.log(escapeHtml`<p>${''<script>''}</p>`); // "<p>&lt;script></p>"
```

---

## Essential String Methods

| Method | Purpose | Example |
| --- | --- | --- |
| `slice(a, b)` | Substring; supports **negative** indices | `''JavaScript''.slice(-6)` → `''Script''` |
| `substring(a, b)` | Swaps if `a > b`; negatives → `0` | `''hello''.substring(3, 1)` → `''el''` |
| `split(sep)` | Splits into array | `''a,b''.split('','')` → `[''a'', ''b'']` |
| `trim()` / `trimStart()` / `trimEnd()` | Strips whitespace | `'' hi ''.trim()` → `''hi''` |
| `replace()` / `replaceAll()` | First match vs all matches | `''a-b-c''.replaceAll(''-'', ''_'')` → `''a_b_c''` |
| `includes()` / `startsWith()` / `endsWith()` | Case-sensitive checks | `''api/v1''.startsWith(''api'')` → `true` |
| `padStart()` / `padEnd()` | Fixed-width padding | `''7''.padStart(2, ''0'')` → `''07''` |
| `at(i)` | Char at index (supports negatives) | `''code''.at(-1)` → `''e''` |

---

## Common Gotchas

```javascript
const s = ''hello'';
s.replace(''h'', ''H'');
console.log(s); // "hello" (immutable — must capture return value!)

console.log(''foo foo''.replace(''foo'', ''bar''));    // "bar foo"
console.log(''foo foo''.replaceAll(''foo'', ''bar'')); // "bar bar"

console.log(''abcdef''.slice(-2), ''abcdef''.substring(-2)); // "ef" "abcdef"

// UTF-16 surrogate-pair quirk for emojis
console.log(''🚀''.length, [...''🚀''].length); // 2 1
```

---

## Interview Takeaways

- **Prefer `slice()` over `substring()`:** Consistent negative indexing and no silent argument swapping. Avoid deprecated `substr()`.
- **Emoji `.length` trap:** JS counts UTF-16 code units (`''🚀''.length === 2`); spread `[...str]` iterates Unicode code points.
- **Related:** Regex methods in [Regular Expressions](topic://t-7-15) and immutability in [Primitives](topic://t-7-3).', 'markdown', 'Immutable UTF-16 strings, template literals and tagged templates, slice vs substring vs deprecated substr, split/trim/replace/replaceAll/includes/padStart/at, and emoji surrogate-pair .length quirk.', 'gfg_aligned', NOW(), 1),
('t-7-13', 'c-7-4', 'Number Precision, `NaN`, `Infinity` & `Math` Helpers', 'Beginner', '## Overview

JavaScript represents standard numbers as **64-bit IEEE 754 floats**, producing famous edge cases: `0.1 + 0.2 !== 0.3`, integer rounding past `2^53 - 1`, `NaN` propagation, and signed zero. Knowing these keeps financial and algorithmic logic accurate.

---

## Precision Limits & IEEE 754

| Constant / Type | Value | Meaning |
| --- | --- | --- |
| `Number.MAX_SAFE_INTEGER` | `9007199254740991` (`2^53 - 1`) | Largest exact integer |
| `Number.EPSILON` | `≈ 2.22e-16` | Gap between `1` and next float |
| `BigInt` (`123n`) | Arbitrary precision | Exact ints beyond 53 bits |

```javascript
console.log(0.1 + 0.2 === 0.3); // false (0.30000000000000004)
const almostEqual = (a, b) => Math.abs(a - b) < Number.EPSILON;
console.log(almostEqual(0.1 + 0.2, 0.3)); // true

// Currency: use integer minor units (cents/paise)
console.log((10 + 20) / 100); // 0.3

// Precision loss past MAX_SAFE_INTEGER
console.log(9007199254740992 === 9007199254740993);   // true (rounded!)
console.log(9007199254740992n === 9007199254740993n); // false (exact)
```

Transmit 64-bit DB IDs as **strings** in [JSON](topic://t-7-20) to prevent silent rounding.

---

## `NaN`, `Infinity` & Validation

| Check | `''abc''` | `NaN` | `Infinity` |
| --- | --- | --- | --- |
| Global `isNaN(x)` | **`true`** (coerces!) | `true` | `false` |
| `Number.isNaN(x)` | **`false`** (strict) | `true` | `false` |
| `Number.isFinite(x)` | `false` | `false` | `false` |
| `Number.isInteger(x)` | `false` | `false` | `false` |

```javascript
console.log(NaN === NaN, Object.is(NaN, NaN));       // false true
console.log(isNaN(''hi''), Number.isNaN(''hi''));        // true false
console.log(1 / 0, -1 / 0, 0 / 0);                   // Infinity -Infinity NaN
```

---

## Essential `Math` Helpers

```javascript
// floor rounds toward -Infinity; trunc drops fraction toward 0
console.log(Math.floor(-2.3), Math.trunc(-2.3)); // -3 -2

// Random integer in [min, max] inclusive (not cryptographically secure!)
const randInt = (min, max) =>
  Math.floor(Math.random() * (max - min + 1)) + min;
console.log(randInt(1, 6));

// toFixed() returns a STRING, not a number
console.log(typeof (3.14159).toFixed(2)); // "string"
```

Use `crypto.randomUUID()` or `crypto.getRandomValues()` for OTPs/tokens, never `Math.random()`.

---

## Interview Takeaways

- **`0.1 + 0.2 !== 0.3`:** Repeating binary fractions in IEEE 754 cause tiny rounding error.
- **Always prefer `Number.isNaN()`** over coercing global `isNaN()`.
- **`Math.floor` vs `Math.trunc`:** Diverge on negative numbers (`-2` vs `-1` for `-1.2`).
- **Related:** Type coercion details in [`typeof` & Coercion](topic://t-7-4).', 'markdown', 'IEEE 754 float precision (0.1 + 0.2), Number.EPSILON, MAX_SAFE_INTEGER and BigInt, global isNaN vs Number.isNaN, Infinity, Math rounding helpers (floor vs trunc for negatives), randInt, and toFixed returning a string.', 'gfg_aligned', NOW(), 2),
('t-7-14', 'c-7-4', '`Date` & `Intl` Formatting Basics', 'Beginner', '## Overview

JavaScript''s `Date` wraps a single **UTC epoch timestamp** (ms since `1970-01-01T00:00:00.000Z`). Store and transmit dates in **UTC ISO 8601**, and format them for users with the built-in **`Intl`** API.

---

## Creating & Reading `Date` Objects

```javascript
const nowMs = Date.now(); // fastest — no Date allocation
const release = new Date(''2026-05-15T10:30:00Z'');
console.log(release.toISOString()); // "2026-05-15T10:30:00.000Z"

// Numeric args: month is 0-INDEXED (0 = Jan, 11 = Dec)!
const d = new Date(2026, 0, 15);
console.log(d.getMonth(), d.getDate(), d.getDay()); // 0, 15, 4 (Thu)
```

---

## Common `Date` Pitfalls

| Pitfall | Problem | Safe Fix |
| --- | --- | --- |
| **0-indexed months** | `new Date(2026, 5, 1)` is June | Use ISO `''2026-05-01''` |
| **`getDay()` vs `getDate()`** | `getDay()` is weekday `0–6` | Use `getDate()` for `1–31` |
| **Date-only ISO string** | Parsed as UTC midnight (shifts in US zones) | Include time/offset or `timeZone: ''UTC''` |
| **In-place mutation** | `d.setDate(...)` mutates `d` | Clone: `new Date(d.getTime())` |
| **`===` comparison** | Compares object refs (`false`) | Compare `d1.getTime() === d2.getTime()` |

```javascript
const start = new Date(''2026-05-15T00:00:00Z'');
const nextWeek = new Date(start.getTime() + 7 * 86_400_000);
console.log(nextWeek.toISOString()); // "2026-05-22T00:00:00.000Z"

console.log(Number.isNaN(new Date(''invalid'').getTime())); // true
```

---

## Built-In `Intl` Formatting (Zero Bundle Cost)

```javascript
const sample = new Date(''2026-05-15T14:30:00Z'');

const dateFmt = new Intl.DateTimeFormat(''en-IN'', {
  dateStyle: ''medium'',
  timeStyle: ''short'',
  timeZone: ''Asia/Kolkata'',
});
console.log(dateFmt.format(sample)); // "15 May 2026, 8:00 pm"

const inr = new Intl.NumberFormat(''en-IN'', { style: ''currency'', currency: ''INR'' });
console.log(inr.format(123456.5));   // "₹1,23,456.50"

const rtf = new Intl.RelativeTimeFormat(''en'', { numeric: ''auto'' });
console.log(rtf.format(-2, ''day''), rtf.format(1, ''day'')); // "2 days ago" "tomorrow"
```

Reuse `Intl` formatter instances inside loops/tables for better performance.

---

## Interview Takeaways

- **JSON serialization:** `JSON.stringify()` calls `toJSON()` (ISO string); `JSON.parse()` keeps it a **string** ([JSON details](topic://t-7-20)).
- **Comparing dates:** Never use `===` ([Reference Types](topic://t-7-3)); compare `.getTime()` timestamps.
- **`Intl` replaces Moment.js** for locale dates, currencies, and relative time formatting.', 'markdown', 'UTC epoch timestamps, ISO 8601 best practices, 0-indexed months, getDay vs getDate, date-only parsing & mutation pitfalls, and built-in Intl.DateTimeFormat, Intl.NumberFormat, and Intl.RelativeTimeFormat.', 'gfg_aligned', NOW(), 3),
('t-7-15', 'c-7-4', 'Regular Expressions Basics (`test`, `match`, `replace`)', 'Intermediate', '## Overview

A **Regular Expression (RegExp)** defines a text pattern for validation, extraction, and replacement. Use literals (`/pattern/flags`) for static patterns and `new RegExp(pattern, flags)` when constructed dynamically.

---

## Core Tokens & Flags

| Token | Meaning | Example |
| --- | --- | --- |
| `\d` / `\w` / `\s` | Digit / word char / whitespace | `\d{4}` → 4 digits |
| `^` / `$` | Start / end of string (or line with `/m`) | `^\d+$` → digits only |
| `*` / `+` / `?` | 0+, 1+, 0–1 (**greedy**; add `?` for lazy) | `a+?` → fewest chars |
| `[a-z]` / `[^0-9]` | Char class / negated class | `[aeiou]` → vowel |
| `(x)` / `(?:x)` | Capturing / non-capturing group | `(?<yr>\d{4})` named |
| `g` / `i` / `m` / `u` | Global / ignore-case / multiline / Unicode | `/hello/gi` |

---

## `test()`, `exec()`, `match()`, `matchAll()` & `replace()`

| Method | Receiver | Returns | Gotcha |
| --- | --- | --- | --- |
| `test(str)` | `RegExp` | `boolean` | **Stateful** with `/g` (`lastIndex`) |
| `exec(str)` | `RegExp` | Match array + groups / `null` | Advances `lastIndex` with `/g` |
| `match(re)` | `String` | Details (no `/g`) or strings (`/g`) | Loses groups when `/g` is set |
| `matchAll(re)` | `String` | Iterator of full match arrays | **Requires** `/g` |
| `replace(re, fn)` | `String` | New string | First match only without `/g` |

```javascript
console.log(/^\d{6}$/.test(''560001''), /^\d{6}$/.test(''560001a'')); // true false

const dateRe = /(?<y>\d{4})-(?<m>\d{2})/g;
for (const m of ''2026-05, 2026-12''.matchAll(dateRe)) {
  console.log(m.groups); // { y: ''2026'', m: ''05'' }, { y: ''2026'', m: ''12'' }
}

// Positive lookahead (?=-) masks digits before each hyphen
console.log(''4111-2222-3333''.replace(/\d{4}(?=-)/g, ''****'')); // "****-****-3333"
```

---

## Classic Interview Traps

```javascript
// 1. Stateful lastIndex with /g flag!
const re = /foo/g;
console.log(re.test(''foo''), re.test(''foo''), re.test(''foo'')); // true false true

// 2. Greedy (.*) vs Lazy (.*?)
const html = ''<b>one</b><b>two</b>'';
console.log(html.match(/<b>.*<\/b>/)[0]);  // "<b>one</b><b>two</b>"
console.log(html.match(/<b>.*?<\/b>/)[0]); // "<b>one</b>"
```

**ReDoS warning:** Nested quantifiers like `/(a+)+$/` trigger catastrophic backtracking and freeze the Event Loop. Keep patterns linear and cap input lengths.

---

## Interview Takeaways

- **Never put `/g` on validation `.test()` regexes**—it mutates `lastIndex` across calls.
- **Anchor validators with `^...$`** so partial substrings don''t falsely pass.
- **Use `matchAll()`** whenever you need every match *plus* capture groups ([Strings](topic://t-7-12)).', 'markdown', 'Core regex tokens and flags, test/exec/match/matchAll/replace comparison, named capture groups and lookaheads, stateful lastIndex trap with /g, greedy vs lazy quantifiers, anchors, and ReDoS awareness.', 'gfg_aligned', NOW(), 4),
('t-7-16', 'c-7-5', 'Mutating vs Non-Mutating Array Methods (`push`, `pop`, `splice`, `slice`)', 'Beginner', '## Overview

Arrays are ordered, dynamically sized lists. Knowing whether a method **mutates the original array** or returns a **new copy** prevents subtle bugs in JS and React. ES2023 added immutable twins (`toSpliced`, `toSorted`, `toReversed`, `with`).

---

## Mutating vs Non-Mutating Array Methods

| Mutating (In Place) | Return Value | Non-Mutating Equivalent |
| --- | --- | --- |
| `push(x)` / `pop()` | New length / removed item | `[...arr, x]` / `arr.slice(0, -1)` |
| `unshift(x)` / `shift()` | New length / removed item | `[x, ...arr]` / `arr.slice(1)` |
| `splice(i, del, ...items)` | Deleted elements array | **`toSpliced(i, del, ...items)`** |
| `sort(cmp)` / `reverse()` | Same mutated reference | **`toSorted(cmp)`** / **`toReversed()`** |
| `arr[i] = val` | Assigned value | **`arr.with(i, val)`** |
| `fill(val)` | Same mutated reference | `Array.from({ length }, () => val)` |

`slice()`, `concat()`, `flat()`, `flatMap()`, `join()`, `includes()`, `indexOf()`, and `at()` are all non-mutating.

---

## `slice()` vs `splice()`

| Feature | `slice(start, end)` | `splice(start, count, ...items)` |
| --- | --- | --- |
| **Mutates original?** | **No** | **Yes** |
| **2nd argument** | Exclusive **end index** | **Delete count** |
| **Returns** | New extracted subarray | Array of **deleted** items |

```javascript
const fruits = [''apple'', ''banana'', ''cherry'', ''date''];

console.log(fruits.slice(1, 3));          // [''banana'', ''cherry'']
console.log(fruits);                      // [''apple'', ''banana'', ''cherry'', ''date'']

console.log(fruits.splice(1, 2, ''mango'')); // [''banana'', ''cherry'']
console.log(fruits);                       // [''apple'', ''mango'', ''date''] (MUTATED)

const next = fruits.toSpliced(1, 1, ''kiwi'');
console.log(next, fruits); // [''apple'', ''kiwi'', ''date''] [''apple'', ''mango'', ''date'']
```

---

## Complexity & Gotchas

- `push`/`pop` are amortized `O(1)`; `shift`/`unshift` are `O(n)` due to re-indexing.
- Avoid `delete arr[i]`—it leaves sparse empty slots without updating `.length`.

```javascript
// Shared-reference trap with fill([])
const bad = Array(2).fill([]);
bad[0].push(1);
console.log(bad); // [[1], [1]] (same array reference!)

const good = Array.from({ length: 2 }, () => []);
good[0].push(1);
console.log(good); // [[1], []]
```

---

## Interview Takeaways

- **React immutability:** Mutating arrays keeps the same reference, so React skips re-rendering ([`useState` Immutability](topic://t-11-8)). Use spread, `slice()`, or ES2023 `toSorted()`/`toSpliced()`.
- **`sort()`/`reverse()` alias trap:** They return `this`, so `const b = a.sort()` mutates `a`.
- **Related:** [Higher-Order Array Methods](topic://t-7-17) and [Shallow vs Deep Copy](topic://t-7-19).', 'markdown', 'Mutating array methods vs ES2023 immutable twins (toSpliced, toSorted, toReversed, with), slice vs splice comparison, O(1) vs O(n) end/front costs, sparse-array delete trap, and fill([]) shared-reference bug.', 'gfg_aligned', NOW(), 1),
('t-7-17', 'c-7-5', 'Higher-Order Array Methods (`map`, `filter`, `reduce`, `find`, `some`, `every`, `sort`)', 'Beginner', '## Overview

Higher-order array methods take callbacks to transform, filter, search, summarize, or sort arrays declaratively. Knowing return shapes, **short-circuiting**, and **mutation** prevents bugs in both production code and interviews.

---

## Quick Reference Matrix

| Method | Return Value | Short-Circuits? | Mutates? |
| --- | --- | --- | --- |
| `map(fn)` | New array (same length) | No | No |
| `filter(fn)` | New subset array | No | No |
| `reduce(fn, init)` | Single accumulated value | No | No |
| `find(fn)` / `findIndex(fn)` | First match / `undefined` (`-1`) | **Yes** | No |
| `some(fn)` / `every(fn)` | `boolean` (any / all) | **Yes** | No |
| `forEach(fn)` | Always `undefined` | No | No |
| `sort(cmp)` | Same sorted array | No | **Yes!** |

*(ES2023 adds immutable `toSorted(cmp)` plus `findLast()`/`findLastIndex()`.)*

---

## Chaining & Grouping with `reduce()`

```javascript
const orders = [
  { id: 1, status: ''paid'', total: 40 },
  { id: 2, status: ''pending'', total: 100 },
  { id: 3, status: ''paid'', total: 60 },
];

const revenue = orders
  .filter((o) => o.status === ''paid'')
  .map((o) => o.total)
  .reduce((sum, amt) => sum + amt, 0);
console.log(revenue); // 100

const byStatus = orders.reduce((acc, o) => {
  (acc[o.status] ??= []).push(o.id);
  return acc;
}, {});
console.log(byStatus); // { paid: [1, 3], pending: [2] }
```

Always pass an initial value to `reduce()` so empty arrays don''t throw `TypeError`.

---

## The Famous `sort()` & `map(parseInt)` Traps

```javascript
// 1. Default sort() compares STRINGS and mutates in place!
const nums = [10, 2, 30, 1];
console.log([...nums].sort());                 // [1, 10, 2, 30]
console.log(nums.toSorted((a, b) => a - b));   // [1, 2, 10, 30]
console.log([''charlie'', ''Alice'', ''bob''].toSorted((a, b) => a.localeCompare(b)));
// [''Alice'', ''bob'', ''charlie'']

// 2. map() passes (value, index, array) — index becomes parseInt''s radix!
console.log([''1'', ''2'', ''3''].map(parseInt));               // [1, NaN, NaN]
console.log([''1'', ''2'', ''3''].map((s) => parseInt(s, 10))); // [1, 2, 3]

// 3. Vacuous truth on empty arrays
console.log([].every((x) => x > 0), [].some((x) => x > 0)); // true false
```

---

## Interview Takeaways

- **Explain `[''1'',''2'',''3''].map(parseInt)`:** `map` passes `(el, index, arr)`, feeding `index` as the radix (`0, 1, 2`).
- **Numeric sort:** Always pass `(a, b) => a - b`, and clone or use `toSorted()`.
- **`forEach` vs `map`:** `forEach` returns `undefined` (side effects); `map` returns a new array.
- **Related:** [Mutating vs Non-Mutating Methods](topic://t-7-16) and [Polyfills](topic://t-8-19).', 'markdown', 'Comparison matrix (returns, short-circuiting, mutation), filter->map->reduce pipelines, grouping with reduce, default sort() lexicographic & mutation trap, map(parseInt) puzzle, and vacuous truth on empty arrays.', 'gfg_aligned', NOW(), 2),
('t-7-18', 'c-7-5', 'Object Operations, Destructuring & Spread/Rest Operators', 'Beginner', '## Overview

Plain objects store string/`Symbol` key-value pairs and power JSON APIs and app state. ES6+ **destructuring**, **computed keys**, **shorthand**, and **spread/rest (`...`)** keep object transformations concise and immutable.

---

## Essential `Object.*` Methods

| Method | Return Value | Includes Inherited? |
| --- | --- | --- |
| `Object.keys/values/entries(o)` | Own enumerable keys / values / `[k, v]` | No |
| `Object.fromEntries(pairs)` | New object from `[k, v]` iterable | N/A |
| `Object.hasOwn(o, key)` | Own-property boolean (ES2022) | No |
| `Object.assign(target, ...src)` | Copies into `target` (**mutates `target`!**) | No |
| `Object.freeze(o)` | Blocks add/delete/reassign (**shallow**) | N/A |

```javascript
const scores = { alice: 92, bob: 78 };
const boosted = Object.fromEntries(
  Object.entries(scores).map(([k, v]) => [k, v + 5])
);
console.log(boosted); // { alice: 97, bob: 83 }

// Object.hasOwn() works safely even on null-prototype dicts
const dict = Object.create(null);
dict.id = 1;
console.log(Object.hasOwn(dict, ''id'')); // true
```

---

## Destructuring (Objects & Arrays)

```javascript
const user = { id: 7, profile: { name: ''Neha'' }, role: undefined };
const { id: userId, role = ''viewer'', profile: { name } } = user;
console.log(userId, role, name); // 7 "viewer" "Neha"

const [first, , third] = [''a'', ''b'', ''c''];
let x = 1, y = 2;
[x, y] = [y, x]; // swap without temp variable
console.log(first, third, x, y); // "a" "c" 2 1
```

Defaults trigger **only for `undefined`**, never `null` ([Default Parameters](topic://t-7-9)). Destructuring `null`/`undefined` throws `TypeError` (guard with `= {}`).

---

## Spread vs Rest (`...`)

| Role | Direction | Example |
| --- | --- | --- |
| **Spread** (RHS / args) | **Expands** items/props | `{ ...base, port: 8080 }` |
| **Rest** (LHS / params) | **Collects** remaining | `const { password, ...safe } = account` |

```javascript
const config = { ...{ host: ''localhost'', port: 3000 }, port: 8080 };
const { password, ...safe } = { id: 1, email: ''a@b.com'', password: ''secret'' };
const key = ''status'';
console.log(config, safe, { [key]: ''active'' });
// { host: ''localhost'', port: 8080 } { id: 1, email: ''a@b.com'' } { status: ''active'' }
```

---

## Interview Takeaways

- **Spread is shallow:** Nested objects still share references ([Shallow vs Deep Copy](topic://t-7-19)).
- **`Object.hasOwn()` vs `in`:** `in` walks the prototype chain (`''toString'' in {}` is `true`); `Object.hasOwn()` checks only own keys ([Prototypes](topic://t-8-3)).
- **Safe options arg:** `function fn({ limit = 10 } = {}) {}` never crashes when called with no args.', 'markdown', 'Object.keys/values/entries/fromEntries/hasOwn/assign/freeze, nested/renamed/default object & array destructuring, spread vs rest operators, computed keys, and safe optional destructuring parameters.', 'gfg_aligned', NOW(), 3),
('t-7-19', 'c-7-5', 'Shallow vs Deep Copy (`structuredClone`) & Reference Bugs', 'Intermediate', '## Overview

Objects and arrays copy by **reference** ([Memory Model](topic://t-7-3)), so `{ ...obj }` or `[...arr]` creates only a **shallow copy**—nested objects remain shared. Knowing when to use structural sharing, `JSON` cloning, or native **`structuredClone()`** eliminates cross-mutation bugs.

---

## Shallow vs Deep Copy Methods

| Method | Depth | `Date`/`Map`/`Set`/`undefined` | Circular Refs | Functions |
| --- | --- | --- | --- | --- |
| `{ ...obj }` / `[...arr]` / `slice()` | Shallow | Same nested refs | N/A | Yes |
| `Object.assign({}, obj)` | Shallow | Same nested refs | N/A | Yes |
| `JSON.parse(JSON.stringify(o))` | Deep | **No** (drops/converts) | **Throws** | **Drops** |
| **`structuredClone(o)`** | **Deep** | **Yes** | **Yes** | **`DataCloneError`** |

---

## Shared-Reference Bug vs Structural Sharing

```javascript
const orig = { user: ''Priya'', settings: { theme: ''dark'' } };
const shallow = { ...orig };
shallow.settings.theme = ''light'';
console.log(orig.settings.theme); // "light" (CORRUPTED via shared nested ref!)

// Fix (React pattern): copy each level along the changed path
const updated = { ...orig, settings: { ...orig.settings, theme: ''dark'' } };
console.log(updated.settings.theme, shallow.settings.theme); // "dark" "light"
```

---

## Native `structuredClone()` & Custom `deepClone`

Built into modern browsers and Node 17+, `structuredClone()` handles nested built-ins and circular graphs (but throws on functions/DOM nodes and strips custom class prototypes):

```javascript
const src = { created: new Date(''2026-05-01T00:00:00Z''), tags: new Set([''js'']) };
src.self = src;

const copy = structuredClone(src);
copy.tags.add(''node'');
console.log(src.tags.size, copy.created instanceof Date, copy.self === copy);
// 1 true true

// Minimal recursive clone with WeakMap cycle guard
function deepClone(val, seen = new WeakMap()) {
  if (val === null || typeof val !== ''object'') return val;
  if (seen.has(val)) return seen.get(val);
  const out = Array.isArray(val) ? [] : {};
  seen.set(val, out);
  for (const k of Object.keys(val)) out[k] = deepClone(val[k], seen);
  return out;
}
```

---

## Interview Takeaways

- **Why skip `JSON.parse(JSON.stringify(x))`?** It turns `Date` into strings, `NaN`/`Infinity` into `null`, drops `undefined`/functions/symbols, breaks `Map`/`Set`, and crashes on cycles.
- **Why `WeakMap` in `deepClone`?** Tracks visited nodes to break circular loops without leaking memory ([`WeakMap`](topic://t-7-20)).
- **React tip:** Prefer targeted structural sharing over deep cloning entire state trees ([`useState` Immutability](topic://t-11-8)).', 'markdown', 'Shallow vs JSON vs structuredClone comparison, shared nested reference bug, immutable nested structural sharing for React, structuredClone limits (functions, DOM, symbols), and recursive deepClone with WeakMap cycle guard.', 'gfg_aligned', NOW(), 4),
('t-7-20', 'c-7-5', '`Map`, `Set`, `WeakMap`, `WeakSet` & JSON (`parse`/`stringify`)', 'Intermediate', '## Overview

ES6 added dedicated collections—**`Map`**, **`Set`**, **`WeakMap`**, and **`WeakSet`**—for non-string keys, guaranteed uniqueness, and garbage-collection-friendly weak references. **`JSON.parse()`** and **`JSON.stringify()`** serialize data across network and storage boundaries.

---

## `Map` & `Set` vs `Object` & `Array`

| Collection | Key / Value Rule | Order | Size | Iterable |
| --- | --- | --- | --- | --- |
| `Object` (`{}`) | String / `Symbol` keys | Mostly (int keys first) | `Object.keys(o).length` | No |
| **`Map`** | **Any key type** | Insertion order | `map.size` (`O(1)`) | Yes |
| `Array` (`[]`) | Index; allows dupes | Index order | `arr.length` | Yes |
| **`Set`** | **Unique** (`SameValueZero`) | Insertion order | `set.size` (`O(1)`) | Yes |

```javascript
const meta = new Map();
const keyObj = { id: 1 };
meta.set(keyObj, ''admin'');
console.log(meta.get(keyObj), meta.size); // "admin" 1

// O(1) dedupe & SameValueZero NaN equality
console.log([...new Set([''js'', ''node'', ''js''])]); // [''js'', ''node'']
console.log(new Set([NaN]).has(NaN));           // true
```

---

## `WeakMap` & `WeakSet`

| Feature | `Map` / `Set` | `WeakMap` / `WeakSet` |
| --- | --- | --- |
| **Keys / Values** | Any value | **Objects / non-registered symbols only** |
| **GC behavior** | Strong ref (retains object) | **Weak ref** (auto-collected when unreachable) |
| **`.size` / iterable / `.clear()`** | Yes | **No** (GC timing is non-deterministic) |

```javascript
const cache = new WeakMap();
function getLen(node) {
  if (!cache.has(node)) cache.set(node, node.text.length);
  return cache.get(node);
}
let doc = { text: ''hello'' };
console.log(getLen(doc)); // 5
doc = null; // eligible for GC automatically
```

---

## JSON (`parse` & `stringify`)

JSON supports only double-quoted strings, numbers, booleans, `null`, arrays, and plain objects (no functions, `undefined`, comments, or trailing commas).

```javascript
const rec = {
  id: 1,
  note: undefined,          // dropped
  fn: () => {},             // dropped
  bad: NaN,                 // -> null
  created: new Date(''2026-01-01T00:00:00Z''), // ISO string via toJSON()
};
const json = JSON.stringify(rec);
console.log(json); // ''{"id":1,"bad":null,"created":"2026-01-01T00:00:00.000Z"}''

// Reviver restores Date instances on parse
const parsed = JSON.parse(json, (k, v) => (k === ''created'' ? new Date(v) : v));
console.log(parsed.created instanceof Date); // true
// JSON.stringify(10n) throws TypeError (BigInt unsupported)
```

Wrap `JSON.parse()` of untrusted/storage strings in `try`/`catch`.

---

## Interview Takeaways

- **Why `Map` over `{}`?** Any key type, zero prototype collisions, strict order, `O(1)` `.size`, faster frequent mutations.
- **Why no `.size` on `WeakMap`?** Exposing entry counts would expose non-deterministic garbage-collection timing ([Memory Leaks & GC](topic://t-8-22)).
- **JSON traps:** Drops `undefined`/functions/symbols, coerces `NaN`/`Infinity` to `null`, stringifies `Date`, throws on circular refs and `BigInt` ([Deep Copy](topic://t-7-19)).', 'markdown', 'Map & Set vs Object & Array, SameValueZero deduplication, WeakMap & WeakSet GC-friendly weak references and non-iterability, JSON.stringify drop/coercion traps, reviver functions, and BigInt serialization errors.', 'gfg_aligned', NOW(), 5),
('t-8-1', 'c-8-1', '`this` Binding Rules (Default, Implicit, Explicit, `new` & Arrow Functions)', 'Intermediate', '## Overview

In JavaScript, `this` is a runtime binding—not a lexical one (except for arrow functions). Its value depends on **how a function is called** (its call-site), not where it is defined.

Understanding `this` unlocks predictable object methods, constructor behavior, and callback handling. See also [Execution Context & Call Stack](topic://t-7-10) and [Function Forms & Arrow Functions](topic://t-7-8).

---

## The 5 `this` Binding Rules (Priority Order)

```text
Highest Priority
  1. `new` Binding        -> new Fn()            => newly created instance
  2. Explicit Binding     -> fn.call/apply/bind  => explicitly passed object
  3. Implicit Binding     -> obj.fn()            => object left of the dot
  4. Default Binding      -> fn()                => undefined (strict) / globalThis (sloppy)
Lowest Priority

* Exception: Arrow functions skip all 4 rules and capture lexical `this` from enclosing scope.
```

| Rule | Call-Site Pattern | `this` Value | Notes |
| --- | --- | --- | --- |
| **Default** | `greet()` | `undefined` (strict) / `window` or `global` (non-strict) | ES Modules and classes are always strict |
| **Implicit** | `user.greet()` | `user` | Lost when detached: `const g = user.greet; g()` |
| **Explicit** | `greet.call(user)` | `user` | Covered in [`call`, `apply`, `bind`](topic://t-8-2) |
| **`new`** | `new User(''Asha'')` | Newly allocated object | Overrides explicit `.bind()` if invoked with `new` |
| **Arrow (`=>`)** | `() => this.name` | Enclosing lexical `this` | Cannot be rebound by `call`, `apply`, `bind`, or `new` |

---

## Code Examples & Common Traps

```js
''use strict'';

function showName() {
  return this?.name ?? ''no context'';
}

const team = {
  name: ''Core'',
  showName,
  delayedLog() {
    // Arrow function inherits `this` from delayedLog() -> team
    setTimeout(() => console.log(''arrow:'', this.name), 0);

    // Regular callback loses implicit binding -> undefined in strict mode
    setTimeout(function () {
      console.log(''regular:'', this?.name);
    }, 0);
  },
};

console.log(showName());       // ''no context'' (default binding)
console.log(team.showName());  // ''Core'' (implicit binding)

const detached = team.showName;
console.log(detached());       // ''no context'' (implicit binding lost!)

const arrowTop = () => this;   // Lexical module/script `this`
console.log(arrowTop.call({ name: ''Override'' }) === arrowTop()); // true
```

### Nested Object Implicit Binding

Only the **immediate** object before the dot binds `this`:

```js
const org = {
  name: ''Buildora'',
  dept: {
    name: ''Platform'',
    getName() {
      return this.name;
    },
  },
};

console.log(org.dept.getName()); // ''Platform'', NOT ''Buildora''
```

---

## Interview Takeaways

- **Implicit loss happens constantly:** Passing `obj.method` directly to `setTimeout`, `addEventListener`, or `array.map` strips the receiver. Fix it with an arrow wrapper or `.bind(obj)`.
- **Precedence trap:** `const bound = fn.bind(a); bound.call(b)` still uses `a` (hard binding), **but** `new bound()` creates a new object as `this` (`new` beats `bind`).
- **DOM event listeners:** Inside a regular function passed to `el.addEventListener(''click'', fn)`, `this` is `el` (`event.currentTarget`). An arrow function ignores `el` and keeps its outer lexical `this`.', 'markdown', 'Call-site determination of this across the 5 binding rules and precedence order (new > explicit > implicit > default, plus lexical arrow functions), strict vs non-strict defaults, detached method implicit loss, and DOM listener receiver semantics.', 'gfg_aligned', NOW(), 1),
('t-8-2', 'c-8-1', 'Explicit Binding with `call()`, `apply()` & `bind()`', 'Intermediate', '## Overview

Every regular JavaScript function inherits `call()`, `apply()`, and `bind()` from `Function.prototype`. These methods perform **explicit binding**, letting you control what `this` points to regardless of the call-site. For precedence rules, see [`this` Binding Rules](topic://t-8-1).

---

## `call()` vs `apply()` vs `bind()`

| Method | Invokes Immediately? | Arguments Format | Return Value | Common Use Case |
| --- | --- | --- | --- | --- |
| **`fn.call(ctx, a, b)`** | Yes | Comma-separated list | Function result | Method borrowing with known arity |
| **`fn.apply(ctx, [a, b])`** | Yes | Single array / array-like | Function result | Passing dynamic argument arrays |
| **`fn.bind(ctx, a, b)`** | **No** | Comma-separated (optional partial args) | New bound function | Event handlers, callbacks, partial application |

---

## Practical Examples

```js
function introduce(role, city) {
  return `${this.name} is a ${role} in ${city}`;
}

const dev = { name: ''Riya'' };

console.log(introduce.call(dev, ''SDE-1'', ''Bengaluru''));
// ''Riya is a SDE-1 in Bengaluru''

console.log(introduce.apply(dev, [''SDE-2'', ''Pune'']));
// ''Riya is a SDE-2 in Pune''

// Partial application via bind()
const introduceAsFrontend = introduce.bind(dev, ''Frontend Engineer'');
console.log(introduceAsFrontend(''Hyderabad''));
// ''Riya is a Frontend Engineer in Hyderabad''
```

### Method Borrowing (Pre-ES6 / Array-Like Objects)

```js
const arrayLike = { 0: ''alpha'', 1: ''beta'', length: 2 };
const realArray = Array.prototype.slice.call(arrayLike);
console.log(realArray); // [''alpha'', ''beta'']

// Safe own-property check without relying on obj.hasOwnProperty
const dict = Object.create(null);
dict.id = 42;
console.log(Object.prototype.hasOwnProperty.call(dict, ''id'')); // true
```

---

## Under the Hood: Flow & Custom Polyfill Note

```text
fn.call(ctx, a, b)
   │
   ├─► ctx == null ? globalThis : Object(ctx)
   ├─► Attach fn temporarily under a unique Symbol key
   ├─► Invoke ctx[sym](a, b)  (implicit binding sets `this`!)
   ├─► Delete ctx[sym] and return result
```

```js
Function.prototype.myCall = function (context, ...args) {
  if (typeof this !== ''function'') throw new TypeError(''Callable required'');
  const ctx = context == null ? globalThis : Object(context);
  const key = Symbol(''fn'');
  ctx[key] = this;
  const result = ctx[key](...args);
  delete ctx[key];
  return result;
};

Function.prototype.myApply = function (context, args = []) {
  return this.myCall(context, ...args);
};
```

For full `bind` polyfill supporting `new`, check [Currying & Classic Polyfills](topic://t-8-19).

---

## Interview Takeaways

- **Chained `.bind()` cannot rebind `this`:** `fn.bind(obj1).bind(obj2)()` executes with `this === obj1`. The second `bind` wraps the first bound function, whose `this` is already locked.
- **Primitives as `context`:** In strict mode, `fn.call(42)` keeps `this` as primitive `42`. In non-strict mode, JavaScript boxes it to `new Number(42)`.
- **Spread replaces most `apply` calls:** `Math.max(...nums)` is preferred over `Math.max.apply(null, nums)` today, though huge arrays can still overflow the call stack.
- **Arrow functions ignore all three:** `(() => this).call(obj)` silently ignores `obj`.', 'markdown', 'Comparing call(), apply(), and bind() invocation timing, argument passing, partial application, method borrowing, chained bind() immutability, primitive boxing, and Symbol-based custom call/apply implementations.', 'gfg_aligned', NOW(), 2),
('t-8-3', 'c-8-1', 'Prototypes, Prototype Chain & Prototypal Inheritance', 'Intermediate', '## Overview

JavaScript uses **prototypal inheritance**: objects can delegate missing property lookups directly to another object via an internal `[[Prototype]]` link. Every instance shares methods through this linked chain instead of duplicating them in memory. See [Primitive vs Reference Types](topic://t-7-3) and [ES6 Classes](topic://t-8-4).

---

## Prototype Chain Diagram

```text
user { name: ''Kabir'' }
  [[Prototype]] ──► User.prototype { greet() }
                      [[Prototype]] ──► Object.prototype { toString() }
                                          [[Prototype]] ──► null
```

Reading `user.toString()` checks `user` -> `User.prototype` -> `Object.prototype` (hit, runs with `this === user`) -> returns `undefined` if `null` is reached.

---

## `prototype` vs `__proto__` vs `Object.getPrototypeOf()`

| Term | Where It Lives | Purpose | Recommended? |
| --- | --- | --- | --- |
| **`Fn.prototype`** | On constructor functions | Blueprint object assigned as `[[Prototype]]` of `new Fn()` instances | Yes |
| **`obj.__proto__`** | Accessor on `Object.prototype` | Legacy getter/setter for `obj`''s `[[Prototype]]` | No (legacy) |
| **`Object.getPrototypeOf(obj)`** | Static method | Standard, safe read of `obj`''s `[[Prototype]]` | **Yes** |
| **`Object.setPrototypeOf(obj, proto)`** | Static method | Rewires prototype (hurts JS engine inline caches) | Avoid in hot paths |

---

## Prototypal Inheritance Pattern

```js
function Animal(name) {
  this.name = name;
}
Animal.prototype.speak = function () {
  return `${this.name} makes a sound`;
};

function Dog(name, breed) {
  Animal.call(this, name); // Copy instance properties
  this.breed = breed;
}

// Link Dog.prototype -> Animal.prototype without invoking Animal()
Dog.prototype = Object.create(Animal.prototype);
Dog.prototype.constructor = Dog; // Restore constructor reference

Dog.prototype.bark = function () {
  return `${this.name} barks!`;
};

const d = new Dog(''Rex'', ''Indie'');
console.log(d.speak()); // ''Rex makes a sound''
console.log(d.bark());  // ''Rex barks!''
console.log(d instanceof Dog, d instanceof Animal); // true true
console.log(Object.hasOwn(d, ''name''), Object.hasOwn(d, ''speak'')); // true false
```

### Pure Dictionary Objects

`Object.create(null)` produces an object with **no prototype**—zero inherited keys like `toString` or `__proto__`, avoiding prototype pollution collisions when using plain objects as lookup maps.

---

## What `new Fn(...args)` Actually Does

1. Creates a plain object `obj`.
2. Links `obj.[[Prototype]] = Fn.prototype`.
3. Calls `Fn.apply(obj, args)`.
4. Returns the function''s return value if it is an object; otherwise returns `obj`.

---

## Interview Takeaways

- **Why methods belong on `prototype`:** Putting `this.speak = () => {}` inside the constructor allocates a fresh function per instance; placing it on `Constructor.prototype` shares one function across 100,000 instances.
- **Property shadowing:** Assigning `d.speak = ...` writes an **own property** on `d` without modifying `Animal.prototype.speak`.
- **Do not mutate `Object.prototype`:** Polluting built-in prototypes breaks `for...in` loops and collides with future ECMAScript methods (historically why `.flat` / `.includes` naming conflicts happened).
- **Prototype pollution risk:** Merging untrusted JSON keys like `__proto__` into plain objects can modify `Object.prototype` globally; use `Map` or `Object.create(null)` and validate keys.', 'markdown', 'Internal [[Prototype]] delegation chain, prototype vs __proto__ vs Object.getPrototypeOf(), constructor inheritance with Object.create(), how the new operator works, property shadowing, and prototype pollution prevention.', 'gfg_aligned', NOW(), 3),
('t-8-4', 'c-8-1', 'ES6 Classes, Constructors, Getters/Setters, Static & Private Fields (`#`)', 'Intermediate', '## Overview

ES6 `class` syntax is structured syntactic sugar over JavaScript''s [prototype-based inheritance](topic://t-8-3). It does **not** introduce classical memory layouts—methods still live on `ClassName.prototype`—but it adds strict defaults, cleaner inheritance (`extends` / `super`), static members, and true language-enforced private fields (`#`).

---

## Classes vs Constructor Functions

| Feature | ES6 `class` | Constructor Function |
| --- | --- | --- |
| Hoisting | Hoisted into **TDZ** (cannot call before declaration) | Function declaration is fully hoisted |
| Calling without `new` | Throws `TypeError` automatically | Runs as regular function (bug-prone) |
| Strict mode | Body is **always** strict | Must opt in with `''use strict''` |
| Method enumerability | Prototype methods are **non-enumerable** | Enumerable by default |
| True private state | `#field` / `#method()` enforced by engine | Requires closures or `WeakMap` |

---

## Full Example: Fields, Getters/Setters, Static & `#private`

```js
class BankAccount {
  static bankCode = ''BLDR-01''; // Lives on BankAccount, not instances
  #balance = 0;                // True private field (syntax error outside class)

  constructor(owner, initial = 0) {
    this.owner = owner;
    this.deposit(initial);
  }

  get balance() {
    return this.#balance;
  }

  set owner(name) {
    if (!name?.trim()) throw new Error(''Owner name required'');
    this._owner = name.trim();
  }

  get owner() {
    return this._owner;
  }

  deposit(amount) {
    if (amount <= 0) throw new RangeError(''Amount must be positive'');
    this.#balance += amount;
  }

  #audit(action) {
    return `[${BankAccount.bankCode}] ${this._owner}: ${action}`;
  }

  withdraw(amount) {
    if (amount > this.#balance) throw new Error(''Insufficient funds'');
    this.#balance -= amount;
    return this.#audit(`withdrew ${amount}`);
  }
}

class SavingsAccount extends BankAccount {
  constructor(owner, initial, rate) {
    super(owner, initial); // MUST execute before accessing `this`
    this.rate = rate;
  }

  addInterest() {
    this.deposit(this.balance * this.rate);
  }
}

const acct = new SavingsAccount(''Meera'', 1000, 0.05);
acct.addInterest();
console.log(acct.balance, BankAccount.bankCode, acct.bankCode); // 1050 ''BLDR-01'' undefined
// acct.#balance -> SyntaxError: Private field
```

---

## Static vs Prototype vs Instance Members

```text
BankAccount (constructor)
  ├── static bankCode = ''BLDR-01''
  └── prototype: { deposit(), withdraw(), get balance() }
            ▲ [[Prototype]]
acct: { _owner: ''Meera'', #balance: 1050 (private internal slot) }
```

---

## Interview Takeaways

- **Why `super()` must come first in subclasses:** Unlike ES5 constructors (which create `this` before running the body), ES6 derived classes rely on the base class constructor to allocate and initialize `this`.
- **`#private` vs `_convention`:** `_balance` is just a naming hint—anyone can mutate it. `#balance` is enforced by the engine, excluded from `Object.keys()` and `JSON.stringify()`, and is **not** inherited by subclasses.
- **Class fields and `this`:** `handleClick = () => {}` binds `this` per instance (useful in callbacks), but allocates a new function on every instance rather than sharing it on the prototype.
- **`typeof MyClass` is `''function''`:** Proving classes are built directly on constructor functions and prototypes.', 'markdown', 'ES6 class mechanics over prototypes, TDZ hoisting, automatic strict mode, getters/setters, static members, engine-enforced #private fields vs naming conventions, and extends/super() initialization order.', 'gfg_aligned', NOW(), 4),
('t-8-5', 'c-8-2', 'Selecting & Traversing DOM Nodes (`querySelector`, `querySelectorAll`)', 'Beginner', '## Overview

The **Document Object Model (DOM)** represents an HTML document as a live tree of nodes (elements, text, comments, document). To read or update UI safely, JavaScript selects target nodes and traverses relative relationships. For how the browser builds this tree, see [HTML Parsing to DOM](topic://t-1-9).

---

## Selection Methods Compared

| Method | Selector Input | Return Type | Live or Static? | Best For |
| --- | --- | --- | --- | --- |
| `getElementById(''id'')` | ID string (no `#`) | `Element \| null` | N/A (single) | Fastest lookup by unique ID |
| `getElementsByClassName(''c'')` | Class name | `HTMLCollection` | **Live** | Legacy; auto-updates on DOM mutations |
| `getElementsByTagName(''li'')` | Tag name | `HTMLCollection` | **Live** | Legacy tag scans |
| `querySelector(css)` | Any CSS selector | `Element \| null` | N/A (single) | First match (flexible, modern default) |
| `querySelectorAll(css)` | Any CSS selector | `NodeList` | **Static** | Snapshot of matches; supports `.forEach()` |

> **Live vs Static trap:** Looping forward over a live `HTMLCollection` while removing elements skips items because `.length` shrinks mid-loop. `querySelectorAll()` returns a static `NodeList` snapshot so iteration stays predictable.

---

## DOM Traversal Axes

```text
              parentElement / closest(''.card'')
                           ▲
previousElementSibling ◄─ [el] ─► nextElementSibling
                           ▼
        children / firstElementChild / lastElementChild
```

Always prefer **`*Element*` properties** over raw node properties (`childNodes`, `parentNode`, `nextSibling`) unless you intentionally need whitespace text nodes or comment nodes.

| Element-Only (Preferred) | Includes Text/Comments |
| --- | --- |
| `el.children` (`HTMLCollection`) | `el.childNodes` (`NodeList`) |
| `el.firstElementChild` | `el.firstChild` |
| `el.nextElementSibling` | `el.nextSibling` |
| `el.parentElement` | `el.parentNode` |

---

## Practical Example

```js
// Scoped query avoids scanning the entire document
const list = document.querySelector(''#todo-list'');
const items = list.querySelectorAll(''.todo-item''); // Static NodeList

// NodeList supports forEach; spread into Array for map/filter/reduce
const titles = [...items].map((li) => li.textContent.trim());

// Walk upward to the nearest matching ancestor (essential for event delegation)
const activeBtn = document.querySelector(''.btn-delete'');
const card = activeBtn?.closest(''.todo-card'');

if (card && list.contains(card)) {
  const nextCard = card.nextElementSibling;
  console.log(''Titles:'', titles, ''Next card:'', nextCard);
}
```

### Checking Selector Match & Containment
- `el.matches(''.active[data-open="true"]'')` tests if `el` matches a CSS selector.
- `el.closest(''.modal'')` walks from `el` upward through ancestors (`null` if unmatched).
- `container.contains(target)` returns `true` if `target` is inside (or equal to) `container`.

---

## Interview Takeaways

- **`NodeList` vs `Array`:** `querySelectorAll` gives a `NodeList` with `.forEach()` and `for...of`, **not** `.map()` or `.filter()`. Convert with `Array.from(nodeList)` or `[...nodeList]`.
- **Why `closest()` beats chaining `parentElement.parentElement`:** Wrapping markup in a new `<div>` breaks brittle parent chains; `closest(''.card'')` remains resilient.
- **Performance:** Cache DOM lookups outside loops and scope selectors (`container.querySelectorAll(...)`) rather than re-querying `document` on every frame.', 'markdown', 'DOM selection APIs comparing live HTMLCollection vs static NodeList, element-only traversal properties vs raw node properties, closest(), matches(), contains(), and converting NodeList snapshots to Arrays.', 'gfg_aligned', NOW(), 1),
('t-8-6', 'c-8-2', '`textContent` vs `innerText` vs `innerHTML` (and XSS Safety)', 'Beginner', '## Overview

`textContent`, `innerText`, and `innerHTML` all read or write an element''s contents, but they differ dramatically in **HTML parsing**, **layout (reflow) cost**, **CSS visibility awareness**, and **Cross-Site Scripting (XSS) security**. See [Layout, Paint & Compositing](topic://t-1-11) for why forced reflow hurts performance.

---

## Side-by-Side Comparison

| Property | Parses HTML Tags? | Respects CSS (`display: none`, `text-transform`)? | Triggers Reflow When Read? | Includes `<script>` / `<style>` Text? | XSS Risk on Untrusted Input? |
| --- | --- | --- | --- | --- | --- |
| **`textContent`** | **No** (raw text) | No | **No** | Yes | **Safe** |
| **`innerText`** | **No** (raw text) | **Yes** (rendered text) | **Yes** (forces layout!) | No | **Safe** |
| **`innerHTML`** | **Yes** (parses DOM) | No | No | Yes | **HIGH (XSS!)** |

---

## Practical Example

```html
<p id="demo">
  Hello <span style="display:none">hidden</span>
  <strong style="text-transform:uppercase">world</strong>!
</p>
```

```js
const p = document.getElementById(''demo'');

console.log(p.textContent); // "\n  Hello hidden\n  world!\n" (raw text, fast)
console.log(p.innerText);   // "Hello WORLD!" (CSS-aware, triggers layout)
console.log(p.innerHTML);   // "\n  Hello <span style=\"display:none\">..."
```

### Why `innerHTML` Causes XSS

```js
const userInput = ''<img src=x onerror="alert(document.cookie)">'';

// UNSAFE: browser parses the <img> tag and executes onerror!
profileEl.innerHTML = userInput;

// SAFE: browser renders literal characters, zero script execution
profileEl.textContent = userInput;
```

Even though browsers block `<script>` tags inserted via `innerHTML`, **inline event handlers** (`onerror`, `onload`, `onfocus`), `javascript:` links, and `<svg>` payloads execute immediately.

### Safe Alternatives When You Need Markup

1. **Best default:** Build nodes with `document.createElement()` + `textContent` (see [Creating Nodes & `DocumentFragment`](topic://t-8-7)).
2. **Static trusted HTML only:** `el.insertAdjacentHTML(''beforeend'', trustedMarkup)` avoids reparsing existing sibling nodes and preserves their event listeners (unlike `el.innerHTML += ...`, which destroys and recreates all children).
3. **Untrusted rich HTML (e.g., Markdown preview):** Sanitize strictly with a battle-tested library like DOMPurify before setting `innerHTML`.

---

## Interview Takeaways

- **Why `el.innerHTML += ''<li>New</li>''` is a classic bug:** It serializes existing children to a string, appends text, wipes the DOM subtree, and reparses everything—destroying attached event listeners and input focus.
- **Performance rule:** Prefer `textContent` over `innerText` inside loops or large tables because reading `innerText` forces a synchronous layout calculation to know which text is hidden or wrapped.
- **XSS mitigation checklist:** Treat **all** user input, URL query params, and API responses as untrusted—never concatenate them into `innerHTML`, `outerHTML`, or `document.write()`.', 'markdown', 'Differences between textContent, innerText, and innerHTML across HTML parsing, CSS awareness, forced layout reflow cost, inline event handler XSS risks, insertAdjacentHTML(), and safe DOM construction patterns.', 'gfg_aligned', NOW(), 2),
('t-8-7', 'c-8-2', 'Attributes, `classList`, Creating/Removing Nodes & `DocumentFragment`', 'Beginner', '## Overview

Dynamic UIs constantly toggle classes, update attributes, and insert or remove elements. Doing this efficiently—without triggering repeated reflows—relies on `classList`, `dataset`, modern insertion helpers, and **`DocumentFragment`** for batched updates. See [Layout, Paint & Compositing](topic://t-1-11).

---

## Attributes vs DOM Properties vs `dataset`

| Concept | Example | Notes |
| --- | --- | --- |
| **HTML Attribute** | `el.getAttribute(''value'')` / `setAttribute` | Always a string; reflects initial HTML markup |
| **DOM Property** | `input.value`, `checkbox.checked` | Live JS value (can be boolean, object, current user input) |
| **`dataset` (`data-*`)** | `el.dataset.userId` ↔ `data-user-id` | Auto-converts kebab-case ↔ camelCase; always string values |

### `classList` API

```js
const btn = document.querySelector(''#save-btn'');
btn.classList.add(''is-loading'', ''disabled'');
btn.classList.remove(''idle'');
btn.classList.toggle(''active'', true); // Force add (boolean 2nd arg)
console.log(btn.classList.contains(''is-loading'')); // true
btn.classList.replace(''disabled'', ''ready'');
```

Prefer `classList` over rewriting `el.className`, which overwrites unrelated classes.

---

## Creating, Inserting & Removing Nodes

| Modern Method | Behavior |
| --- | --- |
| `parent.append(...nodes)` | Appends multiple nodes or text strings at the end |
| `parent.prepend(...nodes)` | Inserts at the beginning |
| `el.before(node)` / `el.after(node)` | Inserts as sibling before/after `el` |
| `el.replaceWith(newNode)` | Replaces `el` cleanly in place |
| `el.remove()` | Removes `el` directly (no `parentNode.removeChild` needed) |

*(Unlike `appendChild()`, `append()` accepts strings directly as safe text nodes and returns `undefined` instead of the node.)*

---

## Batching DOM Updates with `DocumentFragment`

```text
Naive loop (N DOM insertions):
  for each item -> list.append(li)  ──► N mutations, repeated layout/paint work

Batched DocumentFragment (1 DOM insertion):
  frag (off-screen, NOT in DOM tree)
    ├── li 1
    ├── li 2
    └── li N
  list.append(frag)  ──► Moves all children into DOM in 1 operation (frag empties!)
```

```js
function renderUsers(container, users) {
  const fragment = document.createDocumentFragment();

  for (const user of users) {
    const li = document.createElement(''li'');
    li.className = ''user-row'';
    li.dataset.userId = user.id;
    li.textContent = user.name; // XSS-safe text assignment
    fragment.append(li);
  }

  // Optional: replaceChildren swaps existing DOM cleanly in one step
  container.replaceChildren(fragment);
}
```

> **Note:** After `container.append(fragment)`, the fragment itself is **empty**—its children are moved (not cloned) into the live DOM.

---

## Interview Takeaways

- **Attribute vs Property classic question:** When a user types `"hello"` into `<input value="initial">`, `input.value` is `"hello"`, while `input.getAttribute(''value'')` stays `"initial"`.
- **`Boolean` attributes:** `button.setAttribute(''disabled'', ''false'')` **still disables** the button! Presence alone activates boolean attributes; use `btn.disabled = false` or `removeAttribute(''disabled'')`.
- **When to use `DocumentFragment` vs `<template>`:** Use `DocumentFragment` for dynamic JS-built batches; use `<template>` when cloning reusable declarative HTML structures (`tpl.content.cloneNode(true)`).', 'markdown', 'HTML attributes vs live DOM properties vs dataset, classList manipulation, modern DOM insertion/removal methods (append, prepend, replaceWith, remove, replaceChildren), boolean attribute pitfalls, and DocumentFragment batching.', 'gfg_aligned', NOW(), 3),
('t-8-8', 'c-8-2', 'Event Listeners, Bubbling vs Capturing, `stopPropagation` & `preventDefault`', 'Intermediate', '## Overview

When a user clicks a button nested inside a card inside `<body>`, the browser does not just fire a listener on the button—it propagates the event through the DOM tree in **three phases**. Controlling this flow cleanly prevents duplicate handlers, unwanted page reloads, and subtle UI bugs.

---

## The 3 Event Propagation Phases

```text
document  ──1. CAPTURE──► <div class="card"> ──► <button> (2. TARGET)
          ◄─3. BUBBLE───  <div class="card"> ◄──┘
```

1. **Capturing phase (trickling):** Event travels from `window` -> `document` -> ancestors down to the target. Listeners only fire here if registered with `{ capture: true }`.
2. **Target phase:** Event reaches the element where it originated (`event.target`).
3. **Bubbling phase:** Event travels back up from target -> ancestors -> `window`. **Default** for `addEventListener`.

---

## `event.target` vs `event.currentTarget` & Stopping Controls

| Property / Method | Meaning |
| --- | --- |
| **`event.target`** | The **actual element** clicked/interacted with (deepest node) |
| **`event.currentTarget`** | The **element whose listener is currently running** (matches `this` in regular functions) |
| **`event.stopPropagation()`** | Stops the event from bubbling/capturing to other ancestors (other listeners on the *same* node still run) |
| **`event.stopImmediatePropagation()`** | Stops ancestor propagation **AND** blocks remaining listeners on the same element |
| **`event.preventDefault()`** | Cancels browser''s **default action** (form submit, `<a>` navigation, right-click menu) without stopping bubbling |

---

## Practical Example & `addEventListener` Options

```js
const form = document.querySelector(''#login-form'');
const submitBtn = document.querySelector(''#submit-btn'');

// Capturing listener (runs FIRST, top-down)
form.addEventListener(
  ''click'',
  (e) => {
    console.log(''1. Form CAPTURE | target:'', e.target.tagName);
  },
  { capture: true }
);

// Target/Bubbling listener
submitBtn.addEventListener(''click'', (e) => {
  console.log(''2. Button TARGET | same node:'', e.target === e.currentTarget);
});

// Bubbling listener (default)
form.addEventListener(''click'', (e) => {
  console.log(''3. Form BUBBLE | currentTarget:'', e.currentTarget.tagName);
});

// Cancel native form submission reload
form.addEventListener(''submit'', (e) => {
  e.preventDefault();
  console.log(''Submitted via JS fetch()'');
});

// Useful options: { once: true } auto-removes; { passive: true } boosts scroll perf
window.addEventListener(''scroll'', () => {}, { passive: true });
```

### Non-Bubbling Events

Not all events bubble! Common exceptions: `focus`, `blur`, `scroll`, `mouseenter`, `mouseleave`, `load`. Use `focusin`/`focusout` (or `{ capture: true }`) when you need ancestor listeners for focus tracking.

---

## Interview Takeaways

- **`stopPropagation()` vs `preventDefault()`:** Frequently confused in interviews. `preventDefault()` cancels native browser behavior (doesn''t stop bubbling). `stopPropagation()` stops tree traversal (doesn''t stop a link from navigating).
- **Avoid inline HTML handlers (`onclick="..."`):** They pollute global scope, mix markup with logic, conflict with Content Security Policy (CSP), and limit you to one handler per event.
- **Passive listeners:** Setting `{ passive: true }` on `touchstart`/`wheel`/`scroll` promises the browser you won''t call `preventDefault()`, preventing scrolling jank.', 'markdown', 'Three-phase DOM event flow (capturing, target, bubbling), event.target vs event.currentTarget, stopPropagation() vs stopImmediatePropagation() vs preventDefault(), addEventListener options (capture, once, passive), and non-bubbling events.', 'gfg_aligned', NOW(), 4),
('t-8-9', 'c-8-2', 'Event Delegation Pattern for Dynamic Lists', 'Intermediate', '## Overview

**Event delegation** attaches **one** event listener to a stable parent container instead of attaching separate listeners to every child element. It works because events **bubble** up from the clicked child to the ancestor (see [Bubbling vs Capturing](topic://t-8-8)).

This pattern is essential for dynamic lists, infinite-scroll feeds, tables, and single-page apps where items are added or removed frequently.

---

## Why Event Delegation Wins

```text
Without Delegation (1000 rows = 1000 listeners):
  <ul> ── <li> [fn]  <li> [fn]  <li> [fn] ... (new <li> needs manual binding!)

With Delegation (1000 rows = 1 listener):
  <ul> [1 fn]  ◄── click bubbles up from any <li>, even newly added ones!
    ├── <li data-id="1"><button data-action="delete">X</button></li>
    └── <li data-id="2"><button data-action="delete">X</button></li>
```

| Aspect | Per-Item Listeners | Event Delegation |
| --- | --- | --- |
| Memory usage | Scales `O(n)` with child count | **Constant `O(1)`** |
| Setup cost on large lists | Loops over every node | Single `addEventListener` call |
| Dynamically added items | Must re-attach manually | **Works automatically** |
| Cleanup / memory leaks | Must remove every listener | Remove one container listener (see [Memory Leaks](topic://t-8-22)) |

---

## Production Pattern Using `closest()`

A common bug is checking `e.target.tagName === ''BUTTON''`—which **fails** if the button contains an `<svg>` icon or `<span>` label because `e.target` is the icon! Always use `closest()` and verify containment:

```js
const todoList = document.querySelector(''#todo-list'');

todoList.addEventListener(''click'', (event) => {
  // Walk upward to nearest actionable button (handles nested icons/spans)
  const actionBtn = event.target.closest(''button[data-action]'');

  // Guard: ignore clicks outside buttons or inside nested sub-lists
  if (!actionBtn || !todoList.contains(actionBtn)) return;

  const item = actionBtn.closest(''li[data-id]'');
  if (!item) return;

  const { action } = actionBtn.dataset;
  const { id } = item.dataset;

  if (action === ''toggle'') {
    item.classList.toggle(''done'');
  } else if (action === ''delete'') {
    item.remove();
  }
  console.log(`Performed "${action}" on item #${id}`);
});
```

---

## Caveats & When NOT to Delegate

1. **Non-bubbling events:** `focus`, `blur`, `mouseenter`, `mouseleave`, and `scroll` do not bubble. Use `focusin`/`focusout` or pass `{ capture: true }` to `addEventListener`.
2. **Stopped propagation:** If a child widget calls `event.stopPropagation()`, the event never reaches the delegated ancestor—making debugging harder when mixing third-party components.
3. **High-frequency events (`mousemove`, `scroll`):** Delegating on `document` can run your handler constantly on unrelated targets; scope the listener to the **nearest stable container** rather than always `document`.

---

## Interview Takeaways

- **Why React attaches events at the root container:** React''s synthetic event system uses event delegation at the app root (changed from `document` to the React root in React 17+) to minimize listener memory and support multiple React roots cleanly.
- **Always explain `closest()` + `container.contains()`:** Mentioning nested icon clicks (`<span>`/`<svg>` inside `<button>`) separates interview-ready engineers from basic answers.
- **Dynamic security check:** Reading `data-action` and checking against an explicit allowlist (`if/else` or `Map`) prevents unexpected handler dispatch.', 'markdown', 'Scaling event handling to O(1) listeners using bubbling delegation, robust closest() + container.contains() checks for nested icons/spans, dynamic list support, non-bubbling caveats, and React root delegation connection.', 'gfg_aligned', NOW(), 5),
('t-8-10', 'c-8-3', 'Sync vs Async Execution & Single-Threaded Concurrency Model', 'Beginner', '## Overview

JavaScript is **single-threaded**—it has one call stack and executes **one instruction at a time** (run-to-completion). Yet browsers and Node.js handle thousands of concurrent network requests, timers, and clicks without freezing the UI. That concurrency is powered by the **host runtime** (Web APIs / libuv) paired with the **event loop**. See [JS Engines & Runtime](topic://t-7-1) and [Event Loop Queues](topic://t-8-11).

---

## Synchronous vs Asynchronous Execution

| Dimension | Synchronous (Blocking) | Asynchronous (Non-Blocking) |
| --- | --- | --- |
| Execution order | Strictly line-by-line | Starts task, continues immediately, handles result later |
| Call stack impact | Holds stack until work completes | Offloads waiting (I/O, timers) to host runtime |
| UI responsiveness | Heavy work freezes clicks & painting | Keeps main thread free for frames & input |
| Typical APIs | Loops, `JSON.parse()`, `localStorage` | `fetch()`, `setTimeout()`, DOM events, Promises |

---

## Single-Threaded Concurrency Model

```text
  JavaScript Thread (Single Call Stack)        Host Environment (Multi-threaded / OS)
  ┌──────────────────────────────────┐        ┌────────────────────────────────────┐
  │ 1. console.log(''Start'')          │        │  - Timers (setTimeout)             │
  │ 2. fetch(''/api'') ────────────────┼───────►│  - Network HTTP I/O                │
  │ 3. console.log(''End'')            │        │  - DOM Events / File I/O (libuv)   │
  │ 4. (Stack empty -> runs callback)│◄───────┼─── queues completion callback      │
  └──────────────────────────────────┘        └────────────────────────────────────┘
```

**Concurrency ≠ Parallelism:**
- **Concurrency:** Managing multiple tasks over overlapping time periods by switching between them when one waits on I/O (what JS excels at).
- **Parallelism:** Executing multiple CPU instructions at the exact same instant across multiple cores (requires **Web Workers** in browsers or `worker_threads` in Node.js).

---

## Runnable Demo: Blocking vs Non-Blocking

```js
// Non-blocking: UI & subsequent logs run while timer waits
console.log(''1: Start'');
setTimeout(() => console.log(''3: Timer finished''), 100);
console.log(''2: Continues immediately'');

// Output: 1 -> 2 -> 3

// Blocking trap: synchronous busy-wait stalls EVERYTHING (including setTimeout!)
function blockMainThread(ms) {
  const end = Date.now() + ms;
  while (Date.now() < end) {
    // Call stack pinned — no clicks, no paint, no timer callbacks!
  }
}

setTimeout(() => console.log(''Delayed even though timeout was 0ms!''), 0);
blockMainThread(200);
console.log(''Runs BEFORE the 0ms timer'');
```

---

## Interview Takeaways

- **Why JavaScript chose a single thread:** Originally built for DOM scripting; avoiding shared-memory multithreading eliminates deadlocks and race conditions on DOM mutations (two threads modifying the same node simultaneously would corrupt layout).
- **Does `async`/`await` make JavaScript multithreaded?** No! It only pauses the *async function''s execution context* and yields control back to the event loop; CPU-heavy JS loops still block the main thread.
- **How to handle heavy CPU work without freezing UI:** Offload computation (image processing, parsing huge CSVs) to a **Web Worker**, which communicates via message passing (`postMessage`).', 'markdown', 'Single-threaded call stack run-to-completion semantics, host runtime offloading (Web APIs / libuv), concurrency vs parallelism, busy-wait blocking demonstrations, and offloading CPU-bound work to Web Workers.', 'gfg_aligned', NOW(), 1),
('t-8-11', 'c-8-3', 'Call Stack, Web APIs, Microtask Queue vs Macrotask Queue', 'Advanced', '## Overview

The **Event Loop** coordinates JavaScript''s single **Call Stack**, host **Web APIs**, and two priority queues: the **Microtask Queue** and the **Macrotask (Task) Queue**. Predicting exact console output order is one of the most frequently tested JS interview topics. See [Sync vs Async](topic://t-8-10) and [Promises](topic://t-8-13).

---

## Event Loop Architecture

```text
[CALL STACK (LIFO)] ──► [WEB APIs: setTimeout, fetch, DOM]
         ▲                       │              │
   [EVENT LOOP]           Promises /         Timers / Events
   (when empty)         queueMicrotask            │
         │                       ▼              ▼
         ├──────────► [MICROTASK QUEUE]    [MACROTASK QUEUE]
         │             Drain ALL first!     Run 1 per tick
```

### Exact Execution Cycle (Per Turn)
1. Execute the current synchronous script / macrotask until the **Call Stack is empty**.
2. **Drain the entire Microtask Queue** (including any *new* microtasks queued while draining!).
3. (Browser only) If a frame is due (~16.6ms for 60Hz), run `requestAnimationFrame` callbacks -> Layout -> Paint.
4. Dequeue **one** Macrotask and repeat from step 1.

---

## Microtask vs Macrotask Queue

| Property | Microtask Queue (Job Queue) | Macrotask Queue (Task Queue) |
| --- | --- | --- |
| Sources | `Promise.then/catch/finally`, `await` continuation, `queueMicrotask()`, `MutationObserver` | `setTimeout`, `setInterval`, DOM UI events, `MessageChannel`, I/O callbacks |
| Priority | **High** — runs *before* next macrotask and rendering | Normal — runs **one task per loop tick** |
| Draining rule | **All** queued microtasks run consecutively until empty | Exactly **one** task, then re-checks microtasks |
| Starvation risk | Infinite recursive microtasks **freeze rendering & timers** | Safer; browser can paint between tasks |

---

## Classic Interview Output Puzzle

```js
console.log(''1: sync'');

setTimeout(() => console.log(''2: macrotask (timeout)''), 0);

Promise.resolve()
  .then(() => {
    console.log(''3: microtask 1'');
    return Promise.resolve();
  })
  .then(() => console.log(''4: microtask 2'')); // Wait: extra microtask ticks!

queueMicrotask(() => console.log(''5: queueMicrotask''));

console.log(''6: sync'');
```

**Execution Trace:**
1. Sync: `''1: sync''`, schedules `setTimeout` (macro), schedules `then` (`''3''`), schedules `queueMicrotask` (`''5''`), logs `''6: sync''`.
2. Stack empty -> drain Microtasks: logs `''3: microtask 1''` (queues internal resolution + `''4''`), logs `''5: queueMicrotask''`, then logs `''4: microtask 2''`.
3. Microtask queue empty -> run next Macrotask: logs `''2: macrotask (timeout)''`.

**Output order:** `1` -> `6` -> `3` -> `5` -> `4` -> `2`.

> **Subtle spec detail:** Returning `Promise.resolve()` from `.then()` adds extra microtask resolution ticks (per ECMAScript `PromiseResolveThenableJob`), which is why `''5''` runs before `''4''`!

---

## Interview Takeaways

- **`setTimeout(fn, 0)` is NOT immediate:** It means *"queue a macrotask no earlier than 0ms."* All synchronous code and all microtasks always run before it.
- **Microtask starvation:** `function loop() { queueMicrotask(loop); }` locks the tab forever—neither clicks nor repaints nor timers ever fire. Use `setTimeout(fn, 0)` or `requestAnimationFrame` to yield to the renderer.
- **Node.js nuance:** Node adds `process.nextTick()` (higher priority than Promise microtasks) and `setImmediate()` (check phase).', 'markdown', 'Full event loop turn cycle, Microtask Queue priority draining vs one-per-tick Macrotask Queue, starvation risk, runnable output-order trace involving Promise chains and queueMicrotask, and Node.js nextTick/setImmediate notes.', 'gfg_aligned', NOW(), 2),
('t-8-12', 'c-8-3', 'Callbacks, Callback Hell & Inversion of Control', 'Beginner', '## Overview

A **callback** is a function passed as an argument to another function to be invoked later—either synchronously (like `arr.map(fn)`) or asynchronously (like `setTimeout(fn, 100)`). Before ES6 [Promises](topic://t-8-13), callbacks were JavaScript''s primary async mechanism, exposing two major structural flaws: **Callback Hell** and **Inversion of Control**.

---

## Callback Hell (Pyramid of Doom)

When step B depends on step A, step C on B, and each needs error handling, code drifts horizontally into unreadable nested pyramids:

```js
// Error-first callback pyramid (anti-pattern)
getUser(userId, (err, user) => {
  if (err) return handleError(err);
  getOrders(user.id, (err, orders) => {
    if (err) return handleError(err);
    getPaymentDetails(orders[0].id, (err, payment) => {
      if (err) return handleError(err);
      sendReceipt(user.email, payment, (err, status) => {
        if (err) return handleError(err);
        console.log(''Done:'', status);
      });
    });
  });
});
```

### Why It Hurts Maintainability
- Hard to trace flow or run parallel steps.
- Error checks duplicate at every nesting level.
- Easy to forget `return` after `handleError(err)`.

---

## Inversion of Control (IoC) — The Deeper Problem

Even if you flatten nested callbacks into named functions, **Inversion of Control** remains: you hand your continuation callback to a third-party API and **lose control** over how and when it gets called.

```text
createOrder(cart, cb) ──► Third-Party SDK (Trust boundary lost!)
  ✗ Never calls cb()   ✗ Calls cb() TWICE   ✗ Calls sync vs async (Zalgo)   ✗ Swallows errors
```

### How Promises Solve Both Problems

| Problem | Callback | Promise |
| --- | --- | --- |
| Horizontal nesting | Deep pyramid | Flat `.then()` chain or `async`/`await` |
| Error handling | Manual `if (err)` at every step | Single trailing `.catch()` / `try...catch` |
| Multiple invocations | Possible (buggy SDK calls twice) | **Impossible** — settles **exactly once** |
| Control ownership | Passed to callee (IoC) | Returned to caller (you attach `.then()`) |

---

### Simple Promisify (Error-First Callbacks)

Node callbacks use `callback(error, result)`. Wrap legacy APIs into Promises (or use `util.promisify()` in Node):

```js
// Simple promisify helper for error-first callbacks
function promisify(fn) {
  return (...args) =>
    new Promise((resolve, reject) => {
      fn(...args, (err, result) => {
        if (err) return reject(err);
        resolve(result);
      });
    });
}

// Usage: legacy async function with (input, cb)
const readFake = (key, cb) => setTimeout(() => cb(null, `val:${key}`), 10);
const readAsync = promisify(readFake);
readAsync(''token'').then(console.log); // ''val:token''
```

*(In Node.js, use built-in `util.promisify()`.)*

---

## Interview Takeaways

- **Callback Hell ≠ just ugly indentation:** The biggest engineering defect of raw callbacks is **Inversion of Control**—surrendering guarantees around single execution, timing, and error propagation.
- **Synchronous vs asynchronous callbacks:** Callbacks are not automatically async! `[1, 2].map(x => x * 2)` executes synchronously on the call stack, whereas `setTimeout` callbacks wait for the event loop.
- **Releasing Zalgo:** Never write an API that sometimes calls a callback synchronously (cache hit) and sometimes asynchronously (cache miss); always normalize async execution (e.g., via `queueMicrotask` or Promises).', 'markdown', 'Synchronous vs asynchronous callbacks, error-first callback pyramids, Inversion of Control trust hazards (multiple calls, silent hangs, Zalgo bug), how Promises fix both issues, and building a promisify() helper.', 'gfg_aligned', NOW(), 3),
('t-8-13', 'c-8-3', 'Promises Lifecycle, Chaining & Error Propagation', 'Intermediate', '## Overview

A **Promise** is an object representing the eventual completion or failure of an asynchronous operation. It acts as a tamper-proof placeholder that guarantees **immutable single settlement**, solving the [Inversion of Control](topic://t-8-12) problem of raw callbacks.

---

## Promise Lifecycle (State Machine)

```text
PENDING ──► resolve(value) ──► FULFILLED (immutable)
        └──► reject(error) ──► REJECTED  (immutable)
```

- Once transitioned from `pending` to `fulfilled` or `rejected` (**settled**), a Promise''s state and value **never change**—calling `resolve()` or `reject()` again is silently ignored.
- The executor function passed to `new Promise((resolve, reject) => { ... })` runs **synchronously**! Only `.then()` / `.catch()` / `.finally()` callbacks execute asynchronously in the [Microtask Queue](topic://t-8-11).

---

## Chaining & Error Propagation

Every `.then()`, `.catch()`, and `.finally()` returns a **brand-new Promise**:

| Return Value Inside `.then()` | Next Promise State |
| --- | --- |
| Plain value (`return 42`) | Fulfilled with `42` |
| Nothing (`undefined`) | Fulfilled with `undefined` |
| Another Promise / thenable | Adopts that Promise''s state & value |
| `throw err` | Rejected with `err` (skips to nearest `.catch()`) |

```js
function fetchUser(id) {
  return new Promise((resolve, reject) => {
    if (id <= 0) return reject(new RangeError(''Invalid user ID''));
    setTimeout(() => resolve({ id, name: ''Ananya'' }), 20);
  });
}

fetchUser(1)
  .then((user) => {
    console.log(''User:'', user.name);
    return user.id * 10;          // Passed to next .then()
  })
  .then((score) => {
    console.log(''Score:'', score);
    throw new Error(''Audit failed''); // Jumps straight to .catch()
  })
  .then(() => {
    console.log(''Skipped!'');      // Never runs
  })
  .catch((err) => {
    console.error(''Handled:'', err.message);
    return ''fallback'';            // Recovers the chain!
  })
  .finally(() => {
    console.log(''Cleanup always runs (receives no value, preserves state)'');
  })
  .then((val) => console.log(''After finally:'', val)); // ''fallback''
```

---

## Common Promise Pitfalls

1. **Forgetting to `return` inside `.then()`:** The next `.then()` receives `undefined` instead of waiting for the nested Promise—breaking error propagation too.
2. **Nesting `.then()` inside `.then()`:** Recreates callback hell instead of returning flat Promises.
3. **Swallowing errors silently:** Returning a value in `.catch()` **resolves** the chain downstream; rethrow `throw err` if callers still need to know it failed.
4. **Assuming `.finally()` transforms the value:** `.finally()` ignores normal return values and passes through the previous fulfillment/rejection (unless it *throws* or returns a rejected Promise).

---

## Interview Takeaways

- **Executor runs synchronously:** `new Promise(() => console.log(''A'')); console.log(''B'');` prints `A` then `B`—only the `.then()` callbacks are deferred to microtasks.
- **Unreturned Promise rejection:** A rejected Promise with no `.catch()` handler triggers an `unhandledRejection` event globally (and crashes modern Node.js by default). See [Error Handling](topic://t-8-17).
- **Value pass-through:** Calling `.then(null)` or `.then(''not a fn'')` passes the previous fulfilled value straight through to the next `.then()` unchanged.', 'markdown', 'Immutable pending/fulfilled/rejected state machine, synchronous executor timing, flat .then()/.catch()/.finally() chaining rules, value pass-through, recovery vs rethrowing, and common unreturned Promise pitfalls.', 'gfg_aligned', NOW(), 4),
('t-8-14', 'c-8-3', 'Promise Combinators (`Promise.all`, `allSettled`, `race`, `any`)', 'Intermediate', '## Overview

When orchestrating **multiple concurrent Promises**, running them sequentially wastes time. JavaScript provides four static **Promise combinators** to coordinate parallel async work with different fulfillment and failure policies. For building `Promise.all` from scratch, see [Classic Interview Polyfills](topic://t-8-19).

---

## Combinator Comparison Matrix

| Combinator | Resolves When | Rejects When | Resolved Value | Use Case |
| --- | --- | --- | --- | --- |
| **`Promise.all(iter)`** | **All** fulfill | **First** rejects (fail-fast) | Array of values (in **input order**) | Dependent batch loads (user + permissions + config) |
| **`Promise.allSettled(iter)`** | **All** settle (never rejects!) | Never | Array of `{ status, value \| reason }` | Independent partial success (dashboards, bulk emails) |
| **`Promise.race(iter)`** | **First** settles (fulfill or reject) | **First** settles as rejected | Value of winning Promise | Request timeouts (`race([fetch, timeout])`) |
| **`Promise.any(iter)`** | **First** fulfills | **All** reject | Value of first fulfilled Promise | Redundant mirror/CDN failover (fastest healthy server) |

> **All-rejected error in `Promise.any()`:** Throws an `AggregateError` whose `.errors` array contains every rejection reason in input order.

---

## Runnable Comparison Example

```js
const fastFail = Promise.reject(new Error(''CDN-1 down''));
const slowOk = new Promise((r) => setTimeout(() => r(''CDN-2''), 80));
const fastOk = new Promise((r) => setTimeout(() => r(''CDN-3''), 20));

Promise.all([fastFail, slowOk, fastOk]).catch((e) => console.log(''all:'', e.message));
// ''all: CDN-1 down''

Promise.allSettled([fastFail, slowOk, fastOk]).then((res) =>
  console.log(''settled ok:'', res.filter((r) => r.status === ''fulfilled'').map((r) => r.value))
); // [''CDN-2'', ''CDN-3'']

Promise.race([fastFail, fastOk]).catch((e) => console.log(''race:'', e.message));
// ''race: CDN-1 down''

Promise.any([fastFail, slowOk, fastOk]).then((v) => console.log(''any:'', v));
// ''any: CDN-3''
```

### Timeout Pattern with `Promise.race`

```js
function withTimeout(promise, ms) {
  let timerId;
  const timeout = new Promise((_, reject) => {
    timerId = setTimeout(() => reject(new Error(`Timed out after ${ms}ms`)), ms);
  });
  return Promise.race([promise, timeout]).finally(() => clearTimeout(timerId));
}
```

*(For HTTP requests, prefer native [`AbortController`](topic://t-8-16) / `AbortSignal.timeout(ms)` so the underlying network call is actually cancelled.)*

---

## Edge Cases on Empty Iterables `[]`

| Call | Behavior |
| --- | --- |
| `Promise.all([])` | Immediately fulfills with `[]` |
| `Promise.allSettled([])` | Immediately fulfills with `[]` |
| `Promise.race([])` | Stays **pending forever** |
| `Promise.any([])` | Immediately rejects with `AggregateError([])` |

---

## Interview Takeaways

- **Order preservation in `Promise.all`:** Even if promise #2 resolves before promise #0, the output array strictly matches **input index order** (`[val0, val1, val2]`).
- **Fail-fast does NOT cancel peers:** When one Promise in `Promise.all` rejects, the combined Promise rejects immediately—but the other in-flight Promises keep running in the background unless aborted.
- **Choosing between `race` and `any`:** Use `race` when a failure *should* end the race (timeouts); use `any` when you only care about the first *success* (multi-region fallback).', 'markdown', 'Comparison of Promise.all, allSettled, race, and any fulfillment/rejection semantics, AggregateError, empty iterable edge cases, runnable comparison example, timeout wrapper pattern, and non-cancelling fail-fast behavior.', 'gfg_aligned', NOW(), 5),
('t-8-15', 'c-8-3', '`async`/`await` & `try`/`catch`/`finally` Patterns', 'Intermediate', '## Overview

`async` and `await` (ES2017) are syntactic sugar built directly on top of [Promises](topic://t-8-13). They let you write asynchronous code that reads sequentially like synchronous code while remaining completely **non-blocking** on the [Event Loop](topic://t-8-11).

---

## Core Mechanics

1. **Every `async` function always returns a Promise:**
   - Returning a value `x` wraps it in `Promise.resolve(x)`.
   - Throwing an error `e` returns a rejected Promise (`Promise.reject(e)`).
2. **`await expr` pauses ONLY the enclosing `async` function:**
   - Code **before** the first `await` executes **synchronously**.
   - Everything **after** `await` is effectively wrapped inside a `.then()` microtask continuation.
   - The call stack is freed immediately for other events and rendering.
3. **Top-level `await`:** Allowed inside [ES Modules](topic://t-8-18) (`type="module"`), pausing module graph dependents until resolved.

```text
async function run() {
  log(''A'');          ──► runs synchronously
  const x = await p; ──► yields function frame, schedules rest as microtask
  log(''B'', x);       ──► runs later in Microtask Queue once p settles
}
```

---

## Sequential vs Parallel Execution (Biggest Real-World Bug!)

```js
// SLOW (Sequential waterfall): waits 200ms + 200ms = ~400ms
async function loadSequential() {
  const user = await fetchUser();      // Waits fully before starting next!
  const posts = await fetchPosts();
  return { user, posts };
}

// FAST (Concurrent): starts both immediately -> ~200ms total
async function loadParallel() {
  const [user, posts] = await Promise.all([fetchUser(), fetchPosts()]);
  return { user, posts };
}
```

For `for` loops, avoid `await` inside `arr.forEach(async ...)`—`forEach` ignores returned Promises and won''t wait! Use `for...of` for intentional sequential work, or `Promise.all(arr.map(async ...))` for concurrent batches.

---

## `try` / `catch` / `finally` Pattern

```js
async function getUserProfile(id) {
  let loading = true;
  try {
    const res = await fetch(`/api/users/${id}`);
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    return await res.json();
  } catch (err) {
    console.error(''Failed to load profile:'', err.message);
    throw err; // Rethrow if caller must handle failure
  } finally {
    loading = false; // Always runs on return OR throw
  }
}
```

### Subtle `return` vs `return await` Trap Inside `try`

```js
async function bad() {
  try { return Promise.reject(new Error(''Boom'')); } // Bypasses catch!
  catch { return ''recovered''; }
}

async function good() {
  try { return await Promise.reject(new Error(''Boom'')); } // Caught!
  catch { return ''recovered''; }
}
```

---

## Interview Takeaways

- **Does `await` block the browser thread?** No! It pauses only that async function''s execution context; rendering, clicks, and other Promises continue normally.
- **`return` vs `return await`:** Outside `try/catch`, `return promise` is slightly shorter. **Inside `try/catch`**, you **must** write `return await promise` if you want the `catch` block to intercept rejections.
- **`forEach` with `async` callbacks:** Always fires all callbacks without awaiting completion and swallows errors into unhandled rejections. Use `for...of` or `Promise.all(map(...))`.
- **Comparing `.then()` vs `async/await`:** `async/await` yields cleaner stack traces and conditional branching; `.then()` shines for quick one-line transforms and [combinators](topic://t-8-14).', 'markdown', 'How async/await maps onto Promises and microtasks, avoiding sequential waterfalls with Promise.all, forEach(async) trap, try/catch/finally patterns, and return vs return await inside try blocks.', 'gfg_aligned', NOW(), 6),
('t-8-16', 'c-8-4', '`fetch()` API, Headers, JSON Bodies & `AbortController`', 'Intermediate', '## Overview

`fetch()` is the modern Promise-based browser and Node.js (18+) API for making HTTP requests—replacing legacy `XMLHttpRequest`. Pair it with `async`/`await` (see [`async`/`await`](topic://t-8-15)) and **`AbortController`** to prevent race conditions and cancel stale requests cleanly. For CORS rules, see [SOP & CORS](topic://t-1-15) and [HTTP Headers](topic://t-1-8).

---

## Critical `fetch()` Gotcha: HTTP 4xx/5xx Do NOT Reject!

`fetch()` only rejects on **network failures**, DNS errors, CORS blocks, or manual aborts (`AbortError`). A `404 Not Found` or `500 Internal Server Error` still **resolves** with `response.ok === false`!

```text
fetch(url)
  ├── Network failure / Offline / Abort ──► REJECTS (goes to catch)
  └── Any HTTP response (200, 404, 500) ──► RESOLVES!
        ├── status 200–299 => response.ok === true
        └── status 400–599 => response.ok === false  (YOU must throw!)
```

---

## POST Request with JSON Body, Headers & `AbortController`

```js
async function createPost(payload, timeoutMs = 5000) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);
  try {
    const res = await fetch(''/api/posts'', {
      method: ''POST'',
      headers: { ''Content-Type'': ''application/json'', Accept: ''application/json'' },
      credentials: ''include'', // Send cookies cross-origin (default: ''same-origin'')
      body: JSON.stringify(payload),
      signal: controller.signal,
    });
    if (!res.ok) {
      const errBody = await res.json().catch(() => null);
      throw new Error(errBody?.message ?? `HTTP ${res.status}`);
    }
    return res.status === 204 ? null : await res.json();
  } catch (err) {
    if (err.name === ''AbortError'') throw new Error(''Request cancelled/timed out'');
    throw err;
  } finally {
    clearTimeout(timer);
  }
}
```

### Cancelling Stale Search Requests (Race-Condition Guard)

```js
let activeController;

async function searchUsers(query) {
  activeController?.abort(); // Cancel previous slower request
  activeController = new AbortController();

  const res = await fetch(`/api/search?q=${encodeURIComponent(query)}`, {
    signal: activeController.signal,
  });
  return res.json();
}
```

---

## Common Response Options & Body Readers

| Property / Option | Purpose |
| --- | --- |
| `response.json()` / `.text()` / `.blob()` | Reads & consumes body stream (**one-time read!**) |
| `response.clone()` | Duplicates response if you need to read body twice |
| `credentials: ''same-origin'' \| ''include'' \| ''omit''` | Controls cookie attachment |
| `AbortSignal.timeout(5000)` | Modern built-in timeout signal (avoids manual `setTimeout`) |

---

## Interview Takeaways

- **Always check `if (!response.ok) throw ...`:** Forgetting this is the #1 `fetch()` bug because HTTP 404/500 responses do not jump to `catch`.
- **Body stream can only be consumed once:** Calling `await res.json()` twice throws `TypeError: Body has already been read`.
- **Why `AbortController` matters for UX:** Without it, a slow response for search query `"re"` can arrive *after* `"react"` and overwrite newer results (and causes React `useEffect` stale updates—see [`useEffect` cleanup](topic://t-11-11)).
- **`fetch()` vs `axios`:** `axios` auto-parses JSON, rejects on 4xx/5xx, supports interceptors, and runs identically across older environments; `fetch()` is built-in with zero bundle size. See [API Integration](topic://t-12-7).', 'markdown', 'fetch() HTTP lifecycle showing why 4xx/5xx do not reject, response.ok checks, POST JSON bodies/headers/credentials, one-time body stream reads, AbortController cancellation & timeouts, and stale search race-condition guards.', 'gfg_aligned', NOW(), 1),
('t-8-17', 'c-8-4', 'Error Types, Custom Errors & Global Rejection Handling', 'Intermediate', '## Overview

Robust applications distinguish **programmer bugs** from **expected operational failures** (network timeouts, invalid user input, expired tokens). JavaScript provides built-in `Error` subclasses, **custom error classes**, error chaining via `{ cause }`, and global handlers for uncaught exceptions and unhandled Promise rejections.

---

## Built-In JavaScript Error Types

| Error Type | When It Occurs | Example |
| --- | --- | --- |
| **`SyntaxError`** | Invalid JS grammar or malformed JSON | `JSON.parse(''{bad}'')` |
| **`ReferenceError`** | Accessing undeclared variable or TDZ variable | `console.log(unknownVar)` |
| **`TypeError`** | Operation on incompatible type | `null.name` or `(42)()` |
| **`RangeError`** | Value outside valid range | `new Array(-1)`, stack overflow |
| **`URIError`** | Malformed URI encoding/decoding | `decodeURIComponent(''%'')` |
| **`AggregateError`** | Multiple errors grouped (e.g., [`Promise.any`](topic://t-8-14)) | `new AggregateError([e1, e2], ''all failed'')` |

---

## Custom Error Classes & `{ cause }` Chaining

```js
class HttpError extends Error {
  constructor(message, { status, code, cause } = {}) {
    super(message, { cause }); // ES2022 standard error chaining
    this.name = ''HttpError'';
    this.status = status;
    this.code = code;
    this.isOperational = true;
  }
}

async function fetchOrder(id) {
  try {
    const res = await fetch(`/api/orders/${id}`);
    if (!res.ok) {
      throw new HttpError(`Order ${id} failed`, {
        status: res.status,
        code: ''ORDER_FETCH_FAILED'',
      });
    }
    return await res.json();
  } catch (err) {
    if (err instanceof HttpError) throw err;
    throw new HttpError(''Network layer error'', { status: 0, cause: err });
  }
}
```

### Checking Error Types Safely
- Always throw `Error` instances—never plain strings (`throw ''oops''`), which lose stack traces.
- Use `instanceof` inside a single realm, and set `this.name = ''HttpError''` for clean logs and cross-realm debugging.
- Inspect `err.cause` to retain the original low-level failure when wrapping errors across layers.

---

## Global Error & Rejection Handlers

| Environment | Sync Uncaught Error | Unhandled Promise Rejection |
| --- | --- | --- |
| **Browser** | `window.addEventListener(''error'', (e) => ...)` | `window.addEventListener(''unhandledrejection'', (e) => ...)` |
| **Node.js** | `process.on(''uncaughtException'', (err) => ...)` | `process.on(''unhandledRejection'', (reason, p) => ...)` |

```js
window.addEventListener(''error'', (e) => {
  console.error(''Global error:'', e.message, e.filename, e.lineno);
});
window.addEventListener(''unhandledrejection'', (e) => {
  console.error(''Unhandled rejection:'', e.reason);
});
```

---

## Interview Takeaways

- **`try/catch` only catches synchronous throws (or awaited rejections):** Wrapping `setTimeout(() => { throw new Error(''x''); }, 0)` in `try/catch` does **not** catch it because the callback runs in a later [event loop turn](topic://t-8-11).
- **Operational vs Programmer errors:** Catch and retry/recover from operational errors (404, timeout). Do **not** blindly swallow programmer errors (`TypeError` from corrupted state)—log them and fail cleanly.
- **Node.js exit rule:** After `uncaughtException` in Node, memory/application state may be inconsistent—log, flush telemetry, and gracefully restart the process.', 'markdown', 'Built-in Error subclasses (SyntaxError, ReferenceError, TypeError, RangeError, URIError, AggregateError), custom operational Error classes with ES2022 { cause } chaining, global error/unhandledrejection listeners, and sync try/catch boundaries.', 'gfg_aligned', NOW(), 2),
('t-8-18', 'c-8-4', 'ES Modules (`import`/`export`, Named vs Default & Dynamic `import()`)', 'Beginner', '## Overview

**ES Modules (ESM)** are JavaScript''s official standard module system (`import` / `export`), supported natively in modern browsers (`<script type="module">`) and Node.js. They enable static dependency analysis, **tree-shaking**, explicit file boundaries, and on-demand **dynamic `import()`**. See [Script Loading (`type="module"`)](topic://t-1-12) and [Bundlers & Tooling](topic://t-1-20).

---

## Named vs Default Exports

```js
// math.js — Named exports (many) + optional default export (one max)
export const PI = 3.14159;
export const add = (a, b) => a + b;
export default class Calculator { square(x) { return x * x; } }

// app.js — Static imports (hoisted)
import Calculator, { PI, add as sum } from ''./math.js'';
import * as MathUtils from ''./math.js'';
console.log(sum(2, 3), PI, new Calculator().square(4), MathUtils.PI);
```

| Feature | Named Export (`export { x }`) | Default Export (`export default x`) |
| --- | --- | --- |
| Count per file | Unlimited | At most **one** |
| Import syntax | `import { x } from ''./m.js''` (exact name or `as` alias) | `import anything from ''./m.js''` (any local name) |
| Refactoring / IDE support | Consistent symbol names across codebase | Easier to diverge in naming |
| Tree-shaking | Excellent (granular unused export removal) | Whole default object kept if bundled carelessly |

---

## ESM vs CommonJS (CJS)

| Dimension | ES Modules (`import`/`export`) | CommonJS (`require`/`module.exports`) |
| --- | --- | --- |
| Resolution timing | **Static** (parsed before execution) | **Dynamic** (runtime `require()` anywhere) |
| Export bindings | **Live read-only bindings** | **Copied values** (snapshot at export time) |
| Execution mode | Always **strict mode**, deferred in browsers | Non-strict unless `''use strict''` |
| Top-level `this` | `undefined` | `module.exports` |
| Top-level `await` | **Supported** | Not supported |
| Browser support | Native (`type="module"`) | Requires bundler |

> **Live binding proof:** If `counter.js` exports `export let count = 0; export const inc = () => count++;`, importing `count` and calling `inc()` immediately updates the imported `count` to `1`! You still cannot reassign `count = 5` from outside (read-only view).

---

## Dynamic `import()` (Code Splitting / Lazy Loading)

Unlike static `import` statements, `import(specifier)` works conditionally anywhere and returns a **Promise** resolving to the module namespace object:

```js
const btn = document.querySelector(''#open-chart'');

btn.addEventListener(''click'', async () => {
  // Loads heavy chart bundle ONLY when user clicks!
  const { renderChart } = await import(''./heavyChart.js'');
  renderChart(''#chart-root'');
});
```

In React, dynamic `import()` powers `React.lazy()` route and component code splitting (see [Code Splitting & Virtualization](topic://t-14-3)).

---

## Interview Takeaways

- **Why bundlers prefer ESM for tree-shaking:** Static `import`/`export` syntax lets Rollup/Vite/esbuild prove which exports are unused at build time without running the code—impossible with conditional CJS `require(dynamicPath)`.
- **Module singletons:** Importing `./config.js` across 10 files executes `./config.js` **exactly once** and shares the cached live module instance.
- **CORS requirement in browsers:** `<script type="module">` always fetches cross-origin modules using CORS; opening local HTML via `file://` fails with CORS errors—use a local dev server.', 'markdown', 'Named vs default exports, static live read-only bindings, ESM vs CommonJS comparison (strict mode, top-level await, tree-shaking), dynamic import() for lazy code splitting, module singletons, and browser CORS rules.', 'gfg_aligned', NOW(), 3),
('t-8-19', 'c-8-4', 'Currying, Composition & Classic Interview Polyfills (`map`, `bind`, `Promise.all`)', 'Advanced', '## Overview

Frontend SDE-1 and SDE-2 interviews frequently test functional programming fluency (**currying**, **composition**) and writing **polyfills** from scratch to verify deep mastery of closures, `this`, prototypes, and Promises. Related: [Closures](topic://t-7-11), [Higher-Order Array Methods](topic://t-7-17), and [`call`/`apply`/`bind`](topic://t-8-2).

---

## Currying & Function Composition

- **Currying:** Transforms `f(a, b, c)` into `f(a)(b)(c)`, collecting arguments across calls via closures until arity (`fn.length`) is met.
- **Composition (`compose` / `pipe`):** Chains unary functions—`compose` runs **right-to-left**, `pipe` runs **left-to-right**.

```js
const curry = (fn) => function c(...args) {
  return args.length >= fn.length ? fn.apply(this, args) : (...n) => c.apply(this, args.concat(n));
};
const compose = (...fns) => (x) => fns.reduceRight((acc, fn) => fn(acc), x);
const pipe = (...fns) => (x) => fns.reduce((acc, fn) => fn(acc), x);

console.log(curry((a, b, c) => a + b + c)(1)(2)(3)); // 6
const slug = pipe((s) => s.trim(), (s) => s.toLowerCase(), (s) => s.replaceAll('' '', ''-''));
console.log(slug(''  Hello Buildora  '')); // ''hello-buildora''
```

---

## Classic Interview Polyfills

### 1. `Array.prototype.myMap` (Sparse Arrays & `thisArg`)

```js
Array.prototype.myMap = function (cb, thisArg) {
  if (typeof cb !== ''function'') throw new TypeError(''Callback required'');
  const out = new Array(this.length);
  for (let i = 0; i < this.length; i++) {
    if (i in this) out[i] = cb.call(thisArg, this[i], i, this);
  }
  return out;
};
```

### 2. `Function.prototype.myBind` (Preserves `new` Precedence)

```js
Function.prototype.myBind = function (ctx, ...boundArgs) {
  if (typeof this !== ''function'') throw new TypeError(''Callable required'');
  const fn = this;
  function bound(...callArgs) {
    return fn.apply(this instanceof bound ? this : ctx, [...boundArgs, ...callArgs]);
  }
  if (fn.prototype) bound.prototype = Object.create(fn.prototype);
  return bound;
};
```

### 3. `Promise.myAll` (Order Preservation & Empty Array)

```js
Promise.myAll = function (iterable) {
  const items = Array.from(iterable);
  if (!items.length) return Promise.resolve([]);
  return new Promise((resolve, reject) => {
    const out = new Array(items.length);
    let done = 0;
    items.forEach((item, i) => {
      Promise.resolve(item).then((val) => {
        out[i] = val; // Assign by index, NOT push()
        if (++done === items.length) resolve(out);
      }, reject);
    });
  });
};
```

---

## Interview Takeaways

- **Common `myMap` / `myFilter` bug:** Forgetting `if (i in this)` breaks sparse arrays (`[1, , 3]`).
- **Common `myAll` bug:** Using `results.push(value)` breaks input order when slower promises resolve later. Always assign `results[index] = value` and track a `completed` counter (never check `results.length`).
- **Common `myBind` edge case:** Mentioning `this instanceof boundFn` to support `new boundFn()` immediately signals deep spec understanding.
- **Currying limitation:** `fn.length` excludes rest parameters (`...args`) and parameters after the first default value (`(a, b = 1, c)` has `length === 1`).', 'markdown', 'General curry() implementation, compose vs pipe helpers, and spec-aware interview polyfills for Array.prototype.myMap (sparse arrays), Function.prototype.myBind (new precedence), and Promise.myAll (index order preservation).', 'gfg_aligned', NOW(), 4),
('t-8-20', 'c-8-5', '`localStorage`, `sessionStorage`, Cookies & `IntersectionObserver`', 'Beginner', '## Overview

Modern web apps persist lightweight client state across page reloads using **Web Storage (`localStorage`, `sessionStorage`)** and **Cookies**, and observe viewport visibility efficiently using **`IntersectionObserver`**—replacing expensive scroll listeners. For security foundations, see [Browser Sandbox & Client-Side Storage](topic://t-1-16).

---

## `localStorage` vs `sessionStorage` vs Cookies

| Feature | `localStorage` | `sessionStorage` | Cookies |
| --- | --- | --- | --- |
| Typical Capacity | ~5–10 MB per origin | ~5 MB per origin | **~4 KB** per cookie |
| Lifetime | Persists until explicitly cleared | Cleared when **tab/window closes** | `Expires` / `Max-Age` (or session) |
| Scope | Shared across tabs of same origin | Isolated to **single tab** | Origin + `Domain`/`Path` |
| Sent with HTTP requests? | **No** | **No** | **Yes** (adds overhead to every request) |
| JS inaccessible flag? | No (XSS-readable) | No (XSS-readable) | **`HttpOnly`** blocks JS access! |
| API | Synchronous (`getItem`/`setItem`) | Synchronous | `document.cookie` (or `Set-Cookie` header) |

### Safe JSON Persistence Helper

```js
function saveJSON(key, value) {
  try {
    localStorage.setItem(key, JSON.stringify(value));
  } catch (err) {
    // QuotaExceededError or disabled storage in private browsing
    console.warn(''Storage write failed:'', err.message);
  }
}

function loadJSON(key, fallback = null) {
  try {
    const raw = localStorage.getItem(key);
    return raw ? JSON.parse(raw) : fallback;
  } catch {
    return fallback; // Recovers cleanly from corrupted JSON
  }
}
```

> **Cross-tab sync:** The `window.addEventListener(''storage'', (e) => ...)` event fires in **other** open tabs of the same origin when `localStorage` changes—great for syncing theme or logout state.

---

## `IntersectionObserver` (Lazy Loading & Infinite Scroll)

Instead of firing `scroll` handlers 60+ times per second and calling `getBoundingClientRect()` (which forces layout reflow), `IntersectionObserver` asynchronously notifies you when an element enters or leaves the viewport:

```js
const observer = new IntersectionObserver(
  (entries, obs) => {
    for (const entry of entries) {
      if (!entry.isIntersecting) continue;

      const img = entry.target;
      img.src = img.dataset.src;      // Load real image lazily
      img.removeAttribute(''data-src'');
      obs.unobserve(img);             // Stop watching once loaded!
    }
  },
  {
    root: null,          // Browser viewport
    rootMargin: ''200px'', // Start loading 200px before visible
    threshold: 0.1,      // Trigger when 10% visible
  }
);

document.querySelectorAll(''img[data-src]'').forEach((img) => observer.observe(img));
```

---

## Interview Takeaways

- **Never store JWTs/secrets in `localStorage` when XSS is a concern:** Any injected script can read `localStorage`. Prefer **`HttpOnly; Secure; SameSite=Lax`** cookies for session tokens.
- **Web Storage is synchronous and string-only:** Storing huge JSON blobs blocks the main thread; for large structured/offline datasets, use **IndexedDB**.
- **Always call `unobserve()` or `disconnect()`:** Leaving unused observers attached keeps references to detached DOM nodes alive, causing [memory leaks](topic://t-8-22).
- **Native lazy loading:** For simple images, `<img loading="lazy">` requires zero JS; use `IntersectionObserver` for infinite scroll sentinels, scroll-reveal animations, and analytics impressions.', 'markdown', 'Comparison of localStorage, sessionStorage, and Cookies (capacity, lifetime, scope, HTTP attachment, HttpOnly security), safe JSON storage helpers, cross-tab storage events, and IntersectionObserver lazy loading with unobserve() cleanup.', 'gfg_aligned', NOW(), 1),
('t-8-21', 'c-8-5', '`setTimeout`, `setInterval` & `requestAnimationFrame`', 'Intermediate', '## Overview

JavaScript schedules deferred and repeated work with **`setTimeout`**, **`setInterval`**, and **`requestAnimationFrame` (`rAF`)**. Choosing the right API prevents visual jank, overlapping async executions, wasted CPU on hidden tabs, and timer drift. Related: [Event Loop Queues](topic://t-8-11) and [Layout, Paint & Compositing](topic://t-1-11).

---

## Timing APIs Compared

| API | Runs When | Synced to Display Refresh? | Auto-Pauses in Hidden Tabs? | Best Use Case |
| --- | --- | --- | --- | --- |
| **`setTimeout(fn, ms)`** | Once, *after at least* `ms` | No (macrotask) | Throttled (≥1s) | Delayed tooltips, debounce, retries |
| **`setInterval(fn, ms)`** | Repeatedly every `ms` | No (macrotask) | Throttled | Simple polling (caution: drift & overlap!) |
| **`requestAnimationFrame(fn)`** | Right before the next **browser repaint** | **Yes** (~16.6ms at 60Hz) | **Yes** (saves battery) | Smooth UI animations, canvas, games |

```text
Browser Frame Timeline (60Hz ≈ 16.6ms budget):
  [JS / Events] ──► [Microtasks] ──► [rAF callbacks] ──► [Style / Layout / Paint] ──► [Display]
                                      ▲
                     Best moment to update transform/opacity!
```

---

## Why Recursive `setTimeout` Beats `setInterval` for Async Work

If an API call takes 800ms but `setInterval(poll, 500)` fires every 500ms, requests **pile up and overlap**, potentially returning out of order! Recursive `setTimeout` guarantees a fixed gap *after* the previous call completes:

```js
let stopped = false;

async function pollStatus() {
  if (stopped) return;
  try {
    const res = await fetch(''/api/status'');
    console.log(''Status:'', res.status);
  } finally {
    // Next poll scheduled ONLY after current request finishes
    if (!stopped) setTimeout(pollStatus, 2000);
  }
}

pollStatus();
```

### Smooth Frame-Rate-Independent Animation with `requestAnimationFrame`

Monitors run at 60Hz, 120Hz, or 144Hz—always compute movement using the **delta timestamp** (`dt`), not a fixed pixel step per frame:

```js
function animateProgress(barEl, durationMs = 1000) {
  let start = null, rafId = null;
  function step(ts) {
    start ??= ts;
    const p = Math.min((ts - start) / durationMs, 1);
    barEl.style.transform = `scaleX(${p})`; // GPU-friendly (no reflow!)
    if (p < 1) rafId = requestAnimationFrame(step);
  }
  rafId = requestAnimationFrame(step);
  return () => cancelAnimationFrame(rafId);
}
```

---

## Classic Closure Pitfall: `var` vs `let` in Timer Loops

```js
for (var i = 0; i < 3; i++) setTimeout(() => console.log(''var:'', i), 10); // 3, 3, 3
for (let j = 0; j < 3; j++) setTimeout(() => console.log(''let:'', j), 10); // 0, 1, 2
```

`var` is function-scoped (all callbacks share one `i` which finishes at `3`); `let` creates a fresh block-scoped binding per iteration (see [`var`, `let`, `const`](topic://t-7-2)).

---

## Interview Takeaways

- **Minimum delay is not exact delay:** `setTimeout(fn, 100)` guarantees `fn` will run *at earliest* after 100ms—never strictly at 100ms—because the call stack must clear first, and nested timers (depth > 5) are clamped by browsers to **4ms**.
- **Always store IDs for cleanup:** Cancel with `clearTimeout(id)`, `clearInterval(id)`, or `cancelAnimationFrame(id)` when unmounting components to prevent [memory leaks](topic://t-8-22).
- **Prefer CSS transitions/animations for simple motion:** Use `rAF` only when JS needs per-frame physics, canvas rendering, or dynamic scroll-linked values.', 'markdown', 'Comparing macrotask timers with vsync-aligned requestAnimationFrame, avoiding overlapping async polls with recursive setTimeout, delta-time GPU-friendly animations, var vs let timer loop closures, and minimum-delay clamping.', 'gfg_aligned', NOW(), 2),
('t-8-22', 'c-8-5', 'Memory Leaks & Garbage Collection Basics', 'Advanced', '## Overview

JavaScript automatically allocates memory when objects/functions are created and frees unused memory via **Garbage Collection (GC)**. Yet SPAs and Node servers still suffer **memory leaks** whenever unneeded objects remain accidentally **reachable** from root references. Related: [Primitive vs Reference Types](topic://t-7-3), [`WeakMap` / `WeakSet`](topic://t-7-20), and [Chrome DevTools](topic://t-1-19).

---

## How Garbage Collection Works: Mark-and-Sweep

Modern JS engines (V8) use **generational mark-and-sweep** GC (based on reachability, not naive reference counting):

```text
GC Roots (globalThis, Stack, Closures, DOM)
  ├──► [User] ──► [Profile]           (REACHABLE   -> KEPT)
  ╳    [Orphan A] ◄──► [Orphan B]     (UNREACHABLE -> SWEPT, no cycle leak!)
```

1. **Mark:** Starts from GC roots and traverses every reachable reference.
2. **Sweep:** Reclaims memory of all unmarked objects—even if they reference each other in a cycle.

---

## Top 5 Real-World JavaScript Memory Leaks

| Leak Pattern | Why Memory Never Frees | Fix |
| --- | --- | --- |
| **1. Forgotten timers / intervals** | Active `setInterval` callback keeps closing over huge state | Call `clearInterval(id)` on cleanup |
| **2. Unremoved event listeners** | `window.addEventListener(''resize'', fn)` holds `fn` and its DOM/closure forever | Call `removeEventListener` or pass `{ signal: controller.signal }` |
| **3. Detached DOM nodes** | JS array/Map still holds a node after `el.remove()` | Clear JS references (`el = null`) |
| **4. Accidental globals / unbounded caches** | `window.cache = {}` or module-level `Map` grows forever | Use `const`/`let` in strict mode; cap caches (LRU / TTL / `WeakMap`) |
| **5. Retained closures** | Returned inner function keeps large outer scope variables alive | Avoid capturing unused heavy buffers in long-lived callbacks |

---

## Cleanup Pattern Using `AbortController` & `WeakMap`

```js
// 1. Auto-cleanup multiple event listeners with one AbortController!
function mountWidget(el, heavyData) {
  const ac = new AbortController();
  const { signal } = ac;

  window.addEventListener(''resize'', () => console.log(el.clientWidth), { signal });
  el.addEventListener(''click'', () => console.log(heavyData.id), { signal });

  return () => ac.abort(); // Removes ALL listeners in one call!
}

// 2. WeakMap prevents leaking metadata tied to DOM nodes or objects
const nodeMeta = new WeakMap();

function tagNode(domNode, meta) {
  nodeMeta.set(domNode, meta); // Weak key: freed automatically once domNode is GC''d!
}
```

### Diagnosing Leaks in Chrome DevTools

Open **DevTools -> Memory -> Heap Snapshot**: take **Snapshot 1**, repeat the action (open/close modal 5x), click the trash icon (force GC), take **Snapshot 2**, switch to **Comparison**, and filter `Detached` or sort by **Size Delta**.

---

## Interview Takeaways

- **Circular refs don''t leak:** Modern mark-and-sweep frees `a.ref = b; b.ref = a` once unreachable from GC roots (unlike legacy ref counting).
- **Why `WeakMap` / `WeakSet` stay leak-free:** Weak object keys never block GC—which is why they have no `.size` or iteration.
- **React cleanup:** Returning cleanup functions from `useEffect` (clearing timers, aborting fetches/listeners) prevents leaks across mounts. See [`useEffect` cleanup](topic://t-11-11).', 'markdown', 'Generational mark-and-sweep reachability GC and circular reference handling, top 5 JS memory leaks (timers, listeners, detached DOM, globals/caches, retained closures), AbortController/WeakMap cleanup patterns, and DevTools Heap Snapshot workflow.', 'gfg_aligned', NOW(), 3),
('t-10-1', 'c-10-1', 'Why TypeScript, `tsconfig.json` & `strict: true` Mode', 'Beginner', '## Overview

**TypeScript** is a statically typed superset of JavaScript that transpiles to plain JS. It adds a **compile-time type checker** to catch shape mismatches, missing `null`/`undefined` checks, and broken refactors before code runs.

**Types are erased at runtime.** Browsers and Node.js execute plain JS emitted by `tsc` or a [bundler/transpiler](topic://t-1-20) like Vite — giving zero runtime overhead, while still requiring runtime validation for untrusted external data.

---

## JavaScript vs TypeScript

| Dimension | JavaScript | TypeScript |
| --- | --- | --- |
| Type checking | Dynamic (runtime) | Static (compile-time) + JS runtime |
| Error discovery | Tests / production | Editor & CI (`tsc --noEmit`) |
| Execution | Directly in browser / Node | Transpiled to JS (types stripped) |
| Typing model | Dynamic | Structural (shape-based, duck-typed) |

---

## Essential `tsconfig.json` Settings

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["ES2022", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "moduleResolution": "bundler",
    "strict": true,
    "noUncheckedIndexedAccess": true,
    "noEmit": true,
    "isolatedModules": true,
    "skipLibCheck": true
  },
  "include": ["src"]
}
```

| Flag | Effect |
| --- | --- |
| `strict: true` | Enables the core strictness family below |
| `noEmit: true` | Type-checks without emitting JS (Vite/esbuild bundles) |
| `isolatedModules: true` | Guarantees per-file transpilation safety |
| `noUncheckedIndexedAccess` | Adds `undefined` to `arr[i]` and `record[k]` lookups |
| `skipLibCheck: true` | Skips checking third-party `.d.ts` files for speed |

---

## What `strict: true` Enables

- **`noImplicitAny`:** Rejects values that silently fall back to `any`.
- **`strictNullChecks`:** Keeps `null` and `undefined` distinct so missing checks fail at compile time.
- **`strictFunctionTypes`:** Enforces contravariant parameter checking on function types.
- **`strictPropertyInitialization`:** Requires class fields to be initialized inline or in the constructor.
- **`strictBindCallApply`:** Type-checks `bind()`, `call()`, and `apply()` arguments.

```ts
function getDisplayName(name: string | null): string {
  // Without this check, strictNullChecks flags: ''name'' is possibly ''null''
  return name ? name.trim().toUpperCase() : "Anonymous";
}
```

---

## Interview Takeaways

- **Compile-time only:** Types vanish at runtime. Always validate network JSON with runtime guards.
- **Structural typing:** Types are compatible if their shapes match, even with different names.
- **CI check:** Bundlers strip types without checking them — always run `tsc --noEmit` in CI.
- **Next:** Model values precisely with [primitives, tuples, `unknown`, and `never`](topic://t-10-2).', 'markdown', 'Static vs dynamic typing, compile-time type erasure and structural typing, essential tsconfig.json options (target, module, moduleResolution, strict, noUncheckedIndexedAccess, noEmit, isolatedModules), and the strict: true compiler family.', 'gfg_aligned', NOW(), 1),
('t-10-2', 'c-10-1', 'Primitives, Arrays, Tuples, Enums, `any`, `unknown`, `void` & `never`', 'Beginner', '## Overview

Under `strict: true`, picking the exact built-in type clarifies intent and prevents bugs. Beyond JS [primitive types](topic://t-7-3) (`string`, `number`, `boolean`, `null`, `undefined`, `symbol`, `bigint`), TypeScript adds **tuples**, **enums**, and four special types: **`any`**, **`unknown`**, **`void`**, and **`never`**.

---

## Special Types Matrix

| Type | Assignable From | Assignable To | Purpose |
| --- | --- | --- | --- |
| `any` | Everything | Everything | Disables type checking (avoid) |
| `unknown` | Everything | Only `unknown` / `any` | Safe top type; must narrow first |
| `void` | `undefined` | `void` | Function returns no useful value |
| `never` | Nothing | Everything | Never returns (throws) or unreachable branch |

---

## Primitives, Arrays & Tuples

```ts
const username: string = "rahul";
const score: number = 98;
const tags: string[] = ["ts", "react"];
const scores: ReadonlyArray<number> = [10, 20, 30];

// Readonly tuple prevents accidental .push() mutation
type HttpResult = readonly [status: number, body: string];
const [code, message]: HttpResult = [200, "OK"];
```

---

## Enums vs `as const` Unions

| Feature | `enum` | `as const` Object + Union |
| --- | --- | --- |
| Runtime code | Emits JS object (+ numeric reverse map) | Minimal object; union erased |
| Compatibility | Nominal (distinct enums incompatible) | Structural (plain strings) |
| `isolatedModules` | Caution with `const enum` | Always safe |

```ts
const STATUS = { Idle: "idle", Loading: "loading", Error: "error" } as const;
type Status = (typeof STATUS)[keyof typeof STATUS]; // "idle" | "loading" | "error"
```

---

## `unknown`, `void` & `never` in Practice

```ts
// unknown forces narrowing before use
function parseLength(input: unknown): number {
  if (typeof input === "string") return input.length;
  throw new Error("Expected a string");
}

function logMsg(msg: string): void {
  console.log(msg);
}

// never for exhaustiveness checks on unions
type Role = "admin" | "member";
function getPermissions(role: Role): string[] {
  switch (role) {
    case "admin": return ["read", "write", "delete"];
    case "member": return ["read"];
    default: {
      const _exhaustive: never = role; // error if a Role is unhandled
      return _exhaustive;
    }
  }
}
```

---

## Interview Takeaways

- **`any` vs `unknown`:** `any` disables safety; `unknown` requires [narrowing](topic://t-10-5) before property access. Use `unknown` for `JSON.parse()` and `catch` errors.
- **Avoid numeric enums:** Prefer string literal unions or `as const` objects for zero extra boilerplate and safe tree-shaking.
- **`never` exhaustiveness:** Assigning `default` to `never` catches unhandled union variants at compile time.
- **Callback `void`:** A callback typed `() => void` may still return a value (e.g., `arr.forEach(x => out.push(x))`); callers just ignore it.', 'markdown', 'Core primitive annotations, arrays and readonly tuples, enums vs as const string literal unions, any vs unknown, void callback semantics, and using never for unreachable paths and exhaustive union checks.', 'gfg_aligned', NOW(), 2),
('t-10-3', 'c-10-1', 'Type Inference, Union, Intersection & Literal Types', 'Beginner', '## Overview

You do not need to annotate every variable. **Type inference** deduces precise types from initial values and context, while **union (`|`)**, **intersection (`&`)**, and **literal types** compose exact domain models without duplication.

---

## Inference: `let`, `const` & Widening

Mutable `let` bindings widen to general primitives; `const` bindings infer exact literals. Object properties still widen unless frozen with `as const`.

```ts
let city = "Bengaluru";   // string (widened)
const country = "India";  // "India" (literal)

const cfg = { method: "GET", retries: 3 };           // { method: string; retries: number }
const frozen = { method: "GET", retries: 3 } as const; // readonly "GET", readonly 3
```

**Guideline:** Annotate function parameters, exported return types, and empty arrays (`const ids: string[] = []`). Let TypeScript infer local variables.

---

## Union (`|`) vs Intersection (`&`)

| Operator | Name | Mental Model | Example |
| --- | --- | --- | --- |
| `A \| B` | Union | **A OR B** (wider allowed set) | `string \| number` |
| `A & B` | Intersection | **ALL of A AND B** (narrower set) | `Entity & Timestamps` |

```ts
type Id = string | number;
function formatId(id: Id): string {
  return typeof id === "string" ? id.trim() : id.toString();
}

type Entity = { id: string };
type Timestamps = { createdAt: Date; updatedAt: Date };
type RecordWithMeta = Entity & Timestamps;
```

Intersecting incompatible primitives yields `never` (`string & number` → `never`).

---

## Literal & Template Literal Types

```ts
type HttpMethod = "GET" | "POST" | "PUT" | "PATCH" | "DELETE";
type Theme = "light" | "dark";
type Size = "sm" | "md" | "lg";
type ButtonVariant = `${Theme}-${Size}`; // "light-sm" | "light-md" | ... | "dark-lg"

function request(url: string, method: HttpMethod): void {
  console.log(`${method} ${url}`);
}
request("/api/users", "GET"); // OK
```

---

## Contextual Typing

Callbacks in [higher-order array methods](topic://t-7-17) and event listeners inherit parameter types automatically:

```ts
const scores = [82, 91, 76];
const passed = scores.filter((score) => score >= 80); // score: number
```

---

## Interview Takeaways

- **Annotate boundaries, infer internals:** Over-annotating hurts readability without adding safety.
- **Union access rule:** On `A | B`, only shared members are accessible before [type narrowing](topic://t-10-5).
- **`const` object pitfall:** `{ role: "admin" }` infers `role: string`. Use `as const` or `satisfies` (see [type assertions](topic://t-10-6)) for literal unions.
- **Set intuition:** `A | B` accepts more values (union of sets); `A & B` accepts fewer values (must satisfy both contracts).', 'markdown', 'Let vs const inference and object widening, as const, union (|) vs intersection (&) composition, literal and template literal types, and contextual typing in callbacks.', 'gfg_aligned', NOW(), 3),
('t-10-4', 'c-10-2', '`interface` vs `type`, Optional/Readonly Props & Index Signatures', 'Beginner', '## Overview

Both **`interface`** and **`type`** aliases describe object and function shapes. Because TypeScript uses **structural typing**, they work interchangeably for most objects — differing mainly in **declaration merging**, **composition**, and **non-object types**.

---

## `interface` vs `type` Comparison

| Feature | `interface` | `type` Alias |
| --- | --- | --- |
| Objects & functions | Yes | Yes |
| Primitives, unions, tuples | **No** | **Yes** |
| Extending | `extends` | Intersection `&` |
| Declaration merging | **Yes** | **No** (duplicate error) |
| Mapped / conditional types | No | **Yes** |
| Conflict on override | Immediate error | May silently become `never` |

```ts
interface BaseUser {
  id: string;
  email: string;
}
interface AdminUser extends BaseUser {
  permissions: readonly string[];
}

// Declaration merging (e.g., augmenting globals/libraries)
interface Window {
  __BUILDORA_VERSION__?: string;
}

type UserId = string | number;
type ApiUser = BaseUser & { role: "admin" | "member" };
```

---

## Optional (`?`) & `readonly` Properties

- `bio?: string` allows omission (`string | undefined` under `strictNullChecks`).
- `readonly` prevents reassignment at **compile time only** and is **shallow** (unlike `Object.freeze()`).

```ts
interface Profile {
  readonly id: string;
  name: string;
  bio?: string;
  readonly tags: readonly string[];
}

const p: Profile = { id: "u-1", name: "Meera", tags: ["ts"] };
// p.id = "u-2";       // Error: read-only
// p.tags.push("js");  // Error: push missing on readonly string[]
p.bio?.toUpperCase();
```

---

## Index Signatures & Excess Property Checking

Use index signatures for dynamic keys, or [`Record<K, V>`](topic://t-10-9) for known key unions. With `noUncheckedIndexedAccess` ([strict `tsconfig.json`](topic://t-10-1)), reads include `undefined`.

```ts
interface HeaderMap {
  [name: string]: string;
}
type StatusLabel = Record<"idle" | "loading" | "error", string>;

// Fresh object literals trigger excess property checking to catch typos
interface SearchOpts { query: string; limit?: number; }
function search(opts: SearchOpts): void { console.log(opts.query); }

// search({ query: "hooks", limt: 5 }); // Error: ''limt'' does not exist
const extra = { query: "hooks", limt: 5 };
search(extra); // Allowed via structural typing on existing variable
```

---

## Interview Takeaways

- **Pick a convention:** Commonly `interface` for extensible object contracts/merging, `type` for unions, tuples, and [utility types](topic://t-10-9).
- **Shallow `readonly`:** Does not freeze nested objects or enforce runtime immutability.
- **Exact optional keys:** `exactOptionalPropertyTypes: true` distinguishes omitted keys from explicit `undefined`.
- **Numeric index rule:** JS coerces `obj[0]` to `obj["0"]`, so numeric index types must be subtypes of string index types.', 'markdown', 'Choosing between interface and type aliases, declaration merging, extends vs intersection, optional (?) and shallow readonly properties, index signatures vs Record<K, V>, and excess property checking on fresh literals.', 'gfg_aligned', NOW(), 1),
('t-10-5', 'c-10-2', 'Type Narrowing (`typeof`, `instanceof`, `in`, Discriminated Unions & Predicates)', 'Intermediate', '## Overview

When a value is typed broadly (`string | number`, `unknown`, or a state union), **type narrowing** uses standard JavaScript runtime checks so TypeScript''s **control-flow analysis** refines its type inside each branch — achieving safety without unsafe casts.

---

## Narrowing Techniques Reference

| Technique | Best For | Runtime Check |
| --- | --- | --- |
| `typeof` | Primitives & functions | `typeof x === "string"` |
| Truthiness | Filtering `null`, `undefined`, `""`, `0` | `if (x)` |
| `instanceof` | Class instances (`Date`, `Error`, DOM) | `x instanceof Date` |
| `in` | Checking property presence on unions | `"email" in x` |
| Equality (`===`) | Literals & `null`/`undefined` | `x === null` |
| Discriminated union | State machines / API results | Shared tag (`status`, `kind`) |
| Type predicate | Reusable validators | `x is T` |

---

## Built-In Guards (`typeof`, `instanceof`, `in`)

```ts
type Input = string | number | Date | { email: string } | null;

function describe(val: Input): string {
  if (val === null) return "Empty"; // typeof null === "object"!
  if (typeof val === "string") return val.trim();
  if (typeof val === "number") return val.toFixed(2);
  if (val instanceof Date) return val.toISOString();
  if ("email" in val) return val.email.toLowerCase();
  const _never: never = val;
  return _never;
}
```

Remember the JS quirk from [`typeof` & coercion](topic://t-7-4): `typeof null === "object"`, so check `val === null` first.

---

## Discriminated Unions

Pairing every union member with a shared literal tag makes **impossible states unrepresentable**:

```ts
type AsyncState<T> =
  | { status: "idle" }
  | { status: "loading" }
  | { status: "success"; data: T }
  | { status: "error"; message: string };

function renderUser(state: AsyncState<{ name: string }>): string {
  switch (state.status) {
    case "idle": return "Ready";
    case "loading": return "Loading...";
    case "success": return state.data.name;
    case "error": return state.message;
  }
}
```

---

## Custom Type Predicates & Assertion Functions

```ts
interface ApiError { code: number; message: string; }

function isApiError(v: unknown): v is ApiError {
  return (
    typeof v === "object" && v !== null &&
    "code" in v && typeof v.code === "number" &&
    "message" in v && typeof v.message === "string"
  );
}

const strings = ["a", null, "b"].filter((x): x is string => x !== null);

function assertText(v: string | null): asserts v is string {
  if (v === null || v.trim() === "") throw new Error("Required");
}
```

---

## Interview Takeaways

- **Discriminated unions vs boolean bags:** `{ isLoading?, data?, error? }` allows contradictory states; a tagged union prevents them.
- **Predicate trust:** TypeScript trusts your `x is T` body — a buggy check silently breaks safety.
- **Truthiness trap:** `if (count)` rejects `0`; check `count !== null && count !== undefined` when falsy values are valid.
- **Next:** Compare narrowing with [type assertions (`as`)](topic://t-10-6).', 'markdown', 'Control-flow narrowing with typeof, truthiness, instanceof, in, and strict equality; discriminated (tagged) unions with exhaustive never checks; custom type predicates (x is T); and assertion functions (asserts).', 'gfg_aligned', NOW(), 2),
('t-10-6', 'c-10-2', 'Type Assertions & Avoiding Unsafe `as` Casts', 'Intermediate', '## Overview

A **type assertion** (`value as Target`) tells TypeScript to trust your claimed type when context is missing. Unlike casts in C/Java, **assertions perform zero runtime conversion or validation** — they silence the compiler and vanish in emitted JavaScript.

---

## Assertions vs Annotations vs `satisfies`

| Syntax | Verifies Shape? | Keeps Narrowest Type? | Runtime Cost |
| --- | --- | --- | --- |
| `const x: T = v` | **Yes** | No (widens to `T`) | None |
| `const x = v as T` | Overlap check only | No (overrides to `T`) | None (unsafe if wrong) |
| `const x = v satisfies T` | **Yes** | **Yes** (keeps literals/keys) | None |
| `const x = v as const` | Literal freeze | **Yes** (`readonly` literals) | None |
| `x!` (non-null) | Strips `null \| undefined` | Yes (risky) | None |

---

## Safe vs Unsafe Uses of `as`

TypeScript permits `as` only between overlapping types. Double-casting (`v as unknown as Target`) disables even that check and is a major code-review red flag.

```ts
// UNSAFE: network JSON might not match!
async function unsafeFetch(url: string) {
  const res = await fetch(url);
  return (await res.json()) as { id: string; email: string };
}

// UNSAFE: double assertion bypasses compiler checks entirely
const broken = "oops" as unknown as number;
// broken.toFixed(2); // Compiles, crashes at runtime!

// UNSAFE: non-null assertion hides missing elements
const missing = document.querySelector("#missing")!;

// SAFE: runtime narrowing
const input = document.querySelector("#email");
if (input instanceof HTMLInputElement) {
  console.log(input.value);
}
```

---

## Why `satisfies` (TS 4.9+) Replaces `as`

`satisfies` checks conformance **without** widening away exact keys or literal values.

```ts
type RouteMap = Record<string, { path: string; auth: boolean }>;

const routesA: RouteMap = { home: { path: "/", auth: false } };
// routesA.hmoe.path compiles silently (index is string)

const routesB = {
  home: { path: "/", auth: false },
  dashboard: { path: "/dashboard", auth: true },
} satisfies RouteMap;

routesB.dashboard.path; // autocomplete + exact keys
// routesB.hmoe.path;   // Compile error!
```

---

## When `as` Is Acceptable

- **`as const`** on immutable config tables and tuples (narrows, never lies).
- **Minimal test mocks** where full browser/SDK stubs add noise.
- **One-off proven invariants** — though a reusable [type predicate (`is`)](topic://t-10-5) is cleaner.
- Avoid `<Type>value` angle-bracket syntax; it conflicts with JSX in `.tsx` files.

---

## Interview Takeaways

- **Zero runtime safety:** `value as User` does not validate JSON. Use [type guards](topic://t-10-5) or schema tools like [Zod](topic://t-12-5) at external boundaries.
- **`as` vs `satisfies`:** `as` tells the compiler to believe you; `satisfies` makes it verify you while keeping narrow literal inference.
- **Avoid `!`:** Prefer optional chaining (`?.`), [nullish coalescing (`??`)](topic://t-7-5), or an explicit `if (!el) throw`.', 'markdown', 'Why TypeScript assertions perform zero runtime validation, comparing annotations vs as vs satisfies vs as const vs non-null (!), double-cast pitfalls, and safe narrowing alternatives.', 'gfg_aligned', NOW(), 3),
('t-10-7', 'c-10-3', 'Typing Functions, Overloads & Async Return Types', 'Intermediate', '## Overview

Functions form the main contract boundary in TypeScript. Typing **parameters**, **return values**, **optional/default/rest args**, **overloads**, and **async `Promise<T>`** returns keeps call sites refactor-safe with minimal annotation overhead.

---

## Core Function Signatures

```ts
type Comparator<T> = (a: T, b: T) => number;

// Optional (?), default (=), and rest (...args) parameters
function greet(name: string, greeting = "Hello", suffix?: string): string {
  return `${greeting}, ${name}${suffix ?? ""}`;
}

function sum(...nums: number[]): number {
  return nums.reduce((acc, n) => acc + n, 0);
}

// Explicit `this` parameter (erased at runtime)
function logTag(this: HTMLElement): string {
  return this.tagName;
}
```

With [default & rest parameters](topic://t-7-9), defaulted parameters become optional at call sites. Always declare required parameters before optional ones.

---

## Function Overloads vs Union Parameters

Use **overloads** when the **return type depends directly on the input type**:

```ts
// Public overload signatures
function parseInput(raw: string): string[];
function parseInput(raw: number): number[];
// Hidden implementation signature (covers all overloads)
function parseInput(raw: string | number): string[] | number[] {
  return typeof raw === "string" ? raw.split(",") : [raw];
}

const parts = parseInput("a,b"); // string[]
const nums = parseInput(42);     // number[]
```

| Use Union Params When | Use Overloads When |
| --- | --- |
| Return type is identical for all inputs | Return type changes by input shape/count |
| Callers pass union variables (`string \| number`) | Distinct argument tuples carry separate meanings |
| You want simpler error messages | Wrapping multi-mode JS library APIs |

---

## Async Return Types & `catch (err: unknown)`

Every `async` function returns `Promise<T>` ([Promises](topic://t-8-13), [`async`/`await`](topic://t-8-15)). Under `strict: true`, `catch (err)` is typed as `unknown`.

```ts
interface User { id: string; name: string; }

async function fetchUser(id: string): Promise<User> {
  const res = await fetch(`/api/users/${id}`);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  const data: unknown = await res.json();
  if (typeof data === "object" && data !== null && "id" in data && "name" in data) {
    return data as User;
  }
  throw new Error("Invalid payload");
}

type ResolvedUser = Awaited<ReturnType<typeof fetchUser>>; // User

function formatError(err: unknown): string {
  return err instanceof Error ? err.message : "Unexpected error";
}
```

---

## Interview Takeaways

- **Hidden implementation:** Callers only see overload signatures — never the implementation signature below them.
- **Annotate exported returns:** Catches accidental drift inside the function body instead of breaking distant callers.
- **Overloads vs generics:** Prefer [generics (`<T>`)](topic://t-10-8) when input and output share a direct mapping (`<T>(x: T) => T`).
- **Contravariant params:** Under `strictFunctionTypes`, `(a: string | number) => void` is assignable where `(a: string) => void` is expected.', 'markdown', 'Function type aliases, optional/default/rest/this parameters, function overloads vs union parameters, hidden implementation signatures, Promise<T> async return types, and safe unknown catch error handling.', 'gfg_aligned', NOW(), 1),
('t-10-8', 'c-10-3', 'Generics (`<T>`, Constraints `extends` & Default Type Params)', 'Intermediate', '## Overview

**Generics** parameterize functions, interfaces, classes, and types with type variables (`<T>`, `<K>`, `<V>`). Instead of falling back to `any` or duplicating identical code, generics preserve exact input-to-output type relationships.

---

## Generics vs `any` vs Duplication

| Approach | Safety | Reusability | Return Precision |
| --- | --- | --- | --- |
| `any` | None | High | Always `any` |
| Duplicate functions | High | Low | Exact, but verbose |
| Generics (`<T>`) | **High** | **High** | **Exact inferred `T`** |

```ts
function first<T>(items: readonly T[]): T | undefined {
  return items[0];
}

const num = first([10, 20]); // number | undefined (inferred)
const str = first(["a", "b"]); // string | undefined (inferred)
```

Let TypeScript infer `<T>` from arguments; supply `<T>` explicitly only when inference has no input (e.g., `fetchJson<User>(url)`).

---

## Constraints (`extends`) & `keyof`

Unconstrained `<T>` allows almost no operations. Add `extends` constraints to require minimum structure:

```ts
function indexById<T extends { id: string }>(items: readonly T[]): Record<string, T> {
  const map: Record<string, T> = {};
  for (const item of items) map[item.id] = item;
  return map;
}

// Pair an object type with its exact property keys
function getProp<T, K extends keyof T>(obj: T, key: K): T[K] {
  return obj[key];
}

const user = { id: "u-1", name: "Kavya", age: 24 };
const name = getProp(user, "name"); // string
// getProp(user, "missing");        // Compile error!
```

---

## Default Type Params & Generic Interfaces

```ts
interface ApiResponse<TData = unknown, TMeta = { page: number }> {
  data: TData;
  meta: TMeta;
  ok: boolean;
}

type UserListRes = ApiResponse<Array<{ id: string; name: string }>>;

class Box<T> {
  constructor(private value: T) {}
  get(): T { return this.value; }
}
const count = new Box(0); // Box<number>
```

---

## Anti-Pattern: Single-Use Type Parameter

```ts
// Bad: T only appears once — just use `unknown`
function logBad<T>(value: T): void { console.log(value); }

// Good: T connects input type to return type
function last<T>(items: readonly T[]): T | undefined { return items.at(-1); }
```

---

## Interview Takeaways

- **Golden rule:** `<T>` should relate *at least two* positions (e.g., param ↔ return). Otherwise use a concrete type or `unknown`.
- **Type erasure:** Generics disappear at runtime — you cannot run `val instanceof T`.
- **`K extends keyof T`:** Keeps dynamic property helpers completely typo-proof with exact `T[K]` return types.
- **Next:** Built-in [utility types](topic://t-10-9) power everyday generic transformations.', 'markdown', 'Generic functions, interfaces, and classes vs any/duplication; type inference at call sites; extends and keyof constraints; default generic type parameters; and avoiding single-use unnecessary generics.', 'gfg_aligned', NOW(), 2),
('t-10-9', 'c-10-3', 'Utility Types (`Partial`, `Required`, `Pick`, `Omit`, `Record`, `Readonly`, `ReturnType`, `Awaited`)', 'Intermediate', '## Overview

TypeScript includes built-in **utility types** — [generic](topic://t-10-8) type transformations that derive new contracts from existing domain models. Using them keeps a **single source of truth** so DTOs never silently drift from core entities.

---

## Core Utility Types Reference

| Utility | Effect | Typical Use Case |
| --- | --- | --- |
| `Partial<T>` | All top-level props optional | `PATCH` updates, drafts |
| `Required<T>` | All top-level props required | Normalized config |
| `Readonly<T>` | All top-level props `readonly` | Immutable state |
| `Pick<T, K>` | Keep only keys `K` | Public summary DTOs |
| `Omit<T, K>` | Remove keys `K` | Create payloads (no `id`) |
| `Record<K, V>` | Map keys `K` to values `V` | Dictionaries, label maps |
| `ReturnType<F>` | Function return type | Service/hook outputs |
| `Awaited<T>` | Unwrap nested `Promise<...>` | Resolved `async` results |

Union helpers: **`Extract<U, T>`**, **`Exclude<U, T>`**, **`NonNullable<T>`**, and **`Parameters<F>`**.

---

## Composing DTOs in Practice

```ts
interface User {
  id: string;
  name: string;
  email: string;
  passwordHash: string;
  bio?: string;
}

type CreateUserDto = Omit<User, "id" | "passwordHash"> & { password: string };
type UpdateUserDto = Partial<Pick<User, "name" | "email" | "bio">>;
type PublicUser = Readonly<Pick<User, "id" | "name" | "bio">>;
type Role = "admin" | "editor" | "viewer";

const ROLE_LABELS: Record<Role, string> = {
  admin: "Administrator",
  editor: "Editor",
  viewer: "Viewer",
};

async function loadSession() {
  return { userId: "u-1", role: "admin" as Role };
}
type Session = Awaited<ReturnType<typeof loadSession>>; // { userId: string; role: Role }
```

---

## Mapped-Type Implementations (Interview Classic)

`Partial`, `Required`, and `Readonly` are **shallow** (top-level only) and built with mapped types:

```ts
type MyPartial<T> = { [K in keyof T]?: T[K] };
type MyPick<T, K extends keyof T> = { [P in K]: T[P] };
type MyReadonly<T> = { readonly [K in keyof T]: T[K] };
```

---

## Interview Takeaways

- **Prefer `Pick` over `Omit` for security:** For public API responses, allow-listing fields with `Pick` ensures newly added secrets (e.g., `apiKey`) are never accidentally exposed.
- **Shallow caveat:** `Partial<T>` and `Readonly<T>` only transform top-level keys, not nested objects.
- **Value → type bridge:** Write `ReturnType<typeof fn>`, not `ReturnType<fn>`.
- **Next:** Combine utilities with runtime guards when [typing APIs & DOM events](topic://t-10-10).', 'markdown', 'Built-in generic utility types (Partial, Required, Readonly, Pick, Omit, Record, ReturnType, Awaited, Extract, Exclude, NonNullable, Parameters), shallow transformation caveats, DTO composition, and mapped-type implementations.', 'gfg_aligned', NOW(), 3),
('t-10-10', 'c-10-3', 'Typing API Contracts, DOM Elements & Event Handlers', 'Intermediate', '## Overview

Frontend bugs cluster at two **external boundaries**: **HTTP JSON responses** from [`fetch()`](topic://t-8-16) and **browser DOM elements/events**. Strict TypeScript keeps both safe by pairing typed contracts with runtime narrowing and built-in DOM event types.

---

## Typing API Contracts Safely

Never trust `await res.json() as Task` directly — assign it to `unknown` and verify with a type guard (or a schema library like [Zod](topic://t-12-5)).

```ts
type ApiResult<T> =
  | { ok: true; data: T }
  | { ok: false; status: number; message: string };

interface Task { id: string; title: string; done: boolean; }

function isTask(v: unknown): v is Task {
  return (
    typeof v === "object" && v !== null &&
    "id" in v && typeof v.id === "string" &&
    "title" in v && typeof v.title === "string" &&
    "done" in v && typeof v.done === "boolean"
  );
}

async function fetchJson<T>(
  url: string,
  guard: (v: unknown) => v is T,
  signal?: AbortSignal
): Promise<ApiResult<T>> {
  const res = await fetch(url, { signal });
  if (!res.ok) return { ok: false, status: res.status, message: res.statusText };
  const json: unknown = await res.json();
  return guard(json)
    ? { ok: true, data: json }
    : { ok: false, status: res.status, message: "Malformed payload" };
}
```

---

## Common DOM & Event Types

For [DOM selection](topic://t-8-5) and [event listeners](topic://t-8-8), use specific element/event types:

| Element / Event | TypeScript Type | Key Typed Property |
| --- | --- | --- |
| `<input>` | `HTMLInputElement` | `el.value`, `el.checked` |
| `<button>` | `HTMLButtonElement` | `el.disabled`, `el.type` |
| `<form>` | `HTMLFormElement` | `new FormData(el)` |
| `click` | `MouseEvent` | `e.clientX`, `e.button` |
| `keydown` | `KeyboardEvent` | `e.key`, `e.ctrlKey` |
| `submit` | `SubmitEvent` | `e.preventDefault()`, `e.submitter` |

---

## Narrowing DOM Nodes & Event Targets

```ts
const form = document.querySelector("form"); // HTMLFormElement | null
const email = document.querySelector<HTMLInputElement>("#email");

if (form && email) {
  form.addEventListener("submit", (e: SubmitEvent) => {
    e.preventDefault();
    console.log(email.value.trim());
  });
}

// Event delegation: e.target is EventTarget | null
document.addEventListener("click", (e: MouseEvent) => {
  if (!(e.target instanceof Element)) return;
  const btn = e.target.closest<HTMLButtonElement>("button[data-action]");
  if (btn) console.log(btn.dataset.action);
});
```

---

## Interview Takeaways

- **Treat `res.json()` as `unknown`:** TS''s DOM lib types it as `Promise<any>` — capture it as `const json: unknown` immediately.
- **`instanceof` beats `as`:** `el instanceof HTMLInputElement` guards both `null` and wrong-tag refactors at runtime.
- **`target` vs `currentTarget`:** `target` is the innermost clicked node (narrow with `.closest()`); `currentTarget` is the element holding the listener (typed directly in [React TS handlers](topic://t-11-16)).
- **`AbortSignal`:** Always accept `signal?: AbortSignal` in typed fetch helpers for cancellation.', 'markdown', 'Typing fetch() responses safely via unknown + type guards and discriminated ApiResult<T>, HTMLElement subtypes, MouseEvent/KeyboardEvent/SubmitEvent, event.target vs event.currentTarget, and event delegation narrowing.', 'gfg_aligned', NOW(), 4),
('t-11-1', 'c-11-1', 'SPA vs MPA, Virtual DOM, Reconciliation & Fiber Overview', 'Beginner', '## Overview

React renders **SPAs** declaratively by describing *what* the UI should look like for a given state. Internally, the **Virtual DOM**, **Reconciliation**, and **Fiber** keep real DOM updates minimal and responsive.

---

## SPA vs MPA

| Aspect | MPA (Multi-Page Application) | SPA (Single-Page Application) |
| --- | --- | --- |
| Navigation | Full HTTP reload per page | Intercepted in JS; views swap dynamically |
| HTML payload | Fresh document per route | Single HTML shell + JS bundle ([CSR](topic://t-1-14)) |
| State persistence | Lost across page loads unless stored | Kept in memory across route changes |
| Initial load / SEO | Strong by default | Needs SSR/SSG for instant SEO & FCP |
| UX feel | Classic page flicker | App-like, instant transitions |

---

## Virtual DOM & Reconciliation

Direct DOM operations are relatively expensive when they trigger layout reflow and repaint ([Layout & Paint](topic://t-1-11)). React keeps a lightweight in-memory tree of plain JavaScript objects (**React Elements**) representing the UI:

1. **Render phase:** When state or props change, React calls your component functions to build a new element tree.
2. **Reconciliation (Diffing):** React compares the new tree with the previous committed tree in **O(n)** time using two heuristic rules:
   - **Different element types** (`<div>` vs `<span>`, or `<CardA>` vs `<CardB>`): tear down the old subtree and mount a fresh one (resetting state).
   - **Same element type**: keep the DOM node and patch only changed attributes, styles, or text; recurse on children using `key` props ([Keys](topic://t-11-4)).
3. **Commit phase:** Apply the minimal batch of mutations to the real DOM synchronously, then paint.

```tsx
// Declarative React element (conceptual output of JSX)
const element = {
  type: ''button'',
  props: { className: ''primary'', children: ''Save'' },
};
```

> The Virtual DOM isn''t always faster than hand-tuned vanilla DOM—its strength is predictable, batched updates.

---

## React Fiber Architecture

Before React 16, reconciliation was **synchronous recursion**, blocking the main thread until finished. **Fiber** rewrote it as a **linked-list tree of work units** (`child`, `sibling`, `return`, `memoizedState`).

| Capability | Legacy Stack Reconciler | Fiber Reconciler |
| --- | --- | --- |
| Execution model | Synchronous, uninterruptible recursion | Incremental, interruptible loop |
| Priority handling | All updates treated equally | Priority lanes (clicks > background transitions) |
| Work scheduling | Runs to completion in one frame | Can pause, yield, resume, or abort stale work |
| Enables | Basic rendering | Concurrent features, Suspense, transitions |

Because Fiber splits work into **Render phase** (pure, interruptible) and **Commit phase** (DOM writes, synchronous and never paused), components must remain pure during rendering ([Pure Rendering](topic://t-11-5)).

---

## Interview Takeaways

- **Why React diffing is O(n), not O(n³):** React avoids general tree-edit-distance algorithms by assuming different types yield different trees and relying on developer-supplied `key` props for list identity.
- **Virtual DOM myth:** It enables declarative UI and batched minimal DOM patches, not magical zero-cost updates.
- **Fiber''s two phases:** Render/reconcile can be paused and restarted; Commit applies DOM changes atomically so users never see half-updated UI.', 'markdown', 'SPA vs MPA trade-offs, Virtual DOM element trees, O(n) heuristic reconciliation/diffing rules, and Fiber architecture splitting interruptible render work from synchronous commits with priority lanes.', 'gfg_aligned', NOW(), 1),
('t-11-2', 'c-11-1', 'Project Setup with Vite (`src/` Folder Architecture)', 'Beginner', '## Overview

Modern React uses **Vite** instead of deprecated CRA. Vite serves code over native **ES Modules** ([Bundlers & Vite](topic://t-1-20)) for instant startup and fast **HMR**, and bundles with Rollup for production.

---

## Scaffolding & Scripts

```bash
npm create vite@latest my-react-app -- --template react-ts
cd my-react-app
npm install
npm run dev
```

| Script | Purpose | Underlying Tool |
| --- | --- | --- |
| `npm run dev` | Starts local dev server with Fast Refresh | Vite + esbuild pre-bundling |
| `npm run build` | Type-checks (if paired with `tsc -b`) and bundles | Rollup (minification, tree-shaking) |
| `npm run preview` | Serves the production `dist/` folder locally | Vite static preview server |

Vite only transpiles TypeScript with esbuild for speed—it does **not** run full type checking during `dev`. Always run `tsc --noEmit` (or keep `tsc -b` in your build script) so type errors break CI.

---

## Entry Flow: `index.html` → `main.tsx` → `App.tsx`

Unlike older bundlers that hid `index.html` inside `public/`, Vite treats `index.html` at the project root as the entry point containing a native `<script type="module">` pointing to `src/main.tsx`.

```tsx
// src/main.tsx
import { StrictMode } from ''react'';
import { createRoot } from ''react-dom/client'';
import App from ''./App'';
import ''./index.css'';

const rootEl = document.getElementById(''root'');
if (!rootEl) throw new Error(''Root element #root not found'');

createRoot(rootEl).render(
  <StrictMode>
    <App />
  </StrictMode>
);
```

- **`createRoot`** enables React 18+ concurrent rendering features.
- **`StrictMode`** runs in development only: it double-invokes component renders, state updaters, and Effect setup/cleanup cycles to surface accidental impurities and missing cleanups early.

---

## Scalable `src/` Folder Architecture

| Folder / File | Responsibility |
| --- | --- |
| `src/main.tsx` | Mounts the React tree into `#root` |
| `src/App.tsx` | Top-level layout, providers, and routing shell |
| `src/components/` | Reusable, domain-agnostic UI primitives (`Button`, `Modal`) |
| `src/features/` | Vertical slices (`auth/`, `tasks/`) grouping components, hooks, and API calls |
| `src/hooks/` | Shared custom hooks (`useDebounce`, `useLocalStorage`) |
| `src/services/` | Typed HTTP client and API helpers |
| `src/types/` | Shared TypeScript interfaces and API contracts |
| `public/` | Static assets copied as-is (favicons, `robots.txt`) |

Prefer **feature-based folders** ([Feature Architecture](topic://t-14-5)) in larger apps to keep related files co-located.

---

## Environment Variables in Vite

Only variables prefixed with `VITE_` are exposed to browser code via `import.meta.env`. Never place database passwords or private API secrets in frontend `.env` files—anything bundled into client JS is readable by every user.

```ts
const apiBaseUrl = import.meta.env.VITE_API_URL ?? ''/api'';
```

---

## Interview Takeaways

- **Why Vite beats CRA:** Native ESM avoids rebuilding the entire bundle on startup; esbuild pre-bundles dependencies in Go and HMR only re-executes the changed module.
- **Why `StrictMode` double-runs Effects:** Strictly a dev-mode check to catch missing cleanup logic and impure renders—it produces zero overhead in production builds.
- **Security rule:** `VITE_*` variables are baked into the public client bundle at build time, never truly secret.', 'markdown', 'Scaffolding React + TypeScript with Vite, dev/build/preview scripts, index.html -> main.tsx -> App.tsx entry flow, createRoot and StrictMode double-invocation checks, scalable src/ folder architecture, and VITE_* env exposure.', 'gfg_aligned', NOW(), 2),
('t-11-3', 'c-11-1', 'JSX Rules, Expressions, Fragments & Conditional Rendering', 'Beginner', '## Overview

**JSX (JavaScript XML)** is a syntax extension that lets you write HTML-like markup directly inside JavaScript/TypeScript files. Browsers do not understand JSX natively; compilers like Babel, SWC, or esbuild transform JSX into JavaScript function calls (`jsx()` / `jsxs()` under the modern automatic runtime) that return React element objects.

---

## Core JSX Rules

1. **Return a single root element** — wrap sibling nodes in a parent tag or a **Fragment** (`<>...</>`).
2. **Close every tag** — void elements like `<img />`, `<input />`, and `<br />` must be self-closing.
3. **Use `camelCase` attributes** — because JSX compiles to JS object keys and reserved keywords exist: `class` → `className`, `for` → `htmlFor`, `tabindex` → `tabIndex`, `onclick` → `onClick`. Exceptions: `aria-*` and `data-*` keep hyphens.
4. **Style prop takes an object** — `style={{ backgroundColor: ''#111'', fontSize: ''14px'' }}`.
5. **Embed expressions with `{}`** — any JavaScript expression (variable, call, ternary, `.map()`) works inside braces, but **statements** (`if`, `for`, `switch`) do not.
6. **Automatic escaping** — text interpolated inside `{userInput}` is escaped before insertion, mitigating basic XSS attacks.

```tsx
interface ProfileCardProps {
  name: string;
  unreadCount: number;
  isVerified: boolean;
}

export function ProfileCard({ name, unreadCount, isVerified }: ProfileCardProps) {
  return (
    <>
      <h2 className="card-title">
        {name} {isVerified ? <span aria-label="Verified">✓</span> : null}
      </h2>
      {unreadCount > 0 && <p>{unreadCount} unread messages</p>}
    </>
  );
}
```

---

## Fragments (`<>...</>` vs `<Fragment>`)

Fragments group siblings **without** adding an extra `<div>` to the DOM—crucial inside `<table>` rows (`<tr><td>...</td></tr>`), Flexbox, and CSS Grid layouts.

| Syntax | Extra DOM node? | Supports `key` prop? |
| --- | --- | --- |
| `<div>...</div>` | Yes | Yes |
| `<>...</>` | No | **No** |
| `<React.Fragment key={id}>...</React.Fragment>` | No | **Yes** |

---

## Conditional Rendering Patterns

| Pattern | Best For | Watch Out For |
| --- | --- | --- |
| Ternary `cond ? <A /> : <B />` | Either/or branches | Keep nesting shallow |
| Logical AND `cond && <A />` | Show or nothing | **Falsy `0` trap:** `count && <Badge />` renders `"0"` |
| Early `return` | Loading, error, or empty guards | Very readable in components |
| Lookup map `STATUS_VIEW[status]` | Multi-branch enum rendering | Exhaustive TS checks with `Record` |

> **Fix the `0` trap:** Always coerce numeric conditions to a boolean: `unreadCount > 0 && <Badge count={unreadCount} />` or use a ternary `unreadCount ? <Badge /> : null`.

React renders nothing for `false`, `null`, `undefined`, and booleans—but **does** render the number `0` and `NaN` as visible text.

---

## Interview Takeaways

- **JSX ≠ HTML:** It is syntactic sugar compiled to `react/jsx-runtime` calls returning plain JS objects.
- **Why `className` and `htmlFor`:** `class` and `for` are reserved JavaScript keywords, and JSX maps attributes to DOM/React property names.
- **Classic bug question:** Why does `{items.length && <List />}` display a stray `0`? Because JS short-circuiting returns `0`, which React happily renders as text; use `items.length > 0 && <List />`.', 'markdown', 'JSX compilation to react/jsx-runtime, single root, self-closing tags, camelCase attributes, inline style objects, automatic escaping, Fragment vs <>...</>, and conditional rendering patterns including the falsy 0 trap.', 'gfg_aligned', NOW(), 3),
('t-11-4', 'c-11-1', 'Rendering Lists & Why Stable Unique `key` Props Matter', 'Beginner', '## Overview

In React, dynamic collections are rendered by transforming arrays into arrays of JSX elements using `.map()` ([Higher-Order Array Methods](topic://t-7-17)). Every sibling element in that array requires a **`key` prop**—a stable, unique string or number that tells React''s reconciler ([Reconciliation](topic://t-11-1)) *which* item is which across re-renders.

---

## How React Uses `key`

When a list reorders, inserts at the start, or deletes a middle item, React matches previous fibers with new elements by `key` within the same parent:

- **With stable unique IDs (`task.id`):** React preserves existing DOM nodes and component state, simply reordering or removing only the changed item.
- **Without keys or with array `index`:** When an item is inserted at index `0`, every subsequent item shifts index (`0 → 1`, `1 → 2`). React thinks item `0` changed its props rather than moved—causing subtle **stale state**, wrong checkbox checks, broken input values, and unnecessary DOM updates.

```tsx
interface Todo {
  id: string;
  label: string;
}

export function TodoList({ items }: { items: Todo[] }) {
  return (
    <ul>
      {items.map((todo) => (
        <li key={todo.id}>
          <label>
            <input type="checkbox" /> {todo.label}
          </label>
        </li>
      ))}
    </ul>
  );
}
```

---

## Choosing the Right `key`

| Key Source | Safe? | Reason |
| --- | --- | --- |
| Database / API ID (`user.id`, `slug`) | **Yes** | Globally stable across renders and reorders |
| Generated once at creation (`crypto.randomUUID()`) | **Yes** | Stable as long as generated *when data is created*, not during render |
| Array `index` | **Only if** static | Safe only when the list is never filtered, sorted, inserted, or deleted and items hold no local state |
| `Math.random()` / `Date.now()` in render | **Never** | Generates a new key every render, destroying and remounting DOM nodes & losing focus/state |

---

## Key Rules & Subtle Patterns

1. **Unique only among siblings:** Two separate `<ul>` lists can reuse the same keys safely.
2. **`key` is not passed as a prop:** React strips `key` internally before calling your component—if the child needs the ID, pass `id={item.id}` separately alongside `key={item.id}`.
3. **Put `key` on the outermost element inside `.map()`:** If returning multiple siblings, use `<Fragment key={item.id}>` ([Fragments](topic://t-11-3)).
4. **Intentional state reset trick:** Passing a changing `key` (e.g., `<UserEditor key={selectedUserId} />`) forces React to unmount the old instance and mount a fresh one with clean local state—often cleaner than syncing props inside `useEffect` ([Avoid `useEffect`](topic://t-11-12)).

```tsx
// Resetting form state cleanly when switching edited user
<ProfileForm key={activeUser.id} initialUser={activeUser} />
```

---

## Interview Takeaways

- **Why `key={index}` breaks forms:** Uncontrolled inputs, checkboxes, and local child state stay attached to the index slot instead of moving with the actual data record after insert/sort/delete.
- **Why `key={Math.random()}` destroys performance:** It guarantees a full unmount + remount on every parent render, wiping DOM focus, CSS transitions, and component state.
- **Intentional remounting:** Changing a component''s `key` is the idiomatic way to reset all internal state when representing a different entity.', 'markdown', 'Rendering dynamic lists with map(), how reconciliation matches sibling elements by key, why array index or Math.random() keys break state/performance, and using changing keys intentionally to reset subtree state.', 'gfg_aligned', NOW(), 4),
('t-11-5', 'c-11-2', 'Functional Components & Pure Rendering Rules', 'Beginner', '## Overview

Modern React uses **functional components**: functions that take `props` and return JSX. React assumes components stay **pure** during render so reconciliation remains safe under Fiber ([Fiber](topic://t-11-1)).

---

## Anatomy & Naming Rules

1. **PascalCase name:** React treats lowercase tags (`<card>`) as built-in HTML elements and capitalized identifiers (`<Card />`) as components.
2. **Never nest component definitions:** Defining a component *inside* another component creates a brand-new function reference every render, causing React to unmount and remount its subtree repeatedly (losing input focus and state).

```tsx
interface GreetingProps {
  name: string;
}

// Pure functional component: same props -> same JSX
export function Greeting({ name }: GreetingProps) {
  return <h1 className="text-xl">Welcome back, {name}</h1>;
}
```

---

## Rules of Pure Rendering

A pure function has two properties: **same inputs return the same output**, and it produces **no observable side effects** while executing.

| Allowed During Render | Forbidden During Render |
| --- | --- |
| Reading `props`, `state`, and `context` | Mutating props, external objects, or module-level variables |
| Computing derived values locally | Firing `fetch()`, timers, or analytics logs directly |
| Mutating a brand-new array/object created *inside* this render | Directly modifying the DOM (`document.title = ...`) |
| Returning JSX / `null` | Calling `setState` unconditionally (infinite loop) |

```tsx
// ❌ Impure: mutates shared external variable
let renderCount = 0;
function BadBanner() {
  renderCount += 1;
  return <p>Shown {renderCount} times</p>;
}

// ✅ Pure: derives UI strictly from props/state; side effects belong in event handlers or useEffect
function GoodBanner({ count }: { count: number }) {
  return <p>Shown {count} times</p>;
}
```

---

## Why Purity Matters in React

- **Predictable UI:** Given the same `props` and `state`, output never surprises you with hidden mutable state.
- **Concurrent safety:** React Fiber may call a component function more than once—or discard a render midway—before committing. Side effects in render would fire duplicated requests or corrupt variables.
- **`StrictMode` verification:** In development, React intentionally calls component bodies twice to reveal impure code immediately ([Vite Setup](topic://t-11-2)).
- **Safe memoization:** Optimizations like `React.memo` ([Memoization](topic://t-14-2)) rely on purity to skip re-renders safely.

---

## Functional vs Legacy Class Components

| Aspect | Functional Components + Hooks | Class Components (Legacy) |
| --- | --- | --- |
| Boilerplate | Minimal; no `this` binding bugs | `constructor`, `super`, `this.state` |
| Logic reuse | Custom hooks ([Custom Hooks](topic://t-11-14)) | HOCs / Render Props (wrapper hell) |
| Current status | Standard for all new React code | Needed only for Error Boundaries ([Error Boundaries](topic://t-11-15)) |

---

## Interview Takeaways

- **Component inside component trap:** Declare child components at module scope so identity stays constant across renders.
- **Local mutation is fine:** `[...items].sort()` is pure because it doesn''t mutate inputs or external state.
- **Side effects belong in:** Event handlers or `useEffect`, never the render body.', 'markdown', 'PascalCase functional components, avoiding nested component definitions, pure rendering rules (same inputs -> same JSX, no render-phase side effects), concurrent safety under Fiber/StrictMode, and functional vs class components.', 'gfg_aligned', NOW(), 1),
('t-11-6', 'c-11-2', 'Props, `children`, Defaults & Composition Over Inheritance', 'Beginner', '## Overview

**Props** (properties) are the read-only arguments passed from a parent component to a child. Together with the special **`children`** prop and **component composition**, they let you build flexible, reusable UI shells without brittle inheritance hierarchies.

---

## Passing, Typing & Defaulting Props

Destructure props in the parameter list and assign JavaScript default values directly for optional settings ([Destructuring](topic://t-7-18)). Never mutate a prop inside a child—props are **immutable snapshots** owned by the parent.

```tsx
import type { ReactNode } from ''react'';

interface ButtonProps {
  variant?: ''primary'' | ''ghost'';
  disabled?: boolean;
  onClick?: () => void;
  children: ReactNode;
}

export function Button({
  variant = ''primary'',
  disabled = false,
  onClick,
  children,
}: ButtonProps) {
  return (
    <button
      type="button"
      className={`btn btn-${variant}`}
      disabled={disabled}
      onClick={onClick}
    >
      {children}
    </button>
  );
}
```

> **Note on `defaultProps`:** Avoid `Component.defaultProps` on function components—React 19 removed it. Standard ES default parameter values work natively and infer cleanly in TypeScript.

---

## The `children` Prop & Slots

Anything placed between `<Card>...</Card>` arrives as `props.children`. For multi-region layouts (header, body, footer), pass named JSX props (**slot pattern**) instead of adding dozens of boolean flags.

```tsx
interface CardProps {
  title: string;
  actions?: ReactNode;
  children: ReactNode;
}

export function Card({ title, actions, children }: CardProps) {
  return (
    <section className="card">
      <header className="card-header">
        <h3>{title}</h3>
        {actions}
      </header>
      <div className="card-body">{children}</div>
    </section>
  );
}

// Usage: parent composes arbitrary content cleanly
<Card title="Profile" actions={<Button variant="ghost">Edit</Button>}>
  <p>Member since 2024</p>
</Card>;
```

---

## Composition Over Inheritance

Instead of subclassing `BaseModal → ConfirmModal → DeleteConfirmModal`, React favors **assembling small components** through `children` and explicit props.

| Approach | Composition (`children` / Slots) | Class Inheritance |
| --- | --- | --- |
| Coupling | Loose; parent controls inner markup | Tight; child depends on parent internals |
| Prop explosion | Avoided (pass JSX directly) | Common (`titleIcon`, `showFooter`, `footerText`…) |
| Avoiding extra re-renders | Passing `children` from an ancestor prevents them from re-rendering when wrapper state changes | Harder to isolate |
| Reusability | Mix and match freely | Rigid single-parent hierarchy |

**Bonus performance win:** In `<ScrollTracker><ExpensiveList /></ScrollTracker>`, when `ScrollTracker` updates its internal scroll state, `props.children` is still the same element reference created by the parent—so React skips re-rendering `ExpensiveList` without even needing `React.memo`!

---

## Interview Takeaways

- **Props vs State:** Props flow *in* (read-only); state is owned and updated by the component.
- **Avoid blind prop spreading** when unvalidated attributes could leak onto DOM nodes or override handlers.
- **Composition beats prop drilling:** Passing a leaf via `children` from higher up often removes the need for Context immediately.', 'markdown', 'Read-only typed props with ES default parameters, the children prop and named slot patterns, composition over class inheritance, and avoiding unnecessary child re-renders via parent-created children.', 'gfg_aligned', NOW(), 2),
('t-11-7', 'c-11-2', 'Lifting State Up & Unidirectional Data Flow', 'Beginner', '## Overview

React enforces **unidirectional (one-way) data flow**: state flows *down* the component tree via props, and user intents flow *up* via callback functions. When two or more sibling components need to read or update the same piece of data, you **lift state up** to their closest common ancestor so there is a **single source of truth**.

---

## Why Single Source of Truth Matters

If two siblings each store a copy of the same data (`searchQuery` in `<SearchBar>` and a duplicate copy in `<ProductList>`), they quickly drift out of sync. Keeping state in one owner guarantees every view renders from the exact same snapshot.

```tsx
import { useState } from ''react'';

interface SearchBarProps {
  query: string;
  onQueryChange: (value: string) => void;
}

function SearchBar({ query, onQueryChange }: SearchBarProps) {
  return (
    <input
      type="search"
      value={query}
      onChange={(e) => onQueryChange(e.target.value)}
      placeholder="Filter products..."
    />
  );
}

function ResultsCount({ count }: { count: number }) {
  return <p>{count} matching items</p>;
}

export function CatalogPage({ products }: { products: string[] }) {
  const [query, setQuery] = useState('''');
  const filtered = products.filter((p) =>
    p.toLowerCase().includes(query.toLowerCase())
  );

  return (
    <main>
      <SearchBar query={query} onQueryChange={setQuery} />
      <ResultsCount count={filtered.length} />
      <ul>
        {filtered.map((item) => (
          <li key={item}>{item}</li>
        ))}
      </ul>
    </main>
  );
}
```

---

## Unidirectional Data Flow vs Two-Way Binding

| Aspect | React (One-Way Data Flow) | Two-Way Binding |
| --- | --- | --- |
| Data direction | Parent → Child via props; events call parent callbacks | View and model mutate each other implicitly |
| Debugging | Easy to trace which owner changed state | Harder when multiple bindings mutate one value |
| Derived values | Computed cleanly during render | Needs watchers/sync hooks to avoid drift |
| Predictability | High; single update path | Lower in large deeply nested trees |

---

## How High Should You Lift State?

- **Start local:** Keep state inside the component that uses it first.
- **Lift only as high as needed:** Move it to the lowest common ancestor of components that share it—not automatically to `App`.
- **Keep state minimal:** Do **not** lift `filtered` into state alongside `query`; derive `filtered` directly during render ([Derived State](topic://t-11-12)).
- **Watch for prop drilling:** When state must cross many unrelated middle layers, first consider **component composition** ([Composition](topic://t-11-6)), then **Context API** or a store ([Context vs Redux vs Zustand](topic://t-12-10)).

---

## Interview Takeaways

- **State down, actions up:** State belongs to the lowest common owner; children never mutate props directly—they invoke callbacks passed from the owner.
- **Trade-off of lifting too high:** Every state update re-renders the owner and its subtree. Keeping state co-located isolates re-renders and improves performance naturally.
- **Controlled components are lifting in action:** A parent holding input state and passing `value` + `onChange` is the simplest example of lifting state up from the DOM input.', 'markdown', 'One-way data flow (state down, callbacks up), lifting shared state to the lowest common ancestor for a single source of truth, comparison with two-way binding, and avoiding lifting too high or duplicating derived state.', 'gfg_aligned', NOW(), 3),
('t-11-8', 'c-11-3', '`useState`, State Batching, Updater Functions & Immutability', 'Beginner', '## Overview

`useState` lets functional components remember data across renders. Calling its setter does **not** mutate a local variable in place—it schedules a new render with a fresh state snapshot. Understanding **state batching**, **functional updater functions**, and **immutability** prevents the most common React bugs.

---

## State as a Snapshot & Functional Updaters

Within a single event handler, the state variable (`count`) stays frozen at its value from the render that created that handler. Calling `setCount(count + 1)` three times queues `0 + 1` three times, ending at `1`. Passing an **updater function** (`prev => prev + 1`) tells React to pass the latest queued value into each step.

```tsx
import { useState } from ''react'';

export function Counter() {
  const [count, setCount] = useState(0);

  const incrementByThree = () => {
    // ❌ All three read the same snapshot (0) -> result: 1
    // setCount(count + 1);
    // setCount(count + 1);
    // setCount(count + 1);

    // ✅ Chained functional updaters -> result: 3
    setCount((prev) => prev + 1);
    setCount((prev) => prev + 1);
    setCount((prev) => prev + 1);
  };

  return <button onClick={incrementByThree}>Count: {count}</button>;
}
```

### Lazy Initialization

If the initial value is expensive (e.g., reading `localStorage` or sorting an array), pass a **function reference** so React calls it **only on the initial mount**, not on every re-render:

```tsx
const [theme, setTheme] = useState<''light'' | ''dark''>(() =>
  localStorage.getItem(''theme'') === ''dark'' ? ''dark'' : ''light''
);
```

---

## Automatic Batching

React 18+ automatically groups multiple `setState` calls triggered inside **event handlers, Promises, `setTimeout`, and native event listeners** into a single re-render instead of rendering after each line.

| Behavior | React 17 | React 18+ |
| --- | --- | --- |
| Multiple updates in `onClick` | Batched (1 render) | Batched (1 render) |
| Multiple updates in `fetch().then()` / `setTimeout` | Unbatched (N renders) | **Batched (1 render)** |
| Bail-out check | `Object.is(prev, next)` | `Object.is(prev, next)` |

---

## Immutability Rules for Objects & Arrays

React checks whether state changed using `Object.is` (reference equality for objects/arrays — see [Shallow vs Deep Copy](topic://t-7-19)). Mutating an object or array in place keeps the same reference, so React **skips re-rendering**.

```tsx
// ❌ Direct mutation: same array reference -> UI won''t update
// items.push(newItem);
// setItems(items);

// ✅ Immutable updates: new references trigger re-render
setItems((prev) => [...prev, newItem]);                           // Add
setItems((prev) => prev.filter((item) => item.id !== targetId));  // Remove
setItems((prev) =>
  prev.map((item) =>
    item.id === targetId ? { ...item, done: !item.done } : item   // Update
  )
);

// Nested object update
setUser((prev) => ({
  ...prev,
  address: { ...prev.address, city: ''Bengaluru'' },
}));
```

---

## Interview Takeaways

- **State updates are queued:** Logging `count` right after `setCount` shows the previous snapshot.
- **Why mutation fails:** `Object.is(sameRef, sameRef)` is `true`, so React skips re-rendering.
- **Lazy init rule:** Pass `() => compute()`, not `compute()`, for expensive initial state.', 'markdown', 'State snapshots, chained functional updater functions (prev => prev + 1), lazy initialization, React 18+ automatic batching across async boundaries, Object.is bailout checks, and immutable object/array updates.', 'gfg_aligned', NOW(), 1),
('t-11-9', 'c-11-3', 'Handling Events & Controlled vs Uncontrolled Inputs', 'Beginner', '## Overview

React handles interactions via **Synthetic Events** attached through **event delegation** ([Event Delegation](topic://t-8-9)) at the root container (`#root`). Forms use **controlled** (state-owned) or **uncontrolled** (DOM-owned) inputs.

---

## Event Handling Rules

1. **Pass a function reference, do not call it:** Use `onClick={handleSave}` or `onClick={() => handleDelete(id)}`, never `onClick={handleSave()}` (which executes during render).
2. **Prevent default browser actions explicitly:** Call `e.preventDefault()` on form submissions (`onSubmit`) to stop full-page reloads.
3. **Propagation works like native DOM:** Events bubble up by default; call `e.stopPropagation()` to halt bubbling ([Bubbling vs Capturing](topic://t-8-8)). Access the raw DOM event via `e.nativeEvent`.

```tsx
import { type FormEvent, useState } from ''react'';

export function QuickNoteForm() {
  const [note, setNote] = useState('''');

  const handleSubmit = (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (!note.trim()) return;
    console.log(''Submitted:'', note);
    setNote('''');
  };

  return (
    <form onSubmit={handleSubmit}>
      <label htmlFor="quick-note">Note</label>
      <input
        id="quick-note"
        value={note}
        onChange={(e) => setNote(e.target.value)}
      />
      <button type="submit">Add</button>
    </form>
  );
}
```

---

## Controlled vs Uncontrolled Inputs

| Aspect | Controlled Input | Uncontrolled Input |
| --- | --- | --- |
| Source of truth | React state (`useState`) | Browser DOM element itself |
| Read value | Always available in state | Via `useRef` or `new FormData(e.currentTarget)` |
| Initial value prop | `value={text}` | `defaultValue="initial"` |
| Instant validation / formatting | **Easy** (validate on every keystroke) | Harder without manual listeners |
| Re-renders per keystroke | Yes (usually fast for small forms) | **None** |
| File inputs (`<input type="file">`) | **Not supported** (read-only value) | **Required** |
| Best use cases | Dynamic forms, search filters, masked inputs | Simple submit-only forms, file uploads, library integrations |

```tsx
// Uncontrolled submit-only form using FormData (zero keystroke re-renders)
export function LoginForm({ onLogin }: { onLogin: (email: string) => void }) {
  const handleSubmit = (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    const formData = new FormData(e.currentTarget);
    const email = String(formData.get(''email'') ?? '''');
    onLogin(email);
  };

  return (
    <form onSubmit={handleSubmit}>
      <input name="email" type="email" defaultValue="" required />
      <button type="submit">Sign In</button>
    </form>
  );
}
```

> **Warning:** Switching `value` between `undefined` and a string flips uncontrolled ↔ controlled. Always initialize controlled inputs to `''''`.

---

## Interview Takeaways

- **Event root:** Since React 17, listeners attach to `#root`, not `document`, isolating multiple React trees on one page.
- **`target` vs `currentTarget`:** `target` originates the event; `currentTarget` holds the handler (typed in TS).
- **Choosing input style:** Controlled for live UI/validation; uncontrolled (`FormData` / `react-hook-form`, [Multi-Field Forms](topic://t-12-4)) for submit-only or file inputs.', 'markdown', 'Synthetic Events delegated at the React root container, preventDefault/stopPropagation, target vs currentTarget, and controlled (useState/value) vs uncontrolled (FormData/ref/defaultValue) input trade-offs.', 'gfg_aligned', NOW(), 2),
('t-11-10', 'c-11-3', 'Thinking in React (UI as a Function of State)', 'Beginner', '## Overview

**Thinking in React** is the mental model behind building clean, maintainable UIs: treat the interface as a pure projection of your minimal application state (**UI = f(state)**). Instead of imperatively showing, hiding, and updating individual DOM nodes when something happens, you model the **possible states** and let React reconcile the screen.

---

## The 5-Step React Design Process

| Step | Action | Key Question |
| --- | --- | --- |
| 1 | Break UI into a component hierarchy | Which box has a single clear responsibility? |
| 2 | Build a static version first | Can I render the whole UI from props with zero state? |
| 3 | Identify the **minimal** state | What changes over time and cannot be computed? |
| 4 | Determine where state should live | Which lowest common ancestor needs it? ([Lifting State](topic://t-11-7)) |
| 5 | Add inverse data flow | Which callbacks update that owner''s state? |

---

## Minimal State Test (State vs Derived)

Before calling `useState`, test every candidate piece of data against three questions:

1. **Passed from a parent via props?** → Not state.
2. **Remains unchanged over time?** → Not state.
3. **Can be computed from existing state or props?** → **Not state** (compute it inline during render!).

| Data Example | State or Derived? | Why |
| --- | --- | --- |
| Raw `tasks` array from user/API | **State** | Source of truth that changes |
| `searchText` typed by user | **State** | Direct user input |
| `filteredTasks` | **Derived** | Computed from `tasks` + `searchText` |
| `completedCount` | **Derived** | `tasks.filter(t => t.done).length` |
| `firstName` + `lastName` → `fullName` | **Derived** | String concatenation during render |

---

## Avoiding Impossible States

Modeling status with separate booleans (`isLoading`, `isError`, `isSuccess`) permits contradictory combinations (e.g., `isLoading: true` **and** `isError: true`). Replace boolean flags with a **discriminated union** ([Type Narrowing](topic://t-10-5)):

```tsx
type AsyncState<T> =
  | { status: ''idle'' }
  | { status: ''loading'' }
  | { status: ''error''; message: string }
  | { status: ''success''; data: T };

function TaskStatusView({ state }: { state: AsyncState<string[]> }) {
  switch (state.status) {
    case ''idle'':
      return <p>Ready to load tasks.</p>;
    case ''loading'':
      return <p>Loading...</p>;
    case ''error'':
      return <p role="alert">{state.message}</p>;
    case ''success'':
      return (
        <ul>
          {state.data.map((task) => (
            <li key={task}>{task}</li>
          ))}
        </ul>
      );
  }
}
```

> **Normalize nested data:** When editing an item in a list, store `selectedId: string | null` instead of duplicating the full `selectedItem` object. Updating the main list then automatically updates the detail view with zero stale copies.

---

## Interview Takeaways

- **Imperative vs Declarative:** Imperative says *"find the badge, hide the spinner, append an `<li>`"*; declarative says *"set `status` to `''success''` with `data`, and render the view for that state."*
- **Duplicated state is the #1 React bug factory:** Storing derived values or copied objects forces manual syncing that eventually drifts.
- **Model states as finite enums/unions:** Discriminated unions eliminate impossible UI combinations at compile time.', 'markdown', '5-step React design workflow treating UI = f(state), minimal state test separating source-of-truth state from derived values, normalizing selection by ID, and replacing contradictory booleans with discriminated unions.', 'gfg_aligned', NOW(), 3),
('t-11-11', 'c-11-4', '`useEffect` Dependency Array, Cleanup Functions & Stale Closures', 'Intermediate', '## Overview

`useEffect` synchronizes a component with **external systems** (APIs, WebSockets, timers, `window` listeners) *after* DOM commit. Think in terms of **synchronization and cleanup**, not lifecycle hooks.

---

## Dependency Array Modes

React compares every item in the dependency array with `Object.is` between renders:

| Syntax | When Effect Runs | Common Use Case |
| --- | --- | --- |
| `useEffect(fn)` (no array) | After **every** render | Rarely needed (usually a bug) |
| `useEffect(fn, [])` | Once on mount (twice in dev `StrictMode`) | Global listener, initial mount subscription |
| `useEffect(fn, [id, filter])` | On mount + whenever `id` or `filter` changes | Fetching or syncing external resource to props/state |

> Always list every reactive value used inside an Effect—omitting dependencies causes **stale closures** ([Closures](topic://t-7-11)).

---

## Cleanup & Race Conditions

Return a cleanup function to unsubscribe or cancel in-flight requests with **`AbortController`** ([fetch & AbortController](topic://t-8-16)). React runs cleanup before re-running the Effect and on unmount.

```tsx
import { useEffect, useState } from ''react'';

interface User {
  id: string;
  name: string;
}

export function UserProfile({ userId }: { userId: string }) {
  const [user, setUser] = useState<User | null>(null);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const controller = new AbortController();
    setError(null);

    async function loadUser() {
      try {
        const res = await fetch(`/api/users/${userId}`, {
          signal: controller.signal,
        });
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        const data: User = await res.json();
        setUser(data);
      } catch (err) {
        if ((err as Error).name !== ''AbortError'') {
          setError(''Failed to load user'');
        }
      }
    }

    loadUser();
    return () => controller.abort(); // Cleanup prevents stale writes & leaks
  }, [userId]);

  if (error) return <p role="alert">{error}</p>;
  return <p>{user ? user.name : ''Loading...''}</p>;
}
```

---

## Fixing Stale Closures

A classic bug happens when an interval callback captures `count = 0` forever because the dependency array is `[]`:

```tsx
// ❌ Stale closure: always computes 0 + 1 -> stuck at 1
useEffect(() => {
  const id = setInterval(() => setCount(count + 1), 1000);
  return () => clearInterval(id);
}, []);

// ✅ Functional updater needs no `count` dependency
useEffect(() => {
  const id = setInterval(() => setCount((prev) => prev + 1), 1000);
  return () => clearInterval(id);
}, []);
```

---

## `useEffect` Execution Timing

- **`useEffect`** runs *asynchronously after* the browser paints so it does not block visual updates.
- **`useLayoutEffect`** runs *synchronously after* DOM mutation and *before* browser paint—reserve it strictly for measuring layout geometry (tooltips/popovers) to avoid flickering.

---

## Interview Takeaways

- **No `async` directly:** `useEffect(async () => ...)` returns a Promise, not a cleanup; define an inner `async function`.
- **Race defense:** Cancel fetches with `AbortController`—or use [TanStack Query](topic://t-12-9) in production.
- **Infinite loops:** Updating a dependency unconditionally or depending on inline objects/arrays recreated each render.', 'markdown', 'Synchronizing with external systems via useEffect, dependency array modes, preventing race conditions with AbortController cleanup, fixing stale closures with functional updaters, and useEffect vs useLayoutEffect timing.', 'gfg_aligned', NOW(), 1),
('t-11-12', 'c-11-4', 'When NOT to Use `useEffect` (Derived State & Event Handlers)', 'Intermediate', '## Overview

`useEffect` is an **escape hatch** for synchronizing with external systems (browser APIs, timers, WebSockets, third-party widgets). Using it for data transformations, user-event logic, or prop-to-state copying introduces wasted extra render passes, flickering UI, and fragile bugs.

---

## Anti-Pattern vs Idiomatic React

| Scenario | ❌ Unnecessary `useEffect` | ✅ Better Approach |
| --- | --- | --- |
| Filtering/sorting a list | Store `filtered` in state and sync in Effect | Compute inline during render (wrap in `useMemo` only if measured slow — see [Memoization](topic://t-14-2)) |
| Combining `firstName` + `lastName` | `useEffect(() => setFullName(...))` | `const fullName = firstName + '' '' + lastName` |
| Handling form submit or button click | Set `submitted = true` flag, run API call in Effect | Run `fetch()` directly inside the `onSubmit` / `onClick` handler |
| Resetting child state when `userId` changes | `useEffect(() => setDraft(''''), [userId])` | Pass `key={userId}` to the child component ([Keys](topic://t-11-4)) |
| Notifying parent when child state changes | `useEffect(() => onChange(val), [val])` | Call `onChange(next)` right next to `setVal(next)` in the event handler |
| App-wide one-time initialization | `useEffect(..., [])` (runs twice in dev) | Guard with a module-level flag or run before `createRoot` |

---

## Code Comparison: Derived State & Event Logic

```tsx
// ❌ Bad: extra render cycle + brief stale frame
function BadCartSummary({ items }: { items: { price: number; qty: number }[] }) {
  const [total, setTotal] = useState(0);

  useEffect(() => {
    setTotal(items.reduce((sum, item) => sum + item.price * item.qty, 0));
  }, [items]);

  return <strong>Total: ${total}</strong>;
}

// ✅ Good: always consistent in a single render pass
function GoodCartSummary({ items }: { items: { price: number; qty: number }[] }) {
  const total = items.reduce((sum, item) => sum + item.price * item.qty, 0);
  return <strong>Total: ${total}</strong>;
}
```

### Resetting State on Prop Change

```tsx
// ❌ Bad: renders stale comment briefly, then resets in Effect
function BadCommentBox({ postId }: { postId: string }) {
  const [comment, setComment] = useState('''');
  useEffect(() => {
    setComment('''');
  }, [postId]);
  return <textarea value={comment} onChange={(e) => setComment(e.target.value)} />;
}

// ✅ Good: React discards old state immediately via `key`
<CommentBox key={postId} />;
```

---

## Event Handler vs Effect Decision Rule

Ask: ***"Why does this code need to run?"***

- Because the user **clicked, typed, or submitted** something → **Event handler** (you know the exact context and avoid re-running unexpectedly).
- Because the component **appeared on screen** and must stay synced with an outside system (WebSocket, `IntersectionObserver`, `document.title`) → **`useEffect`** ([Effects & Cleanup](topic://t-11-11)).

---

## Interview Takeaways

- **Wasted renders:** Setting state in `useEffect` renders stale data, commits, runs the Effect, then triggers a **second render**.
- **Prop-change reset:** Prefer `key` (or `prevId` state adjustment) over syncing props inside an Effect.
- **Rule of thumb:** Only use `useEffect` to talk to a system *outside* React.', 'markdown', 'Avoiding wasted extra render cycles caused by misused Effects: compute derived values inline during render, handle user actions directly inside event handlers, and reset subtree state with key props.', 'gfg_aligned', NOW(), 2),
('t-11-13', 'c-11-4', '`useRef` (DOM Refs & Mutable Values Without Re-Renders)', 'Intermediate', '## Overview

`useRef` returns a plain mutable object `{ current: initialValue }` that **persists for the entire lifetime of the component**. Unlike `useState`, mutating `ref.current` does **not** trigger a re-render—making it ideal for storing **DOM node references** and **non-visual mutable values** such as timer IDs or previous values.

---

## `useRef` vs `useState` vs Regular Variable

| Feature | Regular Local Variable | `useRef` | `useState` |
| --- | --- | --- | --- |
| Persists across renders? | **No** (reset every call) | **Yes** | **Yes** |
| Triggers re-render on change? | No | **No** | **Yes** |
| Mutable in place? | Yes | Yes (`ref.current = x`) | **No** (use setter) |
| Safe to read/write in render? | Yes (local only) | **Avoid** (breaks purity) | Read yes; write via handler/Effect |
| Best use case | Derived calculations | DOM elements, timer IDs, AbortControllers | Anything displayed in JSX |

---

## Pattern 1: Imperative DOM Access

Focus management, scrolling elements into view, controlling `<video>` playback, or measuring bounding boxes require direct DOM access:

```tsx
import { useRef } from ''react'';

export function SearchFocusBar() {
  const inputRef = useRef<HTMLInputElement | null>(null);

  const focusSearch = () => {
    inputRef.current?.focus();
    inputRef.current?.select();
  };

  return (
    <div>
      <input ref={inputRef} type="search" placeholder="Search docs..." />
      <button type="button" onClick={focusSearch}>
        Focus Search
      </button>
    </div>
  );
}
```

---

## Pattern 2: Mutable Instance Values Without Re-Renders

Store values needed by callbacks or cleanups—like interval IDs or previous values—without polluting UI state:

```tsx
import { useRef, useState } from ''react'';

export function Stopwatch() {
  const [elapsedMs, setElapsedMs] = useState(0);
  const timerIdRef = useRef<number | null>(null);

  const start = () => {
    if (timerIdRef.current !== null) return;
    const startedAt = Date.now() - elapsedMs;
    timerIdRef.current = window.setInterval(() => {
      setElapsedMs(Date.now() - startedAt);
    }, 50);
  };

  const stop = () => {
    if (timerIdRef.current !== null) {
      window.clearInterval(timerIdRef.current);
      timerIdRef.current = null;
    }
  };

  return (
    <div>
      <p>{(elapsedMs / 1000).toFixed(1)}s</p>
      <button onClick={start}>Start</button>
      <button onClick={stop}>Stop</button>
    </div>
  );
}
```

---

## React 19 `ref` as a Prop & Callback Refs

- **React 19:** Function components accept `ref` directly as a regular prop, making `forwardRef` mostly unnecessary in new code (React 18 and earlier still require `forwardRef`).
- **Callback refs:** Passing `ref={(node) => { ... }}` gives precise control when a DOM node mounts or unmounts dynamically (e.g., measuring width or building a Map of list item refs).

---

## Interview Takeaways

- **Never read/write `ref.current` during rendering** for UI output—React does not track changes to `ref.current`, so the screen will drift out of sync and concurrent renders become unpredictable.
- **Why not a module-level `let timerId`?** Module variables are shared across *every* mounted instance of the component; `useRef` gives each instance its own isolated container.
- **Don''t overuse DOM refs:** Avoid setting `.innerHTML` or manually toggling classes via refs—let React manage DOM structure declaratively.', 'markdown', 'Comparing useRef vs useState vs local variables, imperative DOM focus/measurement refs, mutable instance containers (interval IDs) without re-renders, React 19 ref-as-prop and callback refs, and purity rules.', 'gfg_aligned', NOW(), 3),
('t-11-14', 'c-11-4', '`useId`, `useReducer` & Building Reusable Custom Hooks', 'Intermediate', '## Overview

Three everyday tools keep React code clean: **`useId`** (SSR-safe unique IDs), **`useReducer`** (structured state transitions), and **Custom Hooks** (reusable stateful logic).

---

## `useId`: Accessible, Hydration-Safe IDs

Hardcoding `id="email"` collides when a component renders twice, and `Math.random()` causes **hydration mismatches** ([Hydration](topic://t-1-14)). `useId()` creates a stable ID tied to tree position.

```tsx
import { useId } from ''react'';

export function TextField({ label, hint }: { label: string; hint?: string }) {
  const id = useId();
  const hintId = hint ? `${id}-hint` : undefined;

  return (
    <div>
      <label htmlFor={id}>{label}</label>
      <input id={id} aria-describedby={hintId} />
      {hint && <small id={hintId}>{hint}</small>}
    </div>
  );
}
```

> **Never use `useId()` for list `key` props:** Keys must derive from your data IDs ([Keys](topic://t-11-4)), not render position.

---

## `useReducer`: Predictable State Transitions

When multiple state values change together or transition rules grow complex, move logic into a **pure reducer function** `(state, action) => nextState`.

| Aspect | `useState` | `useReducer` |
| --- | --- | --- |
| Best for | Independent primitives/simple objects | Multi-field state, complex transitions, wizards |
| Update style | Direct setter (`setCount(1)`) | Dispatch named actions (`dispatch({ type: ''ADD'' })`) |
| Testability | Coupled to component | Pure reducer unit-tests trivially in isolation |
| Passing callbacks | Multiple setters | One stable `dispatch` identity |

```tsx
import { useReducer } from ''react'';

interface CounterState {
  count: number;
  step: number;
}

type CounterAction =
  | { type: ''INCREMENT'' }
  | { type: ''SET_STEP''; step: number }
  | { type: ''RESET'' };

function counterReducer(state: CounterState, action: CounterAction): CounterState {
  switch (action.type) {
    case ''INCREMENT'':
      return { ...state, count: state.count + state.step };
    case ''SET_STEP'':
      return { ...state, step: action.step };
    case ''RESET'':
      return { count: 0, step: 1 };
  }
}

export function StepCounter() {
  const [state, dispatch] = useReducer(counterReducer, { count: 0, step: 1 });
  return (
    <button onClick={() => dispatch({ type: ''INCREMENT'' })}>
      Count: {state.count} (+{state.step})
    </button>
  );
}
```

---

## Building Reusable Custom Hooks

A custom hook starts with **`use`** and calls built-in hooks, letting ESLint enforce the **Rules of Hooks**.

```tsx
export function useDebounce<T>(value: T, delayMs = 300): T {
  const [debounced, setDebounced] = useState(value);
  useEffect(() => {
    const timer = window.setTimeout(() => setDebounced(value), delayMs);
    return () => window.clearTimeout(timer);
  }, [value, delayMs]);
  return debounced;
}
```

Custom hooks share **logic**, **not state**—each caller gets its own isolated instance.

---

## Interview Takeaways

- **Rules of Hooks:** React tracks hooks by **call order** on the Fiber node ([Fiber](topic://t-11-1)); never call hooks inside loops or conditionals.
- **`useState` → `useReducer`:** Upgrade when handlers juggle 3+ related setters or you want unit-testable transitions.
- **Naming:** Prefix `use*` only when calling React hooks; keep pure logic as plain functions.', 'markdown', 'SSR/hydration-safe accessible IDs with useId, predictable pure state transitions with useReducer, Rules of Hooks call-order mechanics, and building typed reusable custom hooks like useDebounce that share logic rather than state.', 'gfg_aligned', NOW(), 4),
('t-11-15', 'c-11-5', 'Error Boundaries & Graceful Fallback UIs', 'Intermediate', '## Overview

Uncaught render errors normally unmount the whole React tree. **Error Boundaries** catch descendant render errors, log failures, and render a graceful **fallback UI**.

---

## Implementing an Error Boundary

Error Boundaries still require a **class component** implementing `getDerivedStateFromError` (to update fallback state during render) and/or `componentDidCatch` (for logging to monitoring tools like Sentry). There is still no built-in Hook equivalent in React itself, though teams often reuse libraries like `react-error-boundary`.

```tsx
import { Component, type ErrorInfo, type ReactNode } from ''react'';

interface Props {
  fallback?: ReactNode;
  children: ReactNode;
}

interface State {
  hasError: boolean;
}

export class ErrorBoundary extends Component<Props, State> {
  state: State = { hasError: false };

  static getDerivedStateFromError(): State {
    // Next render displays fallback UI
    return { hasError: true };
  }

  componentDidCatch(error: Error, info: ErrorInfo) {
    // Report to telemetry / logging service
    console.error(''UI Boundary caught error:'', error, info.componentStack);
  }

  reset = () => this.setState({ hasError: false });

  render() {
    if (this.state.hasError) {
      return (
        this.props.fallback ?? (
          <div role="alert">
            <p>Something went wrong in this section.</p>
            <button type="button" onClick={this.reset}>
              Try again
            </button>
          </div>
        )
      );
    }
    return this.props.children;
  }
}
```

---

## What Error Boundaries Catch vs Miss

| Error Source | Caught by Error Boundary? | How to Handle Instead |
| --- | --- | --- |
| Errors thrown during `render()` | **Yes** | Error Boundary fallback UI |
| Errors in child constructors / lifecycle methods | **Yes** | Error Boundary fallback UI |
| Errors in event handlers (`onClick`, `onSubmit`) | **No** | Regular `try`/`catch` + error state |
| Async errors (`fetch()`, `setTimeout`, Promises) | **No** | `try`/`catch` + React state (or TanStack Query) |
| Server-Side Rendering (SSR) errors | **No** | Server error middleware / framework boundary |
| Errors thrown *inside* the Error Boundary itself | **No** | Parent Error Boundary higher up |

---

## Granular Placement Strategy

- **App root boundary:** Prevents a completely blank screen on unexpected crashes.
- **Route / widget boundaries:** Wrap independent panels (sidebar, analytics chart, chat widget) so one broken widget degrades gracefully while navigation and other features keep working.
- **Auto-reset on route change:** Pass `key={location.pathname}` (or `resetKeys` with `react-error-boundary`) so navigating away automatically clears the failed boundary state.

---

## Interview Takeaways

- **Event handlers aren''t caught:** They run outside render—use regular `try`/`catch`.
- **Two lifecycles:** `getDerivedStateFromError` is pure (sets fallback state); `componentDidCatch` runs in commit (logging).
- **Pair with Suspense:** Wrap `React.lazy()` ([Code Splitting](topic://t-14-3)) in an Error Boundary to handle failed chunk fetches.', 'markdown', 'Class-based ErrorBoundary implementing getDerivedStateFromError and componentDidCatch, errors caught vs missed (event handlers, async fetches, SSR), granular widget/route placement, and resetting boundaries on navigation.', 'gfg_aligned', NOW(), 1),
('t-11-16', 'c-11-5', 'Suspense Basics & Strict TypeScript Patterns in React', 'Intermediate', '## Overview

**`<Suspense>`** renders a loading fallback for not-yet-ready subtrees—mainly **`React.lazy()`** chunks ([Code Splitting](topic://t-14-3)) or Suspense-enabled queries. **Strict TypeScript** (`strict: true`) catches bad props, events, and missing cases at compile time.

---

## Suspense Basics with `React.lazy`

When `React.lazy()` suspends while fetching a chunk, React renders the nearest `<Suspense fallback={...}>` until the Promise resolves.

```tsx
import { lazy, Suspense } from ''react'';
import { ErrorBoundary } from ''./ErrorBoundary'';

const AnalyticsPanel = lazy(() => import(''./AnalyticsPanel''));

export function Dashboard() {
  return (
    <ErrorBoundary fallback={<p>Could not load analytics.</p>}>
      <Suspense fallback={<p>Loading analytics...</p>}>
        <AnalyticsPanel />
      </Suspense>
    </ErrorBoundary>
  );
}
```

- **Place boundaries thoughtfully:** Wrap heavy widgets/routes so static shells stay visible.
- **Pair with Error Boundary:** `<Suspense>` handles *pending*; `<ErrorBoundary>` ([Error Boundaries](topic://t-11-15)) handles *errors*.
- **Data fetching:** Plain `useEffect` fetches do **not** suspend—use `useSuspenseQuery` or React 19''s `use()`.

---

## Strict TypeScript Patterns in React

| Need | Recommended Type | Avoid |
| --- | --- | --- |
| Renderable JSX / strings / `null` | `ReactNode` | `JSX.Element` (too narrow) |
| Event handler | `ChangeEvent<HTMLInputElement>`, `FormEvent<HTMLFormElement>` | `any` or untyped `event` |
| Extending native HTML props | `ComponentPropsWithoutRef<''button''>` | Re-typing `disabled`, `onClick`, `aria-*` manually |
| DOM element ref | `useRef<HTMLInputElement>(null)` | `useRef<any>(null)` |
| Exclusive prop variants | Discriminated unions ([Type Narrowing](topic://t-10-5)) | Conflicting optional booleans |
| Reusable typed list/select | Generics `<T,>` ([Generics](topic://t-10-8)) | `items: any[]` |

```tsx
import type { ChangeEvent, ComponentPropsWithoutRef, ReactNode } from ''react'';

interface IconButtonProps extends ComponentPropsWithoutRef<''button''> {
  label: string;
  icon: ReactNode;
}
export function IconButton({ label, icon, type = ''button'', ...rest }: IconButtonProps) {
  return (
    <button type={type} aria-label={label} {...rest}>{icon}</button>
  );
}

type AlertProps =
  | { variant: ''info''; message: string }
  | { variant: ''error''; message: string; onRetry: () => void };

export function SelectList<T extends { id: string }>({
  items, renderLabel, onSelect,
}: {
  items: T[];
  renderLabel: (item: T) => string;
  onSelect: (item: T) => void;
}) {
  const onChange = (e: ChangeEvent<HTMLSelectElement>) => {
    const match = items.find((i) => i.id === e.target.value);
    if (match) onSelect(match);
  };
  return (
    <select onChange={onChange} defaultValue="">
      {items.map((i) => <option key={i.id} value={i.id}>{renderLabel(i)}</option>)}
    </select>
  );
}
```

---

## Interview Takeaways

- **Named exports with `React.lazy()`:** Remap via `.then((m) => ({ default: m.MyComp }))`.
- **Generic `.tsx` arrow syntax:** Use `<T,>` so the parser doesn''t read `<T>` as JSX.
- **Avoid `React.FC`:** Typing `{ ... }: Props` directly supports generics cleanly and avoids implicit props.', 'markdown', 'Code splitting with React.lazy + Suspense paired with ErrorBoundary, why raw useEffect fetches do not suspend, and strict TypeScript patterns: ReactNode, typed DOM events, ComponentPropsWithoutRef, discriminated unions, and generic components.', 'gfg_aligned', NOW(), 2),
('t-12-1', 'c-12-1', 'Routes, `Link`, `NavLink`, `Outlet` & Nested Layouts', 'Beginner', '## Overview

In a Single-Page Application ([SPA vs MPA](topic://t-11-1)), navigation happens in the browser without a full HTML reload. **React Router** syncs the UI tree with the History API (`pushState`, `popstate`), mapping URLs to **nested layouts** so shared headers and sidebars stay mounted while only `<Outlet />` swaps.

---

## Core Routing Primitives

| Primitive | Role | Key Behavior |
| --- | --- | --- |
| `Routes` / `Route` | Declares path mappings | Picks the best-matching route automatically |
| `Link` | Declarative navigation | Renders `<a>`, intercepts click, calls `pushState` |
| `NavLink` | Active-aware nav link | Exposes `{ isActive, isPending }` & sets `aria-current` |
| `Outlet` | Layout placeholder | Renders the matched child route component |
| `index` route | Default child route | Renders inside parent `<Outlet />` on exact path match |

```text
URL: /dashboard/settings
[AppLayout] (stays mounted)
  └── <Outlet /> -> [DashboardLayout] (stays mounted)
                      └── <Outlet /> -> [SettingsPage] (swaps)
```

---

## Nested Layout Example

```tsx
import { createBrowserRouter, NavLink, Outlet, RouterProvider } from ''react-router-dom'';

function DashboardLayout() {
  const linkClass = ({ isActive }: { isActive: boolean }) =>
    isActive ? ''font-semibold text-blue-600'' : ''text-slate-600'';

  return (
    <div className="flex">
      <nav aria-label="Dashboard">
        <NavLink to="/dashboard" end className={linkClass}>Overview</NavLink>
        <NavLink to="/dashboard/settings" className={linkClass}>Settings</NavLink>
      </nav>
      <main><Outlet /></main>
    </div>
  );
}

const router = createBrowserRouter([
  {
    path: ''/dashboard'',
    element: <DashboardLayout />,
    children: [
      { index: true, element: <OverviewPage /> },
      { path: ''settings'', element: <SettingsPage /> },
    ],
  },
]);

export function App() {
  return <RouterProvider router={router} />;
}
```

The `end` prop on `/dashboard` stops prefix matching from keeping **Overview** active on `/dashboard/settings`.

---

## `Link` vs `<a>` vs `useNavigate`

| Approach | Full Reload? | Keeps State? | Use Case |
| --- | --- | --- | --- |
| `<a href>` | Yes | No | External sites or file downloads |
| `<Link to>` | No | Yes | Standard in-app navigation |
| `<NavLink to>` | No | Yes | Menus/tabs needing active styling |
| `useNavigate()` | No | Yes | After side effects (submit, login) |

---

## Interview Takeaways

- **Why layout state persists:** Only `<Outlet />` children unmount on sibling transitions; ancestor layouts remain mounted.
- **Prefer `<Link>` over `onClick` + `navigate`:** Real `<a>` tags preserve middle-click, copy-URL, and screen-reader semantics.
- **Relative vs absolute `to`:** Inside `/dashboard`, `to="settings"` resolves to `/dashboard/settings`; `to="/settings"` resolves from root.
- **Production SPA hosting:** Configure fallback rewrites to serve `index.html` on deep links before JS boots.', 'markdown', 'Client-side routing with React Router (createBrowserRouter, RouterProvider, Routes/Route), nested layouts with Outlet and index routes, Link vs NavLink (isActive/end) vs native anchor vs useNavigate, and preserving shared layout state across transitions.', 'gfg_aligned', NOW(), 1),
('t-12-2', 'c-12-1', 'Dynamic Params (`useParams`), Query Strings (`useSearchParams`) & Navigation', 'Beginner', '## Overview

URLs carry shareable, bookmarkable state ([URL Anatomy & Query Strings](topic://t-1-4)). Storing IDs, filters, sorting, and pagination in the URL lets users refresh, share links, and navigate Back/Forward naturally. React Router provides `useParams`, `useSearchParams`, `useNavigate`, and `useLocation` to read and update that state.

---

## Path Params vs Query Params vs Location State

| Mechanism | Example | Survives Refresh? | Shareable? | Best For |
| --- | --- | --- | --- | --- |
| `useParams` | `/courses/react-101` | Yes | Yes | Resource IDs or slugs |
| `useSearchParams` | `/courses?q=hooks&page=2` | Yes | Yes | Filters, search, sort, paging |
| `location.state` | `navigate(''/login'', { state })` | History only | No | Transient hints (return path) |

---

## Reading & Updating URL State

```tsx
import { useLocation, useNavigate, useParams, useSearchParams } from ''react-router-dom'';

export function CourseCatalog() {
  const { category = ''all'' } = useParams<{ category: string }>();
  const [searchParams, setSearchParams] = useSearchParams();
  const navigate = useNavigate();
  const location = useLocation();

  const query = searchParams.get(''q'') ?? '''';
  const page = Number(searchParams.get(''page'') ?? ''1'');

  function updateSearch(nextQuery: string) {
    setSearchParams((prev) => {
      const next = new URLSearchParams(prev);
      if (nextQuery) next.set(''q'', nextQuery);
      else next.delete(''q'');
      next.set(''page'', ''1'');
      return next;
    }, { replace: true });
  }

  return (
    <section>
      <p>{category} ({location.pathname})</p>
      <input value={query} onChange={(e) => updateSearch(e.target.value)} />
      <button onClick={() => navigate(`/courses/${category}/featured`)}>Featured</button>
      <span>Page {page}</span>
    </section>
  );
}
```

### `push` vs `replace`

- **`replace: false` (default):** Pushes a new history entry—use for clicking links or page numbers.
- **`replace: true`:** Overwrites the current entry—ideal for live search filters and login redirects so **Back** skips stale keystrokes.

---

## Common Pitfalls

1. `useParams()` values are always `string | undefined`; parse and validate before treating as numbers.
2. Calling `setSearchParams({ q })` wipes unrelated keys. Clone `prev` with `new URLSearchParams(prev)` when changing one param.
3. Never put secrets, tokens, or emails in URLs—they leak into history, server logs, and `Referer` headers.

---

## Interview Takeaways

- **URL as single source of truth:** Derive `query` and `page` during render instead of mirroring them in `useState` + `useEffect` ([When NOT to Use `useEffect`](topic://t-11-12)).
- **Route ranking:** Static segments (`/users/new`) beat dynamic segments (`/users/:id`) automatically in React Router v6+.
- **`navigate(-1)` caution:** Prefer an explicit fallback route when a user might open a page directly from an external link.', 'markdown', 'URL as single source of truth using useParams for resource IDs, useSearchParams for filters/pagination/sort, useLocation state, useNavigate push vs replace history semantics, safe param cloning/parsing, and avoiding duplicated useState.', 'gfg_aligned', NOW(), 2),
('t-12-3', 'c-12-1', 'Protected Routes, Route Guards & 404 Fallback Pages', 'Intermediate', '## Overview

Protected screens (dashboards, billing, admin panels) must restrict unauthenticated or unauthorized users, while unknown URLs need a clear **404 fallback page**. In React Router, **route guards** wrap nested routes, inspect auth state, and render `<Outlet />` or redirect via `<Navigate />`.

> **Security Rule:** Client-side guards are UX only. Every protected API must enforce auth (`401`) and RBAC (`403`) on the backend ([Frontend, Backend & DB Boundaries](topic://t-1-13)).

---

## Guard Decision Flow

```text
Request: /admin/users
  -> auth.isLoading?  --> Spinner (prevents /login flash)
  -> !auth.user?      --> <Navigate to="/login" replace state={{ from: location }} />
  -> Role mismatch?   --> <Navigate to="/unauthorized" replace />
  -> Authorized       --> <Outlet />
```

---

## Protected Route & 404 Example

```tsx
import { Navigate, Outlet, Route, Routes, useLocation } from ''react-router-dom'';

type Role = ''student'' | ''admin'';

export function ProtectedRoute({ allowedRoles }: { allowedRoles?: Role[] }) {
  const { user, isLoading } = useAuth();
  const location = useLocation();

  if (isLoading) return <div role="status">Checking session...</div>;
  if (!user) return <Navigate to="/login" replace state={{ from: location }} />;
  if (allowedRoles && !allowedRoles.includes(user.role)) {
    return <Navigate to="/unauthorized" replace />;
  }
  return <Outlet />;
}

export function AppRoutes() {
  return (
    <Routes>
      <Route path="/login" element={<LoginPage />} />
      <Route element={<ProtectedRoute />}>
        <Route path="/dashboard" element={<DashboardPage />} />
      </Route>
      <Route element={<ProtectedRoute allowedRoles={[''admin'']} />}>
        <Route path="/admin" element={<AdminPage />} />
      </Route>
      <Route path="/unauthorized" element={<UnauthorizedPage />} />
      <Route path="*" element={<NotFoundPage />} />
    </Routes>
  );
}
```

After sign-in, redirect to `location.state?.from?.pathname ?? ''/dashboard''` with `{ replace: true }`. Restrict redirect targets to safe relative paths to prevent open-redirect bugs.

---

## Guard Strategies Compared

| Strategy | Behavior | Trade-Off |
| --- | --- | --- |
| `<Route element={<ProtectedRoute />}>` | Declarative `<Navigate replace />` | Clean grouping for nested routes |
| Data-router `loader` guard | Throws `redirect(''/login'')` | Blocks render/data fetch before mount |
| Wildcard `path="*"` | Renders `<NotFoundPage />` | Friendly recovery for unknown client paths |

---

## Interview Takeaways

- **Always pass `replace` on guard redirects:** Otherwise clicking Back from `/login` returns to `/dashboard` and immediately bounces back to `/login`.
- **Handle `isLoading` first:** Without a loading check, refreshing `/dashboard` flashes `/login` before the session check resolves.
- **SPA 404 status code:** `path="*"` catches client misses only; configure your server to rewrite routes to `index.html`, and remember pure CSR 404s still send HTTP `200`.', 'markdown', 'Auth and role-based route guard wrappers using Outlet and Navigate replace, loading-state handling to avoid login flicker, post-login redirect state sanitization, wildcard 404 fallback routes, SPA server rewrites, and backend authorization reminder.', 'gfg_aligned', NOW(), 3),
('t-12-4', 'c-12-2', 'Multi-Field Controlled Forms & Submission States', 'Beginner', '## Overview

A **controlled form** stores every field value in React state ([Controlled vs Uncontrolled Inputs](topic://t-11-9)). Grouping fields into one object and tracking explicit **submission lifecycle states** eliminates duplicate handlers, prevents double-submits, and keeps error feedback predictable.

---

## Submission Lifecycle

```text
idle --(submit)--> submitting --(2xx)--> success
  ^                    |
  +----(edit/retry)----+--(error)--> error (preserve user input!)
```

| State | Submit Button | Banner | Fields |
| --- | --- | --- | --- |
| `idle` | Enabled | Hidden | Editable |
| `submitting` | Disabled ("Saving...") | Cleared | Locked |
| `success` | Enabled / redirected | Confirmation | Reset |
| `error` | Enabled ("Retry") | `role="alert"` | Preserved |

---

## Multi-Field Controlled Form

```tsx
import { type ChangeEvent, type FormEvent, useState } from ''react'';

interface ProfileForm { fullName: string; email: string; newsletter: boolean }
type Status = ''idle'' | ''submitting'' | ''success'' | ''error'';

export function ProfileFormView() {
  const [values, setValues] = useState<ProfileForm>({ fullName: '''', email: '''', newsletter: false });
  const [touched, setTouched] = useState<{ email?: boolean }>({});
  const [status, setStatus] = useState<Status>(''idle'');
  const [error, setError] = useState<string | null>(null);

  function onChange(e: ChangeEvent<HTMLInputElement>) {
    const { name, type, value, checked } = e.target;
    setValues((prev) => ({ ...prev, [name]: type === ''checkbox'' ? checked : value }));
  }

  async function onSubmit(e: FormEvent) {
    e.preventDefault(); // Stop page reload (topic://t-8-8)
    if (status === ''submitting'') return;
    setStatus(''submitting'');
    setError(null);
    try {
      const res = await fetch(''/api/profile'', {
        method: ''PATCH'',
        headers: { ''Content-Type'': ''application/json'' },
        body: JSON.stringify(values),
      });
      if (!res.ok) throw new Error(''Save failed'');
      setStatus(''success'');
    } catch (err) {
      setError(err instanceof Error ? err.message : ''Unexpected error'');
      setStatus(''error'');
    }
  }

  const emailInvalid = touched.email && !values.email.includes(''@'');

  return (
    <form onSubmit={onSubmit} noValidate>
      <input name="fullName" value={values.fullName} onChange={onChange} placeholder="Name" />
      <input
        name="email"
        type="email"
        value={values.email}
        onChange={onChange}
        onBlur={() => setTouched({ email: true })}
      />
      {emailInvalid && <p>Enter a valid email.</p>}
      <input name="newsletter" type="checkbox" checked={values.newsletter} onChange={onChange} />
      {error && <p role="alert">{error}</p>}
      <button type="submit" disabled={status === ''submitting''}>
        {status === ''submitting'' ? ''Saving...'' : ''Save''}
      </button>
    </form>
  );
}
```

---

## Interview Takeaways

- **One handler scales cleanly:** Read `e.target.name`; branch on `type === ''checkbox''` for `checked`.
- **Prevent double submit:** Guard `status === ''submitting''` and disable the button against duplicate `POST`s.
- **Blur before nagging:** Show errors after `touched` or submit, preserve `values` on error, and validate server-side ([Native Validation](topic://t-3-13)).
- **Re-render cost:** Keystrokes re-render the form; scale with [`react-hook-form` + Zod](topic://t-12-5).', 'markdown', 'Consolidated multi-field controlled form state, generic change handler supporting checkboxes, idle/submitting/success/error lifecycle state machine, preventing double submissions, preserving user input on failure, and blur vs keystroke validation.', 'gfg_aligned', NOW(), 1),
('t-12-5', 'c-12-2', '`react-hook-form` + Schema Validation (`Zod` / `Yup`)', 'Intermediate', '## Overview

Manual `useState` forms trigger re-renders on every keystroke and duplicate validation logic. **`react-hook-form` (RHF)** binds inputs via **uncontrolled refs** (`register`) for minimal re-renders, while **Zod** (or Yup) defines runtime validation and TypeScript types from one shared schema.

---

## Manual State vs `react-hook-form` + `Zod`

| Aspect | Manual Controlled Form | `react-hook-form` + `Zod` |
| --- | --- | --- |
| Input model | Controlled (`useState`) | Uncontrolled (`ref` via `register`) |
| Keystroke re-renders | Whole form component | None (updates on error/submit changes) |
| Type safety | Separate interface + checks | Single schema (`z.infer<typeof schema>`) |
| Cross-field rules | Manual `if` logic | Declarative `.refine()` |
| Custom UI widgets | Direct props | `<Controller />` adapter |

---

## Signup Form Example

```tsx
import { useForm } from ''react-hook-form'';
import { zodResolver } from ''@hookform/resolvers/zod'';
import { z } from ''zod'';

const signupSchema = z
  .object({
    email: z.string().trim().email(''Enter a valid email''),
    password: z.string().min(8, ''Min 8 characters''),
    confirm: z.string(),
    age: z.coerce.number().int().min(13, ''Must be 13+''),
  })
  .refine((d) => d.password === d.confirm, {
    path: [''confirm''],
    message: ''Passwords must match'',
  });

type SignupInput = z.infer<typeof signupSchema>;

export function SignupForm({ onCreate }: { onCreate: (v: SignupInput) => Promise<void> }) {
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors, isSubmitting, isDirty },
  } = useForm<SignupInput>({
    resolver: zodResolver(signupSchema),
    mode: ''onBlur'',
    defaultValues: { email: '''', password: '''', confirm: '''', age: 18 },
  });

  async function onSubmit(data: SignupInput) {
    try {
      await onCreate(data);
    } catch {
      setError(''email'', { type: ''server'', message: ''Email already registered'' });
    }
  }

  return (
    <form onSubmit={handleSubmit(onSubmit)} noValidate>
      <input type="email" {...register(''email'')} />
      {errors.email && <span>{errors.email.message}</span>}
      <input type="password" {...register(''password'')} />
      {errors.password && <span>{errors.password.message}</span>}
      <input type="password" {...register(''confirm'')} />
      {errors.confirm && <span>{errors.confirm.message}</span>}
      <input type="number" {...register(''age'')} />
      {errors.age && <span>{errors.age.message}</span>}
      <button type="submit" disabled={isSubmitting || !isDirty}>Create</button>
    </form>
  );
}
```

---

## Zod vs Yup

| Criterion | Zod | Yup |
| --- | --- | --- |
| TypeScript inference | Native TS-first (`z.infer`) | Good (`InferType`), JS-first origin |
| Coercion & transforms | `z.coerce.number()`, `.transform()` | `.typeError()`, `.cast()` |

---

## Interview Takeaways

- **Why RHF avoids lag:** Inputs attach through DOM refs ([`useRef`](topic://t-11-13)), so typing avoids React reconciliation; prefer `useWatch` over `watch` to scope subscriptions.
- **Full-stack schema reuse:** Sharing one Zod schema between frontend and Express/Node API prevents contract drift.
- **Mapping server errors:** Use `setError(''field'', { type: ''server'', message })` for `409`/`422` API errors.
- **Read `formState` via destructuring:** RHF tracks subscribed flags through a Proxy, avoiding unnecessary re-renders.', 'markdown', 'Uncontrolled ref-based form performance with react-hook-form, Zod schema validation via zodResolver, inferred TypeScript types, cross-field .refine() rules, coercion, mapping server errors via setError, and Zod vs Yup comparison.', 'gfg_aligned', NOW(), 2),
('t-12-6', 'c-12-2', 'Accessible Inline Validation & Error Announcements', 'Intermediate', '## Overview

Red border styling alone fails screen-reader and keyboard users. **Accessible inline validation** combines semantic labels ([Form Structure](topic://t-3-11)), ARIA state links ([ARIA Roles & States](topic://t-3-16)), live announcements, and predictable focus management so everyone knows what failed and how to fix it.

---

## Core Accessibility Attributes

| Attribute | Purpose | Behavior |
| --- | --- | --- |
| `htmlFor` + `id` | Links `<label>` to `<input>` | Expands click area & names the control |
| `aria-invalid` | Marks invalid field state | `"true"` only while error is active |
| `aria-describedby` | Joins hint & error IDs | Space-separated IDs read after label |
| `aria-live="polite"` | Non-urgent announcements | Reads after current speech completes |
| `role="alert"` | Urgent failure message | Assertive announcement (submit errors) |
| `useId()` | Unique generated IDs | Collision-free across instances ([`useId`](topic://t-11-14)) |

---

## Accessible `TextField` Component

```tsx
import { useId } from ''react'';

interface TextFieldProps {
  label: string;
  name: string;
  type?: string;
  hint?: string;
  error?: string;
  required?: boolean;
}

export function TextField({ label, name, type = ''text'', hint, error, required }: TextFieldProps) {
  const inputId = useId();
  const hintId = `${inputId}-hint`;
  const errorId = `${inputId}-error`;
  const describedBy = [hint ? hintId : null, error ? errorId : null].filter(Boolean).join('' '');

  return (
    <div>
      <label htmlFor={inputId}>
        {label} {required && <span aria-hidden="true">*</span>}
      </label>
      <input
        id={inputId}
        name={name}
        type={type}
        required={required}
        aria-invalid={Boolean(error)}
        aria-describedby={describedBy || undefined}
      />
      {hint && <p id={hintId}>{hint}</p>}
      {error && <p id={errorId} role="alert" className="text-red-600">{error}</p>}
    </div>
  );
}
```

---

## Focus & Timing Flow

```text
Invalid submit
  -> 1. Set aria-invalid="true" on failing fields
  -> 2. Show accessible error summary (role="alert")
  -> 3. Move focus to summary or first invalid input
```

1. Never signal errors with **color alone**—always add clear text and icons (`aria-hidden="true"`).
2. Validate on blur or submit rather than flagging errors on the very first keystroke.
3. Never rely on `placeholder` text for labels or errors; it disappears once typing begins.

---

## Interview Takeaways

- **`role="alert"` vs `aria-live="polite"`:** Reserve `role="alert"` for urgent validation/submit errors; use `polite` for calm status text ("Username available").
- **Why `useId()` matters:** Hardcoded IDs like `id="email"` collide when two forms or modals mount together, breaking `aria-describedby`.
- **RHF focus default:** `react-hook-form` sets `shouldFocusError: true`, automatically focusing the first invalid input on failed submit.', 'markdown', 'Semantic label pairings with useId, aria-invalid and aria-describedby wiring, aria-live=''polite'' vs role=''alert'' announcements, focus management on invalid submit, error summaries, and avoiding color-only or placeholder-only validation cues.', 'gfg_aligned', NOW(), 3),
('t-12-7', 'c-12-3', 'Fetching with `fetch`/`axios`, Interceptors & Request Cancellation', 'Intermediate', '## Overview

Fetching data inside React components requires clean HTTP defaults, explicit error handling, auth headers, and **cancellation** to eliminate stale race conditions ([`fetch()` & `AbortController`](topic://t-8-16)). Both native `fetch` and **`axios`** work well—understanding where they differ prevents subtle bugs around `4xx`/`5xx` responses and request teardown.

---

## `fetch` vs `axios` Comparison

| Feature | Native `fetch` | `axios` |
| --- | --- | --- |
| Bundle size | 0 KB (built-in) | ~13 KB gzipped |
| Rejects on `4xx` / `5xx`? | **No** (must check `res.ok`) | **Yes** (throws `AxiosError`) |
| JSON parsing | Manual `await res.json()` | Automatic (`response.data`) |
| Request/response interceptors | Manual wrapper function | Built-in (`api.interceptors`) |
| Timeout & cancellation | `AbortSignal.timeout()` / `AbortController` | `timeout` option + `signal: controller.signal` |
| Cookies on cross-origin | `credentials: ''include''` | `withCredentials: true` |

---

## Axios Instance with Interceptors & Cancellation

```tsx
import axios from ''axios'';
import { useEffect, useState } from ''react'';

export const api = axios.create({
  baseURL: ''/api'',
  timeout: 10_000,
  withCredentials: true, // Send HttpOnly session cookies
});

api.interceptors.request.use((config) => {
  const token = getAccessToken(); // Kept in memory when possible
  if (token) config.headers.Authorization = `Bearer ${token}`;
  return config;
});

api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      // Trigger refresh-token queue or redirect to /login
      notifySessionExpired();
    }
    return Promise.reject(error);
  }
);

interface User {
  id: string;
  name: string;
}

export function UserSearch({ query }: { query: string }) {
  const [users, setUsers] = useState<User[]>([]);

  useEffect(() => {
    const controller = new AbortController();

    api
      .get<User[]>(''/users'', { params: { q: query }, signal: controller.signal })
      .then((res) => setUsers(res.data))
      .catch((err) => {
        if (axios.isCancel(err) || err.name === ''CanceledError'') return;
        console.error(''Search failed:'', err);
      });

    return () => controller.abort(); // Cancel stale in-flight request
  }, [query]);

  return <ul>{users.map((u) => <li key={u.id}>{u.name}</li>)}</ul>;
}
```

### Why Cancellation Prevents Race Conditions

```text
t=0ms   User types "re"    --> Request #1 starts (slow: 600ms)
t=150ms User types "react" --> Cleanup aborts #1; Request #2 starts (fast: 120ms)
t=270ms Request #2 resolves with "react" results
Without AbortController: Request #1 arrives at t=600ms and overwrites UI with stale "re" data!
```

---

## Interview Takeaways

- **`fetch` only rejects on network failures:** A `404` or `500` resolves with `res.ok === false` ([HTTP Status Codes](topic://t-1-7)). Always throw inside a shared `fetch` helper before parsing JSON.
- **Avoid double-firing bugs in Strict Mode:** React 18+ mounts effects twice in development; returning `() => controller.abort()` in [`useEffect` cleanup](topic://t-11-11) proves cancellation works properly.
- **Infinite 401 interceptor loop:** Guard refresh-token retry logic with a `_retry` flag so a failed `/auth/refresh` never re-triggers itself forever.
- **Server-state libraries first:** For caching, deduplication, and retries, prefer TanStack Query ([Server-State Caching](topic://t-12-9)) over raw `useEffect` fetches.', 'markdown', 'Native fetch vs axios trade-offs, handling non-2xx responses (res.ok vs AxiosError), reusable axios instances with auth request and 401 response interceptors, and AbortController cleanup to eliminate stale search race conditions.', 'gfg_aligned', NOW(), 1),
('t-12-8', 'c-12-3', 'Loading, Error, Empty & Optimistic UI States', 'Intermediate', '## Overview

Every asynchronous screen has **four distinct UI states**—not just a happy path. Ignoring loading, error, or empty states creates layout jumps, blank white screens, or misleading spinners. For fast interactions (liking a post, toggling a checkbox), **optimistic UI** updates the screen immediately and rolls back cleanly if the server rejects.

---

## The Four Data-View States

| State | Visual Representation | Accessibility Hint |
| --- | --- | --- |
| **Loading** | Skeleton layout matching final dimensions | `aria-busy="true"` / polite status |
| **Error** | Clear human message + **Retry** button | `role="alert"` |
| **Empty** | Friendly explanation + primary CTA ("Create first task") | Normal landmark text |
| **Success (Data)** | Rendered list/detail content | Standard semantic markup |

Using a **discriminated union** ([Type Narrowing](topic://t-10-5)) makes impossible states (like `isLoading: true` and `error` and `data` all showing simultaneously) unrepresentable in TypeScript:

```ts
type AsyncState<T> =
  | { status: ''loading'' }
  | { status: ''error''; message: string }
  | { status: ''success''; data: T };
```

---

## Optimistic Toggle with Rollback

```tsx
import { useState } from ''react'';

interface Task {
  id: string;
  title: string;
  done: boolean;
}

export function TaskRow({ initialTask }: { initialTask: Task }) {
  const [task, setTask] = useState<Task>(initialTask);
  const [error, setError] = useState<string | null>(null);

  async function toggleDone() {
    const previous = task;
    setError(null);
    setTask({ ...task, done: !task.done }); // 1. Update UI immediately

    try {
      const res = await fetch(`/api/tasks/${task.id}`, {
        method: ''PATCH'',
        headers: { ''Content-Type'': ''application/json'' },
        body: JSON.stringify({ done: !previous.done }),
      });
      if (!res.ok) throw new Error(''Update failed'');
      const saved: Task = await res.json();
      setTask(saved); // 2. Reconcile with authoritative server response
    } catch {
      setTask(previous); // 3. Roll back on failure
      setError(''Could not save change. Please retry.'');
    }
  }

  return (
    <div>
      <label>
        <input type="checkbox" checked={task.done} onChange={toggleDone} />
        {task.title}
      </label>
      {error && <span role="alert">{error}</span>}
    </div>
  );
}
```

### When to Use (vs Avoid) Optimistic UI

| Use Optimistic UI | Wait for Server Confirmation (Pessimistic) |
| --- | --- |
| Likes, bookmarks, task toggles | Payments & checkout charges |
| Reordering or archiving items | Account deletion / irreversible actions |
| Low-conflict comments or reactions | Inventory reservations / seat booking |

---

## Interview Takeaways

- **Empty is not Error:** An HTTP `200 OK` returning `[]` is a valid empty state with a helpful call-to-action—never show a red error banner or infinite spinner for `data.length === 0`.
- **Skeletons vs spinners:** Skeleton placeholders matching card/table geometry reduce Cumulative Layout Shift (CLS) and feel faster than centered spinners.
- **Avoid stale rollback snapshots:** In concurrent rapid clicks, read the latest state snapshot or cancel prior mutations (TanStack Query handles this via `onMutate` + `cancelQueries`).
- **Stale-while-revalidate:** During background refreshes, keep existing data visible and display a subtle progress indicator instead of wiping the screen back to a skeleton.', 'markdown', 'Modeling loading, error, empty, and success states with TypeScript discriminated unions, skeleton placeholders vs spinners, optimistic updates with immediate UI feedback and rollback on server error, and optimistic vs pessimistic criteria.', 'gfg_aligned', NOW(), 2),
('t-12-9', 'c-12-3', 'Server-State Caching with TanStack Query (`useQuery`, `useMutation`, Invalidation)', 'Intermediate', '## Overview

**Server state** (data owned by a backend API) is asynchronous, shared, and can go stale—very different from local UI state. **TanStack Query (React Query)** handles caching, request deduplication, retries, and background refetching declaratively, replacing brittle `useEffect` + `useState` fetches ([Fetching & Cancellation](topic://t-12-7)).

---

## Core API & Cache Lifecycle

| Concept | Role | Typical Default |
| --- | --- | --- |
| `queryKey` | Unique cache key array | `[''tasks'', { filter, page }]` |
| `queryFn` | Async fetcher (throws on error) | `({ signal }) => fetchTasks(signal)` |
| `staleTime` | Duration data stays **fresh** | `0` (often `30_000–60_000` ms) |
| `gcTime` | Idle cache retention before GC | `5 * 60_000` ms (5 min) |
| `useMutation` | Runs `POST`/`PATCH`/`DELETE` | `onSuccess` / `onError` / `onSettled` |
| `invalidateQueries` | Marks matching keys stale & refetches | Called after mutations |

```text
Mount -> Cache Miss -> Fetch (pending) -> Stored (fresh)
  -- staleTime elapsed --> stale (refetches on focus/remount)
  -- no observers      --> gcTime timer -> Garbage collected
```

---

## `useQuery`, `useMutation` & Invalidation

```tsx
import { useMutation, useQuery, useQueryClient } from ''@tanstack/react-query'';

interface Task { id: string; title: string }
const taskKeys = {
  all: [''tasks''] as const,
  list: (filter: string) => [''tasks'', { filter }] as const,
};

export function TasksPanel({ filter }: { filter: string }) {
  const queryClient = useQueryClient();

  const { data: tasks = [], isPending, isError, refetch } = useQuery({
    queryKey: taskKeys.list(filter),
    queryFn: async ({ signal }): Promise<Task[]> => {
      const res = await fetch(`/api/tasks?filter=${encodeURIComponent(filter)}`, { signal });
      if (!res.ok) throw new Error(''Load failed'');
      return res.json();
    },
    staleTime: 30_000,
  });

  const addTask = useMutation({
    mutationFn: async (title: string) => {
      const res = await fetch(''/api/tasks'', {
        method: ''POST'',
        headers: { ''Content-Type'': ''application/json'' },
        body: JSON.stringify({ title }),
      });
      if (!res.ok) throw new Error(''Create failed'');
      return res.json();
    },
    onSuccess: () => queryClient.invalidateQueries({ queryKey: taskKeys.all }),
  });

  if (isPending) return <p>Loading...</p>;
  if (isError) return <button onClick={() => refetch()}>Retry</button>;

  return (
    <div>
      <button onClick={() => addTask.mutate(''New task'')} disabled={addTask.isPending}>Add</button>
      <ul>{tasks.map((t) => <li key={t.id}>{t.title}</li>)}</ul>
    </div>
  );
}
```

---

## Interview Takeaways

- **`staleTime` vs `gcTime`:** `staleTime` controls *when data refetches*; `gcTime` (formerly `cacheTime`) controls *when unused cache entries are deleted*.
- **Automatic deduplication:** Multiple components sharing `[''me'']` trigger **one** HTTP request and read the same cached result.
- **Deterministic query keys:** Include every variable referenced inside `queryFn`, just like a [`useEffect` dependency array](topic://t-11-11).
- **Optimistic mutations:** Combine `onMutate` (`cancelQueries` + snapshot + `setQueryData`), `onError` (rollback), and `onSettled` (`invalidateQueries`).', 'markdown', 'Managing async server state with TanStack Query: query keys and deduplication, staleTime vs gcTime lifecycle, AbortSignal forwarding, mutations with useMutation, cache invalidation via invalidateQueries, and optimistic mutation hooks.', 'gfg_aligned', NOW(), 3),
('t-12-10', 'c-12-4', 'Prop Drilling vs Context API (`createContext`, `useContext` & Re-Render Pitfalls)', 'Intermediate', '## Overview

Passing props through intermediate components that never use them is **prop drilling**. React''s **Context API** (`createContext` + `useContext`) broadcasts low-frequency globals—theme, locale, auth user—to any descendant.

However, Context is **not** a high-frequency state manager: whenever a Provider''s `value` reference changes, **every** consumer re-renders, even if the slice it uses did not change.

---

## Comparison: Props vs Composition vs Context

| Approach | Best For | Re-Render Scope | Drawback |
| --- | --- | --- | --- |
| Direct props | 1–2 levels deep | Receiving children only | Verbose past 3+ layers |
| Composition (`children`) | Passing leaf UI via layouts ([Props & `children`](topic://t-11-6)) | Minimal | Slightly restructures JSX |
| Context API | Low-frequency globals (theme, auth, i18n) | **All** consumers of Context | No built-in selector support |

---

## Typed Split-Context Pattern

```tsx
import { createContext, type ReactNode, useCallback, useContext, useState } from ''react'';

type Theme = ''light'' | ''dark'';
const ThemeStateCtx = createContext<Theme | undefined>(undefined);
const ThemeToggleCtx = createContext<(() => void) | undefined>(undefined);

export function ThemeProvider({ children }: { children: ReactNode }) {
  const [theme, setTheme] = useState<Theme>(''light'');
  const toggleTheme = useCallback(() => {
    setTheme((prev) => (prev === ''light'' ? ''dark'' : ''light''));
  }, []);

  return (
    <ThemeStateCtx.Provider value={theme}>
      <ThemeToggleCtx.Provider value={toggleTheme}>
        {children}
      </ThemeToggleCtx.Provider>
    </ThemeStateCtx.Provider>
  );
}

export function useTheme() {
  const ctx = useContext(ThemeStateCtx);
  if (ctx === undefined) throw new Error(''useTheme requires ThemeProvider'');
  return ctx;
}

export function useToggleTheme() {
  const ctx = useContext(ThemeToggleCtx);
  if (ctx === undefined) throw new Error(''useToggleTheme requires ThemeProvider'');
  return ctx;
}
```

### Key Re-Render Pitfalls

1. **Inline object `value`:** `value={{ user, logout }}` allocates a new object each render, forcing every consumer to re-render—wrap object values in `useMemo` ([Memoization Hooks](topic://t-14-2)).
2. **Monolithic "God Context":** Putting theme, cart, and notifications in one Provider couples unrelated components.
3. **Mixing state & actions:** Splitting state and dispatch contexts keeps action-only buttons from re-rendering when state flips.

---

## Interview Takeaways

- **Prefer composition before Context:** Passing JSX via `children` solves many prop-drilling cases with zero global coupling.
- **Guard custom hooks:** Throwing on `undefined` catches missing Providers early and narrows TypeScript return types cleanly.
- **When to upgrade:** For frequent updates or selective subscriptions, use [Zustand](topic://t-12-12) or [Redux Toolkit](topic://t-12-11).', 'markdown', 'Comparing prop drilling, component composition, and Context API; safe typed custom hooks with undefined guards; splitting state and dispatch contexts; memoizing Provider values; and avoiding monolithic God Context re-renders.', 'gfg_aligned', NOW(), 1),
('t-12-11', 'c-12-4', 'Redux Toolkit (Store, Slices, Reducers, Async Thunks & Selectors)', 'Intermediate', '## Overview

**Redux Toolkit (RTK)** is the standard way to write Redux. It strips away legacy boilerplate (manual action types, switch reducers, manual spreads) while preserving a **single predictable store**, strict state transitions, DevTools time travel, and selector-based subscriptions.

---

## RTK Data Flow & Primitives

```text
Component --dispatch(action/thunk)--> Middleware -> Slice Reducer (Immer)
    ^                                                      |
    +--- useAppSelector(selectFn) <--- Updated Store <-----+
```

| Primitive | Purpose |
| --- | --- |
| `configureStore` | Creates store with DevTools, Thunk, and serializability checks |
| `createSlice` | Combines state, reducers, and auto-generated action creators |
| `createAsyncThunk` | Emits `pending` / `fulfilled` / `rejected` lifecycle actions |
| `useSelector` | Subscribes to a slice; re-renders only if reference changes |
| `createSelector` | Memoizes derived data (Reselect) to stop wasted re-renders |

---

## Slice, Thunk & Typed Hooks

```tsx
import { configureStore, createAsyncThunk, createSelector, createSlice, type PayloadAction } from ''@reduxjs/toolkit'';
import { type TypedUseSelectorHook, useDispatch, useSelector } from ''react-redux'';

interface CartItem { id: string; price: number; qty: number }
interface CartState { items: CartItem[]; status: ''idle'' | ''loading'' | ''failed'' }

export const syncCart = createAsyncThunk(''cart/sync'', async (items: CartItem[]) => {
  const res = await fetch(''/api/cart'', {
    method: ''PUT'',
    headers: { ''Content-Type'': ''application/json'' },
    body: JSON.stringify(items),
  });
  if (!res.ok) throw new Error(''Sync failed'');
  return (await res.json()) as CartItem[];
});

const cartSlice = createSlice({
  name: ''cart'',
  initialState: { items: [], status: ''idle'' } as CartState,
  reducers: {
    itemAdded(state, action: PayloadAction<CartItem>) {
      const hit = state.items.find((i) => i.id === action.payload.id);
      if (hit) hit.qty += action.payload.qty; // Safe via Immer
      else state.items.push(action.payload);
    },
  },
  extraReducers: (builder) => {
    builder
      .addCase(syncCart.pending, (s) => { s.status = ''loading''; })
      .addCase(syncCart.fulfilled, (s, a) => { s.status = ''idle''; s.items = a.payload; })
      .addCase(syncCart.rejected, (s) => { s.status = ''failed''; });
  },
});

export const { itemAdded } = cartSlice.actions;
export const store = configureStore({ reducer: { cart: cartSlice.reducer } });
export type RootState = ReturnType<typeof store.getState>;
export type AppDispatch = typeof store.dispatch;
export const useAppDispatch: () => AppDispatch = useDispatch;
export const useAppSelector: TypedUseSelectorHook<RootState> = useSelector;

export const selectCartTotal = createSelector(
  (s: RootState) => s.cart.items,
  (items) => items.reduce((sum, i) => sum + i.price * i.qty, 0)
);
```

---

## Interview Takeaways

- **How Immer works:** RTK wraps reducers in **Immer** to turn draft writes into immutable updates. Never mutate *and* return a new object in the same case.
- **Selector stability:** Returning a new `.filter()`/`.map()` array from `useSelector` forces re-renders every dispatch—memoize with `createSelector`.
- **API caching:** Use RTK Query or [TanStack Query](topic://t-12-9) for cached GET data instead of manual thunks.
- **Serializability:** Keep Promises, `Date`, functions, and DOM nodes out of the store.', 'markdown', 'Unidirectional RTK data flow with configureStore, createSlice powered by Immer immutable drafts, createAsyncThunk lifecycle extraReducers, typed useAppDispatch/useAppSelector hooks, memoized createSelector, and serializability rules.', 'gfg_aligned', NOW(), 2),
('t-12-12', 'c-12-4', 'Zustand Overview & Choosing Local vs Server vs Global State', 'Intermediate', '## Overview

**Zustand** is a tiny (~1 KB), hook-first global state manager requiring zero `<Provider>` wrappers. You define state and actions in one `create()` hook, and components subscribe via selectors so only affected slices re-render. Equally critical is picking the **right home** for each type of state.

---

## Typed Zustand Store

```tsx
import { create } from ''zustand'';
import { persist } from ''zustand/middleware'';

interface UIStore {
  sidebarOpen: boolean;
  recentIds: string[];
  toggleSidebar: () => void;
  addRecent: (id: string) => void;
}

export const useUIStore = create<UIStore>()(
  persist(
    (set) => ({
      sidebarOpen: true,
      recentIds: [],
      toggleSidebar: () => set((s) => ({ sidebarOpen: !s.sidebarOpen })),
      addRecent: (id) =>
        set((s) => ({
          recentIds: [id, ...s.recentIds.filter((x) => x !== id)].slice(0, 5),
        })),
    }),
    { name: ''buildora-ui-store'' }
  )
);

export function SidebarToggle() {
  const open = useUIStore((s) => s.sidebarOpen);
  const toggle = useUIStore((s) => s.toggleSidebar);
  return <button onClick={toggle} aria-expanded={open}>{open ? ''Hide'' : ''Show''}</button>;
}
```

Note the curried `create<UIStore>()(...)` call—required in TypeScript when combining explicit types with middleware like `persist`.

---

## Local vs URL vs Server vs Global State

| Category | Examples | Best Tool |
| --- | --- | --- |
| **Local UI** | Modal open, hover, accordion | `useState` / `useReducer` ([`useState`](topic://t-11-8)) |
| **URL state** | Filters, active tab, page | `useSearchParams` ([Query Params](topic://t-12-2)) |
| **Server state** | User profile, lists, orders | [TanStack Query](topic://t-12-9) / RTK Query |
| **Low-freq config** | Theme, locale, auth info | [Context API](topic://t-12-10) |
| **Shared client state** | Draft cart, wizard, layout | **Zustand** or [Redux Toolkit](topic://t-12-11) |

---

## Context vs Zustand vs Redux Toolkit

| Factor | Context API | Zustand | Redux Toolkit |
| --- | --- | --- | --- |
| Boilerplate | Low | **Minimal** | Moderate |
| `<Provider>` needed? | Yes | **No** | Yes |
| Built-in selectors | No | **Yes** | Yes |
| Ecosystem & middleware | Manual | `persist`, `devtools` | Full built-in suite |

---

## Interview Takeaways

- **Never select the whole store:** `useUIStore()` subscribes to every field; always pass a selector like `(s) => s.sidebarOpen`.
- **Selecting multiple fields:** Wrap object selectors `(s) => ({ a: s.a, b: s.b })` with `useShallow` so new object references do not cause extra re-renders.
- **Interview heuristic:** Start local (`useState`), move shareable filters to the URL, manage API data with TanStack Query, and add Zustand/RTK only for truly shared client state.', 'markdown', 'Provider-free typed Zustand stores with persist middleware and fine-grained selectors (plus useShallow), comparison matrix of Context vs Zustand vs Redux Toolkit, and framework for assigning local, URL, server, config, and shared client state.', 'gfg_aligned', NOW(), 3),
('t-13-1', 'c-13-1', 'Installing & Configuring Tailwind CSS in a React + Vite Project', 'Beginner', '## Overview

**Tailwind CSS** is a utility-first CSS framework that composes styles directly inside markup via single-purpose classes (`flex`, `px-4`, `text-sm`, `rounded-lg`). Rather than shipping a giant stylesheet, Tailwind scans your source files at build time and emits **only the CSS classes you actually use**—keeping production CSS bundles tiny and predictable.

```text
React/TSX source files -> Tailwind scanner (class detection) -> Generated CSS (used utilities only) -> Vite bundle
```

---

## Installing Tailwind CSS v4 with React + Vite

Tailwind v4 integrates directly as a Vite plugin (`@tailwindcss/vite`), removing the old PostCSS boilerplate and `tailwind.config.js` requirement for most projects.

```bash
npm install tailwindcss @tailwindcss/vite
```

```ts
// vite.config.ts
import { defineConfig } from ''vite'';
import react from ''@vitejs/plugin-react'';
import tailwindcss from ''@tailwindcss/vite'';

export default defineConfig({
  plugins: [react(), tailwindcss()],
});
```

```css
/* src/index.css */
@import "tailwindcss";
```

Import `./index.css` once in `src/main.tsx`. From there, utility classes work everywhere inside your [Vite React project](topic://t-11-2).

---

## Tailwind v4 vs v3 Setup Comparison

| Aspect | Tailwind v4 (Current) | Tailwind v3 (Legacy) |
| --- | --- | --- |
| Vite integration | `@tailwindcss/vite` plugin | PostCSS + `autoprefixer` |
| CSS entry point | `@import "tailwindcss";` | `@tailwind base; @tailwind components; @tailwind utilities;` |
| Design tokens | CSS-first `@theme { ... }` block | JS object in `tailwind.config.js` |
| Source scanning | Automatic (respects `.gitignore`) | Manual `content: [''./src/**/*.{ts,tsx}'']` |
| Custom `@source` | `@source "../packages/ui";` when needed | Add extra globs to `content` array |

---

## Why Dynamic Class Concatenation Breaks

Tailwind extracts classes via **static text analysis**—it does not execute JavaScript. Never construct partial class names dynamically:

```tsx
// BAD: Tailwind cannot detect `bg-red-500` or `bg-green-500` statically
const badClass = `bg-${color}-500`;

// GOOD: Map props to complete, statically analyzable class strings
const toneClasses: Record<''success'' | ''danger'', string> = {
  success: ''bg-emerald-600 text-white'',
  danger: ''bg-rose-600 text-white'',
};

export function StatusBadge({ tone, label }: { tone: ''success'' | ''danger''; label: string }) {
  return <span className={`inline-flex rounded-full px-2.5 py-0.5 text-xs ${toneClasses[tone]}`}>{label}</span>;
}
```

---

## Preflight & Cascade Layers

`@import "tailwindcss";` automatically wraps output in CSS `@layer` buckets (`theme`, `base`, `components`, `utilities`), preventing specificity wars (see [Cascade & Specificity](topic://t-5-3)). **Preflight** resets default margins, borders, and button styles for cross-browser consistency; custom base tweaks belong inside `@layer base { ... }`.

---

## Interview Takeaways

- **Why Tailwind bundles stay small:** Only classes detected as complete tokens in scanned source files are emitted (often under 15–30 KB gzipped in production).
- **Static scanning rule:** Always write full utility class names in maps or objects instead of template-string interpolation (`bg-${name}-500`).
- **v4 mental model:** Configuration moved from JS (`tailwind.config.js`) to CSS (`@import "tailwindcss"` + `@theme`), making tokens standard CSS custom properties.', 'markdown', 'Utility-first CSS model, installing Tailwind CSS v4 with @tailwindcss/vite, v4 vs v3 config comparison, static class scanning rules (avoiding dynamic interpolation), Preflight reset, and CSS @layer isolation.', 'gfg_aligned', NOW(), 1),
('t-13-2', 'c-13-1', 'Spacing, Sizing, Typography, Colors & Border/Shadow Utilities', 'Beginner', '## Overview

Tailwind replaces ad-hoc pixel values with a constrained **design scale** for spacing, sizing, typography, colors, borders, and elevation. Using tokens enforces visual rhythm and removes magic numbers (building on the [CSS Box Model](topic://t-5-5) and [CSS Units](topic://t-5-7)).

---

## Core Utility Families

| Category | Examples | Intent |
| --- | --- | --- |
| Spacing (`p`, `m`, `gap`) | `p-4`, `px-6`, `mt-3`, `space-y-4` | `1 unit = 0.25rem` (`4px`); `p-4` = `16px` |
| Sizing (`w`, `h`, `size`) | `w-full`, `max-w-md`, `min-h-dvh`, `size-10` | `size-10` sets width & height to `2.5rem` |
| Typography | `text-sm`, `font-semibold`, `leading-6`, `tracking-tight` | Size, weight, line height & letter spacing |
| Colors & Opacity | `bg-slate-900`, `text-emerald-400/90` | Shades `50`–`950` + `/alpha` opacity |
| Borders & Radii | `border`, `border-b`, `rounded-lg`, `rounded-full` | Hairline dividers, pill corners, circles |
| Elevation & Ring | `shadow-sm`, `shadow-lg`, `ring-2 ring-indigo-500/40` | Drop shadows & layout-safe focus rings |

### Practical Shorthands
- **Logical spacing:** Prefer `ps-`/`pe-` and `ms-`/`me-` over `pl-`/`pr-` so RTL layouts mirror automatically.
- **Viewport height:** `min-h-dvh` avoids mobile cutoff bugs caused by `100vh` when browser bars collapse.
- **Text clamping:** `truncate` (single-line ellipsis) vs `line-clamp-2` (multi-line ellipsis).

---

## Practical Component Example

```tsx
interface MetricCardProps {
  label: string;
  value: string;
  delta: string;
}

export function MetricCard({ label, value, delta }: MetricCardProps) {
  return (
    <article className="w-full max-w-sm rounded-xl border border-slate-200 bg-white p-5 shadow-sm">
      <p className="text-xs font-medium uppercase tracking-wider text-slate-500">{label}</p>
      <div className="mt-2 flex items-baseline justify-between gap-3">
        <span className="text-3xl font-bold tracking-tight text-slate-900 tabular-nums">
          {value}
        </span>
        <span className="rounded-full bg-emerald-50 px-2.5 py-0.5 text-xs font-semibold text-emerald-700">
          {delta}
        </span>
      </div>
    </article>
  );
}
```

`tabular-nums` gives every digit equal width so live counters and tables never jitter horizontally when values update.

---

## `border` vs `ring` vs `outline`

| Utility | Changes Box Size? | Respects `rounded-*`? | Best For |
| --- | --- | --- | --- |
| `border` | Yes (`border-box`) | Yes | Structural card & input edges |
| `ring-*` | No (`box-shadow`) | Yes | Selection & focus indicators |
| `outline-*` | No | Yes | Accessible `:focus-visible` rings |

---

## Interview Takeaways

- **Spacing math:** Know Tailwind''s `0.25rem` (`4px`) base unit (`p-4` = `16px`, `gap-6` = `24px`); prefer `gap-*` in Flex/Grid over `space-y-*` margins.
- **Logical utilities:** `ps-`/`pe-` future-proof layouts for RTL locales.
- **Mobile viewport tip:** Use `min-h-dvh` instead of `h-screen` on mobile screens.', 'markdown', 'Tailwind 0.25rem spacing scale, logical spacing utilities, sizing with min-h-dvh and size-*, typography with tabular-nums and line-clamp, opacity modifiers, and border vs ring vs outline trade-offs.', 'gfg_aligned', NOW(), 2),
('t-13-3', 'c-13-1', 'Responsive Prefixes (`sm:`, `md:`, `lg:`, `xl:`) & State Variants (`hover:`, `focus-visible:`, `group-hover:`)', 'Beginner', '## Overview

Tailwind encodes **mobile-first responsive rules** and **interactive states** using colon-separated prefixes (**variants**). Variants compose freely—e.g. `md:hover:bg-indigo-700` applies only on medium+ screens while hovering.

---

## Mobile-First Breakpoints

Unprefixed classes apply at **all** widths. Prefixed classes emit `min-width` media queries that cascade upward (see [Mobile-First Breakpoint Strategy](topic://t-5-18)):

| Prefix | Min Width | Typical Target |
| --- | --- | --- |
| *(none)* | `0px` | Small phones (base styles) |
| `sm:` | `640px` | Large phones / landscape |
| `md:` | `768px` | Tablets |
| `lg:` | `1024px` | Laptops |
| `xl:` | `1280px` | Desktops |
| `2xl:` | `1536px` | Wide monitors |

**Common mistake:** `sm:flex` does *not* mean "mobile only"—it means "`flex` at `640px` and up." Stack on mobile and switch to row on tablet+ with `flex flex-col md:flex-row`.

---

## Key State & Relational Variants

| Variant | Triggers When | Use Case |
| --- | --- | --- |
| `hover:` / `active:` | Pointer hovers / presses | Color shift & press feedback |
| `focus-visible:` | Keyboard focus lands | Clean [focus rings](topic://t-5-22) without click outlines |
| `disabled:` | Control is disabled | Muted opacity + `cursor-not-allowed` |
| `group-hover:` | Ancestor `.group` hovered | Highlight card icon/arrow on card hover |
| `peer-checked:` / `peer-invalid:` | Preceding sibling `.peer` matches | Toggle UI or inline error text |
| `aria-expanded:` / `data-[state=open]:` | ARIA/data attribute matches | Menus, accordions, dialogs |
| `motion-safe:` / `motion-reduce:` | OS motion preference | Accessible animations |

---

## Practical TSX Example (`group` & `focus-visible`)

```tsx
export function CourseCard({ title, summary }: { title: string; summary: string }) {
  return (
    <a
      href="#lesson"
      className="group block rounded-xl border border-slate-200 bg-white p-4 transition hover:border-indigo-400 hover:shadow-md focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500 focus-visible:ring-offset-2 sm:p-6"
    >
      <div className="flex flex-col gap-2 sm:flex-row sm:items-center sm:justify-between">
        <h3 className="text-base font-semibold text-slate-900 group-hover:text-indigo-700 lg:text-lg">
          {title}
        </h3>
        <span className="text-sm font-medium text-indigo-600 transition-transform motion-safe:group-hover:translate-x-1">
          Open -&gt;
        </span>
      </div>
      <p className="mt-2 text-sm text-slate-600">{summary}</p>
    </a>
  );
}
```

### Container Queries (`@container`)
In Tailwind v4, wrap a parent with `@container` and style children with `@md:flex-row` so widgets adapt to their **parent panel width** rather than the viewport (see [Media vs Container Queries](topic://t-5-19)).

---

## Interview Takeaways

- **Mobile-first cascade:** Every breakpoint prefix (`sm:`, `md:`, `lg:`) is a `min-width` query—never `max-width`.
- **`focus-visible:` over `focus:`:** Keeps keyboard navigation clear without noisy rings on mouse clicks.
- **`group` vs `peer`:** `group-*` targets an **ancestor**; `peer-*` targets a **preceding sibling** via `~`.', 'markdown', 'Mobile-first min-width breakpoints, interactive and accessibility variants (hover, active, focus-visible, disabled, group-hover, peer-*, aria-*, motion-safe), and Tailwind v4 @container queries.', 'gfg_aligned', NOW(), 3),
('t-13-4', 'c-13-2', 'Flexbox & Grid Layouts with Tailwind Utilities', 'Beginner', '## Overview

Tailwind maps [Flexbox](topic://t-5-12) and [CSS Grid](topic://t-5-15) to concise utilities so you can build navbars, split views, dashboards, and responsive card matrices right inside TSX without jumping between files.

---

## Flexbox vs Grid in Tailwind

| Layout Goal | Choice | Typical Utilities |
| --- | --- | --- |
| 1D row/column (navbar, toolbar) | **Flexbox** | `flex items-center justify-between gap-3` |
| Equal card matrix | **CSS Grid** | `grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3` |
| Auto-wrapping grid (no breakpoints) | **Auto-fit** | `grid grid-cols-[repeat(auto-fit,minmax(240px,1fr))] gap-4` |
| Center one item both axes | **Grid** | `grid place-items-center min-h-dvh` |
| Sidebar + main content shell | **CSS Grid** | `grid grid-cols-1 lg:grid-cols-[260px_minmax(0,1fr)]` |

---

## Core Layout Patterns in TSX

### 1. Responsive Navbar (Flexbox)

```tsx
export function Navbar() {
  return (
    <header className="sticky top-0 z-30 border-b border-slate-200 bg-white/90 backdrop-blur">
      <div className="mx-auto flex max-w-6xl items-center justify-between gap-4 px-4 py-3">
        <a href="/" className="shrink-0 text-lg font-bold text-slate-900">Buildora</a>
        <nav aria-label="Primary" className="hidden items-center gap-6 text-sm md:flex">
          <a href="#roadmap" className="text-slate-600 hover:text-slate-900">Roadmap</a>
          <a href="#projects" className="text-slate-600 hover:text-slate-900">Projects</a>
        </nav>
        <button className="shrink-0 rounded-lg bg-indigo-600 px-3.5 py-2 text-sm font-medium text-white">
          Sign in
        </button>
      </div>
    </header>
  );
}
```

### 2. Bento Grid (CSS Grid)

```tsx
export function DashboardGrid({ children }: { children: React.ReactNode }) {
  return (
    <section className="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">
      <div className="rounded-xl border border-slate-200 bg-white p-5 md:col-span-2">
        Primary Trend Chart
      </div>
      <div className="rounded-xl border border-slate-200 bg-white p-5">KPI 1</div>
      <div className="rounded-xl border border-slate-200 bg-white p-5">KPI 2</div>
      {children}
    </section>
  );
}
```

---

## Fixing Overflow with `min-w-0` & `shrink-0`

Flex and Grid items default to `min-width: auto`, refusing to shrink below their longest unbreakable child (like a URL):
- Add **`min-w-0`** on flex/grid children holding `truncate` text or `overflow-x-auto` tables.
- Add **`shrink-0`** on avatars, icons, and buttons so long sibling titles never squish them.

```tsx
<div className="flex items-center gap-3">
  <img src="/avatar.png" alt="User" className="size-10 shrink-0 rounded-full object-cover" />
  <div className="min-w-0 flex-1">
    <p className="truncate font-medium text-slate-900">Long display name truncates cleanly</p>
  </div>
</div>
```

---

## Interview Takeaways

- **Flex for 1D, Grid for 2D:** Combine both—Grid for the page shell, Flexbox inside headers and card rows.
- **`min-w-0` saves broken truncation:** In CSS Grid, `1fr` behaves like `minmax(auto, 1fr)`; use `minmax(0, 1fr)` or `min-w-0` to prevent overflow.
- **`gap-*` beats margins:** Adds spacing strictly *between* siblings with zero outer margin drift.', 'markdown', 'Choosing Flexbox vs CSS Grid, responsive navbar and bento dashboard grid patterns, auto-fit responsive tracks, gap over child margins, and preventing overflow bugs with min-w-0 and shrink-0.', 'gfg_aligned', NOW(), 1),
('t-13-5', 'c-13-2', 'Dark/Light Theming via CSS Variables & `@theme` Tokens', 'Intermediate', '## Overview

Production apps should avoid repeating raw pairs like `bg-white dark:bg-slate-900` across hundreds of components. Instead, define **semantic design tokens** via CSS custom properties and Tailwind v4''s `@theme` directive (building on [CSS Custom Properties & Theming](topic://t-5-20)).

---

## Semantic Tokens with `@theme inline`

```css
/* src/index.css */
@import "tailwindcss";
@custom-variant dark (&:where([data-theme="dark"], [data-theme="dark"] *));

:root {
  --surface: #ffffff;
  --surface-muted: #f8fafc;
  --foreground: #0f172a;
  --muted-foreground: #475569;
  --border: #e2e8f0;
  --primary: #4f46e5;
}

[data-theme="dark"] {
  --surface: #0b1120;
  --surface-muted: #111827;
  --foreground: #f1f5f9;
  --muted-foreground: #94a3b8;
  --border: #1e293b;
  --primary: #818cf8;
}

@theme inline {
  --color-surface: var(--surface);
  --color-surface-muted: var(--surface-muted);
  --color-foreground: var(--foreground);
  --color-muted: var(--muted-foreground);
  --color-border: var(--border);
  --color-primary: var(--primary);
}
```

Classes like `bg-surface`, `text-foreground`, and `border-border` switch automatically when `data-theme="dark"` toggles on `<html>`—no duplicated `dark:` utilities everywhere.

---

## OS-Driven vs Manual Dark Mode

| Strategy | Trigger | Pros | Trade-off |
| --- | --- | --- | --- |
| Media (default) | `prefers-color-scheme: dark` | Zero JS, follows OS | Users can''t override in-app |
| Attribute (`@custom-variant`) | `<html data-theme="dark">` | Manual toggle + `localStorage` | Needs tiny head script to prevent flash |

---

## Flash-Free Theme Toggle in React

```tsx
import { useEffect, useState } from ''react'';

type Theme = ''light'' | ''dark'';

export function ThemeToggle() {
  const [theme, setTheme] = useState<Theme>(() => {
    const saved = localStorage.getItem(''theme'');
    if (saved === ''light'' || saved === ''dark'') return saved;
    return window.matchMedia(''(prefers-color-scheme: dark)'').matches ? ''dark'' : ''light'';
  });

  useEffect(() => {
    document.documentElement.setAttribute(''data-theme'', theme);
    localStorage.setItem(''theme'', theme);
  }, [theme]);

  return (
    <button
      type="button"
      onClick={() => setTheme((prev) => (prev === ''dark'' ? ''light'' : ''dark''))}
      aria-label={`Switch to ${theme === ''dark'' ? ''light'' : ''dark''} mode`}
      className="rounded-lg border border-border bg-surface-muted px-3 py-1.5 text-sm font-medium text-foreground"
    >
      {theme === ''dark'' ? ''Light mode'' : ''Dark mode''}
    </button>
  );
}
```

To avoid a brief light-mode flash (FOUC), apply the saved `data-theme` attribute in a tiny synchronous `<script>` inside `index.html` before React mounts.

---

## Interview Takeaways

- **Semantic tokens beat palette classes:** Rebranding or adding themes happens in one CSS block instead of editing every component.
- **`@theme inline`:** Preserves dynamic runtime CSS variables instead of compiling static hex values.
- **Prevent theme flash:** Hydrate `data-theme` synchronously in `index.html` before first paint rather than waiting for `useEffect`.', 'markdown', 'Semantic CSS variable tokens mapped via Tailwind v4 @theme inline, @custom-variant dark attribute switching, media vs manual toggle trade-offs, flash-free theme hydration, and React ThemeToggle component.', 'gfg_aligned', NOW(), 2),
('t-13-6', 'c-13-2', 'Arbitrary Values, Conditional Helpers (`clsx`/`cn`) & Reusable UI Primitives', 'Intermediate', '## Overview

Production design systems combine three tools on top of Tailwind utilities: **arbitrary values** for rare one-off measurements, a **class-merging helper (`cn`)** to resolve conflicting overrides safely, and **typed UI primitives** (`Button`, `Badge`, `Input`).

---

## Arbitrary Values

Bracket syntax generates a one-off utility directly:
- `w-[340px]` — fixed drawer width outside the scale
- `grid-cols-[240px_1fr]` — underscore represents spaces
- `data-[state=open]:animate-fade-in` — attribute-driven variant

**Rule of thumb:** If an arbitrary value repeats more than twice, promote it to a semantic `@theme` token ([Theming & Tokens](topic://t-13-5)).

---

## Why `clsx` + `tailwind-merge` (`cn`) Matters

Passing `className="px-8 bg-rose-600"` to a `<Button>` whose default is `px-4 bg-indigo-600`:

| Approach | Output String | CSS Winner |
| --- | --- | --- |
| Template string | `px-4 bg-indigo-600 px-8 bg-rose-600` | **Unpredictable** (stylesheet order wins!) |
| `clsx` only | `px-4 bg-indigo-600 px-8 bg-rose-600` | Same conflict (`clsx` only joins conditionals) |
| `cn` (`twMerge(clsx(...))`) | `px-8 bg-rose-600` | **Caller override always wins** |

```ts
// src/lib/cn.ts
import { clsx, type ClassValue } from ''clsx'';
import { twMerge } from ''tailwind-merge'';

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
```

---

## Variant-Typed `Button` Primitive

```tsx
// src/components/ui/Button.tsx
import type { ComponentPropsWithoutRef } from ''react'';
import { cn } from ''../../lib/cn'';

const VARIANT_CLASSES = {
  primary: ''bg-primary text-white hover:opacity-90'',
  secondary: ''border border-border bg-surface text-foreground hover:bg-surface-muted'',
  ghost: ''text-muted hover:bg-surface-muted hover:text-foreground'',
} as const;

const SIZE_CLASSES = {
  sm: ''h-8 px-3 text-xs'',
  md: ''h-10 px-4 text-sm'',
  lg: ''h-11 px-6 text-base'',
} as const;

export interface ButtonProps extends ComponentPropsWithoutRef<''button''> {
  variant?: keyof typeof VARIANT_CLASSES;
  size?: keyof typeof SIZE_CLASSES;
}

export function Button({
  variant = ''primary'',
  size = ''md'',
  type = ''button'',
  className,
  ...props
}: ButtonProps) {
  return (
    <button
      type={type}
      className={cn(
        ''inline-flex items-center justify-center rounded-lg font-medium transition focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-primary/50 disabled:opacity-50'',
        VARIANT_CLASSES[variant],
        SIZE_CLASSES[size],
        className
      )}
      {...props}
    />
  );
}
```

`ComponentPropsWithoutRef<''button''>` forwards native props with full [TypeScript](topic://t-10-4) safety; defaulting `type="button"` prevents accidental form submits.

---

## Interview Takeaways

- **Why string order doesn''t decide overrides:** CSS specificity and *generated stylesheet order* decide between `px-4` and `px-8`. `tailwind-merge` deduplicates conflicting utilities deterministically.
- **Composable primitives:** Accept `className`, merge with `cn()`, spread native props, and store variants in static lookup objects.
- **Avoid `@apply` sprawl:** Prefer extracting React components over large `@apply` classes.', 'markdown', 'Bracket arbitrary value syntax and promotion guidelines, resolving conflicting utility overrides with clsx + tailwind-merge (cn helper), building variant-typed Button primitives with ComponentPropsWithoutRef, and avoiding @apply overuse.', 'gfg_aligned', NOW(), 3),
('t-14-1', 'c-14-1', 'React DevTools Profiler & Diagnosing Wasted Re-Renders', 'Intermediate', '## Overview

Before adding memoization anywhere in React, **measure first**. Most re-renders are cheap because React only patches changed DOM nodes during [reconciliation](topic://t-11-1). Real jank happens when heavy subtrees re-render repeatedly on unrelated state updates—which the **React DevTools Profiler** reveals immediately.

```text
Record interaction -> Inspect Flamegraph/Ranked Chart -> Read "Why did this render?" -> Fix root cause -> Re-measure
```

---

## Key Profiler Views

| Feature | What It Shows | What to Look For |
| --- | --- | --- |
| **Flamegraph** | Component tree per commit colored by render time (gray = skipped, yellow = slow) | Wide yellow bars re-rendering unnecessarily |
| **Ranked Chart** | Components sorted by render duration | Top 3–5 bottlenecks dominating the frame |
| **"Why did this render?"** | Exact trigger (state, prop ref change, parent render, context) | Unexpected `Props changed: onSelect` |
| **Highlight Updates** | Flashes borders on re-rendered components | Whole page flashing when typing in one input |

Turn on **Settings → Profiler → "Record why each component rendered while profiling"**. Measure real timings on a **production build** (`vite build && vite preview`), since dev mode adds overhead and `StrictMode` double-renders intentionally.

---

## Structural Fixes Before `React.memo`

Often the cleanest fix is **pushing volatile state down** into a smaller leaf component ([Composition](topic://t-11-6)):

```tsx
// BAD: typing re-renders HeavyAnalyticsChart on every keystroke
export function DashboardBad() {
  const [query, setQuery] = useState('''');
  return (
    <div>
      <input value={query} onChange={(e) => setQuery(e.target.value)} />
      <HeavyAnalyticsChart />
    </div>
  );
}

// GOOD: isolate volatile state inside SearchBox
function SearchBox() {
  const [query, setQuery] = useState('''');
  return <input value={query} onChange={(e) => setQuery(e.target.value)} />;
}

export function DashboardGood() {
  return (
    <div>
      <SearchBox />
      <HeavyAnalyticsChart />
    </div>
  );
}
```

### Programmatic `<Profiler>` API

```tsx
import { Profiler, type ProfilerOnRenderCallback } from ''react'';

const onRender: ProfilerOnRenderCallback = (id, phase, actualDuration) => {
  if (actualDuration > 16) {
    console.warn(`[Perf] ${id} (${phase}) took ${actualDuration.toFixed(1)}ms`);
  }
};

<Profiler id="DataTable" onRender={onRender}>
  <DataTable rows={rows} />
</Profiler>
```

---

## Common Causes of Wasted Re-Renders

1. **State lifted too high** — one input re-renders an entire dashboard shell.
2. **Inline context values** — `value={{ user, theme }}` creates a new object each render ([Context Pitfalls](topic://t-12-10)).
3. **Unstable list `key`s** — `Math.random()` or mutated `index` remounts child state ([Keys](topic://t-11-4)).
4. **Effect cascades** — deriving state in `useEffect` triggers extra render passes ([When NOT to Use `useEffect`](topic://t-11-12)).

---

## Interview Takeaways

- **Measure first:** Profile production builds before adding memoization; structural fixes (move state down, pass `children`) beat `React.memo` spam.
- **Re-render != repaint:** A React re-render runs your component function; real frame drops happen when work blows past the `16.6ms` budget ([Rendering Pipeline](topic://t-1-11)).
- **Split contexts:** Separate fast-changing state from slow-changing theme/auth contexts.', 'markdown', 'React DevTools Profiler views (Flamegraph, Ranked Chart, Why did this render?, Highlight Updates), production build benchmarking, structural fixes (moving state down, children composition), programmatic <Profiler>, and root causes of wasted re-renders.', 'gfg_aligned', NOW(), 1),
('t-14-2', 'c-14-1', '`React.memo`, `useMemo` & `useCallback` (When to Use vs Avoid)', 'Intermediate', '## Overview

React gives you three memoization APIs—**`React.memo`**, **`useMemo`**, and **`useCallback`**—to skip redundant work when inputs stay referentially identical. Used surgically they remove jank; overused they add memory overhead, comparison cost, and stale-closure bugs.

---

## Comparison Table

| API | Memoizes | Comparison | When It Helps |
| --- | --- | --- | --- |
| `React.memo(Comp)` | Component output | Shallow `Object.is` on props | Pure, expensive child whose parent re-renders often with same props |
| `useMemo(fn, deps)` | Computed value | `Object.is` on each dep | Heavy filter/sort/aggregation OR stable object/array ref for a child/`useEffect` |
| `useCallback(fn, deps)` | Function reference | `Object.is` on each dep | Passing handler to a `React.memo` child OR using it in hook `deps` |

`useCallback(fn, deps)` is simply shorthand for `useMemo(() => fn, deps)`.

---

## Practical TSX Example (All Three Working Together)

```tsx
import { memo, useCallback, useMemo, useState } from ''react'';

interface Task { id: string; title: string; done: boolean; }

const TaskRow = memo(function TaskRow({
  task,
  onToggle,
}: {
  task: Task;
  onToggle: (id: string) => void;
}) {
  return (
    <button type="button" onClick={() => onToggle(task.id)} className="flex w-full justify-between border px-3 py-2">
      <span>{task.title}</span>
      <span>{task.done ? ''Done'' : ''Open''}</span>
    </button>
  );
});

export function TaskBoard({ tasks }: { tasks: Task[] }) {
  const [query, setQuery] = useState('''');
  const [tick, setTick] = useState(0); // unrelated state

  const visibleTasks = useMemo(
    () => tasks.filter((t) => t.title.toLowerCase().includes(query.toLowerCase())),
    [tasks, query]
  );

  const handleToggle = useCallback((id: string) => {
    console.log(''Toggle task:'', id);
  }, []);

  return (
    <section>
      <button onClick={() => setTick((n) => n + 1)}>Refresh ({tick})</button>
      <input value={query} onChange={(e) => setQuery(e.target.value)} placeholder="Search..." />
      {visibleTasks.map((task) => (
        <TaskRow key={task.id} task={task} onToggle={handleToggle} />
      ))}
    </section>
  );
}
```

Clicking `Refresh` re-renders `TaskBoard`, while `visibleTasks` keeps its reference and every `TaskRow` skips re-rendering because `task` and `handleToggle` stay unchanged.

---

## Anti-Patterns (When Memoization Backfires)

- **Breaking `React.memo`:** Passing an inline arrow (`onClick={() => ...}`) or object (`style={{ color: ''red'' }}`) guarantees a new ref every render—paying comparison cost *and* still re-rendering.
- **Trivial computations:** Memoizing simple string concatenation or arithmetic costs more than recomputing.
- **Orphan `useCallback`:** Wrapping handlers passed to native `<button>` elements does nothing.
- **Stale closures:** Missing dependencies capture outdated state ([Closures](topic://t-7-11), [`useEffect` Deps](topic://t-11-11)).

---

## Interview Takeaways

- **Why `useCallback` alone doesn''t skip renders:** It only preserves function identity—pair it with `React.memo` or a hook dependency array to gain anything.
- **Profile first:** Verify wins with the [React DevTools Profiler](topic://t-14-1).
- **Pure code matters:** The React Compiler increasingly automates memoization for components following [Pure Rendering](topic://t-11-5) rules.', 'markdown', 'Side-by-side comparison of React.memo, useMemo, and useCallback, shallow Object.is checks, working TSX TaskBoard example combining all three, memoization anti-patterns (inline props, trivial primitives, stale closures), and React Compiler context.', 'gfg_aligned', NOW(), 2),
('t-14-3', 'c-14-1', 'Code Splitting (`React.lazy`, `Suspense`) & List Virtualization', 'Advanced', '## Overview

Two distinct bottlenecks slow large React apps: **oversized initial JS bundles** (slow startup) and **thousands of mounted DOM nodes** (laggy scroll). **Code splitting** (`React.lazy` + `Suspense`) fixes the first; **list virtualization** fixes the second.

---

## Code Splitting with `React.lazy` & `Suspense`

Using ES [dynamic `import()`](topic://t-8-18), Vite emits separate chunks for lazy routes or heavy widgets (charts, editors) loaded on demand. Wrap lazy boundaries in both `Suspense` and an [Error Boundary](topic://t-11-15) to handle offline/stale chunk errors.

```tsx
import { lazy, Suspense } from ''react'';
import { Route, Routes } from ''react-router-dom'';
import { ErrorBoundary } from ''./components/ErrorBoundary'';

const DashboardPage = lazy(() => import(''./pages/DashboardPage''));
const AnalyticsPage = lazy(() => import(''./pages/AnalyticsPage''));

export function AppRoutes() {
  return (
    <ErrorBoundary fallback={<p>Failed to load view. Please refresh.</p>}>
      <Suspense fallback={<div className="p-6 text-sm text-muted">Loading...</div>}>
        <Routes>
          <Route path="/" element={<DashboardPage />} />
          <Route path="/analytics" element={<AnalyticsPage />} />
        </Routes>
      </Suspense>
    </ErrorBoundary>
  );
}
```

For named exports, remap to `default`:
```tsx
const ExportModal = lazy(() => import(''./ExportModal'').then((m) => ({ default: m.ExportModal })));
```

---

## Splitting vs Virtualization vs Pagination

| Technique | Solves | Mechanism | Trade-off |
| --- | --- | --- | --- |
| **Code splitting** | Large initial JS payload | Lazy route/widget chunks | Extra network hop if over-split |
| **Virtualization** | 1k–100k DOM nodes lagging scroll | Renders only visible rows + overscan | Breaks native `Ctrl+F` on off-screen rows |
| **Pagination / Infinite** | Huge API payloads & RAM | Fetches slices on demand | Needs cursor/page backend support |

---

## List Virtualization (`@tanstack/react-virtual`)

```tsx
import { useRef } from ''react'';
import { useVirtualizer } from ''@tanstack/react-virtual'';

export function VirtualLogList({ logs }: { logs: string[] }) {
  const parentRef = useRef<HTMLDivElement>(null);

  const virtualizer = useVirtualizer({
    count: logs.length,
    getScrollElement: () => parentRef.current,
    estimateSize: () => 40,
    overscan: 6,
  });

  return (
    <div ref={parentRef} className="h-[480px] overflow-auto rounded-lg border">
      <div className="relative w-full" style={{ height: `${virtualizer.getTotalSize()}px` }}>
        {virtualizer.getVirtualItems().map((item) => (
          <div
            key={item.key}
            className="absolute left-0 top-0 flex h-[40px] w-full items-center border-b px-3 text-sm"
            style={{ transform: `translateY(${item.start}px)` }}
          >
            {logs[item.index]}
          </div>
        ))}
      </div>
    </div>
  );
}
```

Rows position via GPU-friendly `transform: translateY(...)` instead of `top` to avoid reflow ([Rendering Pipeline](topic://t-1-11)).

---

## Interview Takeaways

- **Split routes & heavy widgets first:** Tiny split chunks create extra network waterfalls and hurt UX.
- **Pair `Suspense` with `ErrorBoundary`:** `Suspense` handles pending promises, not rejected chunk downloads.
- **Virtualize selectively:** Apply virtualization when large lists (often 500+ rich rows) measurably drop frame rate.', 'markdown', 'Route-level and widget-level code splitting via React.lazy + Suspense + ErrorBoundary, named export remapping, comparing code splitting vs virtualization vs pagination, and GPU-translated list virtualization with @tanstack/react-virtual.', 'gfg_aligned', NOW(), 3),
('t-14-4', 'c-14-2', 'Compound Components & Extracting Clean Custom Hooks', 'Intermediate', '## Overview

When UI components accumulate dozens of props (`showFooter`, `headerIcon`, `hideClose`), they turn brittle. **Compound components** and **focused custom hooks** invert control: consumers compose markup freely while shared state stays cleanly encapsulated.

---

## Config Props vs Compound Components vs Custom Hooks

| Pattern | Example API | Flexibility | Trade-off |
| --- | --- | --- | --- |
| Config props | `<Tabs items={...} renderIcon={...} />` | Low (rigid layout) | Fast for tiny widgets |
| **Compound** | `<Tabs><Tabs.Trigger value="a" /><Tabs.Panel value="a" /></Tabs>` | High (consumer owns markup) | Slight Context boilerplate |
| **Custom hook** | `const tabs = useTabs(''a'')` | Highest (headless logic) | Consumer writes all JSX |

---

## Compound Component Example (Guarded Context)

```tsx
import { createContext, useContext, useState, type ReactNode } from ''react'';

interface TabsCtx { active: string; setActive: (id: string) => void; }
const TabsContext = createContext<TabsCtx | null>(null);

function useTabsContext() {
  const ctx = useContext(TabsContext);
  if (!ctx) throw new Error(''Tabs sub-components must render inside <Tabs>'');
  return ctx;
}

function TabsRoot({ defaultValue, children }: { defaultValue: string; children: ReactNode }) {
  const [active, setActive] = useState(defaultValue);
  return <TabsContext.Provider value={{ active, setActive }}>{children}</TabsContext.Provider>;
}

function Trigger({ value, children }: { value: string; children: ReactNode }) {
  const { active, setActive } = useTabsContext();
  return (
    <button
      type="button"
      role="tab"
      aria-selected={active === value}
      onClick={() => setActive(value)}
      className={active === value ? ''border-b-2 border-primary font-semibold'' : ''text-muted''}
    >
      {children}
    </button>
  );
}

function Panel({ value, children }: { value: string; children: ReactNode }) {
  return useTabsContext().active === value ? <div role="tabpanel">{children}</div> : null;
}

export const Tabs = Object.assign(TabsRoot, { Trigger, Panel });
```

The `if (!ctx) throw` guard catches misplaced sub-components early and narrows TypeScript automatically (see [Context API](topic://t-12-10)).

---

## Clean Custom Hook Example

Extract a [custom hook](topic://t-11-14) when stateful logic repeats across components or clutters JSX:

```ts
import { useEffect, useState } from ''react'';

export function useDebouncedValue<T>(value: T, delayMs = 300): T {
  const [debounced, setDebounced] = useState(value);

  useEffect(() => {
    const timer = window.setTimeout(() => setDebounced(value), delayMs);
    return () => window.clearTimeout(timer);
  }, [value, delayMs]);

  return debounced;
}
```

**Hook checklist:** Prefix with `use*`, return a tuple for 2 values or an object for 3+, and always clean up timers/listeners/`AbortController` inside `useEffect`.

---

## Interview Takeaways

- **Why compound components scale:** Consumers reorder, wrap, or omit sub-elements without adding boolean props to the root.
- **Avoid premature hooks:** Extract hooks only when they clarify complex state or enable real reuse.
- **Familiar examples:** HTML `<select>`/`<option>`, Radix UI, and React Router `<Routes>`/`<Route>`.', 'markdown', 'Avoiding prop soup via compound components with guarded React Context, practical typed Tabs example, extracting reusable custom hooks (useDebouncedValue), hook API design checklist, and cleanup rules.', 'gfg_aligned', NOW(), 1),
('t-14-5', 'c-14-2', 'Feature-Based Folder Architecture for Scalable React Apps', 'Intermediate', '## Overview

Flat type-based folders (`components/`, `hooks/`, `services/`) work for tiny demos, but in 20+ screen apps they scatter one feature across five directories. **Feature-based architecture** groups code by business domain so each feature stays easy to read, test, refactor, and delete together.

---

## Type-Based vs Feature-Based Structure

| Criteria | Type-Based | Feature-Based (`features/<domain>/`) |
| --- | --- | --- |
| Locate "Checkout" code | Jump across 5+ top-level folders | All inside `features/checkout/` |
| Delete a feature | Hunt orphaned hooks/types/utils | Remove one directory |
| Team PR conflicts | Frequent collisions in shared folders | Clean domain ownership |
| Best for | Small prototypes (<10 views) | Production SPAs & teams |

---

## Recommended Production Layout

```text
src/
├── app/                     # Providers, router, global error boundary
│   ├── App.tsx
│   ├── providers.tsx
│   └── router.tsx
├── components/ui/           # Domain-agnostic primitives (Button, Input, Modal)
├── lib/                     # Helpers & infra (cn.ts, apiClient.ts)
├── features/
│   ├── auth/
│   │   ├── api/             # login.ts, useCurrentUser.ts
│   │   ├── components/      # LoginForm.tsx
│   │   ├── types.ts
│   │   └── index.ts         # Public barrel exports
│   └── tasks/
│       ├── api/             # tasksApi.ts, useTasksQuery.ts
│       ├── components/      # TaskCard.tsx, TaskList.tsx
│       ├── __tests__/       # TaskList.test.tsx
│       ├── types.ts
│       └── index.ts
└── main.tsx
```

---

## One-Way Dependency Rules

```text
app  --->  features/*  --->  shared (components/ui, hooks, lib)
```

1. **Shared code never imports from `features/`** — keep `Button.tsx` free of domain hooks like `useAuth`.
2. **Import only via feature `index.ts`** — avoid deep imports like `features/auth/components/internal/...`.
3. **Compose across features inside `app/`** — assemble multi-feature dashboards at the route/page layer.
4. **Co-locate tests** — keep `TaskList.test.tsx` beside `TaskList.tsx` (or in `__tests__/`).

Use a TypeScript path alias (`@/*`) to remove fragile `../../../../` relative paths:

```ts
import { Button } from ''@/components/ui/Button'';
import { useTasksQuery } from ''@/features/tasks'';
```

---

## Barrel File Pitfall

Scoped feature `index.ts` barrels keep imports clean, **but avoid a giant root `src/components/index.ts`**, which slows Vite/Vitest test startup and risks circular imports.

---

## Interview Takeaways

- **Co-location principle:** Files that change together (API queries with [TanStack Query](topic://t-12-9), UI, types, tests) live in the same feature folder.
- **Promote on 2nd/3rd use:** Start new components inside their feature; move to `components/ui/` only when genuinely reused.
- **Enforce automatically:** Large teams enforce import boundaries in CI via ESLint `no-restricted-imports` or `eslint-plugin-boundaries`.', 'markdown', 'Type-based vs feature-based architecture comparison, production src/layout (app, components/ui, lib, features), strict one-way dependency rules, TypeScript path aliases, co-located tests, and barrel file pitfalls.', 'gfg_aligned', NOW(), 2),
('t-14-6', 'c-14-2', 'Modals, Drawers, Portals (`createPortal`) & Focus Accessibility', 'Intermediate', '## Overview

Modals and drawers break in two classic ways: **CSS clipping / `z-index` traps** from ancestor `overflow: hidden` or stacking contexts ([Stacking Contexts](topic://t-5-11)), and **broken keyboard accessibility**. React **Portals** (`createPortal`) paired with accessible dialog semantics solve both.

---

## How `createPortal` Works

`createPortal(children, domNode)` renders JSX into another DOM container (like `document.body`) while keeping it inside the **same React tree**:
- **Context, props, state & error boundaries** keep working normally.
- **Synthetic React events** bubble up the **React component tree** (not just the DOM tree).
- Visually, the dialog escapes ancestor `overflow-hidden`, `transform`, and `z-index` contexts.

---

## Modal Accessibility Checklist

| Requirement | Implementation |
| --- | --- |
| Dialog role | Native `<dialog>` or `role="dialog" aria-modal="true" aria-labelledby={titleId}` |
| Initial focus | Focus dialog or first control on open |
| **Focus trap** | Cycle `Tab`/`Shift+Tab` inside modal |
| `Escape` close | `keydown` listener for `''Escape''` |
| **Restore focus** | Save & re-focus trigger on close |
| Scroll lock | Lock `document.body.style.overflow` |

---

## Accessible Portal Modal Example

```tsx
import { useEffect, useId, useRef, type ReactNode } from ''react'';
import { createPortal } from ''react-dom'';

interface ModalProps { open: boolean; onClose: () => void; title: string; children: ReactNode; }

export function Modal({ open, onClose, title, children }: ModalProps) {
  const titleId = useId();
  const dialogRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    const prevFocus = document.activeElement as HTMLElement | null;
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = ''hidden'';
    dialogRef.current?.focus();

    const onKey = (e: KeyboardEvent) => { if (e.key === ''Escape'') onClose(); };
    window.addEventListener(''keydown'', onKey);
    return () => {
      window.removeEventListener(''keydown'', onKey);
      document.body.style.overflow = prevOverflow;
      prevFocus?.focus();
    };
  }, [open, onClose]);

  if (!open) return null;

  return createPortal(
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4" onMouseDown={(e) => e.target === e.currentTarget && onClose()}>
      <div ref={dialogRef} role="dialog" aria-modal="true" aria-labelledby={titleId} tabIndex={-1} className="w-full max-w-md rounded-xl border bg-surface p-6 shadow-xl">
        <h2 id={titleId} className="text-lg font-semibold">{title}</h2>
        <div className="mt-4">{children}</div>
      </div>
    </div>,
    document.body
  );
}
```

Checking `e.target === e.currentTarget` prevents closing when dragging text selection onto the backdrop. Consider native [`<dialog>`](topic://t-3-17) or Radix Dialog for built-in focus trapping.

---

## Interview Takeaways

- **Portal bubbling quirk:** React bubbles synthetic events up the **React tree**, even though the node lives inside `document.body`.
- **Native `<dialog>.showModal()`:** Moves content to the browser top layer, makes background `inert`, and handles `Escape` automatically.
- **Accessibility matters:** Combine [Tab Order](topic://t-3-15) focus management with proper [ARIA](topic://t-3-16) dialog roles.', 'markdown', 'Escaping overflow/z-index traps with createPortal, synthetic event bubbling through React tree, modal accessibility checklist (ARIA dialog semantics, focus trap, Escape dismiss, focus restoration, scroll lock), TSX Modal example, and native <dialog>.', 'gfg_aligned', NOW(), 3),
('t-14-7', 'c-14-3', 'Testing Pyramid (Unit, Integration & E2E)', 'Beginner', '## Overview

Automated frontend tests let you refactor confidently without manually clicking through every page. The **Testing Pyramid** organizes tests into three layers—balancing **speed**, **cost**, and **real-world confidence**.

```text
          /\
         /E2E\         Few: critical journeys in real browsers (Playwright)
        /------\
       /Integr. \      Many: components + hooks + mocked API (RTL + MSW)
      /----------\
     / Unit Tests \    Many: fast pure functions & helpers (Vitest/Jest)
    /--------------\
```

---

## Comparing the Three Layers

| Layer | Scope | Tools | Speed | Cost | Confidence |
| --- | --- | --- | --- | --- | --- |
| **Unit** | Pure utils, reducers, schemas | Vitest / Jest | Fastest (ms) | Low | Low (isolated) |
| **Integration / Component** | Rendered UI, user events, mocked network | Vitest + RTL + MSW | Fast (ms–s) | Medium | High (DOM + A11y) |
| **End-to-End (E2E)** | Full app + real browser + routing + API | Playwright / Cypress | Slowest (s–m) | Higher | Highest |

### The "Testing Trophy" for React
In React apps, **integration/component tests** often give the best ROI (the *Testing Trophy*): they verify real DOM, state, and accessibility together without E2E flakiness.

---

## What to Test vs Avoid

| Worth Testing | Avoid Testing |
| --- | --- |
| Visible outcomes (text, disabled state, alerts) | Internal `useState` variable names |
| Business-logic edge cases (empty list, bad JSON) | Exact Tailwind class names (`px-4`) |
| Keyboard & ARIA flows (`Escape`, labels) | Third-party library internals |
| Critical flows E2E (auth, submit, checkout) | Trivial one-line getters |

---

## Arrange → Act → Assert (AAA) Pattern

```ts
import { describe, expect, it } from ''vitest'';
import { applyDiscount } from ''./pricing'';

describe(''applyDiscount'', () => {
  it(''caps discount at 100% and never returns negative totals'', () => {
    // Arrange
    const subtotal = 500;
    // Act
    const total = applyDiscount(subtotal, 150);
    // Assert
    expect(total).toBe(0);
  });
});
```

Keep tests **independent** (no shared mutable state) and **deterministic** (fake timers/dates when behavior depends on time). Next, dive into [Vitest + RTL](topic://t-14-8) and [MSW + Playwright](topic://t-14-9).

---

## Interview Takeaways

- **Why not all E2E tests?** They are slower, harder to debug, and more timing-sensitive—save them for high-value journeys.
- **Test behavior, not implementation:** Good tests stay green when internal hooks change while user-visible behavior stays identical.
- **Coverage != quality:** High coverage with weak assertions gives false confidence; test critical behavior paths and failure modes.', 'markdown', 'Testing Pyramid layers (Unit, Integration/Component, E2E) trade-offs in speed/cost/confidence, Testing Trophy ROI for React apps, what to test vs avoid, and Arrange-Act-Assert structure.', 'gfg_aligned', NOW(), 1),
('t-14-8', 'c-14-3', 'Unit & Component Tests with Vitest/Jest + React Testing Library', 'Intermediate', '## Overview

**Vitest** (Vite-native, Jest-compatible) paired with **React Testing Library (RTL)** is the standard setup for unit and component tests in modern React + TypeScript apps. RTL enforces one rule: **query and interact with UI like a real user**—by role, label, and text rather than CSS selectors or component internals.

---

## Minimal Setup

```bash
npm install -D vitest jsdom @testing-library/react @testing-library/jest-dom @testing-library/user-event
```

```ts
// vite.config.ts (inside defineConfig)
test: {
  environment: ''jsdom'',
  globals: true,
  setupFiles: ''./src/test/setup.ts'',
}
```

```ts
// src/test/setup.ts
import ''@testing-library/jest-dom/vitest'';
```

---

## RTL Query Variants & Priority

| Query | Missing Element | Async? | Best Used For |
| --- | --- | --- | --- |
| `getBy*` | **Throws** | No | Element already present |
| `queryBy*` | Returns `null` | No | Asserting element is **absent** |
| `findBy*` | Rejects on timeout | **Yes** | Appears asynchronously |

**Selector priority:** `getByRole` → `getByLabelText` → `getByPlaceholderText` / `getByText` → `getByTestId` (last resort).

---

## Component Test Example (`userEvent` > `fireEvent`)

```tsx
// LoginForm.test.tsx
import { render, screen } from ''@testing-library/react'';
import userEvent from ''@testing-library/user-event'';
import { describe, expect, it, vi } from ''vitest'';
import { LoginForm } from ''./LoginForm'';

describe(''LoginForm'', () => {
  it(''validates empty submit and submits valid credentials'', async () => {
    const user = userEvent.setup();
    const onSubmit = vi.fn();

    render(<LoginForm onSubmit={onSubmit} />);

    await user.click(screen.getByRole(''button'', { name: /sign in/i }));
    expect(await screen.findByRole(''alert'')).toHaveTextContent(/email is required/i);
    expect(onSubmit).not.toHaveBeenCalled();

    await user.type(screen.getByLabelText(/email/i), ''ada@example.com'');
    await user.type(screen.getByLabelText(/password/i), ''secret123'');
    await user.click(screen.getByRole(''button'', { name: /sign in/i }));

    expect(screen.queryByRole(''alert'')).not.toBeInTheDocument();
    expect(onSubmit).toHaveBeenCalledWith({ email: ''ada@example.com'', password: ''secret123'' });
  });
});
```

Prefer **`userEvent.setup()`** over `fireEvent`: it fires the full browser sequence (`pointerDown` → `focus` → `keyDown` → `input` → `keyUp`), catching blocked or disabled controls.

---

## Vitest vs Jest

| Feature | Vitest | Jest |
| --- | --- | --- |
| Config / TS / ESM | Reuses `vite.config.ts` natively | Needs `ts-jest` / Babel |
| Watch speed | Very fast (Vite HMR graph) | Slower transforms |
| API | Compatible (`describe`, `expect`, `vi.fn()`) | `jest.fn()` API |

---

## Interview Takeaways

- **Why `getByRole` beats `querySelector`:** Verifies both functional UI and [ARIA semantics](topic://t-3-16) without coupling to CSS classes.
- **`queryBy*` strictly for absence:** Use `getBy*` (sync) or `findBy*` (async) for elements expected to exist.
- **`userEvent` is async:** Always `await` every interaction.', 'markdown', 'Vitest + jsdom + RTL + jest-dom setup, query priority (getByRole, getByLabelText, queryBy*, findBy*), realistic user interactions with userEvent.setup(), LoginForm test example, and Vitest vs Jest comparison.', 'gfg_aligned', NOW(), 2),
('t-14-9', 'c-14-3', 'Mocking APIs (`MSW`) & E2E Smoke Testing with Playwright', 'Intermediate', '## Overview

Stubbing `fetch` manually duplicates fragile boilerplate and skips real HTTP serialization. **MSW (Mock Service Worker)** intercepts requests at the **network boundary** so your app runs exact production request logic—while **Playwright** verifies critical journeys end-to-end in real browsers.

---

## MSW vs Manual `fetch` Spying

| Criteria | `vi.spyOn(global, ''fetch'')` | MSW (Mock Service Worker) |
| --- | --- | --- |
| Works with `fetch`, `axios`, TanStack Query? | Coupled to one client | **Yes** — standard HTTP layer |
| Reusable in Storybook / local dev? | No | **Yes** (browser & Node) |
| Real status codes, JSON, delays? | Manual stubs | **Yes** (`HttpResponse.json`) |
| Refactor resilience | Breaks if client changes | Zero test changes |

---

## MSW v2 Integration Test Setup

```ts
// src/test/server.ts
import { http, HttpResponse } from ''msw'';
import { setupServer } from ''msw/node'';

export const server = setupServer(
  http.get(''/api/tasks'', () =>
    HttpResponse.json([{ id: ''1'', title: ''Write tests'', done: false }])
  )
);
```

```ts
// src/test/setup.ts
import ''@testing-library/jest-dom/vitest'';
import { afterAll, afterEach, beforeAll } from ''vitest'';
import { server } from ''./server'';

beforeAll(() => server.listen({ onUnhandledRequest: ''error'' }));
afterEach(() => server.resetHandlers());
afterAll(() => server.close());
```

Override one handler per test to test errors ([API Integration](topic://t-12-7)):

```tsx
import { http, HttpResponse } from ''msw'';
import { render, screen } from ''@testing-library/react'';
import { expect, it } from ''vitest'';
import { server } from ''@/test/server'';
import { TaskList } from ''./TaskList'';

it(''shows error alert when API returns 500'', async () => {
  server.use(
    http.get(''/api/tasks'', () =>
      HttpResponse.json({ message: ''Server down'' }, { status: 500 })
    )
  );
  render(<TaskList />);
  expect(await screen.findByRole(''alert'')).toHaveTextContent(/failed to load tasks/i);
});
```

`onUnhandledRequest: ''error''` prevents tests from silently hitting real endpoints or masking typoed URLs.

---

## Playwright E2E Smoke Test

```ts
// e2e/tasks.spec.ts
import { expect, test } from ''@playwright/test'';

test(''creates a task and persists it across reload'', async ({ page }) => {
  await page.goto(''/'');
  await page.getByLabel(''Task title'').fill(''Ship Buildora notes'');
  await page.getByRole(''button'', { name: ''Add task'' }).click();

  await expect(page.getByText(''Ship Buildora notes'')).toBeVisible();
  await page.reload();
  await expect(page.getByText(''Ship Buildora notes'')).toBeVisible();
});
```

- Use **web-first assertions** (`await expect(locator).toBeVisible()`)—never `waitForTimeout()`.
- Prefer resilient locators (`getByRole`, `getByLabel`) matching [RTL conventions](topic://t-14-8).
- Capture traces on CI retry (`trace: ''on-first-retry''`).

---

## Interview Takeaways

- **Why `server.resetHandlers()` in `afterEach` matters:** Stops a temporary `500` override from leaking into later tests.
- **MSW vs Playwright:** Use MSW + RTL for fast edge-case coverage (401/500, loading, empty); use Playwright for critical real-browser smoke flows.
- **No arbitrary sleeps:** Rely on auto-waiting web-first assertions to prevent flaky CI.', 'markdown', 'Network-level API mocking with MSW v2 vs manual fetch spies, setupServer lifecycle (listen/resetHandlers/close), per-test 500 error overrides, Playwright E2E smoke test example, and anti-flakiness web-first assertions.', 'gfg_aligned', NOW(), 3),
('t-16-1', 'c-16-1', 'Node.js Runtime, npm / pnpm Workspaces, SemVer & Lockfiles', 'Beginner', '## Overview

**Node.js** executes JavaScript outside the browser by embedding Google''s **V8 engine** together with **libuv** (for non-blocking async I/O, timers, networking, and filesystem work). Alongside Node.js, package managers (**npm**, **pnpm**, **yarn**) install, version, and run project dependencies cleanly.

---

## `package.json` vs `package-lock.json`

| File | Role | Edit Manually? | Commit to Git? |
| --- | --- | --- | --- |
| `package.json` | Project manifest: metadata, `scripts`, and **dependency version ranges** | Yes | **Yes** |
| `package-lock.json` (or `pnpm-lock.yaml`) | Exact pinned dependency tree (including transitive sub-dependencies) + cryptographic integrity hashes | **No** (auto-managed) | **Yes** |

### Dependency Sections in `package.json`
- **`dependencies`:** Required at **runtime in production** (e.g., `react`, `express`, `pg`).
- **`devDependencies`:** Needed **only during development/build/testing** (e.g., `typescript`, `eslint`, `prettier`, `vite`).
- **`peerDependencies`:** Declares a compatible host library the consumer must provide (prevents duplicate React instances inside plugins/libraries).

---

## Semantic Versioning (SemVer)

Versions follow **`MAJOR.MINOR.PATCH`** (for example, `4.18.2`):

| Segment | When Incremented | Example |
| --- | --- | --- |
| **MAJOR** (`4`) | Breaking / incompatible API changes | `4.18.2` → `5.0.0` |
| **MINOR** (`18`) | New backwards-compatible features | `4.18.2` → `4.19.0` |
| **PATCH** (`2`) | Backwards-compatible bug/security fixes | `4.18.2` → `4.18.3` |

### Version Range Prefixes
| Syntax | Meaning | Allowed Range Example |
| --- | --- | --- |
| `^1.2.3` (caret) | Allows **MINOR + PATCH** updates (locks left-most non-zero digit) | `>=1.2.3 <2.0.0` |
| `~1.2.3` (tilde) | Allows **PATCH** updates only | `>=1.2.3 <1.3.0` |
| `1.2.3` (exact) | Pins strictly to one version | `1.2.3` only |

> **Pre-1.0 rule:** For `^0.4.2`, the left-most non-zero digit is `4`, so caret allows `>=0.4.2 <0.5.0` (breaking changes often happen in `0.x` minor bumps!).

---

## `npm install` vs `npm ci` vs `npx`

| Command | Behavior | Best For |
| --- | --- | --- |
| `npm install` | Resolves `package.json`, may update `package-lock.json` | Local development |
| `npm ci` | Deletes `node_modules` and installs **strictly** from `package-lock.json` (fails if manifest & lockfile drift!) | **CI/CD & Docker builds** |
| `npx <pkg>` | Executes a package binary (local `node_modules/.bin` or temporary fetch) without global install | One-off CLI tools (`npx tsc --noEmit`) |

### Workspaces (`npm` / `pnpm`)
Monorepos group multiple apps/packages (e.g., `frontend`, `api-server`, `shared-types`) in one repository with shared dependency hoisting and unified lockfiles. `pnpm` further saves disk space and prevents "phantom dependencies" using a content-addressable store and strict symlinked `node_modules`.

---

## Interview Takeaways

- **Why "works on my machine" happens without lockfiles:** Two teammates running `npm install` with `^1.2.0` a month apart can receive different minor/patch releases—committing `package-lock.json` and running `npm ci` guarantees bit-identical installs.
- **Never commit `node_modules/`:** It contains thousands of platform-specific files regenerable anytime from `package.json` + the lockfile.
- **Connection to build tooling:** Next, see how bundlers and linters consume these packages in [Bundlers, Transpilers, ESLint & Prettier](topic://t-1-20).', 'markdown', 'Node.js Runtime, npm / pnpm Workspaces, SemVer & Lockfiles — essential concepts, commands, and interview takeaways.', 'gfg_aligned', NOW(), 1),
('t-16-2', 'c-16-1', 'V8 Engine, `libuv`, Single-Threaded Event Loop & Worker Overview', 'Intermediate', '## Overview

Node.js executes JavaScript outside the browser by embedding Google''s **V8 engine** in a C/C++ runtime powered by **`libuv`** ([Node.js Runtime](topic://t-16-1)). User JS runs on a **single main thread**, while `libuv` delivers non-blocking I/O via OS kernel multiplexing and a bounded thread pool.

```text
+-------------------------------------------------------+
|                JavaScript Application                 |
+---------------------------+---------------------------+
                            | Node.js C++ Bindings
+---------------------------v---------------------------+
|        V8 Engine          |          libuv            |
| - Call Stack & Heap       | - Event Loop              |
| - JIT & Garbage Collector | - OS Async I/O (epoll /   |
|                           |   kqueue / IOCP): network |
|                           | - Thread Pool (default 4):|
|                           |   fs, dns.lookup, crypto  |
+-------------------------------------------------------+
```

---

## Core Components

| Component | Responsibility | Execution Model |
| --- | --- | --- |
| **V8 Engine** | Compiles/runs JS, heap & GC | Single JS thread |
| **C++ Bindings** | Bridges JS APIs (`fs`, `net`) to native code | Sync entry into async ops |
| **`libuv` Loop** | Schedules completed I/O & timer callbacks | Single loop thread |
| **OS Kernel I/O** | TCP/UDP sockets (`epoll`/`kqueue`/`IOCP`) | Zero thread-pool threads |
| **`libuv` Pool** | `fs.*`, `dns.lookup`, `crypto.pbkdf2`, `zlib` | Default `4` (`UV_THREADPOOL_SIZE`, max `1024`) |

---

## Non-Blocking I/O vs Thread Pool

- **Network I/O** (`http`, `net`, `tls`) uses async OS kernel APIs, handling thousands of idle sockets without consuming thread-pool threads.
- **File I/O, `dns.lookup`, `zlib`, and `scrypt`/`pbkdf2`** dispatch to `libuv`''s thread pool.
- **CPU caveat:** Heavy synchronous JS (tight loops, huge `JSON.parse`, catastrophic regex) blocks the V8 thread and stalls *every* client.

```javascript
import crypto from ''node:crypto'';

const start = Date.now();
// Default pool size = 4: first 4 finish together, 5th waits for a slot.
for (let i = 1; i <= 5; i++) {
  crypto.pbkdf2(''secret'', ''salt'', 150_000, 32, ''sha256'', () => {
    console.log(`Hash #${i}: ${Date.now() - start}ms`);
  });
}
```

For parallel CPU-bound JS (image/PDF processing, heavy parsing), offload to [`worker_threads` or `cluster`](topic://t-16-14).

---

## Interview Takeaways

- **"Is Node single-threaded?"** User JS runs on one thread per process, but `libuv` uses OS async I/O and a worker thread pool (default 4) for non-blocking concurrency.
- **Network vs `fs`:** Sockets use OS multiplexing; `fs` and `dns.lookup` use the `libuv` thread pool.
- **Tuning limit:** Raising `UV_THREADPOOL_SIZE` helps `fs`/`crypto` throughput, *not* blocking JS loops.
- **Sweet spot:** Ideal for I/O-bound APIs; CPU-bound work starves the [event loop](topic://t-16-3).', 'markdown', 'V8 JIT and heap, libuv event loop and default 4-thread pool (UV_THREADPOOL_SIZE), OS async network multiplexing (epoll/kqueue/IOCP) vs thread-pool ops (fs, dns.lookup, crypto, zlib), and single-threaded CPU blocking caveats.', 'gfg_aligned', NOW(), 2),
('t-16-3', 'c-16-1', 'Event Loop Phases (Timers, Poll, Check, `process.nextTick` vs Promises)', 'Advanced', '## Overview

Unlike the [browser event loop](topic://t-8-11) (macrotasks, microtasks, rendering), Node.js runs **`libuv`''s 6-phase loop** ([Architecture](topic://t-16-2)). Knowing phase order and microtask drain points explains `setTimeout`, `setImmediate`, `process.nextTick`, and Promise ordering.

```text
  1. Timers             setTimeout / setInterval
       v  [nextTick -> microtasks]
  2. Pending Callbacks  Deferred OS/TCP errors
       v  [nextTick -> microtasks]
  3. Idle, Prepare      Internal libuv bookkeeping
       v
  4. Poll               New I/O events & callbacks (fs/net)
       v  [nextTick -> microtasks]
  5. Check              setImmediate() callbacks
       v  [nextTick -> microtasks]
  6. Close Callbacks    socket.on(''close'', ...)
       v  [nextTick -> microtasks] -> repeat
```

---

## Phases & Scheduling Queues

| Phase | Runs | Key Detail |
| --- | --- | --- |
| **Timers** | Expired `setTimeout` / `setInterval` | Delay is a *minimum*, not exact |
| **Pending Callbacks** | Deferred system errors (e.g., `ECONNREFUSED`) | Postponed from prior tick |
| **Poll** | I/O retrieval & callbacks | Blocks briefly if queues are empty |
| **Check** | `setImmediate()` | Runs right after `Poll` finishes |
| **Close** | Abrupt close handlers | Cleanup after handle close |

---

## `process.nextTick` vs Promises vs `setImmediate`

Two queues sit **outside** `libuv` phases and drain completely between every callback: (1) **`process.nextTick` queue**, then (2) **Promise microtask queue** (`then`, `queueMicrotask`).

```javascript
import fs from ''node:fs'';

fs.readFile(import.meta.filename, () => {
  setTimeout(() => console.log(''timeout''), 0);
  setImmediate(() => console.log(''immediate''));
  Promise.resolve().then(() => console.log(''promise''));
  process.nextTick(() => console.log(''nextTick''));
});
// Guaranteed inside I/O: nextTick -> promise -> immediate -> timeout
```

Inside `fs.readFile` (**Poll** phase), the next phase is **Check**, so `setImmediate` *always* runs before `setTimeout(0)`. At the top level, their order is **non-deterministic**.

| API | Queue / Phase | Starves I/O? |
| --- | --- | --- |
| `process.nextTick()` | NextTick (before Promises) | **Yes** (recursive calls freeze loop) |
| `Promise.then` / `queueMicrotask` | Microtask queue ([Promises](topic://t-8-13)) | **Yes** (if recursively chained) |
| `setImmediate()` | Check phase | No (yields each tick) |
| `setTimeout(fn, 0)` | Timers phase (>=1ms) | No |

---

## Interview Takeaways

- **Priority order:** Sync → `process.nextTick` → Promise microtasks → next `libuv` phase.
- **Top-level vs I/O:** Top-level `setTimeout(0)` vs `setImmediate()` is non-deterministic; inside an I/O callback, `setImmediate()` **always** fires first.
- **Starvation bug:** Recursive `process.nextTick()` starves the `Poll` phase and timers forever.
- **Best practice:** Prefer `queueMicrotask()` or `setImmediate()` in modern code.', 'markdown', 'All 6 libuv event loop phases (Timers, Pending Callbacks, Idle/Prepare, Poll, Check, Close), nextTick vs Promise microtask drain priority, setTimeout(0) vs setImmediate ordering inside I/O vs top-level, and I/O starvation pitfalls.', 'gfg_aligned', NOW(), 3),
('t-16-4', 'c-16-1', 'CommonJS (`require`) vs ES Modules (`import`) & Package Scripts', 'Beginner', '## Overview

Node.js supports legacy **CommonJS (`CJS`)** (`require` / `module.exports`) and standard **ES Modules (`ESM`)** (`import` / `export`, [ES Modules](topic://t-8-18)). Modern projects default to ESM for static analysis, browser parity, and top-level `await`.

---

## CommonJS vs ES Modules

| Feature | CommonJS (`require`) | ES Modules (`import`) |
| --- | --- | --- |
| **Loading** | **Synchronous**, dynamic at runtime | **Async**, statically analyzed first |
| **Exports** | Copied value snapshots | **Live read-only bindings** |
| **Top-level `await`** | No | **Yes** |
| **Relative extensions** | Optional (`./utils`) | **Required** (`./utils.js`) |
| **Path globals** | `__filename`, `__dirname` | `import.meta.filename` / `dirname` (20.11+) |
| **Tree-shaking** | Difficult | Native static analysis |
| **Strict mode** | Opt-in (`''use strict''`) | Always enabled |

### Enabling ESM & Package Scripts

Use `"type": "module"` in `package.json`, or explicit `.mjs` / `.cjs` extensions. Npm/pnpm scripts automatically expose `./node_modules/.bin` on `PATH`.

```json
{
  "name": "buildora-api",
  "type": "module",
  "engines": { "node": ">=20.11.0" },
  "scripts": {
    "dev": "node --watch src/server.js",
    "start": "node src/server.js",
    "test": "node --test"
  }
}
```

### Live Bindings & `node:` Prefix

```javascript
// counter.js (ESM)
export let count = 0;
export const inc = () => { count += 1; };

// app.js (ESM)
import path from ''node:path''; // node: guarantees core module resolution
import { count, inc } from ''./counter.js'';

inc();
console.log(count); // 1 (live binding)
console.log(path.join(import.meta.dirname, ''config.json''));

// Load lazily or import ESM from CJS via dynamic import()
const mod = await import(''./feature.js'');
```

### Common Interop Traps

- **`ERR_MODULE_NOT_FOUND`:** Missing `.js` extension on relative ESM imports.
- **`require is not defined`:** Calling `require()` in ESM; use `import` or `createRequire(import.meta.url)` when bridging legacy tools.
- **No `node:` prefix:** Always write `node:fs/promises` to prevent accidental package shadowing.

---

## Interview Takeaways

- **Static vs dynamic:** ESM imports are hoisted and parsed before execution (enabling tree-shaking and top-level `await`); CJS `require()` runs inline synchronously.
- **Copy vs live binding:** Updating an exported counter reflects live in ESM importers, unlike destructured CJS primitives.
- **CJS ↔ ESM:** ESM can default-`import` CJS packages; CJS traditionally loads ESM asynchronously via `import()`.
- **Built-in dev tooling:** Use `node --watch` (Node 18.11+) and `node --test` instead of heavy extra dev dependencies.', 'markdown', 'CJS vs ESM comparison (sync vs static async loading, copied values vs live bindings, top-level await, file extensions, import.meta.dirname), node: prefix, CJS/ESM interop, and package.json scripts with node --watch.', 'gfg_aligned', NOW(), 4),
('t-16-5', 'c-16-2', 'Async File I/O (`fs/promises`) vs Blocking Sync Pitfalls', 'Beginner', '## Overview

Node''s `node:fs` module offers three styles: **Promise-based (`node:fs/promises`)**, **callbacks**, and **synchronous (`*Sync`)**. In concurrent servers, use **`fs/promises`** with [`async`/`await`](topic://t-8-15) or [streams](topic://t-16-10) so disk I/O never stalls the [event loop](topic://t-16-3).

---

## Comparing the Three `fs` APIs

| API Style | Blocks Event Loop? | Error Style | Use Case |
| --- | --- | --- | --- |
| **`node:fs/promises`** | No ([`libuv` pool](topic://t-16-2)) | `try`/`catch` | Default for APIs & CLIs |
| **Callbacks (`node:fs`)** | No | Error-first `(err, data)` | Legacy / hot paths |
| **Sync (`*Sync`)** | **Yes — stalls all users** | `try`/`catch` | Startup config / tiny scripts only |

---

## Safe Async File Operations

```javascript
import fs from ''node:fs/promises'';
import path from ''node:path'';

const dir = path.resolve(import.meta.dirname, ''data'');
const file = path.join(dir, ''notes.json'');

await fs.mkdir(dir, { recursive: true });
await fs.writeFile(file, JSON.stringify({ ok: true }), ''utf8'');
const raw = await fs.readFile(file, ''utf8'');
console.log(JSON.parse(raw));

// Act directly & catch err.code — skip existsSync() checks!
try {
  const stats = await fs.stat(file);
  console.log({ bytes: stats.size, isFile: stats.isFile() });
} catch (err) {
  if (err.code === ''ENOENT'') console.log(''Missing file'');
  else throw err;
}
```

### TOCTOU & Atomic Writes

- **Avoid TOCTOU races:** Do *not* call `fs.access()` / `existsSync()` before `readFile()` — another process can alter the file in between. Read directly and handle `ENOENT`.
- **Atomic writes:** Direct `writeFile()` truncates first; crashes corrupt data. Write to a temp sibling file, then call `fs.rename(tmp, target)`.
- **Large files:** `readFile()` buffers the entire file in RAM; use [`createReadStream()` + `pipeline()`](topic://t-16-11).

---

## Common File System Error Codes

| Code | Meaning | Fix |
| --- | --- | --- |
| `ENOENT` | File or directory missing | Return `404` or `mkdir({ recursive: true })` |
| `EACCES` / `EPERM` | Permission denied | Fix OS permissions / volume mode |
| `EEXIST` | Already exists (`wx` flag) | Handle conflict or use unique name |
| `EMFILE` | Too many open file descriptors | Limit concurrency / close streams |

---

## Interview Takeaways

- **Why `*Sync` breaks servers:** One 50ms `readFileSync` blocks JS execution for *every* concurrent request, spiking `p99` latency.
- **No check-then-act:** Skip `existsSync` + `readFile` to avoid TOCTOU bugs; handle `ENOENT` directly.
- **Prevent `EMFILE`:** Never run unbounded `Promise.all()` over tens of thousands of `readFile()` calls — batch concurrency.
- **Security:** Always validate resolved user-supplied paths to prevent traversal ([Paths](topic://t-16-6)).', 'markdown', 'node:fs/promises vs callbacks vs sync blocking pitfalls, TOCTOU avoidance (skip existsSync before readFile), atomic temp-file rename writes, common OS error codes (ENOENT, EACCES, EMFILE), and streaming large files.', 'gfg_aligned', NOW(), 1),
('t-16-6', 'c-16-2', 'Cross-Platform Paths (`path.join`, `path.resolve`), `os` & `url`', 'Beginner', '## Overview

Hardcoding `/` or `\` breaks apps across Linux/macOS and Windows. Node''s built-in `node:path`, `node:os`, and `node:url` modules provide cross-platform path handling, host info, and standards-compliant [URL parsing](topic://t-1-4).

---

## `path.join()` vs `path.resolve()`

| Method | Behavior | Leading `/` Segment | Output |
| --- | --- | --- | --- |
| **`path.join(...p)`** | Joins and normalizes segments | Normal segment | Relative *or* absolute |
| **`path.resolve(...p)`** | Resolves right-to-left (falls back to `cwd`) | **Resets** left segments | **Always absolute** |

```javascript
import path from ''node:path'';

path.join(''/var'', ''app'', ''../data'', ''a.json''); // ''/var/data/a.json''
path.join(''users'', ''/avatar.png'');             // ''users/avatar.png''
path.resolve(''src'', ''index.js'');               // ''<cwd>/src/index.js''
path.resolve(''/var/app'', ''/etc/passwd'');       // ''/etc/passwd'' (RESET!)

path.basename(''/logs/err.log'', ''.log'');        // ''err''
path.dirname(''/logs/err.log'');                 // ''/logs''
path.extname(''/logs/err.log'');                 // ''.log''
```

### Guarding Against Path Traversal

If a client requests `?file=../../.env`, naive `path.join(base, userFile)` escapes the folder! Resolve and verify the prefix **with `path.sep`** (so `/uploads-secret` cannot match `/uploads`):

```javascript
const UPLOADS = path.resolve(import.meta.dirname, ''uploads'');

function safePath(userInput) {
  const target = path.resolve(UPLOADS, path.basename(userInput));
  if (!target.startsWith(UPLOADS + path.sep)) throw new Error(''Invalid path'');
  return target;
}
```

---

## `node:os` & `node:url`

```javascript
import os from ''node:os'';
import { fileURLToPath, pathToFileURL } from ''node:url'';

console.log({
  platform: os.platform(),
  cpus: os.availableParallelism(), // Container/cgroup-aware CPU count (19.4+)
  tmpDir: os.tmpdir(),
});

// Prefer WHATWG URL / URLSearchParams over deprecated url.parse()
const u = new URL(''https://api.example.com/v1/items?page=2'');
u.searchParams.set(''limit'', ''20'');

// Converting between ESM file:// URLs and filesystem paths:
const filePath = fileURLToPath(import.meta.url);
const fileUrl = pathToFileURL(filePath).href;
```

Use `os.EOL` for native newlines and `os.availableParallelism()` when sizing [`cluster` / worker pools](topic://t-16-14).

---

## Interview Takeaways

- **`join` vs `resolve`:** `join` concatenates segments; `resolve` returns an absolute path and **resets** on any leading `/`.
- **Traversal check:** Always append `path.sep` when using `target.startsWith(baseDir)`.
- **Avoid `process.cwd()` for app assets:** Use `import.meta.dirname` (Node 20.11+) or `fileURLToPath(import.meta.url)` so paths stay stable regardless of launch directory.
- **Containers:** Prefer `os.availableParallelism()` over `os.cpus().length`.', 'markdown', 'path.join vs path.resolve (leading slash reset), path traversal defense using path.sep, node:os helpers (availableParallelism, EOL, tmpdir), and WHATWG URL/URLSearchParams with fileURLToPath/pathToFileURL.', 'gfg_aligned', NOW(), 2),
('t-16-7', 'c-16-2', 'Event-Driven Architecture with `EventEmitter`', 'Intermediate', '## Overview

Node core APIs (`http.Server`, [streams](topic://t-16-10), `net.Socket`, `process`) build on **`EventEmitter`** from `node:events`. It implements the **Observer / Pub-Sub pattern**: emitters trigger named events, and registered listener functions react to them.

```text
  emitter.emit(''order:created'', payload)
        +---> listener 1 (email)       [runs synchronously in order]
        +---> listener 2 (inventory)
        +---> listener 3 (analytics)
```

---

## Core API & Synchronous Execution

**`emit()` calls listeners synchronously in registration order.**

```javascript
import { EventEmitter, once } from ''node:events'';

class OrderBus extends EventEmitter {
  placeOrder(order) {
    this.emit(''order:created'', order);
  }
}

const bus = new OrderBus();
const onOrder = (o) => console.log(''Email:'', o.id);

bus.on(''order:created'', onOrder);
bus.once(''order:created'', (o) => console.log(''First order:'', o.id));
bus.on(''error'', (err) => console.error(''Bus error:'', err.message)); // REQUIRED!

bus.placeOrder({ id: ''ord_1'' }); // runs both synchronously
bus.off(''order:created'', onOrder); // detach to prevent leaks

// Promisified helper (supports AbortSignal)
const emitter = new EventEmitter();
setTimeout(() => emitter.emit(''ready'', 3000), 20);
const [port] = await once(emitter, ''ready'');
```

| Method | Purpose |
| --- | --- |
| `on(event, fn)` | Runs every time `event` emits |
| `once(event, fn)` | Runs once, then auto-detaches |
| `off(event, fn)` | Removes a specific function reference |
| `emit(event, ...args)` | Invokes listeners synchronously; returns boolean |
| `events.once(em, ev)` | Awaits one emit as a Promise |

---

## Common Pitfalls & Comparison

- **Unhandled `''error''` crashes Node:** Emitting `''error''` with zero listeners **throws synchronously** and kills the process ([Shutdown](topic://t-16-13)).
- **Memory leaks:** Attaching listeners inside request handlers without `.off()` leaks closures ([Memory Leaks](topic://t-8-22)). Heed `MaxListenersExceededWarning` (default `10` listeners) instead of silencing it.
- **`this` binding:** Regular listener functions bind `this` to the emitter; arrow functions capture lexical `this`.

| Mechanism | Scope | Delivery | Backpressure |
| --- | --- | --- | --- |
| **`EventEmitter`** | In-process | Sync fire-and-forget | None |
| **Streams** | In-process | Chunked | **Yes** |
| **Redis Pub/Sub / Queues** | Distributed ([Queues](topic://t-25-7)) | Networked | Queue depth |

---

## Interview Takeaways

- **Sync or async?** `emit()` executes listeners **synchronously** in registration order.
- **Special `''error''` event:** Always attach an `''error''` listener or Node throws an uncaught exception.
- **`MaxListenersExceededWarning`:** Treat it as a leak indicator, not something to mute with `setMaxListeners(0)`.
- **Single-process only:** Events do not persist or cross process/container boundaries.', 'markdown', 'EventEmitter pub-sub mechanics, synchronous emit execution order, on/once/off/events.once, unhandled error event crashes, MaxListenersExceededWarning memory leaks, and comparison with streams and distributed queues.', 'gfg_aligned', NOW(), 3),
('t-16-8', 'c-16-2', 'Hashing, Random Bytes & HMAC Verification with `crypto`', 'Intermediate', '## Overview

`node:crypto` wraps OpenSSL for **hashing**, **CSPRNG randomness**, **HMAC verification**, and **timing-safe equality**. Never use `Math.random()` for tokens/OTPs, and never store passwords with fast hashes like SHA-256 ([Password Hashing](topic://t-24-4)).

---

## Choosing the Right Primitive

| Goal | API / Algorithm | Reversible? |
| --- | --- | --- |
| File checksum / cache key | `createHash(''sha256'')` | No |
| Webhook / API signature | `createHmac(''sha256'', secret)` | No |
| Tokens, IDs, CSRF secrets | `randomBytes(32)` / `randomUUID()` | N/A |
| Passwords | `crypto.scrypt()` (or `argon2`/`bcrypt`) | No |
| Secret comparison | `crypto.timingSafeEqual()` | N/A |
| Encrypted data at rest | `aes-256-gcm` (`createCipheriv`) | **Yes** |

---

## Practical Recipes

```javascript
import crypto from ''node:crypto'';
import fs from ''node:fs'';
import { promisify } from ''node:util'';

// 1. Secure random tokens & UUIDs
const token = crypto.randomBytes(32).toString(''base64url'');
const requestId = crypto.randomUUID();

// 2. Streaming SHA-256 for large files (constant memory)
export function hashFile(filePath) {
  return new Promise((resolve, reject) => {
    const hash = crypto.createHash(''sha256'');
    fs.createReadStream(filePath)
      .on(''data'', (chunk) => hash.update(chunk))
      .on(''end'', () => resolve(hash.digest(''hex'')))
      .on(''error'', reject);
  });
}

// 3. Timing-safe HMAC webhook verification (must use RAW body bytes!)
export function verifySignature(rawBodyBuf, sigHex, secret) {
  const expected = crypto.createHmac(''sha256'', secret).update(rawBodyBuf).digest();
  const received = Buffer.from(sigHex, ''hex'');
  if (expected.length !== received.length) return false; // Avoid RangeError
  return crypto.timingSafeEqual(expected, received);
}

// 4. Salted password hash with scrypt (runs on libuv thread pool)
const scryptAsync = promisify(crypto.scrypt);
export async function hashPassword(password) {
  const salt = crypto.randomBytes(16).toString(''hex'');
  const key = await scryptAsync(password, salt, 64);
  return `${salt}:${key.toString(''hex'')}`;
}
```

Fast hashes let GPUs try billions of guesses per second; `scrypt`/`argon2`/`bcrypt` add salt and deliberate CPU/memory cost on the [`libuv` pool](topic://t-16-2).

---

## Interview Takeaways

- **Encoding vs Hashing vs Encryption:** Base64 encodes (no secret); AES encrypts (reversible with key); SHA-256 hashes (one-way); HMAC adds a secret key for authenticity.
- **Why not SHA-256 for passwords?** Too fast to stop GPU brute-forcing — always use salted `argon2`, `bcrypt`, or `scrypt`.
- **Why `timingSafeEqual()`?** Regular `===` leaks byte-by-byte mismatch timing; check equal buffer length first.
- **Raw bytes for HMAC:** Re-serializing parsed JSON alters whitespace/key order and breaks signatures.', 'markdown', 'SHA-256 hashing and streaming file hashes, CSPRNG randomBytes/randomUUID, HMAC-SHA256 webhook signature verification over raw bytes, timingSafeEqual side-channel defense, and salted scrypt password hashing.', 'gfg_aligned', NOW(), 4),
('t-16-9', 'c-16-3', 'Binary Data Handling with `Buffer` & Encodings', 'Intermediate', '## Overview

JS strings store UTF-16 text, which is unsafe and inefficient for raw binary data (files, TCP packets, images, crypto). Node''s global **`Buffer`** (a `Uint8Array` subclass) represents fixed-length byte sequences allocated outside V8''s string heap.

```text
String:   "Hi!"   (UTF-16 chars)
Buffer:   [ 0x48 | 0x69 | 0x21 ]   (3 raw bytes)
Base64:   "SGkh"  (ASCII encoding of those 3 bytes)
```

---

## Safe Buffer Creation

Never use deprecated `new Buffer(n)` — it could expose uninitialized RAM containing old secrets.

| Method | Zero-Filled? | Purpose |
| --- | --- | --- |
| **`Buffer.from(x, enc)`** | Copies input | Create from string, array, or `Buffer` |
| **`Buffer.alloc(size)`** | **Yes** (safe) | Fixed zero-filled buffer |
| **`Buffer.allocUnsafe(size)`** | **No** (old RAM) | Hot paths *only* if overwritten immediately |
| **`Buffer.concat(list)`** | Copies | Join [stream](topic://t-16-10) chunks into one buffer |

```javascript
const b1 = Buffer.from(''Hello'', ''utf8''); // <Buffer 48 65 6c 6c 6f>
const b2 = Buffer.alloc(4);              // <Buffer 00 00 00 00>
const joined = Buffer.concat([b1, Buffer.from('' Node'')]);

console.log(b1.length);                  // 5 bytes
console.log(b1.toString(''hex''));         // ''48656c6c6f''
console.log(b1.toString(''base64''));      // ''SGVsbG8=''
console.log(b1.toString(''base64url''));   // URL-safe (no + / =)
console.log(joined.toString(''utf8''));    // ''Hello Node''
```

---

## Encodings & Common Traps

| Encoding | Use Case | Size vs Raw |
| --- | --- | --- |
| `utf8` | Default text (JSON, HTML) | 1–4 bytes/char |
| `hex` | Checksums, [crypto digests](topic://t-16-8) | 2x |
| `base64` / `base64url` | Binary inside JSON/URLs/JWTs | ~1.33x |

- **Byte length vs string length:** `str.length` counts UTF-16 code units, **not** UTF-8 bytes! Using `body.length` in HTTP `Content-Length` truncates emojis/non-ASCII text:
  ```javascript
  const text = ''Namaste 🙏'';
  console.log(text.length, Buffer.byteLength(text)); // 10 vs 12 bytes!
  ```
- **Multi-byte stream split:** A 4-byte emoji can split across two stream chunks; use `stream.setEncoding(''utf8'')` or `StringDecoder` to avoid garbled `` characters.
- **Shared memory slice:** `buf.subarray(0, 4)` shares the underlying bytes — mutating it mutates `buf`.

---

## Interview Takeaways

- **Why `Buffer` exists:** Direct raw byte handling outside V8''s UTF-16 strings for I/O, networking, and crypto.
- **Deprecated `new Buffer()`:** Returned uninitialized RAM when given a number; use `Buffer.from()` / `Buffer.alloc()`.
- **HTTP `Content-Length` bug:** Always measure bytes via `Buffer.byteLength(str, ''utf8'')`.
- **Base64 overhead:** ~33% larger than binary — stream raw files for uploads ([`multipart/form-data`](topic://t-25-3)).', 'markdown', 'Raw binary Buffer representation, Buffer.from/alloc/allocUnsafe vs deprecated new Buffer, encodings (utf8, hex, base64, base64url), Buffer.byteLength vs string length, multi-byte UTF-8 chunk splitting, and shared subarray views.', 'gfg_aligned', NOW(), 1),
('t-16-10', 'c-16-3', 'Readable, Writable, Duplex & Transform Streams', 'Intermediate', '## Overview

Streams process data **chunk by chunk** instead of buffering entire files or request bodies into RAM. Built on [`EventEmitter`](topic://t-16-7) and [`Buffer`](topic://t-16-9), streams let Node serve or transform multi-GB payloads with constant memory and low **Time To First Byte (TTFB)**.

```text
  [File] ---> Readable ---> Transform ---> Writable ---> [HTTP res]
               (chunks)     (e.g. gzip)     (sink)
```

---

## The Four Stream Types

| Type | Direction | Implement | Examples |
| --- | --- | --- | --- |
| **Readable** | Source → Consumer | `_read()` | `fs.createReadStream`, `req` |
| **Writable** | Producer → Sink | `_write()` | `fs.createWriteStream`, `res` |
| **Duplex** | Independent R & W | `_read` + `_write` | `net.Socket`, WebSocket |
| **Transform** | Output derived from input | `_transform()` | `zlib.createGzip()`, `crypto.createHash()` |

---

## Consuming & Building Streams

A `Readable` starts **paused** (pull via `.read()` or `for await...of`) and enters **flowing** mode when attaching `''data''`, calling `.resume()`, or piping.

```javascript
import fs from ''node:fs'';
import { Transform, Readable } from ''node:stream'';

// Modern async iteration
let lines = 0;
for await (const chunk of fs.createReadStream(''app.log'', ''utf8'')) {
  lines += chunk.split(''\n'').length - 1;
}

// Custom Transform stream
const upperCase = new Transform({
  transform(chunk, _enc, cb) {
    try {
      this.push(chunk.toString(''utf8'').toUpperCase());
      cb();
    } catch (err) {
      cb(err);
    }
  },
});

// Quick Readable from an async generator
const idStream = Readable.from(async function* () {
  for (let i = 1; i <= 5; i++) yield `id_${i}\n`;
}());
```

### Key Events & `highWaterMark`

- **Readable:** `''data''`, `''end''`, `''error''`, `''close''`.
- **Writable:** `''drain''` (safe to resume), `''finish''` (flushed), `''error''`, `''close''`.
- **`highWaterMark`:** Internal buffer threshold before signaling pause (default **16 KB**, **64 KB** for `fs.createReadStream`, **16 objects** when `objectMode: true`).

---

## Interview Takeaways

- **Why streams?** Constant `O(1)` memory footprint regardless of file size, plus faster TTFB.
- **Duplex vs Transform:** Both are readable & writable; Duplex directions are independent (TCP socket), while Transform computes output from input (gzip).
- **`objectMode: true`:** Enables streaming JS objects instead of only `Buffer`/strings (`highWaterMark` counts objects, not bytes).
- **Avoid raw `.pipe()`:** Use [`stream.pipeline()`](topic://t-16-11) for error forwarding and leak-free cleanup.', 'markdown', 'The 4 Node stream types (Readable, Writable, Duplex, Transform), paused vs flowing modes, for await...of consumption, custom Transform streams, objectMode, lifecycle events, and highWaterMark defaults.', 'gfg_aligned', NOW(), 2),
('t-16-11', 'c-16-3', '`stream.pipeline()`, Backpressure & Memory-Safe Large File Processing', 'Advanced', '## Overview

If a fast **Readable** (SSD at 500 MB/s) feeds a slow **Writable** (network client at 5 MB/s), unread chunks pile up in RAM until the process OOMs. **Backpressure** pauses the producer until the consumer drains — and **`stream.pipeline()`** wires backpressure, error forwarding, and cleanup automatically.

```text
  Fast SSD (500 MB/s)                 Slow Client (5 MB/s)
  [Readable] --chunk--> [Buffer] --write--> [Socket]
               <-- write() === false (PAUSE)
               <-- ''drain'' event     (RESUME)
```

---

## How Backpressure Works

When `writable.write(chunk)` returns `false`, its buffer has hit `highWaterMark`. The producer must pause and wait for `''drain''` before sending more data.

```javascript
function copyWithBackpressure(readable, writable) {
  readable.on(''data'', (chunk) => {
    if (!writable.write(chunk)) {
      readable.pause();
      writable.once(''drain'', () => readable.resume());
    }
  });
}
```

---

## `.pipe()` vs `stream.pipeline()`

| Behavior | `a.pipe(b).pipe(c)` | `await pipeline(a, b, c)` |
| --- | --- | --- |
| **Backpressure** | Automatic | Automatic |
| **Error propagation** | **No** — listener needed on *each* stream | **Yes** — single `try`/`catch` |
| **Destroy on error / close** | **No** — **leaks FDs & sockets** | **Yes** — tears down entire chain |
| **Async / `AbortSignal`** | No | **Yes** (`node:stream/promises`) |

```javascript
import fs from ''node:fs'';
import zlib from ''node:zlib'';
import readline from ''node:readline'';
import { pipeline } from ''node:stream/promises'';

// Production-safe compress pipeline with cancellation support
export async function compressFile(src, dest, signal) {
  await pipeline(
    fs.createReadStream(src),
    zlib.createGzip(),
    fs.createWriteStream(dest),
    { signal }
  );
}

// Memory-safe line-by-line log scan
export async function countErrors(logPath) {
  const rl = readline.createInterface({
    input: fs.createReadStream(logPath),
    crlfDelay: Infinity,
  });
  let count = 0;
  for await (const line of rl) {
    if (line.includes(''"level":"error"'')) count += 1;
  }
  return count;
}
```

---

## Common Pitfalls

- **Client disconnect leak:** With raw `.pipe()`, an aborted HTTP download leaves `fs.createReadStream` open, leaking FDs (`EMFILE`). Pass an `AbortSignal` to `pipeline()` so upstream closes immediately.
- **Huge `highWaterMark`:** Raising it to tens of MB defeats constant-memory streaming under concurrency.

---

## Interview Takeaways

- **Backpressure:** Consumer signals producer to pause (`write() === false`) until its buffer empties (`''drain''`).
- **Why `pipeline()` replaces `.pipe()`:** `.pipe()` does neither error forwarding nor stream destruction on failure — causing memory and FD leaks.
- **Scaling win:** Streaming a 2 GB file via `createReadStream` + `Transform` + `pipeline()` holds flat tens-of-MB RSS instead of crashing.', 'markdown', 'Backpressure flow control (write() returning false and drain events), why stream.pipeline() replaces .pipe() for error propagation and FD cleanup, AbortSignal cancellation, and memory-safe readline log processing.', 'gfg_aligned', NOW(), 3),
('t-16-12', 'c-16-4', '`http.createServer`, Headers & Streaming HTTP Responses', 'Intermediate', '## Overview

Frameworks like [Express.js](topic://t-18-1) sit directly atop Node''s **`node:http`** module. Understanding `http.createServer`, headers, bounded body parsing, and streaming responses reveals how Node executes every [HTTP request-response cycle](topic://t-1-5).

```text
  HTTP Client --> http.createServer((req, res) => ...)
    req: http.IncomingMessage (Readable stream: method, url, headers, body)
    res: http.ServerResponse  (Writable stream: statusCode, headers, body)
```

---

## Minimal Raw HTTP Server

```javascript
import http from ''node:http'';

const MAX_BYTES = 1024 * 1024; // 1 MB DoS guard

async function readJsonBody(req) {
  const chunks = [];
  let size = 0;
  for await (const chunk of req) {
    size += chunk.length;
    if (size > MAX_BYTES) {
      throw Object.assign(new Error(''Payload too large''), { statusCode: 413 });
    }
    chunks.push(chunk);
  }
  return chunks.length ? JSON.parse(Buffer.concat(chunks).toString(''utf8'')) : null;
}

const server = http.createServer(async (req, res) => {
  const url = new URL(req.url ?? ''/'', `http://${req.headers.host}`);

  if (req.method === ''GET'' && url.pathname === ''/health'') {
    const body = JSON.stringify({ status: ''ok'' });
    res.writeHead(200, {
      ''Content-Type'': ''application/json; charset=utf-8'',
      ''Content-Length'': Buffer.byteLength(body),
    });
    return res.end(body);
  }

  if (req.method === ''POST'' && url.pathname === ''/echo'') {
    try {
      const data = await readJsonBody(req);
      res.writeHead(201, { ''Content-Type'': ''application/json'' });
      return res.end(JSON.stringify({ received: data }));
    } catch (err) {
      res.writeHead(err.statusCode ?? 400, { ''Content-Type'': ''application/json'' });
      return res.end(JSON.stringify({ error: err.message }));
    }
  }

  res.writeHead(404, { ''Content-Type'': ''application/json'' });
  res.end(JSON.stringify({ error: ''Not Found'' }));
});

server.listen(3000);
```

---

## Headers, Streaming & Proxy Timeouts

| API | Behavior |
| --- | --- |
| `res.setHeader(k, v)` | Sets/updates a header before headers flush |
| `res.writeHead(status, hdrs)` | Locks status code & headers together |
| `req.headers` | Incoming headers (automatically **lowercased** by Node) |
| `res.headersSent` | `true` once headers flush (no status edits allowed after) |

Because `res` is a Writable [stream](topic://t-16-10), stream large files with [`pipeline()`](topic://t-16-11):

```javascript
res.writeHead(200, { ''Content-Type'': ''text/csv'' });
await pipeline(fs.createReadStream(''./report.csv''), res);
```

Behind Nginx or AWS ALB ([reverse proxy](topic://t-1-22)), set `server.keepAliveTimeout` **higher** than the proxy''s idle timeout (e.g., `65_000` vs `60_000`) to avoid random `502 Bad Gateway` races.

---

## Interview Takeaways

- **`req`/`res` are streams:** `req` is Readable, `res` is Writable.
- **Guard body size:** Always cap collected byte length to prevent OOM DoS crashes.
- **`ERR_HTTP_HEADERS_SENT`:** Caused by writing headers/responses twice (often missing `return`).
- **`keepAliveTimeout` trap:** Keep Node''s timeout slightly above the upstream load balancer''s idle timeout.', 'markdown', 'Raw node:http IncomingMessage/ServerResponse streams, bounded JSON body parsing, header APIs and lowercased req.headers, streaming downloads with pipeline(), and keepAliveTimeout alignment behind reverse proxies.', 'gfg_aligned', NOW(), 1),
('t-16-13', 'c-16-4', 'Graceful Shutdown (`SIGINT`/`SIGTERM`) & Unhandled Rejections', 'Intermediate', '## Overview

Killing a Node server abruptly drops active HTTP requests, corrupts mid-flight writes, and leaks database connections. **Graceful shutdown** handles `SIGINT` / `SIGTERM`, stops accepting new traffic, drains active requests, closes pools, and exits with clean [exit codes](topic://t-2-2).

```text
  SIGTERM / SIGINT received
        v
  1. Mark /ready -> 503 (load balancer stops sending traffic)
  2. server.close() + closeIdleConnections()
  3. Close DB pool, Redis, queues
  4. Exit(0)  [or force exit(1) after timeout e.g. 10s]
```

---

## Signals & Fatal Process Events

| Signal / Event | Source | Action |
| --- | --- | --- |
| **`SIGINT`** | `Ctrl+C` in terminal | Graceful shutdown, exit `0` |
| **`SIGTERM`** | Docker / K8s / PM2 stop | Graceful shutdown, exit `0` |
| **`SIGKILL`** | Forced `kill -9` | Uncatchable immediate kill |
| **`uncaughtException`** | Uncaught sync throw | Log, brief drain, **exit `1`** |
| **`unhandledRejection`** | Unhandled rejected Promise | Log, brief drain, **exit `1`** |

---

## Production Shutdown Pattern

```javascript
import http from ''node:http'';

const server = http.createServer((_req, res) => res.end(''ok''));
let shuttingDown = false;

async function shutdown(signal, exitCode = 0) {
  if (shuttingDown) return;
  shuttingDown = true;
  console.log(`[${signal}] Draining connections...`);

  // Force exit if keep-alive or hung DB prevents clean exit
  setTimeout(() => process.exit(1), 10_000).unref();

  try {
    await new Promise((resolve, reject) => {
      server.close((err) => (err ? reject(err) : resolve()));
      server.closeIdleConnections?.(); // Node 18.2+
    });
    // await dbPool.end();
    // await redis.quit();
    process.exit(exitCode);
  } catch (err) {
    console.error(''Shutdown error:'', err);
    process.exit(1);
  }
}

process.on(''SIGTERM'', () => shutdown(''SIGTERM'', 0));
process.on(''SIGINT'', () => shutdown(''SIGINT'', 0));
process.on(''unhandledRejection'', (err) => {
  console.error(''Unhandled Rejection:'', err);
  shutdown(''unhandledRejection'', 1);
});
process.on(''uncaughtException'', (err) => {
  console.error(''Uncaught Exception:'', err);
  shutdown(''uncaughtException'', 1);
});

server.listen(3000);
```

### Docker & Orchestrator Note

Run `node src/server.js` directly as PID 1 (not buried in shell wrappers) so `SIGTERM` reaches Node cleanly ([Docker Health Checks](topic://t-29-6)).

---

## Interview Takeaways

- **`SIGTERM` vs `SIGINT` vs `SIGKILL`:** `SIGTERM` is a polite orchestrator stop, `SIGINT` is `Ctrl+C`, and `SIGKILL` cannot be caught.
- **Why `.unref()` + `closeIdleConnections()`?** Idle HTTP keep-alive sockets keep `server.close()` waiting indefinitely without them.
- **Never ignore fatal errors:** After `uncaughtException`, in-memory state may be corrupted — log, drain briefly, exit `1`, and let the orchestrator restart a clean process.
- **Node 15+ default:** Unhandled promise rejections terminate the process by default.', 'markdown', 'SIGINT vs SIGTERM vs SIGKILL, draining active requests with server.close() and closeIdleConnections(), .unref() safety timeout, handling uncaughtException and unhandledRejection safely, and PID 1 signal forwarding.', 'gfg_aligned', NOW(), 2),
('t-16-14', 'c-16-4', '`cluster` & `worker_threads` Overview for CPU-Bound Tasks', 'Advanced', '## Overview

One Node.js process runs JS on **one CPU core** ([V8 & `libuv`](topic://t-16-2)). To use multi-core servers, Node provides **`node:cluster`** (multi-process HTTP scaling) and **`node:worker_threads`** (multi-threaded CPU offloading).

```text
node:cluster (Multi-Process)         node:worker_threads (Multi-Thread)
+---------------------------+        +-------------------------------+
| Primary (port 3000)       |        | Single Process                |
|  +-> Worker Proc 1 (V8)   |        |  +-> Main Thread (Event Loop) |
|  +-> Worker Proc 2 (V8)   |        |  +-> Worker Thread 1 (CPU)    |
| Isolated heaps + IPC      |        |  +-> Worker Thread 2 (CPU)    |
+---------------------------+        | MessagePort / SharedArrayBuf  |
                                     +-------------------------------+
```

---

## Comparing Concurrency Primitives

| Feature | `node:cluster` | `node:worker_threads` | `node:child_process` |
| --- | --- | --- | --- |
| **Model** | Multiple Node processes | Multiple threads, **one** process | Any OS binary (`ffmpeg`, Python) |
| **Memory** | Isolated heaps | Isolated V8; **can share** `SharedArrayBuffer` | Isolated |
| **Shared Port** | **Yes** (load-balanced) | No | No |
| **Crash Isolation** | Strong | Unhandled crash affects thread/process | Strong |
| **Best For** | Scaling HTTP servers | CPU-bound JS (hashing, parsing) | External CLI tools |

---

## 1. `node:cluster` HTTP Scaling

```javascript
import cluster from ''node:cluster'';
import http from ''node:http'';
import os from ''node:os'';

if (cluster.isPrimary) {
  for (let i = 0; i < os.availableParallelism(); i++) cluster.fork();
  cluster.on(''exit'', () => cluster.fork()); // Auto-restart crashed workers
} else {
  http.createServer((_req, res) => {
    res.end(`Worker PID ${process.pid}`);
  }).listen(3000);
}
```

Workers do **not** share JS memory — externalize sessions, rate limits, and pub/sub to [Redis](topic://t-25-6) ([Stateless Scaling](topic://t-30-1)). In Docker/Kubernetes, teams typically run one Node process per container and scale replicas instead of `cluster`.

---

## 2. `node:worker_threads` for CPU Tasks

```javascript
// worker.js
import { parentPort, workerData } from ''node:worker_threads'';
const fib = (n) => (n <= 1 ? n : fib(n - 1) + fib(n - 2));
parentPort.postMessage(fib(workerData.n));

// main.js
import { Worker } from ''node:worker_threads'';
export const runCpuTask = (n) => new Promise((resolve, reject) => {
  const w = new Worker(new URL(''./worker.js'', import.meta.url), { workerData: { n } });
  w.once(''message'', resolve);
  w.once(''error'', reject);
  w.once(''exit'', (code) => code !== 0 && reject(new Error(`Exit ${code}`)));
});
```

In production, reuse a **fixed worker pool** (e.g., `piscina`) rather than spawning a thread per request.

---

## Interview Takeaways

- **Which tool when?** `cluster` (or replicas) scales concurrent HTTP across cores; `worker_threads` offloads **CPU-bound** JS so the event loop stays responsive.
- **Not for I/O:** Don''t wrap DB queries or `fetch()` in `worker_threads` — async I/O already scales better on the main loop.
- **Memory sharing:** `worker_threads` support zero-copy `ArrayBuffer` transfer and `SharedArrayBuffer` + `Atomics`.
- **Stay stateless:** Multi-process workers break in-memory caches and sessions.', 'markdown', 'Comparison of cluster (multi-process HTTP scaling), worker_threads (multi-threaded CPU offloading), and child_process; stateless worker requirements; SharedArrayBuffer vs IPC; and worker pool reuse.', 'gfg_aligned', NOW(), 3),
('t-18-1', 'c-18-1', 'Express Setup & Layered Architecture (Routes -> Controllers -> Services)', 'Beginner', '## Overview

**Express.js** is a minimal framework over Node''s [`node:http`](topic://t-16-12) module. Because Express imposes no folder structure, production APIs use a **layered architecture** — **Routes → Controllers → Services → Repositories** — keeping HTTP concerns, domain rules, and database queries decoupled and testable.

```text
  HTTP Request
       v
  [Routes]       Path + verb -> middleware -> controller
       v
  [Controllers]  Read req, call service, send HTTP res
       v
  [Services]     Pure business logic (NO req/res!)
       v
  [Repository]   SQL / MongoDB queries & external APIs
```

---

## Layer Responsibilities

| Layer | Knows `req`/`res`? | Knows DB? | Job |
| --- | --- | --- | --- |
| **Routes** (`*.routes.js`) | Wires handlers | No | Paths, auth, [validation](topic://t-18-9) |
| **Controllers** (`*.controller.js`) | **Yes** | No | Reads input, calls service, sends [status code](topic://t-1-7) |
| **Services** (`*.service.js`) | **No** | Via repo | Domain rules, throws typed errors |
| **Repositories** (`*.repo.js`) | **No** | **Yes** | Parameterized DB queries / ORM |

---

## Splitting `app.js` and `server.js`

Exporting `app` separately from `app.listen()` lets [Supertest](topic://t-29-2) import your API without binding a port or hitting `EADDRINUSE` ([TCP Ports](topic://t-2-3)).

```javascript
// src/app.js
import express from ''express'';
import { noteRouter } from ''./modules/notes/note.routes.js'';
import { notFoundHandler, errorHandler } from ''./middleware/error.js'';

export const app = express();
app.disable(''x-powered-by'');
app.use(express.json({ limit: ''100kb'' }));

app.get(''/api/health'', (_req, res) => res.json({ status: ''ok'' }));
app.use(''/api/v1/notes'', noteRouter);
app.use(notFoundHandler);
app.use(errorHandler);

// src/server.js
import { app } from ''./app.js'';
app.listen(Number(process.env.PORT ?? 3000));
```

### Thin Controller & Pure Service

```javascript
// note.controller.js
import * as noteService from ''./note.service.js'';
export async function createNote(req, res) {
  const note = await noteService.create(req.user.id, req.validated.body);
  return res.status(201).json({ data: note });
}

// note.service.js (unit-testable with zero HTTP mocking)
export async function create(userId, { title, body }) {
  return noteRepo.insert({ userId, title: title.trim(), body });
}
```

In **Express 5**, rejected async route Promises auto-forward to error middleware; in **Express 4**, wrap them or call `next(err)` ([Error Middleware](topic://t-18-7)).

---

## Interview Takeaways

- **Why keep `req`/`res` out of services?** Services stay reusable (CLI, queues, crons) and trivial to unit test.
- **Why split `app.js` from `server.js`?** Clean port-free Supertest integration tests.
- **Fat controller anti-pattern:** Mixing SQL, validation, and HTTP formatting in one callback destroys maintainability.', 'markdown', 'Layered Express architecture (Routes -> Controllers -> Services -> Repositories), separating app.js from server.js for Supertest testability, thin controllers, pure services without req/res, and Express 4 vs 5 async note.', 'gfg_aligned', NOW(), 1),
('t-18-2', 'c-18-1', 'Route Handlers, Params, Query Strings & Modular `express.Router()`', 'Beginner', '## Overview

Express matches requests by **HTTP method + URL path** in **declaration order** (first match wins unless `next()` is called). Grouping endpoints with **`express.Router()`** turns a giant `app.js` into modular, feature-scoped routers.

---

## Request Input Sources

| Property | Source | Example | Typical Use |
| --- | --- | --- | --- |
| **`req.params`** | Path `:id` | `/users/42/posts/9` → `{ id: ''42'', postId: ''9'' }` | Resource identity |
| **`req.query`** | After `?` | `?page=2&role=admin` → `{ page: ''2'', role: ''admin'' }` | Filter, sort, paginate |
| **`req.body`** | Parsed body | `POST /users` JSON | Create / update payloads |
| **`req.headers`** | HTTP headers | `req.get(''Authorization'')` | Auth tokens, request IDs |

> **Type trap:** `req.params` and `req.query` values arrive as **strings** (or arrays when repeated) — always coerce and validate via [Zod](topic://t-18-9).

---

## Modular Nested Routing

```javascript
// modules/posts/post.routes.js
import { Router } from ''express'';
import * as ctrl from ''./post.controller.js'';

// mergeParams: true exposes parent :userId inside this child router!
export const postRouter = Router({ mergeParams: true });

// Place STATIC routes BEFORE dynamic :param routes!
postRouter.get(''/trending'', ctrl.getTrending);

postRouter.route(''/'')
  .get(ctrl.listPosts)
  .post(ctrl.createPost);

postRouter.route(''/:postId'')
  .get(ctrl.getPost)
  .patch(ctrl.updatePost)
  .delete(ctrl.deletePost);

// app.js
userRouter.use(''/:userId/posts'', postRouter);
app.use(''/api/v1/users'', userRouter);
```

---

## Classic Routing Gotchas

1. **Route shadowing:** Defining `GET /:id` *before* `GET /me` captures `''me''` as `req.params.id`. Always put static paths above dynamic ones.
2. **Missing `mergeParams: true`:** Nested routers cannot see parent `:userId` without it.
3. **Express 5 wildcards:** Use named wildcards (`/{*splat}`) instead of bare `*`.
4. **`app.use()` vs `app.all()`:** `use(''/api'', fn)` matches *prefixes* across all verbs (and trims `/api` from `req.url`); `all(''/api'', fn)` matches the *exact* path across all verbs.
5. **Query pollution:** `?tag=a&tag=b` turns `req.query.tag` into an array — guard with schema validation to avoid string-method crashes.

---

## Interview Takeaways

- **Static before dynamic:** Always mount `/users/me` before `/users/:id`.
- **`mergeParams: true`:** Required for nested routers reading parent path params.
- **`params` vs `query`:** Path params identify mandatory resource hierarchy; query params apply optional filtering/sorting/pagination.
- **Never trust raw types:** Coerce and validate params/queries at the boundary.', 'markdown', 'req.params vs req.query vs req.body vs req.headers, modular express.Router() with mergeParams: true, static-before-dynamic route ordering, Express 5 wildcard syntax, app.use vs app.all, and query pollution traps.', 'gfg_aligned', NOW(), 2),
('t-18-3', 'c-18-1', 'Request/Response Helpers & Accurate HTTP Status Codes', 'Beginner', '## Overview

Express enriches [`node:http`](topic://t-16-12) `req`/`res` with helpers for headers, JSON responses, redirects, downloads, and [HTTP status codes](topic://t-1-7). Accurate status codes keep clients, CDNs, monitors, and `fetch()` `res.ok` checks reliable.

---

## Essential `res` Helpers

| Helper | Behavior | Note |
| --- | --- | --- |
| `res.status(code)` | Sets status (chainable) | Does **not** end response |
| `res.json(obj)` | Sets JSON header, serializes, ends | Default for REST APIs |
| `res.send(val)` | Sends text, Buffer, or JSON | Avoid `res.send(200)` (deprecated) |
| `res.status(204).end()` | Ends cleanly with **no body** | Preferred for `DELETE` |
| `res.redirect(308, url)` | Sets `Location` redirect | Default `302`; `307`/`308` preserve method |
| `res.set(k, v)` | Sets response header | Read via `req.get(''Authorization'')` |
| `res.download(file)` | Streams attachment download | Guard against traversal ([Paths](topic://t-16-6)) |
| `res.cookie(k, v, opt)` | Sets `Set-Cookie` | Use `httpOnly`, `secure`, `sameSite` ([Cookies](topic://t-24-6)) |

---

## CRUD → Status Code Map

| Action | Success | Common Failures |
| --- | --- | --- |
| `GET /items` | `200` (return `[]`, not `404`) | `400`, `401`, `403` |
| `GET /items/:id` | `200` | `400` bad ID, `404` missing |
| `POST /items` | **`201`** + `Location` header | `400`/`422`, `409` conflict |
| `PUT`/`PATCH /items/:id` | `200` or `204` | `400`/`422`, `404`, `409` |
| `DELETE /items/:id` | **`204`** (empty) or `200` | `403`, `404` |
| Async job queued | **`202 Accepted`** | `429` + `Retry-After` |

```javascript
export async function createProject(req, res) {
  const project = await projectService.create(req.validated.body);
  return res.status(201).location(`/api/v1/projects/${project.id}`).json({ data: project });
}

export async function deleteProject(req, res) {
  await projectService.remove(req.params.id);
  return res.status(204).end();
}
```

---

## Classic Mistakes

- **Missing `return` on early responses:**
  ```javascript
  if (!user) res.status(404).json({ error: ''Not found'' }); // BUG!
  res.json({ data: user }); // ERR_HTTP_HEADERS_SENT
  ```
- **`200 OK` with `{ error: true }`:** Breaks HTTP caching, alerts, and `res.ok`.
- **`404` on empty lists:** Zero search matches should return `200` with `{ data: [] }`.
- **Body attached to `204`:** HTTP forbids bodies on `204 No Content`.

---

## Interview Takeaways

- **`204` vs `200`:** `204` returns no body; return `200` only if sending JSON back.
- **`401` vs `403`:** `401` = unauthenticated; `403` = authenticated but forbidden.
- **`409` vs `422`:** `409` = state conflict (duplicate key); `422` = valid JSON failing validation rules.
- **Always `return` early responses** to avoid `ERR_HTTP_HEADERS_SENT`.', 'markdown', 'Express res/req helpers (status, json, send, sendStatus, redirect, download, cookie), CRUD-to-status mapping (200, 201+Location, 204, 400, 401, 403, 404, 409, 422, 429), returning early to avoid ERR_HTTP_HEADERS_SENT.', 'gfg_aligned', NOW(), 3),
('t-18-4', 'c-18-2', 'Middleware Lifecycle (`req`, `res`, `next`) & Execution Order', 'Beginner', '## Overview

Express runs incoming requests through a sequential **middleware pipeline**. Every standard middleware receives `(req, res, next)` and may inspect/mutate `req`/`res`, end the response, or pass control onward with `next()`.

```text
  Request
    v
  [1. helmet / requestId / logger]  --next()-->
    v
  [2. express.json()]               --next()-->
    v
  [3. auth / validate]              --next()--> (or res.status(401)...)
    v
  [4. Route Controller]             --res.json()--> Response
    | (next(err) / Express 5 async reject)
    v
  [5. 4-Arg Error Handler (err, req, res, next)] --> Error JSON
```

---

## Middleware Categories

| Category | Mounted Via | Example |
| --- | --- | --- |
| **Application** | `app.use(fn)` | Logger, `requestId`, body parser |
| **Router** | `router.use(fn)` | Auth guard on `/admin/*` |
| **Error-handling** | `app.use((err, req, res, next) => ...)` | **4 params** ([Error Handler](topic://t-18-7)) |
| **Built-in** | `express.json()`, `express.static()` | Parsers & static files |
| **Third-party** | `helmet()`, `cors()` | Security & CORS headers |

---

## Execution Order & `next()` Modes

Middleware runs strictly **top-to-bottom**. Anything mounted *after* a responding route never executes for that route.

```javascript
app.use((req, res, next) => {
  console.log(''1. enter A'');
  res.on(''finish'', () => console.log(''4. done'', res.statusCode));
  next();
  console.log(''3. sync after next() A'');
});

app.use((_req, _res, next) => { console.log(''2. enter B''); next(); });
app.get(''/ping'', (_req, res) => res.send(''pong''));
```

| Call | Effect |
| --- | --- |
| **`next()`** | Move to next matching middleware/handler |
| **`next(''route'')`** | Skip remaining callbacks in the *current* route |
| **`next(err)`** | Jump straight to the next **4-arg** error handler |

---

## Common Lifecycle Bugs

- **Hanging request:** Neither sending a response nor calling `next()`.
- **Post-response timing bug:** Code after `next()` runs before async downstream work finishes — use `res.on(''finish'', ...)` for logging duration/status.
- **Wrong order:** Mounting `express.json()` *below* routes leaves `req.body` `undefined`; mounting `errorHandler` *above* routes lets errors bypass it.
- **Forgetting `return next(err)`:** Calling `next(err)` does *not* stop the current JS function.

---

## Interview Takeaways

- **3 vs 4 arguments:** Express detects error middleware strictly via `fn.length === 4` `(err, req, res, next)`.
- **Use `res.on(''finish'')`:** Fires once the response hands off to the OS — unlike lines directly after `next()`.
- **Short-circuiting:** Passing any truthy error to `next(err)` skips all normal handlers.', 'markdown', 'Middleware pipeline diagram, the 5 Express middleware categories, execution order, next() vs next(''route'') vs next(err), res.on(''finish'') timing, and common lifecycle ordering bugs.', 'gfg_aligned', NOW(), 1),
('t-18-5', 'c-18-2', 'Built-In (`express.json`, `urlencoded`, `static`) & Security (`cors`, `helmet`, `morgan`)', 'Beginner', '## Overview

Express includes **built-in parsers** (`express.json`, `urlencoded`, `static`, `raw`), while production APIs pair them with **`helmet`** (security headers), **`cors`** (cross-origin rules), and **`morgan`** (HTTP access logs).

---

## Recommended Baseline Setup

```javascript
import path from ''node:path'';
import express from ''express'';
import helmet from ''helmet'';
import cors from ''cors'';
import morgan from ''morgan'';

const app = express();
app.use(helmet()); // Security headers + disables X-Powered-By

const allowed = (process.env.CORS_ORIGINS ?? ''http://localhost:5173'').split('','');
app.use(cors({
  origin: (origin, cb) => (!origin || allowed.includes(origin) ? cb(null, true) : cb(new Error(''CORS blocked''))),
  credentials: true, // NEVER combine with origin: ''*''
}));

app.use(morgan(process.env.NODE_ENV === ''production'' ? ''combined'' : ''dev''));
app.use(express.json({ limit: ''100kb'' }));
app.use(express.urlencoded({ extended: true, limit: ''100kb'' }));
app.use(''/assets'', express.static(path.resolve(import.meta.dirname, ''public''), { maxAge: ''7d'', index: false }));
```

---

## Middleware Cheat Sheet

| Middleware | Role | Security / Pitfall Note |
| --- | --- | --- |
| **`express.json()`** | Parses JSON → `req.body` | Always set `limit`; bad JSON emits `400` `SyntaxError` |
| **`express.urlencoded()`** | Parses HTML forms | `extended: true` parses nested objects; cap `limit` |
| **`express.static()`** | Serves static files | Never serve user-uploaded HTML/SVG inline (XSS risk) |
| **`express.raw()`** | Keeps raw `Buffer` | Mount *before* `express.json()` for [HMAC webhooks](topic://t-16-8) |
| **`helmet()`** | Sets CSP, HSTS, `nosniff`, etc. | Removes `X-Powered-By`; tune CSP per app ([`helmet` & CSRF](topic://t-24-10)) |
| **`cors()`** | Handles preflight & `Access-Control-*` | Browser-only check ([SOP & CORS](topic://t-1-15)) |
| **`morgan()`** | Access logs (method, status, ms) | Never log tokens, cookies, or passwords |

### Raw-Body Webhook Ordering

Register `app.post(''/webhooks/stripe'', express.raw({ type: ''application/json'' }), handler)` **before** global `app.use(express.json())` so signatures verify against untouched bytes.

---

## Interview Takeaways

- **Why CORS won''t stop curl/Postman:** CORS is enforced solely by **browsers** ([CORS deep dive](topic://t-24-1)); always enforce auth server-side.
- **Body size limits:** Prevent attackers from crashing Node via huge `JSON.parse()` payloads.
- **`helmet` limits:** Hardens browser HTTP headers only — does not stop SQLi or broken access control.
- **Static assets:** Offload static bundles to a [CDN / reverse proxy](topic://t-1-22) in production.', 'markdown', 'Baseline security/parser ordering, express.json/urlencoded/static/raw limits, helmet headers, strict CORS allowlists with credentials, morgan logging hygiene, and raw-body ordering for webhook HMAC checks.', 'gfg_aligned', NOW(), 2),
('t-18-6', 'c-18-2', 'Custom Middleware (Request IDs, Logging, Validation & Rate Limiting)', 'Intermediate', '## Overview

Custom middleware extracts cross-cutting concerns out of controllers. Four staples in production Express APIs are **request IDs**, **timing logs**, **validation factories**, and **rate limiters** ([Algorithms](topic://t-30-4)).

---

## 1. Request ID & Timing Logger

Correlating `X-Request-Id` connects user bug reports directly to structured logs ([Logging](topic://t-29-10)):

```javascript
import crypto from ''node:crypto'';

export function requestContext(req, res, next) {
  const incoming = req.get(''x-request-id'');
  req.id = incoming && incoming.length <= 64 ? incoming : crypto.randomUUID();
  res.setHeader(''X-Request-Id'', req.id);

  const start = process.hrtime.bigint();
  res.on(''finish'', () => {
    const ms = Number(process.hrtime.bigint() - start) / 1e6;
    console.log(JSON.stringify({ id: req.id, method: req.method, path: req.originalUrl, status: res.statusCode, ms: +ms.toFixed(2) }));
  });
  next();
}
```

---

## 2. Validation Middleware Factory

```javascript
export const validate = (schema, source = ''body'') => (req, res, next) => {
  const parsed = schema.safeParse(req[source]);
  if (!parsed.success) {
    return res.status(400).json({
      error: { code: ''VALIDATION_ERROR'', message: ''Invalid input'', details: parsed.error.flatten().fieldErrors },
    });
  }
  req.validated = { ...req.validated, [source]: parsed.data };
  return next();
};
```

---

## 3. Fixed-Window Rate Limiter

```javascript
export function createRateLimiter({ windowMs = 60_000, max = 60 } = {}) {
  const hits = new Map(); // Single-instance only; use Redis in production!
  setInterval(() => {
    const now = Date.now();
    for (const [k, v] of hits) if (v.resetAt <= now) hits.delete(k);
  }, windowMs).unref(); // Won''t block graceful shutdown

  return (req, res, next) => {
    const now = Date.now();
    let e = hits.get(req.ip);
    if (!e || e.resetAt <= now) hits.set(req.ip, (e = { count: 0, resetAt: now + windowMs }));
    e.count += 1;

    res.setHeader(''X-RateLimit-Remaining'', Math.max(0, max - e.count));
    if (e.count > max) {
      res.setHeader(''Retry-After'', Math.ceil((e.resetAt - now) / 1000));
      return res.status(429).json({ error: { code: ''RATE_LIMITED'', message: ''Too many requests'' } });
    }
    return next();
  };
}
```

| Concern | Production Fix |
| --- | --- |
| `req.ip` shows proxy IP | `app.set(''trust proxy'', 1)` behind Nginx/ALB |
| In-memory `Map` lost on deploy | Back counters with [Redis](topic://t-25-6) |
| Login brute force | Tight limits on `/login` & `/otp` ([Brute-Force](topic://t-24-11)) |

---

## Interview Takeaways

- **`process.hrtime.bigint()`:** Monotonic high-precision timer unaffected by wall-clock jumps.
- **`.unref()` on intervals:** Prevents cleanup timers from stalling tests or shutdown.
- **Always emit `Retry-After` on `429`:** Tells well-behaved clients when to retry.
- **Distributed state:** In-memory rate limiters fail across horizontal replicas — use Redis.', 'markdown', 'Correlation X-Request-Id with process.hrtime.bigint() timing, validation middleware factories, fixed-window rate limiter with .unref() cleanup and Retry-After 429 headers, trust proxy, and Redis scaling notes.', 'gfg_aligned', NOW(), 3),
('t-18-7', 'c-18-2', 'Centralized 4-Arg Error Middleware & Async Error Propagation', 'Intermediate', '## Overview

Scattering `try`/`catch` blocks inside every controller duplicates status logic and risks leaking stack traces. Express uses a **centralized 4-argument error middleware** mounted **last**, paired with a typed `AppError` hierarchy ([Custom Errors](topic://t-8-17)).

```text
  Route / Service throws AppError (or DB error)
        v  (skips all remaining 3-arg middleware)
  [notFoundHandler] --> next(new AppError(''Not found'', 404, ''NOT_FOUND''))
        v
  [errorHandler (err, req, res, next)]
    |-- Operational (isOperational: true) -> exact status & safe message
    |-- Known JSON / DB (23505, 11000)    -> map to 400 / 409
    |-- Unknown bug (isOperational: false)-> log stack, send generic 500
```

---

## 1. Custom `AppError` & Async Propagation

| Express Version | Rejected Promise in `async` route | Fix |
| --- | --- | --- |
| **Express 4** | **Missed** by error handler (hangs / crashes) | Wrap with `asyncHandler` |
| **Express 5** | **Auto-forwarded** to `next(err)` | No wrapper required |

```javascript
export class AppError extends Error {
  constructor(message, statusCode = 500, code = ''INTERNAL_ERROR'', details = null) {
    super(message);
    this.statusCode = statusCode;
    this.code = code;
    this.details = details;
    this.isOperational = true;
    Error.captureStackTrace(this, this.constructor);
  }
}

// Needed for Express 4 (harmless in Express 5):
export const asyncHandler = (fn) => (req, res, next) =>
  Promise.resolve(fn(req, res, next)).catch(next);
```

---

## 2. Centralized 404 & 4-Arg Error Handler

```javascript
import { AppError } from ''../utils/appError.js'';

export function notFoundHandler(req, _res, next) {
  next(new AppError(`Route ${req.method} ${req.originalUrl} not found`, 404, ''NOT_FOUND''));
}

// MUST declare ALL 4 parameters — Express checks fn.length === 4!
export function errorHandler(err, req, res, next) {
  if (res.headersSent) return next(err);

  if (err.type === ''entity.parse.failed'') {
    err = new AppError(''Malformed JSON body'', 400, ''INVALID_JSON'');
  } else if (err.code === ''23505'' || err.code === 11000) {
    err = new AppError(''Resource already exists'', 409, ''DUPLICATE_CONFLICT'');
  } else if (err.code === ''23503'') {
    err = new AppError(''Referenced resource missing'', 400, ''FK_VIOLATION'');
  }

  const status = err.isOperational ? err.statusCode : 500;
  const code = err.isOperational ? err.code : ''INTERNAL_ERROR'';
  const message = err.isOperational ? err.message : ''Unexpected server error'';

  console.error({ requestId: req.id, status, code, stack: err.stack });
  return res.status(status).json({
    error: { code, message, ...(err.details ? { details: err.details } : {}), ...(req.id ? { requestId: req.id } : {}) },
  });
}
```

---

## Interview Takeaways

- **Why keep unused `next`?** Express identifies error middleware via `errorHandler.length === 4`; dropping `next` breaks error routing silently.
- **Hide internals in prod:** Never send raw stack traces or SQL errors — log with `requestId` and respond with generic `500`.
- **`res.headersSent` guard:** Prevents crashing when an error occurs mid-stream.
- **Registration order:** Always mount `notFoundHandler` and `errorHandler` *after* all routers.', 'markdown', 'Operational AppError hierarchy, Express 4 asyncHandler vs Express 5 automatic rejection forwarding, 4-arg errorHandler.length requirement, DB/JSON error mapping (23505, 11000, 23503), headersSent guard, and safe prod responses.', 'gfg_aligned', NOW(), 4),
('t-18-8', 'c-18-3', 'Resource Naming, CRUD Semantics, Filtering, Sorting & Pagination (Offset vs Cursor)', 'Intermediate', '## Overview

**REST** models backend data as **resources** addressed by noun URLs and modified with standard [HTTP methods](topic://t-1-6). Clean naming, safe sorting/filtering, and scalable pagination keep APIs ergonomic and fast as tables reach millions of rows ([Pagination at Scale](topic://t-30-5)).

---

## Naming & CRUD Conventions

| Rule | Avoid (RPC) | Prefer (RESTful) |
| --- | --- | --- |
| **Plural nouns, no verbs** | `POST /createUser` | `POST /users` |
| **kebab-case paths** | `/userProfiles` | `/user-profiles` |
| **Shallow nesting (max 2)** | `/orgs/:o/teams/:t/users/:u/tasks` | `/teams/:teamId/tasks` |
| **State updates via PATCH** | `POST /orders/42/cancelOrder` | `PATCH /orders/42` `{ status: ''cancelled'' }` |

```text
GET /api/v1/tasks?status=open&sort=-createdAt,title&fields=id,title&limit=20
```

- Always **allowlist** `sort` / `filter` columns (never interpolate raw strings into SQL — prevents [SQLi](topic://t-22-9)).
- Cap `limit` (e.g., `Math.min(limit, 100)`) so callers cannot request 1M rows in one call.

---

## Pagination: Offset vs Cursor (Keyset)

| Aspect | Offset (`?page=50&limit=20`) | Cursor (`?after=<token>&limit=20`) |
| --- | --- | --- |
| **SQL Pattern** | `LIMIT 20 OFFSET 980` | `WHERE (created_at, id) < ($1, $2) LIMIT 20` |
| **Deep Pages** | **Slow `O(offset + limit)`** | **Fast `O(limit)`** via composite index |
| **Live-Write Stability** | Duplicates / skips on inserts | **Stable** — anchored to last seen row |
| **Jump to Page N?** | **Yes** | No (Next / Prev only) |
| **Best For** | Small admin tables | Feeds, logs, chat, large catalogs |

### Cursor `limit + 1` Pattern

Fetch `limit + 1` rows to detect `hasMore` **without** an expensive `SELECT COUNT(*)`:

```javascript
export async function listNotes({ cursor, limit = 20 }) {
  const rows = await noteRepo.findAfter({ cursor, limit: limit + 1 });
  const hasMore = rows.length > limit;
  const data = hasMore ? rows.slice(0, limit) : rows;
  const last = data.at(-1);
  const nextCursor = hasMore && last
    ? Buffer.from(`${last.createdAt.toISOString()}|${last.id}`).toString(''base64url'')
    : null;
  return { data, meta: { nextCursor, hasMore, limit } };
}
```

Include a **unique tie-breaker** (`id`) alongside `created_at` so rows sharing the same timestamp are never skipped.

---

## Interview Takeaways

- **Nouns in URLs, verbs in methods:** `/projects/12/tasks` + `GET`/`POST`/`PATCH`/`DELETE`.
- **Why offset hurts at scale:** `OFFSET 1000000` forces the DB to scan and discard 1M rows.
- **Why cursor wins for feeds:** Composite-index seek stays fast and avoids duplicate/skipped rows on concurrent writes.
- **Security:** Always map `req.query.sort` through an explicit allowlist.', 'markdown', 'RESTful plural noun URLs, shallow nesting, allowlisted filtering/sorting with limit caps, offset vs cursor/keyset pagination trade-offs, limit+1 hasMore pattern, and unique tie-breaker columns.', 'gfg_aligned', NOW(), 1),
('t-18-9', 'c-18-3', 'Runtime Payload Validation with Zod / Joi', 'Intermediate', '## Overview

TypeScript erases all types at runtime — incoming JSON, query strings, and URL params remain untrusted in production. **Runtime validation** with **Zod** (or Joi) parses input at the API boundary, strips unknown fields (**preventing mass assignment**), coerces query strings, and emits clean field errors.

```text
  Untrusted body / query / params
        v
  [schema.safeParse(input)]
    |-- invalid -> 400 VALIDATION_ERROR + fieldErrors
    |-- valid   -> typed, trimmed, stripped `req.validated` -> Controller
```

---

## Zod vs Joi

| Feature | Zod | Joi |
| --- | --- | --- |
| **TS Inference** | **Native** (`z.infer<typeof s>`) | Manual / plugins |
| **Frontend Reuse** | **Yes** ([`react-hook-form`](topic://t-12-5)) | Node-focused (heavier) |
| **Unknown Keys** | Strips by default (safe) | Rejects by default |
| **Dependencies** | Zero deps, tiny | Mature, rich validators |

---

## Schemas & Reusable Middleware

```javascript
// user.schema.js
import { z } from ''zod'';

export const createUserSchema = z.object({
  body: z.object({
    name: z.string().trim().min(2).max(80),
    email: z.string().trim().toLowerCase().email(),
    password: z.string().min(8).max(72),
    role: z.enum([''member'', ''editor'']).default(''member''),
  }), // Unknown fields like { isAdmin: true } are stripped automatically!
});

export const listUsersSchema = z.object({
  query: z.object({
    page: z.coerce.number().int().min(1).default(1),
    limit: z.coerce.number().int().min(1).max(100).default(20),
    search: z.string().trim().max(100).optional(),
  }),
});

export const userIdSchema = z.object({
  params: z.object({ id: z.string().uuid() }),
});
```

```javascript
// middleware/validate.js
import { AppError } from ''../utils/appError.js'';

export const validateRequest = (schema) => (req, _res, next) => {
  const result = schema.safeParse({ body: req.body, query: req.query, params: req.params });
  if (!result.success) {
    return next(new AppError(''Validation failed'', 400, ''VALIDATION_ERROR'', result.error.flatten().fieldErrors));
  }
  // Express 5 makes req.query a read-only getter — store on req.validated!
  req.validated = result.data;
  return next();
};
```

---

## Preventing Mass Assignment

Passing raw `req.body` directly into `User.create(req.body)` lets attackers inject `{ "role": "admin", "emailVerified": true }`. Zod strips undeclared keys by default (or `.strict()` rejects them with `400`).

---

## Interview Takeaways

- **Compile-time vs runtime:** TypeScript checks *your* code; Zod checks *external* untrusted data.
- **Validate all 3 inputs:** Body, `params` (valid UUID/ObjectId), and `query` (coerce numbers, cap `limit`, allowlist `sort`).
- **Express 5 tip:** Assign parsed results to `req.validated` because `req.query` is read-only.
- **`safeParse` vs `parse`:** `safeParse()` returns `{ success, data | error }` cleanly without throwing.', 'markdown', 'Compile-time vs runtime validation, Zod vs Joi comparison, validating body/query/params with z.coerce, Express 5 req.query read-only getter note (req.validated), safeParse error formatting, and mass-assignment defense.', 'gfg_aligned', NOW(), 2),
('t-18-10', 'c-18-3', 'Consistent Error/Response Envelopes & API Versioning (`/api/v1`)', 'Intermediate', '## Overview

Inconsistent JSON shapes across routes force clients into brittle parsing code. Standardized **response/error envelopes** and explicit **API versioning (`/api/v1`)** keep frontend-backend contracts predictable as APIs evolve.

---

## Standard Envelopes

```json
// Success — single resource (200 / 201)
{ "data": { "id": "note_101", "title": "Express Middleware" } }

// Success — paginated collection (200)
{
  "data": [{ "id": "note_101", "title": "Express Middleware" }],
  "meta": { "limit": 20, "nextCursor": "MjAyNi0xMi0wMXwxMDE", "hasMore": true }
}

// Error — always paired with real 4xx/5xx HTTP status!
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid request payload",
    "details": { "email": ["Invalid email address"] },
    "requestId": "6f8c2a1e-4b7d-4e3a-9d12-2d8b7e4c1a9f"
  }
}
```

| Field | Role |
| --- | --- |
| **`code`** | Stable `SCREAMING_SNAKE_CASE` token (UI never parses English prose) |
| **`message`** | Safe, concise human-readable text |
| **`details`** | Optional field-level validation map |
| **`requestId`** | Links error report directly to server logs ([Request IDs](topic://t-18-6)) |

An industry-standard alternative is **RFC 9457** (`application/problem+json` with `type`, `title`, `status`, `detail`, `instance`).

---

## API Versioning Strategies

| Strategy | Example | Pros | Cons |
| --- | --- | --- | --- |
| **URI Path** (most common) | `/api/v1/users` | Clear, cacheable, browser-friendly | Path changes per major version |
| **Header** | `Accept: application/vnd.api+json;version=2` | Clean URLs | Harder to test; needs `Vary` |
| **Query Param** | `/api/users?version=2` | Quick to prototype | Clutters caches/schemas |

| Change Type | Breaking? | Bump to `/v2`? |
| --- | --- | --- |
| Add optional response field or endpoint | No | No |
| Add optional query param | No | No |
| Rename/remove response field or change type | **Yes** | **Yes** |
| Make optional request field required | **Yes** | **Yes** |

Emit `Deprecation: true`, `Sunset: <HTTP-date>`, and `Link: </api/v2/...>; rel="successor-version"` while retiring old versions:

```javascript
app.use(''/api/v1'', v1Router);
app.use(''/api/v2'', v2Router);
```

---

## Interview Takeaways

- **Stable `code` strings:** Clients handle `TOKEN_EXPIRED` or `DUPLICATE_EMAIL` reliably without string-matching error prose.
- **Keep envelopes lean:** HTTP `2xx` already signals success — avoid redundant `{ success: true }` wrappers.
- **Share services across versions:** Only controllers/DTO mappers diverge between `/v1` and `/v2`.
- **URI versioning wins pragmatism:** Instantly visible in logs, proxies, and DevTools.', 'markdown', 'Standard data/meta and error (code, message, details, requestId) envelopes, RFC 9457 note, URI vs header vs query API versioning, additive vs breaking changes, and Deprecation/Sunset/Link headers.', 'gfg_aligned', NOW(), 3),
('t-18-11', 'c-18-3', 'API Testing with Postman / Thunder Client & OpenAPI (Swagger) Basics', 'Beginner', '## Overview

Testing and documenting endpoints early prevents frontend-backend mismatches. Teams pair interactive clients (**Postman** / **Thunder Client**) for manual exploration with **OpenAPI 3.x (Swagger)** — a machine-readable contract describing every route, schema, and response.

---

## Postman & Thunder Client Best Practices

| Practice | Benefit |
| --- | --- |
| **Environments** (`local`, `staging`, `prod`) | Swap `{{baseUrl}}` instead of hardcoding `localhost` |
| **Resource folders** | Mirror API modules (`Auth`, `Users`, `Notes`) |
| **Post-response scripts** | Auto-save `accessToken` after login |
| **Negative test cases** | Verify `400`, `401`, `403`, `404`, `409` — not just `200` |
| **Export JSON to Git** | Share collections safely (never commit real secrets!) |

```javascript
// Postman post-response test on POST /api/v1/auth/login
pm.test(''stores access token'', () => {
  pm.response.to.have.status(200);
  pm.environment.set(''token'', pm.response.json().data.accessToken);
});
```

---

## OpenAPI 3.1 (Swagger) Basics

**OpenAPI** is the YAML/JSON specification; **Swagger UI** renders interactive docs from it.

```yaml
openapi: 3.1.0
info:
  title: Buildora Notes API
  version: 1.0.0
servers:
  - url: /api/v1
paths:
  /notes:
    post:
      summary: Create a note
      security: [{ bearerAuth: [] }]
      requestBody:
        required: true
        content:
          application/json:
            schema: { $ref: ''#/components/schemas/CreateNote'' }
      responses:
        ''201'': { description: Created }
        ''400'': { description: Validation error }
components:
  securitySchemes:
    bearerAuth: { type: http, scheme: bearer, bearerFormat: JWT }
  schemas:
    CreateNote:
      type: object
      required: [title]
      properties:
        title: { type: string, minLength: 2, maxLength: 120 }
```

```javascript
import swaggerUi from ''swagger-ui-express'';
import { openApiSpec } from ''./docs/openapi.js'';

if (process.env.NODE_ENV !== ''production'') {
  app.use(''/api/docs'', swaggerUi.serve, swaggerUi.setup(openApiSpec));
}
```

- **Design-First:** Lock `openapi.yaml` first so frontend and backend build in parallel.
- **Code-First:** Generate OpenAPI directly from runtime [Zod schemas](topic://t-18-9) so docs never drift.

---

## Interview Takeaways

- **OpenAPI vs Swagger:** OpenAPI is the vendor-neutral **spec**; Swagger is the **tooling** (UI/Editor) around it.
- **Prevent doc drift:** Derive specs from Zod/TS types and verify routes via [Supertest tests](topic://t-29-2) in CI.
- **Secret hygiene:** Replace real tokens/keys with `{{variables}}` before committing exported collections.
- **Manual vs automated:** Use Postman for exploration; keep regression tests in Vitest/Jest + Supertest.', 'markdown', 'Postman/Thunder Client environments, chained token scripts, negative status tests, OpenAPI 3.1 YAML basics, serving Swagger UI safely, code-first vs design-first, and keeping secrets out of exported collections.', 'gfg_aligned', NOW(), 4),
('t-20-1', 'c-20-1', 'SQL vs NoSQL Trade-Offs & Document Database Model', 'Beginner', '## Overview

Relational (SQL) databases enforce fixed schemas across normalized tables, whereas **NoSQL databases** offer flexible data models built for specific access patterns and horizontal scale. **MongoDB** is a **document database** storing JSON-like BSON records inside collections, fitting naturally into JavaScript/Node.js backends and [end-to-end web architectures](topic://t-1-13).

---

## SQL vs NoSQL Comparison

| Dimension | SQL (PostgreSQL / MySQL) | NoSQL Document (MongoDB) |
| --- | --- | --- |
| **Data unit** | Row inside a table | BSON document in a collection |
| **Schema** | Fixed schema on write | Flexible (validated via JSON Schema / ODM) |
| **Relationships** | Normalized tables + `JOIN`s | Embed first; reference via `$lookup` / `.populate()` |
| **Scaling** | Vertical + read replicas/partitioning | Native replica sets & horizontal sharding |
| **Transactions** | Multi-row ACID by default | Single-doc atomic; multi-doc ACID on replica sets |
| **Best for** | Ledgers, complex joins, strict invariants | Nested catalogs, CMS, evolving payloads |

---

## The Four NoSQL Families

| Family | Storage Model | Examples | Typical Use Case |
| --- | --- | --- | --- |
| **Document** | Nested JSON/BSON | MongoDB, CouchDB | Profiles, catalogs, REST payloads |
| **Key-Value** | Value by string key | Redis, DynamoDB | Caching, sessions, rate limits |
| **Wide-Column** | Column families | Cassandra, ScyllaDB | Telemetry, time-series logs |
| **Graph** | Nodes & edges | Neo4j, Neptune | Social graphs, fraud detection |

---

## MongoDB Document Model

Instead of splitting an order across `orders`, `order_items`, and `shipping_addresses`, MongoDB stores the read unit together:

```javascript
{
  _id: ObjectId("676f1c2a9b4e100012ab34cd"),
  userId: ObjectId("676f1a009b4e100012ab3401"),
  status: "PAID",
  shippingAddress: { city: "Bengaluru", postalCode: "560001", country: "IN" },
  items: [
    { sku: "KB-MECH-01", qty: 1, unitPrice: NumberDecimal("4999.00") },
    { sku: "MS-ERG-02", qty: 2, unitPrice: NumberDecimal("1299.50") }
  ],
  createdAt: ISODate("2026-12-27T10:15:00Z")
}
```

- **Single-document atomicity:** Updating `status` and nested fields together is atomic without a transaction.
- **Data locality:** One disk read retrieves the whole aggregate instead of three joins.
- **Schema-on-read caveat:** Production apps still enforce structure via Mongoose or `$jsonSchema` validators.

---

## Choosing Between MongoDB and PostgreSQL

Pick **PostgreSQL** ([constraints & keys](topic://t-22-1)) for heavily relational joins and strict financial invariants. Pick **MongoDB** for self-contained aggregates, polymorphic item attributes, or horizontal [sharding](topic://t-20-14) at high write volume.

---

## Interview Takeaways

- **Model around access patterns:** Design collections for how your app reads and writes, not just entity nouns.
- **CAP framing:** MongoDB defaults to **CP** for primary reads/writes; tunable read/write concerns trade freshness for latency.
- **Polyglot persistence:** Real systems routinely combine PostgreSQL (billing), MongoDB (catalog), and Redis (cache).', 'markdown', 'SQL vs NoSQL comparison matrix, four NoSQL database families (Document, Key-Value, Wide-Column, Graph), document model benefits, single-document atomicity, schema-on-read caveat, and choosing between MongoDB and PostgreSQL.', 'gfg_aligned', NOW(), 1),
('t-20-2', 'c-20-1', 'Databases, Collections, Documents & BSON Types (`ObjectId`, `Date`, `Decimal128`)', 'Beginner', '## Overview

MongoDB follows a simple hierarchy: **Cluster -> Databases -> Collections -> Documents**. Internally, MongoDB stores binary **BSON (Binary JSON)** rather than plain text JSON, adding rich types and byte-length prefixes for fast field traversal.

---

## Relational vs MongoDB Hierarchy

| PostgreSQL | MongoDB | Notes |
| --- | --- | --- |
| Database | Database | Logical namespace for collections & users |
| Table | Collection | Group of documents (lazy creation on first write) |
| Row | Document | BSON record (**16 MB** max size) |
| Column | Field | Key-value pair (supports nested objects/arrays) |
| Primary Key | `_id` | Mandatory, unique, auto-indexed (`ObjectId` default) |

---

## Essential BSON Types

| BSON Type | Example | When to Use |
| --- | --- | --- |
| `ObjectId` | `ObjectId("676f1c...")` | Default 12-byte unique primary key |
| `String` | `"buildora"` | UTF-8 text |
| `Int32` / `Int64` | `NumberInt(42)` | Integer counts and IDs |
| `Double` | `3.14` | Approximate floats (**avoid for money**) |
| `Decimal128` | `NumberDecimal("199.95")` | Exact financial calculations |
| `Date` | `ISODate("2026-12-27T10:00:00Z")` | UTC timestamps (ms since Unix epoch) |
| `Boolean` | `true` / `false` | Flags and toggles |
| `BinData` | `Binary(...)` | Small hashes, UUID bytes (<16 MB) |
| `Array` / `Object` | `["js", "db"]` | Nested attributes and bounded lists |

```javascript
db.products.insertOne({
  sku: "MON-4K-27",
  price: NumberDecimal("24999.99"), // exact base-10 decimal
  stock: NumberInt(15),
  releasedAt: new Date("2026-11-01T00:00:00Z"),
  tags: ["monitor", "4k", "ips"],
  specs: { inches: 27, refreshHz: 144 }
});
```

---

## Anatomy of a 12-Byte `ObjectId`

When `_id` is omitted, the driver generates a **12-byte `ObjectId`** client-side:

```text
[ 4 bytes: Unix timestamp ] [ 5 bytes: Random process value ] [ 3 bytes: Counter ]
```

- **Roughly time-ordered:** `doc._id.getTimestamp()` extracts creation time to the second.
- **No central coordinator:** Safe for distributed inserts without auto-increment contention.
- **Metadata leak:** Leading 4 bytes expose creation timestamps.

---

## Interview Takeaways

- **16 MB hard limit:** Exceeding 16 MB fails writes — use **GridFS** for large binaries or reference child collections instead of [unbounded arrays](topic://t-20-8).
- **Use `Decimal128` for money:** Standard `Double` suffers IEEE-754 rounding (`0.1 + 0.2 !== 0.3`; see [number precision](topic://t-7-13)). Use `Decimal128` or integer minor units.
- **`ObjectId` is not secret randomness:** Never use `_id` as reset tokens or session IDs — use [`crypto.randomBytes`](topic://t-16-8).', 'markdown', 'MongoDB hierarchy vs relational mapping, JSON vs BSON binary serialization, key BSON types (ObjectId, String, Int32/Int64, Double, Decimal128, Date, BinData), 12-byte ObjectId anatomy, and the 16 MB document limit.', 'gfg_aligned', NOW(), 2),
('t-20-3', 'c-20-1', 'MongoDB Atlas Setup, Compass GUI & `mongosh` Essentials', 'Beginner', '## Overview

A modern MongoDB workflow pairs three tools: **MongoDB Atlas** (managed cloud replica sets with TLS and backups), **MongoDB Compass** (visual GUI for inspecting documents, schemas, and query plans), and **`mongosh`** (scriptable JavaScript CLI shell).

---

## Tooling Roles

| Tool | Interface | Best Used For |
| --- | --- | --- |
| **MongoDB Atlas** | Managed cloud | Production replica sets, IP allowlists, backups |
| **MongoDB Compass** | Desktop GUI | Visual CRUD, schema sampling, Explain Plan UI |
| **`mongosh`** | Terminal CLI | Ad-hoc queries, index checks, seed scripts |
| **Driver / Mongoose** | Node.js SDK | App queries, pooling, validation ([Mongoose ODM](topic://t-20-9)) |

---

## Atlas Security Essentials

1. **Least-privilege DB user:** Grant `readWrite` on the target DB — never `atlasAdmin` for app servers.
2. **IP Allowlist:** Restrict Network Access to dev/egress IPs; avoid leaving `0.0.0.0/0` open in production.
3. **Secrets in `.env`:** Never commit URIs (see [environment configs](topic://t-24-2)).

```text
MONGODB_URI=mongodb+srv://<user>:<pass>@<cluster>.mongodb.net/buildora?retryWrites=true&w=majority
```

- **`mongodb+srv://`** discovers replica nodes via DNS SRV and enforces TLS.
- **`retryWrites=true&w=majority`** retries transient failovers and awaits majority durability.

---

## Essential `mongosh` Commands

```javascript
show dbs                       // List non-empty databases
use buildora                   // Switch DB (created lazily on first write)
show collections               // List collections
db.users.find({ role: "admin" }).limit(5).toArray()
db.users.getIndexes()
db.users.find({ email: "dev@example.com" }).explain("executionStats")
```

---

## Common Connection Errors

| Error | Typical Cause | Fix |
| --- | --- | --- |
| `MongoServerSelectionError` | IP blocked or firewall on `27017` | Update Atlas IP allowlist / check VPN |
| `Authentication failed (8000)` | Wrong password or unencoded `@`, `#`, `:` | URL-encode password (`encodeURIComponent`) |
| `querySrv ENOTFOUND` | DNS blocks SRV lookup | Switch DNS or use standard non-SRV URI |

---

## Compass Highlights
- **Schema tab:** Samples docs to spot missing fields or mixed types (e.g., `"24"` vs `24`).
- **Explain Plan & Pipeline Builder:** Visualizes `COLLSCAN`/`IXSCAN` and exports aggregations straight to JS.

---

## Interview Takeaways

- **Lazy creation:** `use shop` writes nothing to disk until the first document or index is created.
- **Connection pooling:** Open one shared client/Mongoose pool at startup — never reconnect per HTTP request.
- **Replica sets out of the box:** Atlas ships 3-node replica sets, enabling failover and [ACID transactions](topic://t-20-14).', 'markdown', 'MongoDB Atlas cluster security (scoped DB users, IP allowlists, mongodb+srv URIs), Compass visual inspection and Explain Plan features, essential mongosh commands, and troubleshooting common connection errors.', 'gfg_aligned', NOW(), 3),
('t-20-4', 'c-20-2', '`insertOne`/`insertMany`, `find`/`findOne`, Projections, Sort & Pagination', 'Beginner', '## Overview

MongoDB CRUD covers inserting single/batched documents, querying with **projections** to minimize network payloads, sorting deterministically, and paginating large collections efficiently (see [REST filtering & pagination](topic://t-18-8)).

---

## Inserting Documents

| Method | Input | Behavior on Duplicate (`11000`) |
| --- | --- | --- |
| `insertOne(doc)` | Single doc | Throws duplicate-key error |
| `insertMany(docs, opts)` | Array | `ordered: true` stops on first error; `ordered: false` inserts valid siblings |

```javascript
await db.courses.insertOne({ slug: "mongo-101", title: "MongoDB", views: 0 });

await db.courses.insertMany(
  [
    { slug: "sql-core", title: "SQL Core", views: 120 },
    { slug: "mongo-101", title: "Duplicate", views: 0 }
  ],
  { ordered: false }
);
```

---

## Reading & Projections

- **`findOne()`** returns the first matching document (or `null`).
- **`find()`** returns a lazy **cursor**; bound results with `.limit()` before `.toArray()`.
- **Projection rule:** Never mix inclusion (`1`) and exclusion (`0`), **except** `_id: 0` with inclusions.

```javascript
const courses = await db.courses
  .find({ level: "Intermediate" }, { title: 1, slug: 1, views: 1, _id: 0 })
  .sort({ views: -1, _id: -1 }) // unique tie-breaker
  .skip(0)
  .limit(20)
  .toArray();
```

Always exclude sensitive fields (`{ passwordHash: 0 }` or Mongoose `select: false`).

---

## Offset (`skip`/`limit`) vs Cursor Pagination

| Strategy | Complexity | Best For |
| --- | --- | --- |
| **Offset (`skip`/`limit`)** | **O(offset + limit)** — slow at high pages | Small admin tables, jumping to page N |
| **Cursor / Keyset** | **O(log n + limit)** via index | Feeds, logs, deep APIs |

```javascript
// Cursor pagination with tie-breaker for colliding timestamps
const page = await db.courses
  .find({
    $or: [
      { createdAt: { $lt: lastDate } },
      { createdAt: lastDate, _id: { $lt: lastId } }
    ]
  })
  .sort({ createdAt: -1, _id: -1 })
  .limit(20)
  .toArray();
```

---

## Interview Takeaways

- **Why `skip(100000)` hurts:** MongoDB still scans and discards 100,000 index entries before returning 20 docs — switch to keyset pagination ([pagination at scale](topic://t-30-5)).
- **100 MB sort cap:** Unindexed in-memory sorts fail above 100 MB; index sort keys using the [ESR rule](topic://t-20-12).
- **Counting docs:** `countDocuments(filter)` is exact; `estimatedDocumentCount()` reads metadata in O(1).', 'markdown', 'CRUD insert/find operations, ordered vs unordered bulk inserts, inclusion/exclusion projections, deterministic sorting with _id tie-breakers, and offset (skip/limit) vs cursor/keyset pagination trade-offs.', 'gfg_aligned', NOW(), 1),
('t-20-5', 'c-20-2', 'Comparison, Logical, Element & Array Operators (`$in`, `$and`, `$or`, `$elemMatch`)', 'Beginner', '## Overview

MongoDB filters use `$`-prefixed **query operators** inside plain objects. Knowing comparison, logical, element, and array operators lets you write index-friendly filters and avoid subtle bugs — especially matching fields across *different* array elements.

---

## Core Operator Families

| Category | Operators | Purpose |
| --- | --- | --- |
| **Comparison** | `$eq`, `$ne`, `$gt`, `$gte`, `$lt`, `$lte`, `$in`, `$nin` | Equality, ranges, set membership |
| **Logical** | `$and`, `$or`, `$nor`, `$not` | Combine or negate predicates |
| **Element** | `$exists`, `$type` | Field presence or exact BSON type |
| **Array** | `$all`, `$size`, `$elemMatch` | Match array contents |

---

## Comparison & Logical Filters

Multiple keys in one filter are implicitly AND-ed. Use explicit `$and` when combining multiple `$or` blocks:

```javascript
db.jobs.find({
  status: "open",
  location: { $in: ["Bengaluru", "Remote"] },
  salaryMin: { $gte: 800000, $lte: 2000000 },
  $and: [
    { $or: [{ remote: true }, { city: "Pune" }] },
    { $or: [{ level: "SDE-1" }, { experienceYears: { $lte: 2 } }] }
  ]
});
```

### The `null` Subtlety
- `{ phone: null }` matches **both** explicit `null` **and** missing fields.
- `{ phone: { $exists: true, $type: "string" } }` matches only actual string values.

---

## Array Trap: Dot Notation vs `$elemMatch`

```javascript
// Doc A: { scores: [{ subject: "SQL", marks: 90 }, { subject: "Mongo", marks: 40 }] }

// ❌ WRONG: matches Doc A across DIFFERENT elements!
db.students.find({ "scores.subject": "Mongo", "scores.marks": { $gte: 75 } });

// ✅ CORRECT: ONE single array element must satisfy BOTH conditions
db.students.find({
  scores: { $elemMatch: { subject: "Mongo", marks: { $gte: 75 } } }
});
```

- **`$all`:** Array must contain every listed element in any order.
- **`$size`:** Exact length match only (cannot take ranges like `$gt`).

---

## Performance & Security Cautions

- **Index-hostile operators:** `$ne`, `$nin`, `$exists: false`, and unanchored regexes (`/^.*foo/`) scan broadly.
- **NoSQL operator injection:** Never pass raw `req.body`/`req.query` objects directly into `find()` (an attacker sending `{ email: { "$ne": "" } }` bypasses equality checks). Validate with Zod ([payload validation](topic://t-18-9)) and sanitize inputs ([injection defenses](topic://t-24-8)).

---

## Interview Takeaways

- **Dot notation vs `$elemMatch`:** Dot notation evaluates predicates *independently across the array*; `$elemMatch` binds them to the *same element*.
- **`$in` over `$or`:** Prefer `$in` for multiple values on the same field — cleaner and equally or more index-friendly.
- **`{ field: null }`:** Matches both explicit `null` and absent keys; add `$type` or `$exists` when precision matters.', 'markdown', 'MongoDB query operator families ($eq/$gt/$in, $and/$or/$not, $exists/$type, $all/$size/$elemMatch), null vs missing field subtlety, dot notation vs $elemMatch array bug, and NoSQL injection cautions.', 'gfg_aligned', NOW(), 2),
('t-20-6', 'c-20-2', 'Updates & Deletes (`$set`, `$inc`, `$push`, `$pull`, `$addToSet`)', 'Beginner', '## Overview

MongoDB updates mutate **targeted fields atomically** with update operators (`$set`, `$inc`, `$push`, etc.) instead of replacing entire documents. Putting preconditions inside the filter eliminates race conditions like overselling inventory under concurrent requests.

---

## Update & Delete Methods

| Method | Scope | Notes |
| --- | --- | --- |
| `updateOne` / `updateMany` | 1 / all | Supports `{ upsert: true }` (`$setOnInsert` for insert-only fields) |
| `replaceOne` | First match | Overwrites full doc (preserves `_id`); rarely desired |
| `findOneAndUpdate` | First match | Atomic read-modify-write; `{ returnDocument: "after" }` |
| `deleteOne` / `deleteMany` | 1 / all | Returns `{ deletedCount }` (prefer soft-delete for audits) |

---

## Core Update Operators

| Operator | Effect | Example |
| --- | --- | --- |
| `$set` / `$unset` | Set or remove fields | `{ $set: { status: "shipped" } }` |
| `$inc` | Atomic increment/decrement | `{ $inc: { stock: -1, sold: 1 } }` |
| `$min` / `$max` | Update only if smaller / larger | `{ $max: { highScore: 420 } }` |
| `$push` | Append to array (allows duplicates) | `{ $push: { notes: "ok" } }` |
| `$addToSet` | Append only if absent | `{ $addToSet: { tags: "hot" } }` |
| `$pull` | Remove matching array items | `{ $pull: { tags: "draft" } }` |
| `$pop` | Drop first (`-1`) or last (`1`) item | `{ $pop: { recent: -1 } }` |

```javascript
// Atomic inventory decrement — prevents negative stock race conditions!
const updated = await db.products.findOneAndUpdate(
  { _id: productId, stock: { $gte: qty } },
  { $inc: { stock: -qty, soldCount: qty }, $set: { updatedAt: new Date() } },
  { returnDocument: "after" }
);
if (!updated) throw new Error("Insufficient stock");
```

### Bounded Arrays & `arrayFilters`

```javascript
// Keep only the 10 most recent entries (avoids unbounded arrays!)
await db.users.updateOne(
  { _id: userId },
  { $push: { recent: { $each: [{ q: "sql", at: new Date() }], $sort: { at: -1 }, $slice: 10 } } }
);

// Update every matching subdocument inside an array
await db.orders.updateOne(
  { _id: orderId },
  { $set: { "items.$[item].status": "cancelled" } },
  { arrayFilters: [{ "item.sku": "MS-ERG-02" }] }
);
```

---

## Interview Takeaways

- **Never read-then-write counters:** Fetching `stock` in JS and calling `$set` creates a TOCTOU race — guard inside the query filter and use `$inc`.
- **Pair upserts with unique indexes:** Without a unique index, two concurrent `{ upsert: true }` calls can both insert duplicates.
- **Avoid unbounded `$push`:** Always cap embedded history lists with `$slice` or move to a child collection ([anti-patterns](topic://t-20-8)).', 'markdown', 'updateOne/updateMany/findOneAndUpdate/deleteOne, atomic conditional inventory updates ($inc + filter guard), array modifiers ($push/$addToSet/$pull/$slice), arrayFilters positional updates, and safe upsert rules.', 'gfg_aligned', NOW(), 3),
('t-20-7', 'c-20-3', 'Embedding vs Referencing (1:1, 1:N & N:N Relationships)', 'Intermediate', '## Overview

In MongoDB, **schema design starts with application access patterns**. Every relationship trades off **embedding** (denormalized, single-read locality) against **referencing** (normalized `ObjectId` links, avoiding duplication and document bloat).

---

## Embedding vs Referencing

| Factor | Embed (Subdocument) | Reference (`ObjectId`) |
| --- | --- | --- |
| **Reads** | Always fetched with parent | Queried independently or conditionally |
| **Writes** | Owned by parent; rarely changes | Updated frequently or shared |
| **Cardinality** | Bounded (`1:1`, `1:few`) | Unbounded (`1:many`, `1:squillions`, `N:N`) |
| **Atomicity** | Single-document atomic | Needs [ACID transactions](topic://t-20-14) across docs |

---

## Modeling Cardinality

- **1:1:** Embed by default (`user.preferences`). Reference only huge or rarely read blobs (e.g., KYC docs).
- **1:Few (e.g., 2–10 addresses):** Embed directly inside the parent document.
- **1:Many (e.g., product reviews):** Separate collection pointing **child -> parent** (`productId` indexed), plus cached counters (`avgRating`, `reviewCount`) on the parent.
- **1:Squillions (e.g., server logs):** **Never** store a `logIds` array on the parent — reference `hostId` from each child log.
- **N:N:** Small static tags can be an array; large relationships with edge metadata use a **join collection** (`enrollments` with unique `{ studentId: 1, courseId: 1 }`).

```javascript
// ✅ Snapshot embedded inside `orders` (price stays immutable after catalog edits)
{ _id: ObjectId("..."), userId: ObjectId("..."), items: [{ productId, title: "Lamp", unitPrice: NumberDecimal("1299.00"), qty: 1 }] }

// ✅ 1:Many child-to-parent reference in `reviews` collection
{ _id: ObjectId("..."), productId: ObjectId("..."), userId: ObjectId("..."), rating: 5 }
```

---

## Extended Reference Pattern

To display comments with author names without running `$lookup` on every read, duplicate `{ authorId, authorName, authorAvatar }` inside each comment and sync updates asynchronously only when a user edits their profile. Compare with strict SQL joins in [relational modeling](topic://t-22-3).

---

## Interview Takeaways

- **Golden heuristic:** *Embed what is accessed together and bounded; reference what grows unboundedly, is queried alone, or changes independently.*
- **Snapshot embedding is intentional:** Freezing `unitPrice` and `title` on an order prevents catalog updates from mutating historical invoices.
- **Point children at parents:** Storing `hostId` on logs scales infinitely; storing `logIds[]` on hosts blows past 16 MB.', 'markdown', 'Embedding vs referencing decision matrix, modeling 1:1, 1:Few, 1:Many, 1:Squillions, and N:N relationships, snapshot embedding in orders, join collections, and the Extended Reference hybrid pattern.', 'gfg_aligned', NOW(), 1),
('t-20-8', 'c-20-3', 'Avoiding Unbounded Arrays & Schema Design Anti-Patterns', 'Intermediate', '## Overview

Flexible schemas make prototyping fast, yet naive document layouts break at scale. The **unbounded array** is the #1 MongoDB anti-pattern — it degrades write performance, bloats RAM and indexes, and crashes writes at the hard **16 MB BSON limit**.

---

## Why Unbounded Arrays Fail

1. **Write amplification:** Growing arrays force document reallocation and index pointer rewrites.
2. **RAM bloat:** Fetching a post''s `title` loads megabytes of embedded history unless projected.
3. **Multikey explosion:** A 10,000-element indexed array writes **10,000 index entries** for one document.
4. **16 MB crash:** Inserts/updates abruptly fail once the document exceeds `16,777,216` bytes.

```javascript
// ❌ ANTI-PATTERN: unbounded embedded comments
{ _id: ObjectId("..."), title: "Launch", comments: [ /* grows forever */ ] }

// ✅ FIX: separate collection with indexed child -> parent reference
{ _id: ObjectId("..."), postId: ObjectId("..."), authorId: ObjectId("..."), text: "Congrats!" }
// Index: db.comments.createIndex({ postId: 1, createdAt: -1 })
```

- **Bucket pattern:** Group e.g. 60 per-minute sensor readings into one hourly bucket doc.
- **Outlier pattern:** Keep recent IDs inline for 99% of docs; spill viral outliers into an overflow collection.

---

## Classic MongoDB Anti-Patterns

| Anti-Pattern | Symptom | Fix |
| --- | --- | --- |
| **Unbounded arrays** | 16 MB errors, slow writes | Child collection, bucket, or `$slice` cap |
| **Bloated documents** | Working set spills RAM | Split large cold fields into a linked doc |
| **Over-normalization** | Heavy SQL-style `$lookup` chains | Embed bounded co-read subdocuments |
| **Excess indexes** | Slow writes & high RAM | Audit and drop unused indexes (`$indexStats`) |
| **Dynamic object keys** | `{ "2026-12-01": 10 }` unindexable | **Attribute Pattern**: `[{ k, v }]` |

---

## Attribute Pattern for Dynamic Fields

```javascript
// ❌ Unindexable dynamic keys
{ name: "Laptop", specs_ram: "16GB", specs_cpu: "M3" }

// ✅ Indexable with ONE compound multikey index: { "specs.k": 1, "specs.v": 1 }
{ name: "Laptop", specs: [{ k: "ram", v: "16GB" }, { k: "cpu", v: "M3" }] }
```

---

## Interview Takeaways

- **Never put dynamic IDs or dates as field names:** Convert variable attributes to `{ k, v }` arrays so a single B-Tree index covers all of them.
- **Cap intentional embedded feeds:** Always pass `$slice` inside `$push` so lists stay bounded forever.
- **Respect the working set:** Trimming document bloat keeps hot data in RAM and beats scaling CPUs blindly.', 'markdown', 'Why unbounded arrays degrade WiredTiger writes and hit 16 MB limits, Bucket and Outlier patterns, classic schema anti-patterns table, and fixing dynamic unindexable keys with the Attribute Pattern.', 'gfg_aligned', NOW(), 2),
('t-20-9', 'c-20-3', 'Mongoose ODM: Schemas, Models, Validators, Virtuals, Hooks & `.populate()`', 'Intermediate', '## Overview

**Mongoose** is Node.js''s standard **ODM (Object Data Modeling)** library for MongoDB. It layers **Schemas**, **Models**, validation, virtuals, middleware hooks, and `.populate()` over the native driver — bringing predictable contracts to schemaless collections.

---

## Native Driver vs Mongoose

| Feature | Native `mongodb` Driver | Mongoose ODM |
| --- | --- | --- |
| **Validation** | Manual (Zod / `$jsonSchema`) | Built-in schemas, enums, custom rules |
| **Overhead** | Minimal (plain JS objects) | Hydration cost (skip with `.lean()`) |
| **Lifecycle** | Manual helpers | Virtuals, `pre`/`post` hooks |
| **Relations** | Aggregation `$lookup` | `.populate()` (extra `$in` query) |

---

## Schema, Validators, Virtuals & Hooks

```javascript
import mongoose from "mongoose";

const userSchema = new mongoose.Schema(
  {
    name: { type: String, required: true, trim: true, maxlength: 80 },
    email: { type: String, required: true, unique: true, lowercase: true },
    passwordHash: { type: String, required: true, select: false },
    role: { type: String, enum: ["user", "admin"], default: "user" },
    orgId: { type: mongoose.Schema.Types.ObjectId, ref: "Org", index: true }
  },
  { timestamps: true }
);

userSchema.virtual("badge").get(function () {
  return `${this.name} (${this.role})`; // computed on read, NOT stored
});

userSchema.pre("save", async function () {
  if (this.isModified("email")) this.email = this.email.trim().toLowerCase();
});

export const User = mongoose.model("User", userSchema);
```

- **`unique: true` is an index, NOT a validator:** Duplicates throw Mongo error **`11000`** — map it to `409 Conflict` in [centralized error middleware](topic://t-18-7).
- **Updates skip validation by default:** Pass `{ runValidators: true, new: true }` to `findByIdAndUpdate`.
- **`pre("save")` skips bulk/query updates:** It only runs on `.save()` and `.create()`.

---

## `.lean()` and `.populate()`

```javascript
const users = await User.find({ role: "user" })
  .select("name email orgId")
  .populate("orgId", "name slug") // runs a second $in query under the hood
  .lean();                        // plain JS objects — 3–5x faster reads
```

`.populate()` is **not** a SQL `JOIN` — it executes a separate `$in` query and merges results in Node memory. Use aggregation [`$lookup`](topic://t-20-13) when filtering or sorting by joined fields.

---

## Interview Takeaways

- **Use `.lean()` on read-only `GET` routes:** Skips Mongoose hydration, change tracking, and getters for major latency/memory savings.
- **`select: false` opt-in:** Explicitly chain `.select("+passwordHash")` during login checks.
- **Disable `autoIndex` in prod:** Build indexes in deploy scripts so restarts never block large collections. Pair external inputs with [Zod validation](topic://t-18-9).', 'markdown', 'Native driver vs Mongoose ODM, schemas/validators/virtuals/pre-save hooks, unique index E11000 vs ValidationError, runValidators on updates, .lean() performance wins, and how .populate() queries under the hood.', 'gfg_aligned', NOW(), 3),
('t-20-10', 'c-20-4', '`COLLSCAN` vs `IXSCAN` & Reading `.explain("executionStats")`', 'Intermediate', '## Overview

Without an index, MongoDB must read **every single document** in a collection from disk to satisfy a query — a **`COLLSCAN`**. Indexes maintain compact, sorted **B-Tree** structures mapping field values to document record locations so MongoDB can jump straight to matching entries via an **`IXSCAN`**. Appending `.explain("executionStats")` reveals exactly what the query planner did.

---

## `COLLSCAN` vs `IXSCAN` vs Covered Query

| Stage | Meaning | Performance Characteristics |
| --- | --- | --- |
| **`COLLSCAN`** | Full collection scan | **O(N)** — reads every document; acceptable only on tiny collections |
| **`IXSCAN` + `FETCH`** | Index scan followed by fetching matching full docs | **O(log N + K)** — fast when selective; check `totalDocsExamined` |
| **`IXSCAN` (Covered)** | **Zero `FETCH`** (`totalDocsExamined: 0`) | Fastest — all filtered **and** projected fields live inside the index! |
| **`SORT`** | In-memory blocking sort stage | Warning sign — capped at **100 MB** unless index provides sort order |

---

## Running and Reading `.explain("executionStats")`

```javascript
db.orders
  .find(
    { userId: ObjectId("676f1a009b4e100012ab3401"), status: "PAID" },
    { total: 1, createdAt: 1, _id: 0 }
  )
  .sort({ createdAt: -1 })
  .limit(20)
  .explain("executionStats");
```

### Sample Key Output Fields
```javascript
{
  queryPlanner: {
    winningPlan: {
      stage: "LIMIT",
      inputStage: {
        stage: "FETCH",
        inputStage: {
          stage: "IXSCAN",
          indexName: "userId_1_status_1_createdAt_-1"
        }
      }
    }
  },
  executionStats: {
    nReturned: 20,
    totalKeysExamined: 20,
    totalDocsExamined: 20,
    executionTimeMillis: 1
  }
}
```

### Key Diagnostic Metrics

| Field | Healthy Signal | Red Flag |
| --- | --- | --- |
| `executionTimeMillis` | Single-digit ms (OLTP APIs) | Hundreds/thousands of ms |
| `nReturned` | Matches expected page size | Large unintended result sets |
| `totalKeysExamined` | Close to `nReturned` | `100,000` keys examined to return `20` docs |
| `totalDocsExamined` | Close to `nReturned` (`0` if covered!) | Equals full collection count (`COLLSCAN`) |
| `winningPlan.stage` | `IXSCAN`, `LIMIT` (no blocking `SORT`) | `COLLSCAN` or unindexed `SORT` |

---

## Achieving a Covered Query

A query is **covered** when **every field in the filter, sort, and projection** appears in the index and `_id: 0` is explicitly excluded (unless `_id` is in the index):

```javascript
db.users.createIndex({ email: 1, role: 1 });

// Covered: totalDocsExamined === 0!
db.users.find(
  { email: "ada@example.com" },
  { role: 1, _id: 0 }
).explain("executionStats");
```

Note: MongoDB cannot cover queries against multikey (array) fields in the projection.

---

## Interview Takeaways

- **Golden ratio for index health:** Aim for `totalKeysExamined ≈ totalDocsExamined ≈ nReturned`. A ratio of `10,000 : 1` signals a missing or misordered [compound index](topic://t-20-12).
- **Index trade-off:** Indexes speed up **reads** drastically, but every index adds CPU/disk overhead to **inserts, updates, and deletes** and consumes RAM — never blindly index every field.
- **`executionStats` vs `queryPlanner`:** Default `.explain()` only shows the *chosen plan*; always pass `"executionStats"` to verify actual keys/docs scanned and latency (compare with SQL [`EXPLAIN ANALYZE`](topic://t-22-8)).', 'markdown', 'COLLSCAN vs IXSCAN+FETCH vs covered queries, interpreting winningPlan, nReturned, totalKeysExamined, totalDocsExamined, and executionTimeMillis from .explain(''executionStats''), and index write trade-offs.', 'gfg_aligned', NOW(), 1),
('t-20-11', 'c-20-4', 'Index Types (Single, Compound, Unique, TTL, Text & Multikey)', 'Intermediate', '## Overview

MongoDB offers specialized **B-Tree** and **inverted** indexes for lookups, uniqueness, automatic expiration (**TTL**), keyword search, and array elements (**multikey**). Picking the right index cuts scan volume dramatically while keeping memory overhead tight.

---

## Index Types Matrix

| Index Type | Definition | Use Case | Key Constraint |
| --- | --- | --- | --- |
| **Single** | `{ email: 1 }` | Filter/sort one field | Direction (`1`/`-1`) irrelevant alone |
| **Compound** | `{ userId: 1, createdAt: -1 }` | Multi-field query + sort | Follows left-prefix & [ESR rule](topic://t-20-12) |
| **Unique** | `{ email: 1 }, { unique: true }` | Reject duplicates (`11000`) | Missing fields collide as `null` unless partial |
| **Multikey** | `{ tags: 1 }` | Array field indexing | Max **1 array field** per compound index |
| **TTL** | `{ expiresAt: 1 }, { expireAfterSeconds: 0 }` | Auto-expire OTPs/sessions | `Date` field only; sweeps ~every **60s** |
| **Text** | `{ title: "text", body: "text" }` | Basic keyword search | Max **1 text index** per collection |
| **Partial** | `{ partialFilterExpression: ... }` | Index only a hot subset | Much smaller RAM footprint |

---

## Practical Index Examples

```javascript
// Unique constraint only when phone exists (allows multiple missing phones)
db.users.createIndex(
  { phone: 1 },
  { unique: true, partialFilterExpression: { phone: { $type: "string" } } }
);

// TTL index: auto-deletes OTP docs when `expiresAt` passes
db.otps.createIndex({ expiresAt: 1 }, { expireAfterSeconds: 0 });

// Weighted text index
db.articles.createIndex(
  { title: "text", summary: "text" },
  { weights: { title: 10, summary: 3 } }
);

// Multikey index on nested array objects
db.products.createIndex({ "variants.sku": 1 });
```

---

## Left-Prefix Rule

A compound index `{ a: 1, b: 1, c: 1 }` serves `{ a }`, `{ a, b }`, and `{ a, b, c }` — **not** `{ b }`, `{ c }`, or `{ b, c }`. Adding a separate `{ a: 1 }` index is redundant overhead.

---

## Interview Takeaways

- **TTL is not instant:** The background monitor runs ~every 60s, so always validate `expiresAt > new Date()` in app queries for security tokens like OTPs.
- **Prefer partial over sparse:** `partialFilterExpression` supports richer rules (e.g., unique email only where `deletedAt: null`).
- **No parallel arrays:** MongoDB forbids indexing two array fields together in one compound index to avoid Cartesian explosion.', 'markdown', 'Single, compound, unique, partial unique, multikey, TTL, and weighted text indexes; left-prefix compound rule; TTL 60-second sweep caveat; and parallel array indexing restrictions.', 'gfg_aligned', NOW(), 2),
('t-20-12', 'c-20-4', 'Compound Index ESR Rule (Equality, Sort, Range)', 'Advanced', '## Overview

In compound indexes, **key order dictates performance**. The **ESR Rule (Equality, Sort, Range)** orders index fields so MongoDB eliminates expensive blocking in-memory sorts and scans the fewest possible B-Tree entries.

---

## The ESR Ordering Rule

| Priority | Clause | Operators | Role in B-Tree |
| --- | --- | --- | --- |
| **1. E** | **Equality** | `=`, `$eq`, `$in` | Narrows to a contiguous slice immediately |
| **2. S** | **Sort** | `.sort({ k: 1 \| -1 })` | Slice is pre-sorted — avoids blocking `SORT` |
| **3. R** | **Range** | `$gt`, `$gte`, `$lt`, `$lte`, `$ne` | Bounds the tail without breaking sort order |

```text
Index Order:  [ Equality keys... ,  Sort keys... ,  Range keys... ]
```

---

## Example: Comparing Candidate Indexes

```javascript
db.products
  .find({ category: "electronics", price: { $gte: 5000 } })
  .sort({ createdAt: -1 })
  .limit(20);
```

| Index | Order | In-Memory `SORT`? | Verdict |
| --- | --- | --- | --- |
| `{ category: 1, price: 1, createdAt: -1 }` | E - R - S | **YES** (blocks!) | Scans all price matches; risks 100 MB cap |
| `{ price: 1, category: 1, createdAt: -1 }` | R - E - S | **YES** | Worst — scans across all categories |
| **`{ category: 1, createdAt: -1, price: 1 }`** | **E - S - R** | **NO** | **Optimal** — stops early at 20 hits |

```javascript
db.products.createIndex({ category: 1, createdAt: -1, price: 1 });
```

### When Range Beats Sort
ESR avoids in-memory sorts. If a range predicate is **extremely selective** (e.g., matches 5 docs out of 1M), `E - R - S` can scan far fewer keys than `E - S - R`. Verify with [`.explain("executionStats")`](topic://t-20-10).

---

## Sort Direction Flipping

A compound index serves a sort **as-is OR fully inverted**, never partially inverted:

| Index | `.sort({ a: 1, b: -1 })` | `.sort({ a: -1, b: 1 })` | `.sort({ a: 1, b: 1 })` |
| --- | --- | --- | --- |
| `{ a: 1, b: -1 }` | ✅ Forward | ✅ Reverse | ❌ Blocking `SORT` |

---

## Interview Takeaways

- **Why Range goes last:** A range filter spreads matches across non-contiguous sort buckets, forcing MongoDB to load and sort everything in memory.
- **Multiple equality keys:** Put the most selective key (or the one queried standalone most often) first.
- **No duplicate flipped indexes:** `{ a: 1, b: -1 }` already covers `{ a: -1, b: 1 }` in reverse.', 'markdown', 'ESR rule (Equality -> Sort -> Range) for ordering compound index keys, eliminating blocking in-memory SORT stages, sort direction flipping rules, selective range exceptions, and $in interaction.', 'gfg_aligned', NOW(), 3),
('t-20-13', 'c-20-5', 'Aggregation Stages (`$match`, `$project`, `$group`, `$sort`, `$limit`, `$unwind`, `$lookup`, `$facet`)', 'Intermediate', '## Overview

The **MongoDB Aggregation Pipeline** transforms documents server-side through sequential **stages** (like SQL `WHERE` -> `GROUP BY` -> `HAVING` -> `ORDER BY`), keeping heavy analytics out of Node.js memory.

---

## Core Aggregation Stages

| Stage | SQL Equivalent | Purpose |
| --- | --- | --- |
| **`$match`** | `WHERE` / `HAVING` | Filter stream (uses indexes if **first**) |
| **`$project`** | `SELECT` | Shape, rename, or compute fields |
| **`$group`** | `GROUP BY` | Aggregate (`$sum`, `$avg`, `$min`, `$max`) |
| **`$sort`** | `ORDER BY` | Order stream (uses index before blocking stages) |
| **`$limit` / `$skip`** | `LIMIT` / `OFFSET` | Paginate output |
| **`$unwind`** | `UNNEST` | Flatten array into 1 doc per item |
| **`$lookup`** | `LEFT OUTER JOIN` | Join from another collection |
| **`$facet`** | Parallel subqueries | Return data + counts in **one** round-trip |

---

## Example: Top 5 Products by Revenue

```javascript
const report = await db.orders.aggregate([
  { $match: { status: "PAID", createdAt: { $gte: startDate } } }, // index-eligible!
  { $unwind: "$items" },
  {
    $group: {
      _id: "$items.sku",
      totalUnits: { $sum: "$items.qty" },
      revenue: { $sum: { $multiply: ["$items.qty", "$items.unitPrice"] } }
    }
  },
  { $sort: { revenue: -1 } },
  { $limit: 5 }, // enrich ONLY top 5 before $lookup!
  { $lookup: { from: "products", localField: "_id", foreignField: "sku", as: "product" } },
  { $unwind: { path: "$product", preserveNullAndEmptyArrays: true } },
  { $project: { _id: 0, sku: "$_id", title: "$product.title", totalUnits: 1, revenue: 1 } }
]);
```

## Single-Query Faceted Pagination

```javascript
const [result] = await db.products.aggregate([
  { $match: { inStock: true } },
  {
    $facet: {
      items: [{ $sort: { price: 1 } }, { $skip: 0 }, { $limit: 20 }],
      meta: [{ $count: "total" }]
    }
  }
]);
```

---

## Performance Rules
1. Place `$match` and `$sort` **first** to leverage B-Tree indexes.
2. Place `$limit` **before** `$lookup` and index `$lookup.foreignField`.
3. Blocking stages (`$group`, `$sort`) enforce a **100 MB** RAM cap unless `{ allowDiskUse: true }`.

---

## Interview Takeaways

- **`$match` placement:** Before `$group` acts like `WHERE`; after `$group` acts like `HAVING` (compare with [SQL grouping](topic://t-22-4)).
- **`$unwind` drops empty arrays:** Pass `preserveNullAndEmptyArrays: true` to mimic `LEFT JOIN`.
- **`$facet` 16 MB cap:** Output combines into one document — always paginate sub-pipelines inside `$facet`.', 'markdown', 'Aggregation pipeline stages mapped to SQL equivalents, revenue analytics example with $match/$unwind/$group/$sort/$limit/$lookup, single-query $facet pagination, and indexing/100 MB memory optimization rules.', 'gfg_aligned', NOW(), 1),
('t-20-14', 'c-20-5', 'Multi-Document ACID Transactions, Replica Sets & Sharding Overview', 'Advanced', '## Overview

Single-document writes in MongoDB are always **atomic**. For all-or-nothing updates across **multiple documents or collections**, MongoDB supports **ACID transactions** backed by **Replica Sets**. For horizontal scale past one node, it uses **Sharding**.

---

## Multi-Document ACID Transactions

Transactions require a **replica set** or sharded cluster (default on Atlas, not standalone local instances).

```javascript
const session = client.startSession();
try {
  await session.withTransaction(async () => {
    const accounts = client.db("bank").collection("accounts");
    const ledger = client.db("bank").collection("ledger");

    const debit = await accounts.updateOne(
      { _id: fromId, balance: { $gte: amount } },
      { $inc: { balance: -amount } },
      { session } // ALWAYS pass { session }!
    );
    if (debit.modifiedCount === 0) throw new Error("Insufficient funds");

    await accounts.updateOne({ _id: toId }, { $inc: { balance: amount } }, { session });
    await ledger.insertOne({ fromId, toId, amount, at: new Date() }, { session });
  });
} finally {
  await session.endSession();
}
```

- `withTransaction()` handles commit, abort on error, and transient retry conflicts automatically.
- Keep transactions short (default 60s limit); never call external HTTP APIs inside them.

---

## Replica Sets (High Availability)

Typically 3 nodes (1 **Primary** + 2 **Secondaries**) replicated via the **oplog**:
- **Writes** go to the Primary; if it fails, surviving nodes elect a new Primary by majority quorum.
- **`w: "majority"`** prevents committed data loss during failover; **`readConcern: "majority"`** prevents reading uncommitted rollbacks.

---

## Sharding (Horizontal Scaling)

```text
App -> mongos (Router) -> Config Servers (chunk metadata)
                       -> [ Shard 1 | Shard 2 | Shard 3 ]
```

| Shard Key | Distribution | Range Queries | Example |
| --- | --- | --- | --- |
| **Ranged** | Adjacent values grouped | Targets 1 shard | `{ region: 1, userId: 1 }` |
| **Hashed** | Uniform write spread | Scatter-gather | `{ userId: "hashed" }` |

Avoid monotonically increasing ranged keys (raw `createdAt`/`ObjectId`) — they route every insert to the last shard (**write hotspot**).

---

## Interview Takeaways

- **Embed before transacting:** Model single-document atomicity first; save transactions for true cross-document invariants (compare with PostgreSQL [ACID & isolation](topic://t-22-7)).
- **Missing `{ session }` bug:** Forgetting `{ session }` silently runs that write *outside* the transaction.
- **Avoid scatter-gather:** Queries omitting the shard key broadcast to every shard ([sharding at scale](topic://t-30-2)).', 'markdown', 'Snapshot-isolated multi-document ACID transactions with session.withTransaction(), replica set architecture (Primary/Secondary, oplog, write/read concerns, failover), and horizontal sharding (ranged vs hashed keys, hotspots).', 'gfg_aligned', NOW(), 2),
('t-22-1', 'c-22-1', 'Tables, Primary Keys, Foreign Keys & Constraints (`UNIQUE`, `CHECK`, `NOT NULL`)', 'Beginner', '## Overview

Relational databases enforce data correctness **at the database layer**, not just in application code. In **PostgreSQL**, **tables** store typed rows, **primary keys** uniquely identify every row, **foreign keys** preserve cross-table referential integrity, and **constraints** (`UNIQUE`, `CHECK`, `NOT NULL`) guarantee invariants even when multiple services write concurrently.

---

## Core Constraint Types

| Constraint | Purpose | Allows `NULL`? | PostgreSQL Error Code |
| --- | --- | --- | --- |
| **`PRIMARY KEY`** | Uniquely identifies each row (creates B-Tree index) | **No** (implies `NOT NULL` + `UNIQUE`) | `23505` (unique violation) |
| **`FOREIGN KEY`** | Ensures child value exists in parent table | Yes (unless `NOT NULL`) | `23503` (fk violation) |
| **`UNIQUE`** | Prevents duplicate values across rows | **Yes** (multiple `NULL`s allowed by default!) | `23505` |
| **`NOT NULL`** | Rejects missing/`NULL` values | **No** | `23502` |
| **`CHECK`** | Validates a custom Boolean rule per row | Passes if expression yields `UNKNOWN` (`NULL`) | `23514` |
| **`DEFAULT`** | Supplies a fallback value when omitted on `INSERT` | N/A | N/A |

---

## Designing a Strict PostgreSQL Table

```sql
CREATE TABLE accounts (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id      UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  currency     CHAR(3) NOT NULL DEFAULT ''INR''
                 CHECK (currency IN (''INR'', ''USD'', ''EUR'')),
  balance      NUMERIC(12, 2) NOT NULL DEFAULT 0.00
                 CHECK (balance >= 0),
  email_alias  TEXT UNIQUE,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- PostgreSQL 15+: treat NULLs as equal in UNIQUE constraints when desired
CREATE UNIQUE INDEX uniq_active_alias
  ON accounts (email_alias) NULLS NOT DISTINCT;
```

### Primary Key Strategies Compared

| Key Type | Storage | Pros | Cons |
| --- | --- | --- | --- |
| **`BIGINT GENERATED ALWAYS AS IDENTITY`** | 8 bytes | Small, fast B-Tree locality, index-friendly | Reveals row volume/sequence in URLs |
| **`UUID` (`gen_random_uuid()`)** | 16 bytes | Distributed generation, non-guessable IDs | Random v4 fragments B-Tree pages (prefer UUIDv7 for scale) |
| **Natural key (e.g., `email`)** | Variable | Avoids extra column | Painful to update when users change emails |

---

## Critical PostgreSQL Data Type Choices
- **`NUMERIC(12, 2)` (or integer minor units)** for money — never `REAL`/`DOUBLE PRECISION`.
- **`TIMESTAMPTZ`** (always UTC-aware) — never bare `TIMESTAMP` for APIs serving global users.
- **`TEXT`** vs `VARCHAR(n)` — PostgreSQL stores them identically; prefer `TEXT` + `CHECK (char_length(col) <= 255)` for easy schema evolution.

---

## Interview Takeaways

- **Why enforce constraints in SQL even with Zod validation:** Application servers run in parallel, skip checks during ad-hoc scripts, or have race conditions — DB constraints are the **final, unbypassable source of truth** (see [Zod validation](topic://t-18-9)).
- **`UNIQUE` and `NULL` quirk:** Standard SQL treats `NULL != NULL`, so a `UNIQUE` column accepts multiple `NULL` rows unless you specify `NULLS NOT DISTINCT` (PostgreSQL 15+).
- **Foreign keys are NOT auto-indexed in PostgreSQL:** Always index FK columns explicitly to avoid full table scans on joins and parent `DELETE`/`UPDATE` checks (see [indexing](topic://t-22-8)).', 'markdown', 'PostgreSQL constraint matrix (PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT) with SQLSTATE error codes, BIGINT identity vs UUID vs natural PKs, NUMERIC/TIMESTAMPTZ/TEXT type choices, and NULLS NOT DISTINCT quirk.', 'gfg_aligned', NOW(), 1),
('t-22-2', 'c-22-1', 'Normalization (`1NF`, `2NF`, `3NF`) & When to Denormalize', 'Intermediate', '## Overview

**Normalization** splits relational tables systematically to eliminate **data redundancy** and prevent **insert, update, and delete anomalies**. Most transactional (OLTP) PostgreSQL schemas target **3NF (Third Normal Form)** and denormalize only when measured read performance demands it.

---

## The Three Data Anomalies

In one flat table holding student + course + instructor data:
- **Insert anomaly:** Cannot add a new course until someone enrolls.
- **Update anomaly:** Updating an instructor''s email touches 500 rows — missing one breaks consistency.
- **Delete anomaly:** Removing the last student accidentally erases the course record.

---

## Normal Forms (`1NF` -> `2NF` -> `3NF`)

| Form | Rule | Violation Example | Fix |
| --- | --- | --- | --- |
| **1NF** | Atomic values; no repeating lists | `skills = "SQL, Node"` | Separate `user_skills` table |
| **2NF** | 1NF + **no partial dependency** on part of composite PK | `(student_id, course_id) -> title` | Move `title` to `courses` |
| **3NF** | 2NF + **no transitive dependency** (non-key -> non-key) | `order_id -> zip -> city` | Move `(zip, city)` to `postal_codes` |

```sql
-- ❌ Unnormalized (violates 1NF & 3NF)
CREATE TABLE orders_bad (
  order_id INT PRIMARY KEY, customer_email TEXT, item_names TEXT
);

-- ✅ Normalized 3NF schema
CREATE TABLE customers (
  id BIGINT PRIMARY KEY, name TEXT NOT NULL, email TEXT UNIQUE NOT NULL
);
CREATE TABLE orders (
  id BIGINT PRIMARY KEY, customer_id BIGINT NOT NULL REFERENCES customers(id)
);
CREATE TABLE order_items (
  order_id BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  product_id BIGINT NOT NULL REFERENCES products(id),
  qty INT NOT NULL CHECK (qty > 0),
  unit_price NUMERIC(10, 2) NOT NULL, -- intentional historical snapshot!
  PRIMARY KEY (order_id, product_id)
);
```

---

## Normalized vs Denormalized

| Factor | Normalized (3NF) | Denormalized |
| --- | --- | --- |
| **Writes & integrity** | Fast; single source of truth | Slower; sync redundant copies |
| **Reads** | Needs `JOIN`s | Fast single-table reads |
| **Storage** | Minimal duplication | Higher disk/RAM footprint |
| **Best fit** | OLTP transactional APIs | OLAP analytics, materialized views |

**When to intentionally denormalize:** immutable invoice snapshots (`unit_price`), hot cached counters (`like_count`), and scheduled PostgreSQL `MATERIALIZED VIEW`s.

---

## Interview Takeaways

- **3NF mnemonic:** *"Every non-key column depends on **the key** (1NF), **the whole key** (2NF), and **nothing but the key** (3NF)."*
- **BCNF note:** Stronger 3NF requiring every determinant to be a candidate key.
- **Measure first:** Start in 3NF, then denormalize hotspots proven slow via [`EXPLAIN ANALYZE`](topic://t-22-8) (compare with MongoDB [embedding vs referencing](topic://t-20-7)).', 'markdown', 'Insert/update/delete anomalies, 1NF/2NF/3NF definitions and schema refactor example, BCNF overview, normalized vs denormalized trade-offs, and intentional denormalization cases (snapshots, counters, materialized views).', 'gfg_aligned', NOW(), 2),
('t-22-3', 'c-22-1', 'Modeling 1:1, 1:N & N:N Relationships (Join Tables & Cascade Rules)', 'Beginner', '## Overview

Relational databases express real-world associations using **primary keys** and **foreign keys** across normalized tables. Modeling **1:1**, **1:N**, and **N:N** relationships properly — and choosing the right `ON DELETE` cascade action — prevents orphaned records and accidental mass deletions.

---

## Relationship Cardinality Patterns

| Cardinality | How to Model in SQL | Example |
| --- | --- | --- |
| **1:1 (One-to-One)** | FK on child table with **`UNIQUE`** constraint (or share the PK as FK) | `users` <-> `user_profiles` |
| **1:N (One-to-Many)** | FK on the **"many" (child)** table referencing parent PK | `users` -> `orders` (`orders.user_id`) |
| **N:N (Many-to-Many)** | Dedicated **join / junction table** with two FKs + composite PK | `students` <-> `enrollments` <-> `courses` |

```sql
-- 1:1 — UNIQUE FK guarantees at most one profile per user
CREATE TABLE user_profiles (
  user_id  BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  bio      TEXT,
  avatar   TEXT
);

-- 1:N — FK lives on the child ("many") table
CREATE TABLE orders (
  id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id  BIGINT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  total    NUMERIC(12, 2) NOT NULL
);

-- N:N — Join table with composite PK prevents duplicate enrollments + holds metadata
CREATE TABLE enrollments (
  student_id  BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  course_id   BIGINT NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
  enrolled_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  progress    INT NOT NULL DEFAULT 0 CHECK (progress BETWEEN 0 AND 100),
  PRIMARY KEY (student_id, course_id)
);

-- Always index the reverse FK direction (`course_id`) for fast reverse lookups!
CREATE INDEX idx_enrollments_course ON enrollments (course_id);
```

---

## Foreign Key `ON DELETE` Rules

| Action | Behavior When Parent Row Is Deleted | Best Used For |
| --- | --- | --- |
| **`RESTRICT` / `NO ACTION`** | Blocks deletion (`23503`) if child rows exist (default) | Invoices, orders, financial records |
| **`CASCADE`** | Automatically deletes all referencing child rows | User sessions, profile rows, join-table links |
| **`SET NULL`** | Keeps child rows, sets FK column to `NULL` | Optional `assigned_to_id` on tickets |
| **`SET DEFAULT`** | Sets FK column to its `DEFAULT` value | Fallback category/owner reassignment |

---

## Join Table Tip: Surrogate vs Composite PK
- **Composite PK `(student_id, course_id)`:** Ideal when a pair can exist only once — saves index space and prevents duplicate rows automatically.
- **Surrogate PK `id` + `UNIQUE(student_id, course_id)`:** Useful when child tables need to reference an enrollment row directly or when multiple historical attempts are allowed (e.g., `(user_id, course_id, attempt_no)`).

---

## Interview Takeaways

- **Dangerous `CASCADE` pitfall:** Putting `ON DELETE CASCADE` on `orders.user_id` silently destroys financial audit history when a user account is deleted — prefer `RESTRICT` or soft-deleting users (`deleted_at`).
- **Reverse index on join tables:** A composite PK `(student_id, course_id)` covers queries filtering by `student_id`, **not** by `course_id` alone — always add a secondary index on `(course_id)`.
- **Self-referencing 1:N:** Hierarchies (e.g., `employees.manager_id REFERENCES employees(id)`) model org charts and nested comments cleanly without extra tables (queried via [self joins or recursive CTEs](topic://t-22-5)).', 'markdown', 'Modeling 1:1, 1:N, N:N join tables, and self-referencing hierarchies in PostgreSQL; ON DELETE rules (RESTRICT, CASCADE, SET NULL, SET DEFAULT); composite vs surrogate join PKs; and indexing reverse foreign keys.', 'gfg_aligned', NOW(), 3),
('t-22-4', 'c-22-2', '`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY` & Pagination', 'Beginner', '## Overview

Although SQL queries start with `SELECT`, PostgreSQL **executes** clauses in a different logical order. Knowing that order explains why `SELECT` aliases fail inside `WHERE`, how **`WHERE` differs from `HAVING`**, and why keyset pagination outperforms `OFFSET`.

---

## Logical SQL Execution Order

| Step | Clause | Responsibility |
| --- | --- | --- |
| **1** | `FROM` / `JOIN` | Load and combine source tables |
| **2** | `WHERE` | Filter **individual rows** (no aggregates!) |
| **3** | `GROUP BY` | Collapse rows into summary groups |
| **4** | `HAVING` | Filter **grouped buckets** (aggregates allowed) |
| **5** | `SELECT` | Evaluate expressions, window functions & aliases |
| **6** | `DISTINCT` | Deduplicate output rows |
| **7** | `ORDER BY` | Sort result (aliases *are* visible here) |
| **8** | `LIMIT` / `OFFSET` | Slice requested page |

---

## `WHERE` vs `HAVING`

| Aspect | `WHERE` | `HAVING` |
| --- | --- | --- |
| **Operates on** | Raw rows | Aggregated groups |
| **Runs** | **Before** `GROUP BY` | **After** `GROUP BY` |
| **Aggregates (`SUM`, `COUNT`)** | ❌ Not allowed | ✅ Allowed |
| **Index usage** | Shrinks input early via index | Runs after grouping |

```sql
SELECT
  p.category,
  COUNT(*) AS order_count,
  SUM(oi.qty * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o   ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
WHERE o.status = ''PAID''
  AND o.created_at >= NOW() - INTERVAL ''30 days''
GROUP BY p.category
HAVING COUNT(*) >= 5
   AND SUM(oi.qty * oi.unit_price) > 50000
ORDER BY total_revenue DESC
LIMIT 10;
```

Every non-aggregated column in `SELECT` must appear in `GROUP BY`.

---

## `OFFSET` vs Keyset (Cursor) Pagination

```sql
-- ❌ Slow: scans and discards 100,000 rows first
SELECT id, title, created_at FROM posts
ORDER BY created_at DESC, id DESC LIMIT 20 OFFSET 100000;

-- ✅ Keyset: O(log n + 20) via composite index (created_at DESC, id DESC)
SELECT id, title, created_at FROM posts
WHERE (created_at, id) < ($1, $2)
ORDER BY created_at DESC, id DESC LIMIT 20;
```

`COUNT(*)` counts all rows including `NULL`s; `COUNT(col)` skips `NULL`s; `COUNT(DISTINCT col)` counts unique non-null values.

---

## Interview Takeaways

- **Why `WHERE alias > 10` fails:** `SELECT` aliases are created in step 5, after `WHERE` (step 2). Repeat the expression, filter aggregates in `HAVING`, or wrap in a [CTE](topic://t-22-6).
- **Filter early in `WHERE`:** Moving non-aggregate rules out of `HAVING` shrinks input before grouping and leverages indexes.
- **Always add a unique tie-breaker (`id DESC`):** Prevents duplicate or skipped rows across pages ([pagination at scale](topic://t-30-5)).', 'markdown', 'Logical SQL execution order, WHERE vs HAVING comparison, strict GROUP BY rules, COUNT(*)/COUNT(col)/COUNT(DISTINCT), and OFFSET vs PostgreSQL row-value keyset/cursor pagination.', 'gfg_aligned', NOW(), 1),
('t-22-5', 'c-22-2', 'Joins (`INNER`, `LEFT`, `RIGHT`, `FULL` & Self Joins)', 'Beginner', '## Overview

SQL **joins** combine columns from two or more tables using a related key (usually a foreign key matching a primary key). Choosing the right join type determines whether unmatched rows are dropped or preserved with `NULL` placeholders — a classic source of subtle reporting bugs and interview questions.

---

## Join Types Comparison Matrix

| Join Type | Left Table Unmatched | Right Table Unmatched | Typical Use Case |
| --- | --- | --- | --- |
| **`INNER JOIN`** | Dropped | Dropped | Only matching pairs (orders with valid users) |
| **`LEFT [OUTER] JOIN`** | Kept (`NULL` on right) | Dropped | All users + their orders (including 0-order users) |
| **`RIGHT [OUTER] JOIN`** | Dropped | Kept (`NULL` on left) | Mirror of `LEFT JOIN` (usually rewritten as `LEFT`) |
| **`FULL [OUTER] JOIN`** | Kept (`NULL` on right) | Kept (`NULL` on left) | Data reconciliation across two sources |
| **`CROSS JOIN`** | Cartesian product (`M × N`) | Cartesian product | Generating date × product grids |
| **Self Join** | Depends on inner/left | Table joined to itself | Employee -> manager, parent -> child categories |

```text
INNER:  [ A ∩ B ]     LEFT: [ A ∪ (A ∩ B) ]     RIGHT: [ B ∪ (A ∩ B) ]     FULL: [ A ∪ B ]
```

---

## Practical Examples

```sql
-- 1. Anti-join: find users who have NEVER placed an order
SELECT u.id, u.email
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.id IS NULL;

-- 2. Self join: pair each employee with their manager''s name
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;
```

---

## The Classic `LEFT JOIN` + `WHERE` Trap

Putting a filter on the **right table** inside `WHERE` silently converts your `LEFT JOIN` into an `INNER JOIN` because `NULL = ''PAID''` evaluates to `UNKNOWN` (dropped)!

```sql
-- ❌ BUG: drops users with 0 orders because o.status is NULL!
SELECT u.id, COUNT(o.id) AS paid_orders
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.status = ''PAID''
GROUP BY u.id;

-- ✅ CORRECT: move right-table predicate into the ON clause
SELECT u.id, COUNT(o.id) AS paid_orders
FROM users u
LEFT JOIN orders o
  ON o.user_id = u.id
 AND o.status = ''PAID''
GROUP BY u.id;
```

Also notice **`COUNT(o.id)`** instead of `COUNT(*)`: a user with no matching orders still produces 1 row with `o.id = NULL`. `COUNT(*)` would falsely report `1`, whereas `COUNT(o.id)` accurately returns `0`!

---

## Join Execution Algorithms (PostgreSQL Under the Hood)

| Algorithm | How PostgreSQL Joins | Best For |
| --- | --- | --- |
| **Nested Loop** | Loops outer rows, probes inner index | Small outer result + indexed inner FK |
| **Hash Join** | Builds hash table on smaller input, probes larger | Large unsorted equality joins |
| **Merge Join** | Walks both inputs pre-sorted on join key | Large sorted datasets (already indexed) |

---

## Interview Takeaways

- **`ON` vs `WHERE` on `LEFT JOIN`:** `ON` filters the *matched right-table rows* while keeping unmatched left rows; `WHERE` filters the *entire joined result* afterward, wiping out `NULL`-padded rows.
- **`LEFT JOIN` + `IS NULL` vs `NOT IN`:** Never use `WHERE id NOT IN (SELECT user_id FROM orders)` if the subquery can contain a single `NULL` — SQL returns **0 rows**! Use `LEFT JOIN ... IS NULL` or **`NOT EXISTS`**.
- **Row-multiplication warning:** Joining two separate 1:N tables simultaneously multiplies counts (`M × N`) — pre-aggregate each child table in a [CTE](topic://t-22-6) before joining.', 'markdown', 'INNER, LEFT, RIGHT, FULL, CROSS, and self joins comparison matrix; anti-joins (LEFT JOIN + IS NULL); the LEFT JOIN ON vs WHERE trap; COUNT(o.id) vs COUNT(*); and Nested Loop, Hash, and Merge join algorithms.', 'gfg_aligned', NOW(), 2),
('t-22-6', 'c-22-2', 'Subqueries, CTEs (`WITH`) & Window Functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`/`LEAD`)', 'Intermediate', '## Overview

**Subqueries** nest queries inside queries, **CTEs (`WITH`)** organize multi-step SQL into readable named stages, and **Window Functions** (`OVER (...)`) compute rankings, running totals, and period comparisons **without collapsing individual rows**.

---

## Subqueries vs CTEs vs Window Functions

| Construct | Scope / Effect | Collapses Rows? | Best Use Case |
| --- | --- | --- | --- |
| **Subquery** | Nested in `SELECT`/`WHERE`/`FROM` | N/A | `EXISTS` / `NOT EXISTS` checks |
| **CTE (`WITH`)** | Named temp step for one query | Depends on inner | Readable pipelines, recursive trees |
| **Window (`OVER`)** | Slides across related row frame | **No** (keeps rows!) | Top-N per group, running totals, `LAG`/`LEAD` |

---

## Ranking Functions Compared

For salaries `[100, 100, 80, 60]` descending:

| Salary | `ROW_NUMBER()` | `RANK()` | `DENSE_RANK()` |
| --- | --- | --- | --- |
| `100` | `1` | `1` | `1` |
| `100` | `2` | `1` | `1` |
| `80` | `3` | `3` *(gap)* | `2` *(no gap)* |
| `60` | `4` | `4` | `3` |

---

## Top-N per Group + `LAG`/`LEAD`

```sql
-- Top 2 salaries per department
WITH ranked AS (
  SELECT
    department_id, name, salary,
    DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rnk
  FROM employees
)
SELECT department_id, name, salary, rnk
FROM ranked WHERE rnk <= 2
ORDER BY department_id, rnk;

-- Month-over-month delta & cumulative revenue
WITH monthly AS (
  SELECT DATE_TRUNC(''month'', created_at)::DATE AS month, SUM(total) AS revenue
  FROM orders WHERE status = ''PAID'' GROUP BY 1
)
SELECT
  month, revenue,
  revenue - LAG(revenue) OVER (ORDER BY month) AS delta,
  SUM(revenue) OVER (ORDER BY month ROWS UNBOUNDED PRECEDING) AS running_total
FROM monthly ORDER BY month;
```

- **`LAG`/`LEAD`** inspect rows behind or ahead of the current row.
- **PostgreSQL 12+ CTEs:** Single-use non-recursive CTEs inline automatically (zero extra materialization).

---

## Interview Takeaways

- **No window functions in `WHERE`:** Window functions run in `SELECT` (after `WHERE`/`GROUP BY`/`HAVING` — see [execution order](topic://t-22-4)). Wrap in a CTE, then filter outside.
- **`EXISTS` over `IN`/`NOT IN`:** `NOT EXISTS` avoids the `NULL` trap that breaks `NOT IN` and short-circuits on the first hit.
- **Clarify ties in "Nth highest":** Confirm whether ties share rank (`DENSE_RANK`) or force unique rows (`ROW_NUMBER`).', 'markdown', 'Subqueries vs CTEs vs Window Functions, ROW_NUMBER vs RANK vs DENSE_RANK tie handling, Top-N per group query, LAG/LEAD and running totals, PostgreSQL v12+ CTE inlining, and EXISTS vs NOT IN null safety.', 'gfg_aligned', NOW(), 3),
('t-22-7', 'c-22-3', 'ACID Properties & Transaction Isolation Levels', 'Intermediate', '## Overview

A **transaction** bundles SQL statements into one atomic unit. PostgreSQL delivers **ACID guarantees** via **Write-Ahead Logging (WAL)** for crash durability and **MVCC (Multi-Version Concurrency Control)** so readers never block writers and writers never block readers.

---

## ACID Properties

| Property | Guarantee | PostgreSQL Mechanism |
| --- | --- | --- |
| **A — Atomicity** | All succeed or all roll back | MVCC tx visibility + `ROLLBACK` |
| **C — Consistency** | Only valid states persist | `PK`, `FK`, `CHECK`, `UNIQUE`, triggers |
| **I — Isolation** | Concurrent txs stay isolated | MVCC snapshots + locks + isolation level |
| **D — Durability** | Survives crashes after `COMMIT` | `WAL` flushed (`fsync`) before ack |

---

## Atomic Transfer with Row Locking

```sql
BEGIN;

-- Lock rows in sorted ID order to prevent deadlocks!
SELECT id, balance FROM accounts
WHERE id IN (101, 202)
ORDER BY id ASC FOR UPDATE;

UPDATE accounts SET balance = balance - 500 WHERE id = 101 AND balance >= 500;
UPDATE accounts SET balance = balance + 500 WHERE id = 202;
INSERT INTO ledger_entries (from_id, to_id, amount) VALUES (101, 202, 500);

COMMIT;
```

---

## Isolation Levels & Read Phenomena

| Isolation Level | Dirty Read | Non-Repeatable | Phantom | Write Skew |
| --- | --- | --- | --- | --- |
| **Read Uncommitted** *(same as RC in PG)* | ❌ No | Possible | Possible | Possible |
| **Read Committed** *(PG **default**)* | ❌ No | Possible | Possible | Possible |
| **Repeatable Read** *(Snapshot)* | ❌ No | ❌ No | ❌ No *(PG)* | Possible |
| **Serializable** *(SSI)* | ❌ No | ❌ No | ❌ No | ❌ No |

- **Dirty read:** Uncommitted data from another tx.
- **Non-repeatable read:** Re-reading the same row yields changed values.
- **Phantom read:** Re-running a range query sees new/deleted rows.
- **Write skew:** Concurrent snapshot writes look valid separately but break a shared invariant.

---

## Interview Takeaways

- **No dirty reads in PostgreSQL:** Even `READ UNCOMMITTED` behaves like `READ COMMITTED` due to MVCC.
- **Preventing lost updates:** Combine atomic `WHERE stock >= 1`, **`SELECT ... FOR UPDATE`** (sorted lock order avoids deadlocks), or optimistic `version` checks ([checkout locking](topic://t-30-9)).
- **Retry `40001` & keep txs short:** `REPEATABLE READ`/`SERIALIZABLE` conflicts require app retries; long txs stall `VACUUM` and cause bloat.', 'markdown', 'ACID backed by WAL and MVCC, read phenomena (dirty, non-repeatable, phantom, write skew), PostgreSQL isolation levels matrix, ordered SELECT FOR UPDATE deadlock prevention, 40001 retries, and VACUUM bloat.', 'gfg_aligned', NOW(), 1),
('t-22-8', 'c-22-3', 'B-Tree, Composite & Partial Indexes + `EXPLAIN ANALYZE`', 'Advanced', '## Overview

Without indexes, PostgreSQL executes a **Sequential Scan (`Seq Scan`)**, reading every heap page. Choosing the right **B-Tree**, **composite**, **partial**, or **GIN** index — and verifying it with **`EXPLAIN (ANALYZE, BUFFERS)`** — cuts multi-second queries to single milliseconds.

---

## Core PostgreSQL Index Types

| Index Type | Best For | Example Query |
| --- | --- | --- |
| **B-Tree** *(default)* | `=`, ranges, `ORDER BY`, prefix `LIKE ''abc%''` | `WHERE email = $1` |
| **Composite** | Multi-column filter + sort (left-prefix) | `WHERE org_id = $1 ORDER BY created_at DESC` |
| **Partial** | Hot subset (tiny RAM footprint) | `WHERE status = ''PENDING''` |
| **Covering (`INCLUDE`)** | Index-Only Scans (no heap fetch) | `SELECT id, role WHERE email = $1` |
| **GIN** | `JSONB` (`@>`), arrays, `tsvector` search | `WHERE tags @> ARRAY[''node'']` |
| **Hash** | Equality (`=`) only (rarely beats B-Tree) | `WHERE token = $1` |

```sql
CREATE INDEX idx_orders_user_created ON orders (user_id, created_at DESC);
CREATE INDEX idx_orders_unpaid ON orders (created_at) WHERE status = ''PENDING'';
CREATE INDEX idx_users_email_cover ON users (email) INCLUDE (id, role);
CREATE INDEX CONCURRENTLY idx_posts_slug ON posts (slug); -- non-blocking in prod!
```

---

## Reading `EXPLAIN (ANALYZE, BUFFERS)`

`EXPLAIN ANALYZE` **actually runs** the statement — wrap write tests in `BEGIN; ...; ROLLBACK;`.

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, total FROM orders WHERE user_id = 42 ORDER BY created_at DESC LIMIT 20;
```

```text
Limit  (cost=0.43..24.18 rows=20) (actual time=0.042..0.089 rows=20 loops=1)
  -> Index Scan using idx_orders_user_created on orders
       Index Cond: (user_id = 42)
       Buffers: shared hit=22
Planning Time: 0.145 ms | Execution Time: 0.112 ms
```

| Plan Node | Meaning | Verdict |
| --- | --- | --- |
| **`Seq Scan`** | Full table scan | OK for tiny tables; bad on large filtered queries |
| **`Index Scan`** | B-Tree lookup + heap fetch | Healthy for selective reads |
| **`Index Only Scan`** | Index + visibility map only | Fastest read plan |
| **`Bitmap Index Scan`** | Batched page pointers sorted by offset | Good for medium selectivity |

---

## Why Planners Skip Indexes
- **Function wrapping:** `WHERE LOWER(email) = $1` skips `(email)` — create an **expression index** `(LOWER(email))`.
- **Leading wildcard:** `LIKE ''%term''` defeats B-Tree — use `pg_trgm` GIN or `tsvector`.
- **Low selectivity / stale stats:** Matching >15–20% makes `Seq Scan` cheaper; run `ANALYZE table;`.

---

## Interview Takeaways

- **Always use `CREATE INDEX CONCURRENTLY`:** Plain `CREATE INDEX` locks out writes while building.
- **Check row estimates vs actuals:** Huge mismatches mislead join planners — refresh stats with `ANALYZE`.
- **Same B-Tree basics as MongoDB:** Compare with [`.explain("executionStats")`](topic://t-20-10).', 'markdown', 'B-Tree, composite, partial, covering (INCLUDE), GIN, and Hash indexes; reading EXPLAIN (ANALYZE, BUFFERS) scan types; CREATE INDEX CONCURRENTLY; expression indexes; and why planners skip indexes.', 'gfg_aligned', NOW(), 2),
('t-22-9', 'c-22-3', 'Parameterized Queries (`pg` / Prisma), SQL Injection Prevention & Migrations', 'Intermediate', '## Overview

Safe Node.js + PostgreSQL integration depends on **connection pooling**, **parameterized queries** (preventing SQL injection), and **versioned migrations**. Use **`pg` (node-postgres)** for full SQL control or **Prisma** for generated TypeScript safety.

---

## `pg` vs Prisma ORM

| Dimension | `pg` (node-postgres) | Prisma ORM |
| --- | --- | --- |
| **SQL control** | 100% (CTEs, window fns, `FOR UPDATE`) | High CRUD; `$queryRaw` for complex SQL |
| **Type safety** | Manual types / codegen | Auto-generated from `schema.prisma` |
| **Migrations** | `node-pg-migrate`, Flyway, Drizzle | Built-in `prisma migrate` |
| **Overhead** | Minimal raw speed | Light query-engine translation |

---

## Parameterized Queries & Pooling (`pg`)

Parameterized queries transmit SQL syntax and values **separately**, stopping SQL injection completely ([injection defenses](topic://t-24-8)).

```javascript
import pg from "pg";
export const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL, max: 20 });

// ❌ VULNERABLE: `'' OR ''1''=''1` dumps all rows!
// pool.query(`SELECT id FROM users WHERE email = ''${email}''`);

// ✅ SAFE: $1 binds value as pure data
export async function findUserByEmail(email) {
  const { rows } = await pool.query("SELECT id, email, role FROM users WHERE email = $1", [email]);
  return rows[0] ?? null;
}

export async function transferFunds(fromId, toId, amount) {
  const client = await pool.connect();
  try {
    await client.query("BEGIN");
    await client.query("UPDATE accounts SET balance = balance - $1 WHERE id = $2 AND balance >= $1", [amount, fromId]);
    await client.query("UPDATE accounts SET balance = balance + $1 WHERE id = $2", [amount, toId]);
    await client.query("COMMIT");
  } catch (err) {
    await client.query("ROLLBACK");
    throw err;
  } finally {
    client.release(); // ALWAYS release back to the pool!
  }
}
```

### Prisma Safe Raw SQL
```typescript
const user = await prisma.user.findUnique({ where: { email }, select: { id: true, role: true } });
// Use Prisma.sql tagged template — NEVER $queryRawUnsafe with interpolation!
const orders = await prisma.$queryRaw(Prisma.sql`SELECT id, total FROM orders WHERE user_id = ${userId}`);
```

---

## PostgreSQL Error Codes -> HTTP Status

| SQLSTATE | Cause | HTTP |
| --- | --- | --- |
| **`23505`** | Unique violation | `409 Conflict` |
| **`23503`** | Foreign key violation | `400` / `409` |
| **`23502`** / **`23514`** | `NOT NULL` / `CHECK` violation | `400 Bad Request` |
| **`40001`** | Serialization / deadlock | Retry safely |

---

## Migrations Workflow
- Never edit deployed migrations; always append a new forward migration.
- Use **expand-and-contract** for zero-downtime renames (add column -> backfill -> switch -> drop old).
- Run `prisma migrate deploy` in production (never `migrate dev` / `db push`).

---

## Interview Takeaways

- **Allowlist dynamic sort/table names:** `$1` binds *values only*, never column names or `ASC`/`DESC`.
- **Always call `client.release()` in `finally`:** Leaked clients starve the pool and hang requests.
- **Avoid N+1 queries:** Replace per-row loops of `findMany` with `JOIN`, `IN (...)`, or Prisma `include`.', 'markdown', 'pg Pool vs Prisma ORM, parameterized queries ($1 / Prisma.sql) preventing SQL injection, client.release() safety, SQLSTATE HTTP error mapping, allowlisting dynamic sort columns, N+1 avoidance, and expand-and-contract migrations.', 'gfg_aligned', NOW(), 3),
('t-24-1', 'c-24-1', 'Proxy vs CORS (`origin`, `credentials: true`, Preflight & `Vary: Origin`)', 'Beginner', '## Overview

In MERN apps, the React SPA and Express API frequently live on **different origins** (e.g., `http://localhost:5173` vs `http://localhost:5000`). Because browsers enforce the [Same-Origin Policy (SOP)](topic://t-1-15), cross-origin calls must either route through a **proxy** or pass server-configured **CORS** checks.

---

## Proxy vs CORS

| Aspect | Proxy (Vite Dev / Nginx) | CORS (`Access-Control-*`) |
| --- | --- | --- |
| **Mechanism** | Browser calls `/api` on its own origin; proxy forwards | Browser calls API directly; server approves via headers |
| **Preflight (`OPTIONS`)** | Avoided (same origin to browser) | Fired for JSON, custom headers, `PUT`/`PATCH`/`DELETE` |
| **Cookies** | First-party (`SameSite=Lax`) | Needs `credentials: true` + exact origin |
| **Best for** | Vite dev, same-domain prod (`app.com/api`) | Separate API domains, third-party public APIs |

```text
Proxy: Browser ── GET /api/me ──► Vite/Nginx ── forward ──► Express :5000
CORS:  Browser (app.com) ── OPTIONS /api/me ──► Express (api.app.com)
                         ◄── 204 + ACAO: https://app.com + Vary: Origin ──
                         ── GET /api/me (credentials) ──► Express
```

---

## Vite Dev Proxy

```ts
// vite.config.ts
export default defineConfig({
  plugins: [react()],
  server: {
    proxy: {
      ''/api'': { target: ''http://localhost:5000'', changeOrigin: true },
    },
  },
});
```

---

## Strict Production CORS in Express

Never reflect arbitrary origins or combine `*` with `credentials: true`:

```ts
import cors from ''cors'';

const allowed = new Set((process.env.CORS_ORIGINS ?? '''').split('','').map((s) => s.trim()).filter(Boolean));

app.use(cors({
  origin(origin, cb) {
    if (!origin || allowed.has(origin)) return cb(null, true);
    cb(new Error(`CORS blocked: ${origin}`));
  },
  credentials: true,
  methods: [''GET'', ''POST'', ''PUT'', ''PATCH'', ''DELETE'', ''OPTIONS''],
  allowedHeaders: [''Content-Type'', ''Authorization'', ''X-Request-Id''],
  maxAge: 86400, // cache preflight 24h
}));
```

Frontend fetch with cookies:

```ts
fetch(`${import.meta.env.VITE_API_URL}/api/v1/me`, { credentials: ''include'' });
```

---

## Why `Vary: Origin` Matters

When `Access-Control-Allow-Origin` changes dynamically per request, `Vary: Origin` instructs CDNs/proxies to cache responses **per requesting origin** instead of serving one origin''s CORS header to another. Express `cors` adds it automatically for function/allowlist origins.

---

## Interview Takeaways

- **Proxy vs CORS:** Proxies eliminate preflights and keep cookies first-party; CORS enables direct cross-origin browser calls.
- **Credentials rule:** `*` is **illegal** with `Access-Control-Allow-Credentials: true`—echo an exact allowlisted origin.
- **CORS ≠ security:** `curl` and Postman ignore CORS; enforce [authentication](topic://t-24-5) and [middleware](topic://t-18-5) on the server.
- **Preflight tuning:** Use `maxAge` so browsers cache `OPTIONS` responses instead of repeating them before every JSON mutation.', 'markdown', 'Connecting React and Express across origins via Vite/Nginx proxy vs strict Express CORS allowlists, credentials: true rules, OPTIONS preflight caching with maxAge, and Vary: Origin CDN safety.', 'gfg_aligned', NOW(), 1),
('t-24-2', 'c-24-1', 'Environment Configs (`VITE_API_URL`, `.env` Separation & Secret Safety)', 'Beginner', '## Overview

Full-stack apps run in separate environments (dev, staging, prod) with different API URLs, databases, and keys. Separating **public client config** from **private server secrets** via `.env` files and boot-time validation prevents credential leaks.

---

## Client Env Vars vs Server Secrets

Everything bundled into React is **publicly readable** in DevTools. Vite enforces this boundary via the `VITE_` prefix.

| Type | Location | Rule | Safe for Secrets? | Example |
| --- | --- | --- | --- | --- |
| **Client config** | `frontend/.env*` | Must start with `VITE_` | **No** (inlined in bundle) | `VITE_API_URL` |
| **Server secret** | `backend/.env` / vault | No prefix restriction | **Yes** (server-only) | `DATABASE_URL`, `JWT_SECRET` |
| **Template** | Committed to Git | Placeholders only | N/A | `.env.example` |

```text
frontend/.env.production         backend/.env (gitignored!)
┌────────────────────────┐       ┌─────────────────────────────┐
│ VITE_API_URL=          │       │ PORT=5000                   │
│   https://api.app.com  │       │ DATABASE_URL=postgres://... │
│ (public in JS bundle)  │       │ JWT_SECRET=...              │
└────────────────────────┘       └─────────────────────────────┘
```

---

## Vite Env Precedence

Loaded lowest → highest priority (later overrides earlier):
1. `.env` (all modes)
2. `.env.local` (gitignored)
3. `.env.[mode]` (e.g., `.env.production`)
4. `.env.[mode].local` (highest, gitignored)

Vite replaces `import.meta.env.VITE_API_URL` **statically at build time**, so changing it requires rebuilding the frontend.

---

## Fail-Fast Backend Validation (Zod)

```ts
// backend/src/config/env.ts
import ''dotenv/config'';
import { z } from ''zod'';

const envSchema = z.object({
  NODE_ENV: z.enum([''development'', ''test'', ''production'']).default(''development''),
  PORT: z.coerce.number().int().positive().default(5000),
  DATABASE_URL: z.string().url(),
  JWT_ACCESS_SECRET: z.string().min(32),
  CORS_ORIGINS: z.string().min(1),
});

const parsed = envSchema.safeParse(process.env);
if (!parsed.success) {
  console.error(''Invalid env:'', parsed.error.flatten().fieldErrors);
  process.exit(1);
}
export const env = parsed.data;
```

Type Vite vars in `frontend/src/vite-env.d.ts`:

```ts
/// <reference types="vite/client" />
interface ImportMetaEnv { readonly VITE_API_URL: string; }
interface ImportMeta { readonly env: ImportMetaEnv; }
```

---

## Essential Hygiene Rules

- Gitignore `.env`, `.env.local`, `.env.*.local`; commit only `.env.example` (see [`.env` basics](topic://t-2-2)).
- Never prefix private keys with `VITE_`, `NEXT_PUBLIC_`, or `REACT_APP_`.
- Isolate secrets per environment and inject prod values via your host''s encrypted secret store.

---

## Interview Takeaways

- **Build-time inlining:** Browsers never read `.env` files—Vite bakes `VITE_*` values into compiled JS.
- **Proxy private APIs:** Calls needing secret keys (OpenAI, Stripe, S3) must run on Express, never in React.
- **Fail fast:** Validating `process.env` with Zod catches bad deployments immediately at boot.
- **Leaked secret?** Deleting it in a new commit leaves it in Git history—**rotate/revoke immediately** (see [secret hygiene](topic://t-24-11)).', 'markdown', 'Public client config (VITE_*) vs private server secrets, Vite build-time env precedence, fail-fast backend Zod env validation, .gitignore hygiene, and immediate rotation on leaked keys.', 'gfg_aligned', NOW(), 2),
('t-24-3', 'c-24-1', 'Shared Typed API Client, Error Mapping & Refresh Interceptors', 'Intermediate', '## Overview

Scattering raw `fetch()` calls, duplicate headers, and ad-hoc error checks across React components breaks easily. A **shared typed API client** centralizes base URLs, credentials, [error envelopes](topic://t-18-10), `AbortSignal` support, and **single-flight token refresh interceptors**.

---

## Interceptor Flow

```text
Component / TanStack Query
   └── apiRequest<User>(''/api/v1/users/me'')
         ├─ Attach Bearer token + credentials: ''include''
         ├─ On 401 ─► single shared refreshPromise (POST /auth/refresh)
         │               ├─ OK   ─► retry original request ONCE
         │               └─ FAIL ─► clear token & redirect /login
         └─ Parse error envelope ─► throw ApiError(status, code, msg)
```

---

## Typed `ApiError` & Single-Flight Client

If 3 dashboard requests get `401` simultaneously, a shared `refreshPromise` prevents 3 parallel refreshes that would break [refresh token rotation](topic://t-24-5):

```ts
export class ApiError extends Error {
  constructor(public status: number, public code: string, message: string, public errors?: Record<string, string[]>) {
    super(message);
    this.name = ''ApiError'';
  }
}

const BASE = import.meta.env.VITE_API_URL;
let accessToken: string | null = null;
let refreshPromise: Promise<boolean> | null = null;

async function refreshSession(): Promise<boolean> {
  if (!refreshPromise) {
    refreshPromise = fetch(`${BASE}/api/v1/auth/refresh`, { method: ''POST'', credentials: ''include'' })
      .then(async (r) => {
        if (!r.ok) { accessToken = null; return false; }
        accessToken = (await r.json()).accessToken;
        return true;
      })
      .finally(() => { refreshPromise = null; });
  }
  return refreshPromise;
}

export async function apiRequest<T>(path: string, init: RequestInit = {}, retried = false): Promise<T> {
  const headers = new Headers(init.headers);
  if (init.body && !(init.body instanceof FormData)) headers.set(''Content-Type'', ''application/json'');
  if (accessToken) headers.set(''Authorization'', `Bearer ${accessToken}`);

  const res = await fetch(`${BASE}${path}`, { ...init, headers, credentials: ''include'' });

  if (res.status === 401 && !retried && !path.startsWith(''/api/v1/auth/'')) {
    if (await refreshSession()) return apiRequest<T>(path, init, true);
  }
  if (!res.ok) {
    const e = await res.json().catch(() => ({}));
    throw new ApiError(res.status, e.code ?? ''HTTP_ERROR'', e.message ?? res.statusText, e.errors);
  }
  return res.status === 204 ? (undefined as T) : ((await res.json()) as T);
}
```

---

## Essential Safeguards

| Safeguard | Prevents |
| --- | --- |
| `retried` flag | Infinite `401 -> refresh -> 401` loops |
| Skip `/auth/*` paths | Refreshing on wrong password or expired refresh cookie |
| Shared `refreshPromise` | Parallel rotation races logging users out |
| Pass `AbortSignal` | Stale responses overwriting UI (see [fetch](topic://t-8-16)) |
| Skip `Content-Type` on `FormData` | Preserves browser''s multipart `boundary` |

---

## Interview Takeaways

- **Single-flight lock:** Deduplicate concurrent `401` refreshes behind one promise so rotating refresh tokens stay valid.
- **In-memory access tokens:** Keeping short-lived access tokens in JS memory (refresh token in `HttpOnly` cookie) beats `localStorage` against XSS.
- **Pair with server-state tools:** Wrap [TanStack Query](topic://t-12-9) around `apiRequest<T>` for caching, retries, and clean UI states.', 'markdown', 'Centralized TypeScript fetch/axios wrapper, normalized ApiError envelopes, in-memory access tokens, AbortSignal support, and single-flight deduplicated 401 refresh token interceptors.', 'gfg_aligned', NOW(), 3),
('t-24-4', 'c-24-2', 'Password Hashing with `bcrypt`/`argon2` (Salting & Cost Factor)', 'Beginner', '## Overview

Passwords must **never** be stored in plaintext, reversibly encrypted, or hashed with fast digests like MD5/SHA-256. Use a **slow, salted, memory-hard Password Hashing Function (PHF)**—specifically **Argon2id** or **bcrypt**.

---

## Fast Hash vs Password Hashing Functions

Modern GPUs compute **billions** of SHA-256 hashes/sec, breaking weak passwords via brute force and rainbow tables.

| Property | SHA-256 | bcrypt | Argon2id (Recommended) |
| --- | --- | --- | --- |
| **Built-in random salt** | No | Yes (128-bit) | Yes |
| **Intentionally slow** | No (bad) | Yes | Yes |
| **Memory-hard (GPU-resistant)** | No | Minimal (~4 KB) | **Yes** (configurable MiB) |
| **Max input length** | Unlimited | **72 bytes** (truncates!) | Effectively unlimited |

---

## Why Salting Works

A **salt** is a unique random value per user stored inside the hash string (it is not secret):

```text
user1 ("pass123") + saltA ─► Argon2id ─► $argon2id$...saltA...hashA
user2 ("pass123") + saltB ─► Argon2id ─► $argon2id$...saltB...hashB
```

Identical passwords produce completely different hashes—defeating rainbow tables and hiding duplicate passwords in breaches.

---

## Cost Factors & Implementation

- **bcrypt:** `rounds = 10–12` (`2^rounds` iterations, targeting ~100–300 ms per hash).
- **Argon2id:** OWASP baseline `memoryCost: 19456` (19 MiB), `timeCost: 2`, `parallelism: 1`.
- Always use **async** methods so hashing runs on `libuv`''s threadpool instead of blocking the [event loop](topic://t-16-2).

```ts
import argon2 from ''argon2'';

export const hashPassword = (plain: string) =>
  argon2.hash(plain, {
    type: argon2.argon2id,
    memoryCost: 19456,
    timeCost: 2,
    parallelism: 1,
  });

export const verifyPassword = (hash: string, plain: string) =>
  argon2.verify(hash, plain); // constant-time comparison built in
```

```ts
import bcrypt from ''bcrypt'';
const hash = await bcrypt.hash(plain, 12);
const ok = await bcrypt.compare(plain, hash);
```

Return the **same generic error** (`"Invalid email or password"`) whether the email or password is wrong to stop account enumeration.

---

## Interview Takeaways

- **Hashing vs encryption:** Hashing is one-way; encryption is two-way and unsafe for passwords because key theft exposes every credential.
- **Why Argon2id > bcrypt > SHA-256:** Slow + per-user salt + memory hardness drastically slows GPU/ASIC cracking rigs.
- **bcrypt 72-byte trap:** `bcrypt` silently ignores bytes after 72—enforce max-length validation or choose **Argon2id**.
- **Pair with throttling:** Slow hashing isn''t enough alone; protect login routes with [rate limiting](topic://t-24-11).', 'markdown', 'Why SHA-256/MD5 fail for passwords, Argon2id vs bcrypt trade-offs (memory hardness, 72-byte limit), per-user random salting against rainbow tables, cost factors, and non-blocking async hashing.', 'gfg_aligned', NOW(), 1),
('t-24-5', 'c-24-2', 'Server Sessions vs JWT (Access + Refresh Tokens, Rotation & Revocation)', 'Intermediate', '## Overview

Because HTTP is stateless, servers track logged-in users with either **stateful server sessions** (opaque ID in Redis/DB) or **stateless JWTs** (signed claims paired with rotating **refresh tokens**).

---

## Sessions vs JWT

| Factor | Stateful Session (Redis/DB) | JWT (Access + Refresh) |
| --- | --- | --- |
| **Token payload** | Random opaque ID (256-bit) | Base64URL `header.payload.signature` |
| **Instant revocation** | **Yes** (`DEL` key in Redis) | Hard for access JWT; rely on short TTL or blocklist |
| **Per-request lookup** | Yes (fast in [Redis](topic://t-25-6)) | No for access JWT (signature verify only) |
| **Best for** | Web apps needing instant logout | Distributed APIs, microservices, mobile |

---

## JWT Anatomy

`HEADER.PAYLOAD.SIGNATURE` — header and payload are **Base64URL-encoded, NOT encrypted**. Never store secrets or sensitive PII inside claims.

- **Header:** `{ "alg": "HS256", "typ": "JWT" }`
- **Payload:** `{ "sub": "u_42", "role": "editor", "exp": 1735300900 }`
- **Signature:** `HMACSHA256(header + "." + payload, SECRET)`

---

## Access + Refresh Token Rotation Flow

Use a **short-lived access token** (10–15 min) + **rotating refresh token** (7–30 days) stored **hashed** in DB/Redis:

```text
Client                    Auth API                       DB / Redis
  |── POST /login ──────────►│                               │
  |                          │── save hash(RT1), familyId ──►│
  |◄─ AT1 (15m) + RT1 cookie─│                               │
  |── POST /refresh (RT1) ──►│                               │
  |                          │── matches hash? ─────────────►│
  |                          │   ├─ YES: revoke RT1, save RT2
  |                          │   └─ REUSE (stolen!): revoke entire familyId!
  |◄─ AT2 (15m) + RT2 cookie─│                               │
```

**Reuse detection** catches theft: replaying a revoked `RT1` invalidates the entire `familyId`, forcing re-login.

---

## Implementation (`jsonwebtoken` + `crypto`)

```ts
import jwt from ''jsonwebtoken'';
import crypto from ''node:crypto'';

export const signAccessToken = (userId: string, role: string) =>
  jwt.sign({ sub: userId, role }, process.env.JWT_ACCESS_SECRET!, {
    algorithm: ''HS256'', expiresIn: ''15m'',
  });

export const verifyAccessToken = (token: string) =>
  jwt.verify(token, process.env.JWT_ACCESS_SECRET!, {
    algorithms: [''HS256''], // blocks ''none'' / algorithm confusion
  }) as { sub: string; role: string };

export function createRefreshToken() {
  const raw = crypto.randomBytes(48).toString(''base64url'');
  const hash = crypto.createHash(''sha256'').update(raw).digest(''hex'');
  return { raw, hash }; // send `raw` in HttpOnly cookie, store `hash` in DB
}
```

---

## Interview Takeaways

- **Signed ≠ encrypted:** Anyone can decode a JWT payload; signature only proves it wasn''t tampered with.
- **Sessions vs JWT:** Pick Redis sessions when instant revocation matters most; pick short-lived access JWTs + rotating refresh tokens for multi-service APIs.
- **Always pin `algorithms`:** Explicitly allowlist `[''HS256'']` or `[''RS256'']` inside `jwt.verify()`.
- **HS256 vs RS256:** `RS256`/`EdDSA` lets an auth service sign with a private key while other services verify with a public key.', 'markdown', 'Stateful Redis/DB sessions vs stateless JWTs, Base64URL header.payload.signature anatomy, algorithm allowlists, short-lived access + rotating hashed refresh tokens, reuse detection, and revocation.', 'gfg_aligned', NOW(), 2),
('t-24-6', 'c-24-2', '`HttpOnly; Secure; SameSite` Cookies vs `Authorization: Bearer` Headers', 'Intermediate', '## Overview

**How you store and transmit auth tokens** decides your real exposure to **XSS** (JS reading tokens) and **CSRF** (forged cross-site requests). The two primary transports are hardened **`HttpOnly` cookies** and **`Authorization: Bearer` headers**.

---

## Comparison Matrix

| Factor | `HttpOnly; Secure; SameSite` Cookie | `Authorization: Bearer` Header |
| --- | --- | --- |
| **Readable by JS** | **No** (`document.cookie` blocked) | Yes (if stored in `localStorage`) |
| **XSS theft risk** | Low (token cannot be exfiltrated) | **High** in `localStorage`; low in JS memory |
| **CSRF risk** | Yes (auto-attached by browser) | **None** (never auto-attached) |
| **Mobile / CLI APIs** | Less convenient | **Standard** |

---

## Cookie Security Flags

| Flag | Purpose |
| --- | --- |
| **`HttpOnly`** | Blocks JS access (`document.cookie`), stopping token theft via [XSS](topic://t-24-9) |
| **`Secure`** | Sent strictly over HTTPS |
| **`SameSite=Lax`** | Sent on same-site & top-level `GET` links; strong [CSRF](topic://t-24-10) default |
| **`SameSite=Strict`** | Never sent cross-site (may break email-link logins) |
| **`SameSite=None; Secure`** | Needed only across different registrable domains (pair with CSRF token!) |
| **`Path=/api/v1/auth/refresh`** | Restricts refresh cookie to the refresh route only |

---

## Setting & Clearing Cookies in Express

```ts
const isProd = process.env.NODE_ENV === ''production'';
const cookieOpts = {
  httpOnly: true,
  secure: isProd,
  sameSite: ''lax'' as const,
  path: ''/api/v1/auth/refresh'',
};

res.cookie(''refreshToken'', rawToken, { ...cookieOpts, maxAge: 7 * 24 * 60 * 60 * 1000 });
// Logout: pass identical path/sameSite/secure flags to clear cleanly
res.clearCookie(''refreshToken'', cookieOpts);
```

---

## Recommended SPA Pattern

1. Store the **refresh token / session ID** in an `HttpOnly; Secure; SameSite=Lax` cookie scoped to `/auth/refresh`.
2. Keep the **short-lived access token (15m)** in **React JS memory** (attached as `Authorization: Bearer`)—never in `localStorage`.
3. Cross-origin cookie requests require `credentials: ''include''` plus strict [Express CORS](topic://t-24-1).

---

## Interview Takeaways

- **Avoid `localStorage` for tokens:** One XSS snippet can steal `localStorage.getItem(''token'')` silently.
- **`HttpOnly` ≠ XSS immunity:** Attacker JS on your origin can still fire authenticated `fetch()` calls using cookies—always pair with [XSS defenses](topic://t-24-9).
- **Same-site ≠ same-origin:** `app.example.com` and `api.example.com` are cross-origin (need CORS) but **same-site** (`SameSite=Lax` still sends cookies!).
- **Bearer headers skip CSRF:** Because browsers don''t auto-attach custom headers, classic CSRF doesn''t hit `Authorization: Bearer`.', 'markdown', 'XSS and CSRF trade-offs between HttpOnly/Secure/SameSite cookies and Authorization: Bearer headers, cookie path/maxAge scoping, avoiding localStorage for JWTs, and the hybrid SPA auth pattern.', 'gfg_aligned', NOW(), 3),
('t-24-7', 'c-24-2', 'RBAC, Resource Ownership Checks & OAuth 2.0 / Social Login Overview', 'Intermediate', '## Overview

**Authentication (AuthN)** answers *"Who are you?"* (`401`). **Authorization (AuthZ)** answers *"Are you allowed to do this?"* (`403`). Production APIs combine **RBAC**, **resource ownership checks**, and **OAuth 2.0** social login.

---

## AuthN vs RBAC vs Ownership

| Layer | Question | Failure | Example |
| --- | --- | --- | --- |
| **AuthN** | Valid identity? | `401 Unauthorized` | Missing/expired token |
| **RBAC** | Role allowed? | `403 Forbidden` | Only `admin` deletes users |
| **Ownership (IDOR/BOLA)** | Owns *this* record? | `403` / `404` | User A cannot edit User B''s note |

> Hiding UI buttons is **UX only**—enforce every rule on the **server**.

---

## Express RBAC + Ownership Check

```ts
type Role = ''member'' | ''editor'' | ''admin'';

export const requireRole = (...allowed: Role[]) => (req: Request, res: Response, next: NextFunction) => {
  if (!req.user) return res.status(401).json({ message: ''Auth required'' });
  if (!allowed.includes(req.user.role)) return res.status(403).json({ message: ''Forbidden'' });
  next();
};

app.delete(''/api/v1/notes/:id'', requireAuth, async (req, res, next) => {
  try {
    const note = await Note.findById(req.params.id);
    if (!note) return res.status(404).json({ message: ''Not found'' });
    const allowed = note.ownerId.toString() === req.user!.id || req.user!.role === ''admin'';
    if (!allowed) return res.status(403).json({ message: ''Forbidden'' });
    await note.deleteOne();
    res.status(204).end();
  } catch (err) { next(err); }
});
```

---

## OAuth 2.0 Authorization Code + PKCE

OAuth 2.0 delegates authorization; **OpenID Connect (OIDC)** adds identity via `id_token`:

```text
Browser          Backend                 Provider (Google/GitHub)
  |── Login ────►│                              │
  |◄─ 302 (client_id, state, code_challenge) ───│
  |── Consent ─────────────────────────────────►│
  |◄─ 302 callback?code=ABC&state=XYZ ──────────│
  |── /callback ─► Verify `state` (CSRF!)       │
  |               POST /token (code + secret + verifier) ──►│
  |               ◄── access_token + id_token ──────────────│
  |◄─ Own HttpOnly session/JWT cookie ──────────│
```

Rules: always validate **`state`**, enable **PKCE**, require **`email_verified: true`** before linking to an existing email account, and keep `client_secret` strictly server-side.

---

## Interview Takeaways

- **401 vs 403:** `401` = unauthenticated; `403` = authenticated but lacking permission.
- **Stop IDOR (#1 OWASP API risk):** Never trust `userId` from `req.body`—use `req.user.id` from the verified token and scope queries (`WHERE id = $1 AND owner_id = $2`).
- **Prevent mass assignment:** Allowlist writable fields so users can''t send `{ "role": "admin" }`.
- **OAuth vs OIDC:** OAuth = authorization (API access token); OIDC = authentication (`id_token`).', 'markdown', 'AuthN (401) vs AuthZ (403), server-enforced RBAC middleware, IDOR/BOLA ownership checks, OAuth 2.0 Authorization Code + PKCE flow, OIDC id_token, state validation, and safe email linking.', 'gfg_aligned', NOW(), 4),
('t-24-8', 'c-24-3', 'SQL & NoSQL Injection Prevention + Input Sanitization', 'Intermediate', '## Overview

**Injection (OWASP A03)** happens when untrusted input alters executable query syntax instead of staying plain data. Both **SQL databases** and **NoSQL stores** (MongoDB) are vulnerable to string concatenation or unvalidated request objects.

---

## SQL vs NoSQL Injection

| Attack | Vulnerable Pattern | Malicious Payload | Impact |
| --- | --- | --- | --- |
| **SQL Injection** | `` `...WHERE email = ''${email}''` `` | `'' OR ''1''=''1'' --` | Auth bypass, data leak, drop tables |
| **NoSQL Operator** | `User.findOne({ email, password })` | `{ "password": { "$ne": null } }` | Bypasses password check |
| **NoSQL `$where`** | `{ $where: userExpr }` | `"this.balance > 0"` | JS execution in MongoDB |
| **ReDoS `$regex`** | `{ name: { $regex: req.query.q } }` | `^(a+)+$` | CPU hang / DoS |

---

## SQL Defense: Parameterized Queries

Placeholders separate **SQL structure** from **literal data** at the protocol layer (see [SQL & `pg`](topic://t-22-9)):

```ts
// ❌ UNSAFE
await pool.query(`SELECT id FROM users WHERE email = ''${req.body.email}''`);

// ✅ SAFE
const { rows } = await pool.query(
  ''SELECT id, email, role FROM users WHERE email = $1'',
  [req.body.email]
);
```

For dynamic `ORDER BY` columns or `ASC`/`DESC` (where `$1` placeholders don''t work), validate against a **hardcoded allowlist** (`new Set([''created_at'', ''price''])`).

---

## NoSQL Defense: Strict Type Validation (Zod)

Enforcing primitive types with [Zod](topic://t-18-9) immediately rejects `{ "$ne": null }` operator objects:

```ts
import { z } from ''zod'';

const loginSchema = z.object({
  email: z.string().email().max(254),
  password: z.string().min(1).max(128),
});

app.post(''/api/v1/auth/login'', async (req, res, next) => {
  try {
    const { email, password } = loginSchema.parse(req.body);
    const user = await User.findOne({ email: email.toLowerCase() }).select(''+passwordHash'');
    // verify password with argon2/bcrypt...
  } catch (err) { next(err); }
});

export const escapeRegex = (s: string) => s.replace(/[.*+?^${}()|[\]\\]/g, ''\\$&'');
```

Additional safeguards:
- Enable `mongoose.set(''sanitizeFilter'', true)` and never pass raw `req.body` into `.find()` or `.updateOne()`.
- Pick explicit allowed fields (prevents mass assignment of `role`).
- Use a least-privilege DB user and hide raw DB error stacks from responses.

---

## Interview Takeaways

- **Core fix:** **Parameterized queries** for SQL; **strict schema/type validation** + explicit field picking for MongoDB.
- **ORMs aren''t magic:** `$queryRawUnsafe`, `$where`, and unvalidated filter objects remain injectable.
- **Dynamic identifiers:** Always allowlist table/column names and sort directions.
- **Validate input, escape output:** Reject malformed types with `400`; don''t blindly HTML-escape text stored in the database.', 'markdown', 'SQL injection vs MongoDB operator injection ($ne, $where, ReDoS), parameterized queries, dynamic ORDER BY allowlists, strict Zod type validation, mass assignment prevention, and regex escaping.', 'gfg_aligned', NOW(), 1),
('t-24-9', 'c-24-3', 'XSS (Stored, Reflected, DOM), Content Security Policy (CSP) & Safe Rendering', 'Intermediate', '## Overview

**Cross-Site Scripting (XSS)** lets attackers run arbitrary JavaScript under your app''s origin—enabling session abuse, phishing, and unauthorized API calls. Stop XSS using **safe rendering**, **contextual encoding**, **allowlist HTML sanitization**, and a strict **Content Security Policy (CSP)**.

---

## Three Types of XSS

| Type | Where Payload Lives | Example |
| --- | --- | --- |
| **Stored** | Persisted in DB | `<img src=x onerror=evil()>` in a comment |
| **Reflected** | Echoed from URL/request | `?q=<script>...</script>` in SSR search output |
| **DOM-Based** | Written by client JS | `el.innerHTML = location.hash` |

---

## Safe Rendering (React & DOM)

React auto-escapes JSX (`{text}`), converting `<script>` to safe text—but **escape hatches bypass protection**:

```tsx
// ✅ SAFE: auto-escaped text
<p>{comment.body}</p>

// ❌ UNSAFE: executes injected HTML/event handlers
<div dangerouslySetInnerHTML={{ __html: comment.body }} />

// ❌ UNSAFE: javascript: URL runs JS when clicked!
<a href={userUrl}>Site</a>

// ✅ SAFE: validate URL scheme
const safeHref = (raw: string) => {
  try {
    const u = new URL(raw);
    return u.protocol === ''https:'' || u.protocol === ''http:'' ? u.href : ''#'';
  } catch { return ''#''; }
};

// ✅ SAFE rich text: sanitize via DOMPurify allowlist
import DOMPurify from ''dompurify'';
const clean = DOMPurify.sanitize(comment.html, {
  ALLOWED_TAGS: [''b'', ''i'', ''em'', ''strong'', ''a'', ''p'', ''ul'', ''li'', ''code''],
  ALLOWED_ATTR: [''href'', ''title''],
});
```

In vanilla DOM code, always use `textContent`, never `innerHTML` (see [`textContent` vs `innerHTML`](topic://t-8-6)).

---

## Content Security Policy (CSP)

CSP tells the browser which script/resource origins are permitted—blocking injected inline scripts even if a bug slips through:

```ts
import helmet from ''helmet'';

app.use(
  helmet.contentSecurityPolicy({
    directives: {
      defaultSrc: ["''self''"],
      scriptSrc: ["''self''"],
      imgSrc: ["''self''", ''data:'', ''https://res.cloudinary.com''],
      objectSrc: ["''none''"],
      baseUri: ["''self''"],
      frameAncestors: ["''none''"],
    },
  })
);
```

Roll out new CSP rules with `Content-Security-Policy-Report-Only` first to catch false positives safely.

---

## Interview Takeaways

- **React isn''t invincible:** Watch `dangerouslySetInnerHTML`, `javascript:` URLs, unvalidated prop spreading, and SSR JSON serialization (`</script>` breakouts).
- **Encoding vs sanitization:** Escape plain text on output; use **DOMPurify** strictly when rendering intentional user HTML.
- **Layered defense:** `HttpOnly` blocks cookie theft; **CSP** blocks attacker scripts from executing.
- **Never write regex HTML filters:** Naive `<script>` stripping is trivially bypassed with `<svg onload=...>` or `<img onerror=...>`.', 'markdown', 'Stored, reflected, and DOM-based XSS vectors, React auto-escaping caveats (dangerouslySetInnerHTML, javascript: URLs), DOMPurify allowlist sanitization, and Content Security Policy via helmet.', 'gfg_aligned', NOW(), 2),
('t-24-10', 'c-24-3', 'CSRF Defenses, Clickjacking & `helmet` Security Headers', 'Intermediate', '## Overview

**CSRF (Cross-Site Request Forgery)** tricks a logged-in user''s browser into firing unintended state-changing requests because browsers **automatically attach cookies** to matching origins. **Clickjacking** overlays your UI inside a hidden `<iframe>` to hijack clicks. Layer cookie flags, CSRF tokens, `Origin` checks, and **`helmet`** headers to block both.

---

## How CSRF Works

```text
1. Victim is signed into bank.com (cookie saved in browser).
2. Victim opens evil.com in another tab.
3. evil.com auto-submits:
   <form action="https://bank.com/transfer" method="POST">...</form>
4. Browser auto-attaches bank.com''s cookie -> unauthorized transfer runs!
```

| Defense | Mechanism | Notes |
| --- | --- | --- |
| **`SameSite=Lax` / `Strict`** | Blocks cookie on cross-site `POST` | Strong baseline defense |
| **CSRF token** | Secret sent in custom `X-CSRF-Token` header | Attacker site cannot read/forge it |
| **`Origin` check** | Validates `Origin` matches allowlist | Fast check for mutating methods |
| **JSON + custom header** | Triggers CORS preflight | HTML `<form>` cannot send JSON |
| **Read-only `GET`** | Never mutate DB inside `GET` | Blocks `<img src="/logout">` CSRF |

---

## Express `Origin` Guard & `helmet` Headers

```ts
import helmet from ''helmet'';

const SAFE = new Set([''GET'', ''HEAD'', ''OPTIONS'']);
const ALLOWED = new Set([''https://app.example.com'']);

export function verifyOrigin(req: Request, res: Response, next: NextFunction) {
  if (SAFE.has(req.method)) return next();
  const origin = req.get(''origin'');
  if (origin && !ALLOWED.has(origin)) return res.status(403).json({ message: ''Forbidden origin'' });
  next();
}

app.disable(''x-powered-by'');
app.use(helmet({ hsts: { maxAge: 31536000, includeSubDomains: true } }));
```

Key headers set by `helmet`:

| Header | Protection |
| --- | --- |
| `Strict-Transport-Security` | Forces HTTPS (prevents SSL stripping) |
| `X-Content-Type-Options: nosniff` | Stops MIME-sniffing uploads into scripts |
| `frame-ancestors ''none''` (CSP) | Blocks **clickjacking** (modern `X-Frame-Options: DENY`) |
| `Referrer-Policy` | Prevents leaking sensitive URL paths cross-site |

---

## Interview Takeaways

- **XSS vs CSRF:** XSS *runs attacker JS* inside your origin (defeats CSRF tokens); CSRF *forges blind requests* from another site using your cookies.
- **CORS ≠ CSRF protection:** On simple `POST` forms, the server still executes the request—CORS only hides the response from JS.
- **Bearer header immunity:** `Authorization: Bearer` tokens are never auto-attached by browsers, so classic CSRF doesn''t apply.
- **Clickjacking fix:** Set CSP `frame-ancestors ''none''` (or allowlisted parent origins) alongside `X-Frame-Options: DENY`.', 'markdown', 'How cookie-based CSRF attacks work, SameSite/CSRF token/Origin verification defenses, read-only GET semantics, clickjacking protection with frame-ancestors, and helmet security headers.', 'gfg_aligned', NOW(), 3),
('t-24-11', 'c-24-3', 'Rate Limiting, Brute-Force Protection, SSRF & Secret Hygiene', 'Advanced', '## Overview

Beyond code-level bugs, production APIs face **credential stuffing**, **DoS scraping**, **SSRF (Server-Side Request Forgery)** hitting internal metadata services, and **secret leaks**. Hardening combines **tiered rate limiting**, **outbound URL checks**, and **secret hygiene**.

---

## Tiered Rate Limiting & Brute-Force Defense

Return `429 Too Many Requests` with `Retry-After` headers. Key login limits by **IP + email** to stop both single-IP floods and distributed spraying without locking out entire office NATs.

| Route Group | Typical Limit | Key |
| --- | --- | --- |
| General API | `100–300 req / min` | `userId` (or IP) |
| Login / Register / Reset | `5–10 attempts / 15 min` | `IP + normalized email` |
| Search / Export / AI | `10–20 req / min` | `userId` |

```ts
import rateLimit from ''express-rate-limit'';

app.set(''trust proxy'', 1); // exact hop count — never blind `true`!

export const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  limit: 10,
  standardHeaders: ''draft-7'',
  legacyHeaders: false,
  keyGenerator: (req) => `${req.ip}:${String(req.body?.email ?? '''').toLowerCase()}`,
  message: { code: ''TOO_MANY_REQUESTS'', message: ''Try again later.'' },
});
```

In-memory limiters reset on restart and don''t share state across replicas—back them with [Redis](topic://t-25-6) in production.

---

## SSRF Protection (OWASP A10)

When your server fetches a user-supplied URL (webhooks, link previews, avatar import), attackers can target `http://169.254.169.254/latest/meta-data/` or `http://127.0.0.1:6379`.

```text
Attacker ─► POST /preview { url: "http://169.254.169.254/..." } ─► API
                                                                     └─ leaks IAM creds!
```

```ts
import dns from ''node:dns/promises'';
import net from ''node:net'';

const isPrivateIp = (ip: string) =>
  net.isIPv4(ip)
    ? /^(10\.|127\.|169\.254\.|192\.168\.|0\.0\.0\.0|172\.(1[6-9]|2\d|3[0-1])\.)/.test(ip)
    : ip === ''::1'' || /^(fc|fd|fe80:)/i.test(ip);

export async function assertPublicHttpsUrl(raw: string): Promise<URL> {
  const url = new URL(raw);
  if (url.protocol !== ''https:'') throw new Error(''HTTPS required'');
  const ips = await dns.lookup(url.hostname, { all: true });
  if (ips.some((r) => isPrivateIp(r.address))) throw new Error(''Private IP blocked'');
  return url;
}
```

Also set `redirect: ''manual''`, short timeouts, max response sizes, and enable **IMDSv2** on cloud hosts.

---

## Secret Hygiene

- Enable GitHub push protection / `gitleaks` pre-commit hooks.
- Rotate leaked keys **immediately** (history retains deleted commits).
- Redact `Authorization`, `Cookie`, passwords, and tokens from Pino/Winston logs and Sentry.
- Audit packages regularly (`npm audit` / Dependabot) with committed lockfiles.

---

## Interview Takeaways

- **Proxy header trap:** Setting `trust proxy: true` lets clients spoof `X-Forwarded-For` to bypass IP limits—specify exact proxy hop count.
- **DNS rebinding:** Pre-flight DNS checks can race; enforce egress firewalls or pin the resolved IP for strict SSRF security.
- **Avoid permanent lockouts:** Prefer exponential backoff + MFA/OTP so attackers can''t DoS legitimate accounts.
- **Treat brief leaks as permanent:** Any secret pushed even momentarily must be revoked and rotated.', 'markdown', 'Endpoint-tiered rate limiting (IP + email), trust proxy accuracy, SSRF protections (HTTPS allowlist, private IP/IMDS blocking, redirect handling), secret scanning/rotation, log redaction, and dependency audits.', 'gfg_aligned', NOW(), 4),
('t-25-1', 'c-25-1', 'Polling vs Long Polling vs Server-Sent Events (SSE) vs WebSockets', 'Beginner', '## Overview

Standard HTTP is client-initiated: servers can''t push updates unless asked. To stream live notifications, feeds, AI tokens, or chat, choose between **short polling**, **long polling**, **Server-Sent Events (SSE)**, and **WebSockets**.

---

## Visual Flow

```text
Short Polling       Long Polling          SSE (1-Way Stream)      WebSockets (2-Way)
C ──req──► S        C ──req──► S          C ──GET (stream)──► S   C ◄══ WS Upgrade ══► S
C ◄─empty─ S        (holds open...)       C ◄── event: msg ── S   C ──── message ────► S
(wait 3s)           C ◄─data─── S         C ◄── event: msg ── S   C ◄─── message ───── S
C ──req──► S        C ──req──► S          (auto-reconnects!)      (text or binary)
```

---

## Comparison Matrix

| Dimension | Short Polling | Long Polling | SSE (`EventSource`) | WebSockets (`wss://`) |
| --- | --- | --- | --- | --- |
| **Direction** | Client → Server | Client → Server | **Server → Client** | **Full-duplex (2-way)** |
| **Protocol** | Repeated HTTP | Held HTTP | HTTP (`text/event-stream`) | Upgraded TCP (`101`) |
| **Auto-reconnect** | Manual timer | Manual loop | **Built-in** (`Last-Event-ID`) | Library (Socket.io) |
| **Binary frames** | Yes | Yes | UTF-8 text only | **Yes** |
| **Best for** | Simple status checks | Legacy fallback | Notifications, logs, AI streams | Chat, docs, games |

---

## Minimal SSE Server & Client

```ts
app.get(''/api/v1/events'', (req, res) => {
  res.setHeader(''Content-Type'', ''text/event-stream'');
  res.setHeader(''Cache-Control'', ''no-cache'');
  res.setHeader(''Connection'', ''keep-alive'');
  res.flushHeaders();

  const send = (ev: string, data: unknown) =>
    res.write(`id: ${Date.now()}\nevent: ${ev}\ndata: ${JSON.stringify(data)}\n\n`);

  send(''ready'', { ok: true });
  const ping = setInterval(() => res.write('': ping\n\n''), 25000);
  req.on(''close'', () => { clearInterval(ping); res.end(); });
});
```

```ts
const es = new EventSource(''/api/v1/events'', { withCredentials: true });
es.addEventListener(''ready'', (e) => console.log(JSON.parse(e.data)));
```

> **HTTP/1.1 limit:** Browsers cap HTTP/1.1 at ~6 connections per origin; use **HTTP/2** multiplexing (see [HTTP versions](topic://t-1-5)) to avoid exhausting open tabs.

---

## Interview Takeaways

- **Pick the simplest transport:** Use **SSE** for server-to-client streams (feeds, AI tokens); use **WebSockets** when clients also send frequent low-latency messages (chat, multiplayer).
- **Replay support:** SSE auto-reconnects and sends `Last-Event-ID` so servers can resume missed events.
- **Keepalive comments:** Send `: ping\n\n` every ~25s so proxies don''t drop idle SSE streams.
- **Multi-node broadcast:** Both SSE and WebSockets hold open sockets per server—coordinate replicas via [Redis Pub/Sub](topic://t-25-6).', 'markdown', 'Comparison of short polling, long polling, Server-Sent Events (EventSource, Last-Event-ID, HTTP/2 multiplexing), and full-duplex WebSockets with Express SSE implementation and heartbeat comments.', 'gfg_aligned', NOW(), 1),
('t-25-2', 'c-25-1', 'Building Real-Time Flows with Socket.io (Events, Rooms, Namespaces, Auth & Reconnects)', 'Intermediate', '## Overview

Raw WebSockets only expose `send()` and `onmessage` frames. **Socket.io** builds on WebSockets (with polling fallback) to add **named events**, **acknowledgements**, **rooms**, **namespaces**, **handshake auth**, and **automatic reconnects**.

---

## Core Concepts

| Concept | Purpose | Example |
| --- | --- | --- |
| **Event** | Named message channel | `socket.emit(''task:moved'', data)` |
| **Ack** | Delivery callback | `emitWithAck(''msg:send'', data)` |
| **Room** | Dynamic group of sockets | `socket.join(''board:42'')` |
| **Namespace** | Separate channel over one TCP socket | `io.of(''/chat'')` |
| **Middleware** | Runs once on handshake (`io.use`) | Verify JWT / cookie |

```text
Broadcast Scopes (Room "board:42")
  socket.emit(...)                 ─► Only sender
  socket.to(''board:42'').emit(...)  ─► Room EXCEPT sender
  io.to(''board:42'').emit(...)      ─► EVERYONE in room
  io.emit(...)                     ─► Whole namespace
```

---

## Server Setup (Auth + Rooms)

```ts
import { Server } from ''socket.io'';
import jwt from ''jsonwebtoken'';

const io = new Server(httpServer, {
  cors: { origin: allowedOrigins, credentials: true },
});

io.use((socket, next) => {
  const token = socket.handshake.auth?.token;
  if (!token) return next(new Error(''UNAUTHORIZED''));
  try {
    const p = jwt.verify(token, process.env.JWT_ACCESS_SECRET!, { algorithms: [''HS256''] });
    socket.data.userId = p.sub;
    next();
  } catch { next(new Error(''INVALID_TOKEN'')); }
});

io.on(''connection'', (socket) => {
  socket.on(''board:join'', async (boardId: string, ack) => {
    if (!(await canAccessBoard(socket.data.userId, boardId))) {
      return ack?.({ ok: false, error: ''FORBIDDEN'' });
    }
    socket.join(`board:${boardId}`);
    ack?.({ ok: true });
  });

  socket.on(''task:move'', (msg: { boardId: string; taskId: string; col: string }) => {
    if (!socket.rooms.has(`board:${msg.boardId}`)) return;
    socket.to(`board:${msg.boardId}`).emit(''task:moved'', msg);
  });
});
```

---

## Client & Reconnect Notes

```ts
const socket = io(import.meta.env.VITE_API_URL, {
  auth: (cb) => cb({ token: getAccessToken() }), // fresh token on reconnect
  autoConnect: false,
});
// In React useEffect: pair socket.on(...) with socket.off(...) in cleanup!
```

On reconnect, clients receive a **new `socket.id`** and lose previous room memberships—re-join active rooms inside the `connect` listener.

---

## Interview Takeaways

- **Socket.io ≠ native WebSocket:** Uses a custom protocol; raw `new WebSocket()` clients cannot connect to a Socket.io server.
- **Authorize every room & event:** Handshake auth only proves identity—verify [ownership/RBAC](topic://t-24-7) before joining rooms or broadcasting.
- **Horizontal scaling:** Rooms live in one process''s memory—add the [Redis Pub/Sub adapter](topic://t-25-6) across replicas.
- **React StrictMode:** Always clean up listeners (`socket.off`) to avoid duplicate event handlers.', 'markdown', 'Socket.io events, acknowledgements, rooms, namespaces, handshake JWT auth middleware, room-level authorization checks, React useEffect cleanup, and re-joining rooms after reconnect.', 'gfg_aligned', NOW(), 2),
('t-25-3', 'c-25-2', '`multipart/form-data` & `Multer` (MIME/Size Limits & Safe Filenames)', 'Beginner', '## Overview

JSON inflates binary files by ~33% (Base64) and buffers them as strings. Browsers upload files using **`multipart/form-data`**, streaming binary parts separated by boundaries. In Express, **`Multer`** handles multipart parsing safely when paired with **size limits**, **MIME checks**, and **UUID filenames**.

---

## `multipart/form-data` Wire Format

```text
Content-Type: multipart/form-data; boundary=----Form9x

------Form9x
Content-Disposition: form-data; name="avatar"; filename="me.png"
Content-Type: image/png

<raw binary bytes>
------Form9x--
```

> When using `fetch()` with `new FormData()`, **never** set `Content-Type` manually—let the browser add the `boundary=...` parameter.

---

## Multer Storage Modes

| Mode | Where Bytes Go | Pros | Cons |
| --- | --- | --- | --- |
| **`diskStorage`** | Local disk | Low RAM | Ephemeral on cloud; not shared across replicas |
| **`memoryStorage`** | RAM (`Buffer`) | Easy cloud SDK pipe | **OOM crash risk** on big/concurrent files |
| **Direct signed URL** | Browser → S3/Cloudinary | Zero API RAM/bandwidth | Needs presign step ([next topic](topic://t-25-4)) |

---

## Hardened Multer Setup

```ts
import crypto from ''node:crypto'';
import path from ''node:path'';
import multer from ''multer'';

const ALLOWED = new Map([
  [''image/jpeg'', ''.jpg''],
  [''image/png'', ''.png''],
  [''image/webp'', ''.webp''],
]);

export const uploadAvatar = multer({
  storage: multer.diskStorage({
    destination: path.resolve(''tmp/uploads''),
    filename(_req, file, cb) {
      // Never trust file.originalname (blocks ../ traversal & collisions)
      cb(null, `${crypto.randomUUID()}${ALLOWED.get(file.mimetype) ?? ''''}`);
    },
  }),
  limits: { fileSize: 2 * 1024 * 1024, files: 1, fields: 10 },
  fileFilter(_req, file, cb) {
    if (!ALLOWED.has(file.mimetype)) return cb(new Error(''Invalid image type''));
    cb(null, true);
  },
});

app.post(''/api/v1/avatar'', requireAuth, uploadAvatar.single(''avatar''), (req, res) => {
  if (!req.file) return res.status(400).json({ message: ''File required'' });
  res.status(201).json({ filename: req.file.filename, size: req.file.size });
});
```

---

## Security Checklist

- Verify **file magic bytes** (e.g., `file-type`)—extensions and `Content-Type` headers are client-spoofable.
- Serve user uploads from a **separate bucket/CDN origin** with `X-Content-Type-Options: nosniff` (and `Content-Disposition: attachment` for documents).
- Clean up temp disk files inside `finally` blocks after processing.

---

## Interview Takeaways

- **Don''t trust `originalname` or `mimetype`:** Generate UUID filenames and verify real **magic bytes** before accepting uploads.
- **Avoid `memoryStorage` for large media:** Concurrent 50 MB buffers exhaust Node RAM fast—prefer disk streaming or [signed cloud uploads](topic://t-25-4).
- **Path traversal prevention:** Replacing `originalname` with `crypto.randomUUID()` eliminates `../../` overwrite attacks.
- **Error mapping:** Catch `MulterError` (`LIMIT_FILE_SIZE`) and return `413` / `400` via your [centralized error handler](topic://t-18-7).', 'markdown', 'Binary multipart/form-data boundary format, FormData header rule, Multer diskStorage vs memoryStorage trade-offs, strict size/count limits, UUID filenames, path traversal defense, and magic-bytes checks.', 'gfg_aligned', NOW(), 1),
('t-25-4', 'c-25-2', 'Direct Cloud Uploads & Signed URLs (Cloudinary / AWS S3)', 'Intermediate', '## Overview

Streaming large videos or images **through** Express wastes RAM, CPU, and bandwidth. With **direct cloud uploads using signed URLs**, Express authorizes the request and issues a **short-lived upload permission**, letting the browser send bytes straight to **AWS S3** or **Cloudinary**.

---

## Proxied vs Direct Uploads

| Aspect | Through Express (`Multer`) | Direct Signed Upload (S3 / Cloudinary) |
| --- | --- | --- |
| **API RAM / Bandwidth** | High (every byte hits Node) | **Near zero** (tiny JSON handshake) |
| **Latency** | Extra hop (Browser → API → Cloud) | **Faster** (Browser → Cloud edge) |
| **Large file scaling** | Hits API timeouts / 413 limits | Scales easily (multipart upload) |
| **Access control** | Express middleware | Signed policy (MIME, key prefix, short TTL) |

```text
1. Client ─ POST /uploads/presign { contentType, sizeBytes } ─► Express API
2. Express checks auth, MIME, size & generates key: avatars/<userId>/<uuid>.png
3. Express ◄─ returns presigned PUT URL (60–120s TTL) ──────────┘
4. Client ─ PUT <binary bytes> ─► AWS S3 / Cloudinary (bypasses Express!)
5. Client ─ POST /uploads/confirm { key } ─► Express verifies HEAD & saves DB
```

---

## AWS S3 Presigned `PUT` URL

Keep cloud secrets strictly server-side (see [secret safety](topic://t-24-2)) and keep buckets private:

```ts
import crypto from ''node:crypto'';
import { S3Client, PutObjectCommand } from ''@aws-sdk/client-s3'';
import { getSignedUrl } from ''@aws-sdk/s3-request-presigner'';

const s3 = new S3Client({ region: process.env.AWS_REGION! });
const ALLOWED = new Map([[''image/jpeg'', ''jpg''], [''image/png'', ''png''], [''image/webp'', ''webp'']]);

app.post(''/api/v1/uploads/presign'', requireAuth, async (req, res) => {
  const { contentType, sizeBytes } = req.body;
  const ext = ALLOWED.get(contentType);
  if (!ext || sizeBytes <= 0 || sizeBytes > 5 * 1024 * 1024) {
    return res.status(400).json({ message: ''Invalid file type or size'' });
  }
  const key = `avatars/${req.user!.id}/${crypto.randomUUID()}.${ext}`;
  const cmd = new PutObjectCommand({ Bucket: process.env.S3_BUCKET!, Key: key, ContentType: contentType });
  const uploadUrl = await getSignedUrl(s3, cmd, { expiresIn: 120 });
  res.json({ uploadUrl, key });
});
```

> Use an S3 **Presigned `POST` policy** when you need S3 itself to enforce a hard `content-length-range` cap.

---

## Private Reads, Cloudinary & Cleanup

- **Private files:** Issue short-lived **presigned `GET` URLs** only after verifying [resource ownership](topic://t-24-7).
- **Cloudinary signed uploads:** Server signs `{ timestamp, folder, allowed_formats }` with `CLOUDINARY_API_SECRET`; browser uploads directly with `api_key`, `timestamp`, and `signature`.
- **Orphan cleanup:** Track `pending` keys and expire abandoned uploads via S3 lifecycle rules or a scheduled job.
- **Bucket CORS:** Allow `PUT` from your exact frontend origin.

---

## Interview Takeaways

- **Remove Node from binary path:** Direct uploads slash API load while keeping full auth control over **who**, **where**, and **how long** (60–120s TTL).
- **Confirm server-side:** Verify uploaded keys with `HeadObject` (existence + actual size/MIME) before attaching to DB records.
- **Prevent storage leaks:** Always pair presigned uploads with `pending → confirmed` tracking or bucket lifecycle expiry.
- **Zero exposed secrets:** Only short-lived URLs/signatures reach the browser—never AWS or Cloudinary secret keys.', 'markdown', 'Offloading binary traffic from Express via short-lived AWS S3 presigned PUT/POST URLs and Cloudinary signatures, server-side confirmation via HeadObject, private presigned GET URLs, and orphan cleanup.', 'gfg_aligned', NOW(), 2),
('t-25-5', 'c-25-3', 'Cache-Aside Pattern, TTLs, Invalidation & Cache Stampede Basics', 'Intermediate', '## Overview

**Redis** is an in-memory data store providing **sub-millisecond reads** compared to disk-backed MongoDB/PostgreSQL queries. The standard MERN caching pattern is **Cache-Aside (Lazy Loading)** paired with **TTLs**, explicit **invalidation**, and protection against **cache stampedes**.

---

## Cache-Aside Flow

```text
Read:  App ── GET user:42 ──► Redis
               ├─ HIT  ──► return cached JSON (< 1ms)
               └─ MISS ──► query DB ─► SET user:42 <json> EX 300 ─► return

Write: App ── UPDATE DB (source of truth)
           ── DEL user:42 (invalidate stale cache!)
```

> **Why `DEL` instead of `SET` on write?** Concurrent writes can race and cache an *older* value; deleting guarantees the next read reloads fresh state from the DB.

---

## Caching Patterns Compared

| Pattern | Write Path | Read Miss | Trade-Off |
| --- | --- | --- | --- |
| **Cache-Aside** | Write DB, `DEL` cache | Load DB, fill cache | Simple & resilient; first read misses |
| **Write-Through** | Write DB + cache sync | Rare | Slower writes; caches cold data |
| **Write-Behind** | Write cache, flush async | Fast | Fastest writes; **data loss risk** on crash |

---

## Cache-Aside Helper (Graceful Fallback + Jitter)

Treat Redis as an **accelerator, never a single point of failure**:

```ts
export async function getOrSetCache<T>(key: string, ttlSec: number, fetcher: () => Promise<T>): Promise<T> {
  try {
    const hit = await redis.get(key);
    if (hit !== null) return JSON.parse(hit) as T;
  } catch (err) { console.warn(''Redis GET failed:'', err); }

  const fresh = await fetcher();
  try {
    // Random ±10% jitter stops bulk expirations hitting DB together
    const jitter = Math.floor(ttlSec * 0.1 * Math.random());
    await redis.set(key, JSON.stringify(fresh), { EX: ttlSec + jitter });
  } catch (err) { console.warn(''Redis SET failed:'', err); }
  return fresh;
}

export async function updateProduct(id: string, data: ProductInput) {
  const updated = await Product.findByIdAndUpdate(id, data, { new: true });
  await redis.del(`v1:product:${id}`);
  return updated;
}
```

---

## Classic Caching Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| **Cache Stampede** | Hot key expires; 1,000 misses hit DB at once | Mutex lock (`SET lock NX EX 5`) or stale-while-revalidate |
| **Cache Penetration** | Repeated queries for nonexistent IDs | Cache short-TTL negative value (`"null"`, 60s) + validate ID |
| **Cache Avalanche** | Huge batch expires at exact same TTL | Add **TTL jitter** + configure eviction (`allkeys-lru`) |

---

## Interview Takeaways

- **Namespace keys + always set TTL:** Use `v1:product:42` so schema changes don''t collide, and set `EX` so Redis RAM never grows unbounded.
- **Invalidation rule:** Write DB first, then `DEL` the cache key—with TTL as a safety net for missed deletes.
- **Degrade gracefully:** Wrap Redis reads/writes in `try/catch` so temporary cache outages fall back to the DB.
- **Don''t cache transactional truth:** Balances and checkout inventory belong in [ACID DB transactions](topic://t-22-7).', 'markdown', 'Redis cache-aside vs write-through vs write-behind, DB-write-then-DEL invalidation, TTL jitter, graceful DB fallback, and mitigations for cache stampede, penetration, and avalanche.', 'gfg_aligned', NOW(), 1),
('t-25-6', 'c-25-3', 'Redis for Rate Limiting, Sessions & Pub/Sub (Scaling Socket.io Across Instances)', 'Intermediate', '## Overview

Beyond JSON caching, Redis''s **atomic operations**, **native TTLs**, and **Pub/Sub** power three core distributed MERN capabilities: **shared rate limiting**, **fast session storage**, and **scaling Socket.io horizontally across multiple Node instances**.

---

## 1. Distributed Rate Limiting

In-memory limiters break across multiple replicas (3 servers = `3x` allowed traffic). Centralizing counters in Redis keeps limits consistent cluster-wide:

```ts
export async function checkRateLimit(key: string, limit: number, windowSec: number) {
  const count = await redis.incr(key);
  if (count === 1) await redis.expire(key, windowSec);
  return { allowed: count <= limit, remaining: Math.max(0, limit - count) };
}
```

> Execute `INCR` + `EXPIRE` inside a **Lua script** (or use `rate-limit-redis` / `ZSET` sliding window—see [rate limiting algorithms](topic://t-30-4)) so a crash between commands never leaves a permanent key.

---

## 2. Stateful Session Store

- Store `sess:<sha256(token)>` → `{ userId, role }` with `EX` matching cookie lifetime.
- Instant logout = single `DEL`; "logout all devices" = track hashes per user in a Redis `SET` and delete all at once.

---

## 3. Pub/Sub: Scaling Socket.io Across Instances

By default, User A on **Instance 1** cannot receive events emitted from **Instance 2**. The **Redis Adapter** bridges instances via Pub/Sub:

```text
User A ─► Node #1 ─ PUBLISH room:1 ─► Redis Pub/Sub
                                         ├─► Node #1 (local sockets)
                                         └─► Node #2 ─► User B!
```

```ts
import { Server } from ''socket.io'';
import { createAdapter } from ''@socket.io/redis-adapter'';
import { createClient } from ''redis'';

const pubClient = createClient({ url: process.env.REDIS_URL });
const subClient = pubClient.duplicate(); // Pub/Sub requires a dedicated client!
await Promise.all([pubClient.connect(), subClient.connect()]);

const io = new Server(httpServer);
io.adapter(createAdapter(pubClient, subClient));
```

---

## Redis Structure Cheatsheet

| Use Case | Structure | Core Commands |
| --- | --- | --- |
| Cache / Session / Lock | `STRING` | `GET`, `SET EX/NX`, `DEL` |
| Fixed-window limiter | `STRING` | `INCR`, `EXPIRE` |
| Sliding-window limiter | `ZSET` | `ZADD`, `ZREMRANGEBYSCORE`, `ZCARD` |
| User''s active sessions | `SET` | `SADD`, `SMEMBERS`, `SREM` |
| Cross-node broadcast | **Pub/Sub** | `PUBLISH`, `SUBSCRIBE` |

---

## Interview Takeaways

- **Pub/Sub is fire-and-forget:** Undelivered messages are **dropped** if a subscriber is offline—use **Redis Streams** or a [job queue](topic://t-25-7) for durability.
- **Duplicate client rule:** A Redis connection in `SUBSCRIBE` mode cannot issue normal `GET`/`SET` commands; always call `.duplicate()`.
- **Sticky sessions:** Enable sticky sessions on load balancers if Socket.io uses HTTP long-polling fallback (or force `transports: [''websocket'']`).
- **Atomic execution:** Redis runs commands on a single thread, preventing race conditions on single commands and Lua scripts.', 'markdown', 'Distributed atomic rate limiting (INCR/EXPIRE, Lua, ZSET), instant-revoke Redis sessions, Redis Pub/Sub adapter scaling Socket.io across replicas, dedicated subscriber clients, and data structure cheatsheet.', 'gfg_aligned', NOW(), 2),
('t-25-7', 'c-25-3', 'Async Queues & Background Jobs Overview (Emails, Webhooks & Retries)', 'Advanced', '## Overview

Slow or flaky tasks—welcome emails, PDF invoices, image resizing, outbound webhooks—should **never block HTTP responses**. Offloading them to an **async job queue** (e.g., **BullMQ** on Redis) keeps APIs fast (`< 50 ms`) and resilient with **retries**, **exponential backoff**, and **Dead-Letter Queues (DLQs)**.

---

## Sync vs Async Queue Flow

```text
Sync (Slow/Fragile):
  Client ─ POST /signup ─► API ─► DB ─► SMTP (3s, may fail!) ─► 201

Async (Fast/Resilient):
  Client ─ POST /signup ─► API ─► DB ─► enqueue (Redis/BullMQ) ─► 201 (25ms)
                                             │
                                      Worker Process
                                        ├─ sends email
                                        ├─ retries w/ exponential backoff
                                        └─ DLQ after max attempts
```

---

## Core Concepts

| Concept | Role | Purpose |
| --- | --- | --- |
| **Producer** | Express route | Pushes small job payload; returns `201`/`202` |
| **Broker / Queue** | Redis (AOF) / SQS / RabbitMQ | Persists pending, delayed & failed jobs |
| **Worker** | Separate Node process | Scales independently from web servers |
| **Exponential Backoff** | `2s → 4s → 8s → 16s` delays | Avoids hammering a struggling dependency |
| **Dead-Letter Queue (DLQ)** | Holds exhausted jobs | Enables alerts, debugging & manual replay |
| **Idempotency** | Safe duplicate execution | Guards **at-least-once** delivery |

---

## BullMQ Producer & Worker Example

```ts
import { Queue, Worker } from ''bullmq'';

const connection = { host: process.env.REDIS_HOST!, port: 6379 };
export const emailQueue = new Queue(''emails'', { connection });

// Producer (API server)
await emailQueue.add(
  ''welcome-email'',
  { userId: user.id, email: user.email },
  {
    jobId: `welcome:${user.id}`, // dedupes duplicate enqueues
    attempts: 4,
    backoff: { type: ''exponential'', delay: 2000 },
    removeOnComplete: true,
    removeOnFail: false, // keep for DLQ inspection
  }
);

// Worker (separate process/container)
new Worker(
  ''emails'',
  async (job) => {
    if (job.name === ''welcome-email'') await sendWelcomeEmail(job.data.email);
  },
  { connection, concurrency: 5 }
);
```

> **Outbound webhooks:** Sign payloads with **HMAC-SHA256**, use 5–10s timeouts, and retry only on network errors, `429`, or `5xx` (never permanent `4xx`).

---

## Interview Takeaways

- **At-least-once delivery:** A job can run twice if a worker crashes before ack—design handlers to be **idempotent** (unique `jobId` + DB state check).
- **Pass IDs, not blobs:** Store `{ invoiceId: ''inv_9'' }` in the queue, not a 10 MB PDF buffer.
- **Transactional Outbox:** Writing an `outbox` row inside the **same DB transaction** before relaying to Redis prevents lost jobs on dual-write crashes.
- **Separate worker scaling:** Run workers in dedicated containers so heavy background jobs never degrade API latency.', 'markdown', 'Producer/broker/worker architecture with BullMQ, exponential backoff retries, Dead-Letter Queues (DLQs), idempotent at-least-once handlers, webhook HMAC signing, and transactional outbox reliability.', 'gfg_aligned', NOW(), 3),
('t-27-1', 'c-27-1', 'File-Based Routing, Nested `layout.tsx`, `loading.tsx`, `error.tsx` & Dynamic Segments', 'Beginner', '## Overview

Next.js App Router defines routes, shared UI shells, loading states, and error boundaries via reserved filenames inside `app/`. Each folder maps to a URL segment, and special files control rendering and recovery.

```text
app/
├── layout.tsx          # Root shell (required <html> and <body>)
├── loading.tsx         # Automatic Suspense fallback
├── error.tsx           # Client Error Boundary ("use client")
├── not-found.tsx       # Fallback for notFound() or unmatched paths
├── (marketing)/about/page.tsx  # Route group -> /about
└── blog/
    ├── layout.tsx      # Nested shell persisted across /blog/*
    └── [slug]/page.tsx # Dynamic segment (/blog/hello-world)
```

---

## Reserved File Conventions

Next.js nests segment files inside a predictable React hierarchy so layout state survives child navigations (like nested routes in [React Router](topic://t-12-1)).

| File | Purpose | Type | Key Behavior |
| --- | --- | --- | --- |
| `layout.tsx` | Persistent shared wrapper | Server | Preserves state across child navigation |
| `template.tsx` | Per-navigation wrapper | Server | Re-mounts fresh instance on every transition |
| `page.tsx` | Public leaf route UI | Server | Makes folder publicly reachable |
| `loading.tsx` | Streaming skeleton UI | Server | Wraps `page.tsx` in [Suspense](topic://t-11-16) |
| `error.tsx` | Runtime error fallback | Client | [Error Boundary](topic://t-11-15) exposing `reset()` |
| `not-found.tsx` | 404 fallback UI | Server | Triggered by `notFound()` |

---

## Dynamic Segments & Error Boundaries

- **`[slug]`** matches one segment; **`[...slug]`** matches multi-level paths; **`[[...slug]]`** is optional catch-all.
- **`(group)`** organizes layouts without altering the URL; **`_folder`** opts helpers out of routing.
- In modern App Router, `params` and `searchParams` are Promises awaited in Server Components.

```tsx
// app/blog/[slug]/page.tsx
import { notFound } from ''next/navigation'';
import { getPostBySlug } from ''@/lib/posts'';

export default async function PostPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const post = await getPostBySlug(slug);
  if (!post) notFound();

  return <article><h1>{post.title}</h1><p>{post.body}</p></article>;
}
```

```tsx
// app/blog/error.tsx
''use client'';

export default function BlogError({ error, reset }: { error: Error; reset: () => void }) {
  return (
    <section role="alert">
      <h2>Failed to load post</h2>
      <p>{error.message}</p>
      <button onClick={() => reset()}>Retry</button>
    </section>
  );
}
```

---

## Interview Takeaways

- **Why `error.tsx` requires `''use client''`:** Error Boundaries need client state/hooks and interactive `reset()`. It does **not** catch errors thrown by a sibling `layout.tsx`—use `global-error.tsx` at the root for root layout failures.
- **`layout.tsx` vs `template.tsx`:** Layouts keep state alive across route changes; templates re-mount every visit (useful for enter animations or per-view tracking).
- **Safe colocation:** Folders without `page.tsx` or `route.ts` are never exposed as URLs, so helpers and tests can live right beside routes.', 'markdown', 'App Router directory conventions, nesting hierarchy of layout/template/error/loading/page/not-found files, dynamic and catch-all segments, route groups, private folders, async params, and why error.tsx must be a Client Component.', 'gfg_aligned', NOW(), 1),
('t-27-2', 'c-27-1', '`Link`, `useRouter`, Metadata & SEO (`generateMetadata`, `sitemap`, Open Graph)', 'Beginner', '## Overview

Next.js App Router pairs prefetched client navigation with server-rendered SEO metadata. Instead of manual `<head>` edits, routes declare static or dynamic metadata on the server so crawlers and link previews receive complete [meta tags](topic://t-3-2) on the first HTML response.

---

## Navigation: `<Link>` vs `useRouter`

Use `<Link>` for declarative links—it renders an `<a>` tag, prefetches viewport routes in production, and performs soft transitions keeping shared layouts intact. Use `useRouter` from `next/navigation` for imperative navigation after events.

| Tool | Where | Prefetch | Best Use |
| --- | --- | --- | --- |
| `<Link href="/docs">` | Server & Client | Automatic | Menus, cards, breadcrumbs |
| `useRouter().push()` | Client | Manual | Post-submit navigation |
| `useRouter().replace()` | Client | Manual | Auth redirect (no Back loop) |
| `redirect(''/login'')` | Server / Action | N/A | Server-side auth guards |

```tsx
''use client'';
import Link from ''next/link'';
import { useRouter, usePathname } from ''next/navigation'';

export function NavBar() {
  const router = useRouter();
  const pathname = usePathname();
  return (
    <nav>
      <Link href="/docs" aria-current={pathname === ''/docs'' ? ''page'' : undefined}>Docs</Link>
      <button onClick={() => router.replace(''/dashboard'')}>Dashboard</button>
    </nav>
  );
}
```

> Import hooks from `next/navigation` in App Router—not legacy `next/router`.

---

## Metadata API & Open Graph

Export a static `metadata` object or async `generateMetadata()` for dynamic routes. Next.js merges metadata top-down from root `layout.tsx` to `page.tsx`.

```tsx
// app/products/[id]/page.tsx
import type { Metadata } from ''next'';
import { getProduct } from ''@/lib/products'';

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const { id } = await params;
  const product = await getProduct(id);
  if (!product) return { title: ''Not Found'' };

  return {
    title: product.name,
    description: product.summary,
    alternates: { canonical: `/products/${id}` },
    openGraph: {
      title: product.name,
      description: product.summary,
      images: [{ url: product.ogImage, width: 1200, height: 630 }],
    },
  };
}
```

---

## Sitemap Convention

Adding `app/sitemap.ts` automatically serves `/sitemap.xml` (pair with `app/robots.ts` for `/robots.txt`).

```ts
// app/sitemap.ts
import type { MetadataRoute } from ''next'';
import { listPostSlugs } from ''@/lib/posts'';

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const base = process.env.NEXT_PUBLIC_SITE_URL ?? ''https://example.com'';
  const slugs = await listPostSlugs();
  return [
    { url: base, lastModified: new Date(), priority: 1 },
    ...slugs.map((s) => ({ url: `${base}/blog/${s}`, lastModified: new Date(), priority: 0.7 })),
  ];
}
```

---

## Interview Takeaways

- **Use `title.template` in root `layout.tsx`:** Set `{ default: ''Buildora'', template: ''%s | Buildora'' }` so leaf pages export concise titles with consistent branding.
- **No duplicate fetches:** Next.js memoizes identical `fetch()` calls (and React `cache()` wraps DB queries), so calling a loader in both `generateMetadata()` and `page.tsx` hits the backend once.
- **Never swallow `redirect()`:** It works by throwing an internal control error—keep it outside broad `try/catch` blocks.', 'markdown', 'Declarative prefetching with Link vs imperative navigation with useRouter/redirect, static metadata and async generateMetadata, title templates, Open Graph previews, and app/sitemap.ts and app/robots.ts conventions.', 'gfg_aligned', NOW(), 2),
('t-27-3', 'c-27-2', 'React Server Components (RSC) vs `use client` Boundaries', 'Intermediate', '## Overview

In the App Router, every component is a **React Server Component (RSC)** by default. Server Components run only on the server, ship **0 KB** of JavaScript to the browser, and can safely query databases or secrets. Adding `''use client''` opts a module—and its imports—into the interactive browser bundle.

```text
Server Tree (0 KB client JS)
├── <Header />             (Server)
├── <ProductDetails />     (Server: reads DB directly)
│   └── <AddToCartBtn />   (''use client'': useState, onClick)
└── <Footer />             (Server)
```

---

## Server vs Client Components

| Capability | Server Component | Client Component (`''use client''`) |
| --- | --- | --- |
| Execution | Server only | SSR HTML + hydrated in browser |
| JS bundle cost | **0 KB** | Included in client bundle |
| Direct DB / secrets | Yes | **No** (would leak) |
| Hooks (`useState`, `useEffect`) | No | Yes |
| Event handlers / browser APIs | No | Yes |
| `async` component function | Yes | No |

---

## Placing `''use client''` Boundaries Cleanly

Push `''use client''` down to interactive leaf components. A Client Component **cannot import** a Server Component directly, but a Server Component **can pass** a Server Component into a Client Component via `children`.

```tsx
// components/Drawer.tsx
''use client'';
import { useState, type ReactNode } from ''react'';

export function Drawer({ children }: { children: ReactNode }) {
  const [open, setOpen] = useState(false);
  return (
    <>
      <button onClick={() => setOpen((o) => !o)}>Menu</button>
      {open && <aside>{children}</aside>}
    </>
  );
}
```

```tsx
// app/dashboard/layout.tsx (Server Component)
import { Drawer } from ''@/components/Drawer'';
import { UserSummary } from ''@/components/UserSummary''; // Server!

export default function DashboardLayout({ children }: { children: React.ReactNode }) {
  return (
    <div>
      <Drawer><UserSummary /></Drawer>
      <main>{children}</main>
    </div>
  );
}
```

---

## Serialization & Security Rules

Props crossing from Server to Client must be **JSON-serializable** (primitives, plain objects, arrays, `Date`, Promises)—never functions (except Server Actions), class instances, or DB handles.

- **DTO mapping:** Never pass a raw user row containing `passwordHash` or internal tokens to a Client Component.
- **Build-time guard:** Add `import ''server-only'';` at the top of DB and secret helpers so accidental client imports fail the build immediately.

---

## Interview Takeaways

- **Do Client Components still render on the server?** **Yes.** On first load, Next.js pre-renders Client Components to HTML for fast first paint and SEO, then hydrates them in the browser.
- **Why RSC shrinks bundles:** Heavy formatters, Markdown parsers, and ORM clients remain strictly server-side—only rendered output crosses the wire.
- **Design rule:** Fetch data and read secrets in Server Components; isolate `''use client''` strictly to interactive UI islands.', 'markdown', 'Server vs Client Component execution and bundle matrix, placing ''use client'' boundaries at interactive leaves, composing Server Components inside Client Components via children, serialization rules, DTO hygiene, and server-only guards.', 'gfg_aligned', NOW(), 1),
('t-27-4', 'c-27-2', 'SSR, SSG, ISR, Streaming with `Suspense` & Cache Revalidation', 'Intermediate', '## Overview

App Router supports [CSR, SSR, SSG, and Streaming RSC](topic://t-1-14) per route and per component. Choosing the right rendering and revalidation strategy balances TTFB latency, server cost, and data freshness.

---

## Rendering Strategies Compared

| Strategy | Generated When | Freshness | Best Fit |
| --- | --- | --- | --- |
| **SSG** | Build time (`next build`) | Until redeploy | Docs, landing pages |
| **ISR** | Build + background refresh | Eventual (TTL / tag) | Blogs, product catalogs |
| **SSR** | Every incoming request | Always live | Dashboards, carts, search |
| **Streaming + `Suspense`** | Fast shell + streamed slices | Per boundary | Mixed fast/slow views |

```tsx
export const dynamic = ''force-dynamic''; // opt into per-request SSR
export const revalidate = 60;           // or time-based ISR (seconds)

export async function generateStaticParams() {
  const posts = await getFeaturedPosts();
  return posts.map((p) => ({ slug: p.slug }));
}
```

---

## Streaming with `<Suspense>`

Without streaming, one slow query blocks the entire HTML response. Wrapping slow async Server Components in `<Suspense>` flushes the shell immediately and streams finished HTML chunks as data resolves.

```tsx
// app/analytics/page.tsx
import { Suspense } from ''react'';
import { KpiSummary } from ''@/components/KpiSummary'';     // fast RSC
import { RevenueChart } from ''@/components/RevenueChart''; // slow RSC

export default function AnalyticsPage() {
  return (
    <main>
      <h1>Analytics</h1>
      <Suspense fallback={<p>Loading KPIs...</p>}><KpiSummary /></Suspense>
      <Suspense fallback={<div className="skeleton" />}><RevenueChart /></Suspense>
    </main>
  );
}
```

---

## Cache Revalidation Patterns

Next.js complements HTTP [Cache-Control](topic://t-1-8) headers with time-based and on-demand invalidation (mirroring [cache invalidation](topic://t-25-5) in Redis):

```ts
// Tag a cached fetch
await fetch(''https://api.internal/products'', {
  next: { revalidate: 300, tags: [''products''] },
});

// Purge immediately after a mutation (Server Action / Route Handler)
import { revalidatePath, revalidateTag } from ''next/cache'';
revalidateTag(''products'');
revalidatePath(''/catalog'');
```

> Reading request-bound APIs (`cookies()`, `headers()`, `searchParams`) inside a Server Component automatically opts the route into dynamic rendering so personalized data never leaks across users.

---

## Interview Takeaways

- **Stale-while-revalidate in ISR:** The first visitor after `revalidate` expires still sees cached HTML instantly while Next.js regenerates fresh output in the background for later visitors.
- **Prevent waterfalls:** Run independent queries with `Promise.all()` or isolate them inside sibling `<Suspense>` boundaries instead of chaining sequential `await` calls.
- **`revalidateTag` vs `revalidatePath`:** Tags invalidate every route sharing a data entity (e.g., `''products''`); paths invalidate one specific URL.', 'markdown', 'Per-route SSG, ISR, SSR, and streaming RSC with Suspense boundaries, generateStaticParams, time-based stale-while-revalidate caching, on-demand revalidateTag/revalidatePath invalidation, and dynamic opt-in via request APIs.', 'gfg_aligned', NOW(), 2),
('t-27-5', 'c-27-3', 'API `route.ts` Handlers & Runtime Validation with Zod', 'Intermediate', '## Overview

Route Handlers (`app/api/.../route.ts`) expose standard HTTP endpoints built on Web `Request` and `Response` APIs. Use them for public JSON APIs, webhooks, and health probes returning accurate [HTTP status codes](topic://t-1-7) and consistent [error envelopes](topic://t-18-10).

> **Collision rule:** Never place both `page.tsx` and `route.ts` in the same folder—keep APIs under `app/api/`.

---

## Writing `route.ts` with Zod Validation

Export functions named after [HTTP methods](topic://t-1-6) (`GET`, `POST`, `PATCH`, `DELETE`). Validate untrusted input at runtime with [Zod](topic://t-18-9) rather than relying on TypeScript alone.

```ts
// app/api/bookmarks/route.ts
import { NextRequest, NextResponse } from ''next/server'';
import { z } from ''zod'';
import { db } from ''@/lib/db'';
import { getSessionUser } from ''@/lib/auth'';

const createSchema = z.object({
  title: z.string().trim().min(2).max(120),
  url: z.string().url().refine((u) => u.startsWith(''https://'')),
});

export async function POST(req: NextRequest) {
  const user = await getSessionUser();
  if (!user) return NextResponse.json({ error: ''Unauthorized'' }, { status: 401 });

  const body = await req.json().catch(() => null);
  const parsed = createSchema.safeParse(body);
  if (!parsed.success) {
    return NextResponse.json({ error: ''Validation failed'', details: parsed.error.flatten() }, { status: 400 });
  }

  const created = await db.bookmark.create({ data: { ...parsed.data, userId: user.id } });
  return NextResponse.json({ data: created }, { status: 201 });
}

export async function DELETE(
  _req: Request,
  ctx: { params: Promise<{ id: string }> }
) {
  const { id } = await ctx.params;
  // Verify session + ownership (where: { id, userId: user.id }) before deleting
  return new NextResponse(null, { status: 204 });
}
```

For signed webhooks (Stripe/GitHub), read raw text via `await req.text()` before `JSON.parse()` so HMAC signature checks pass.

---

## Route Handlers vs Server Actions

| Aspect | Route Handler (`route.ts`) | Server Action (`''use server''`) |
| --- | --- | --- |
| Best callers | External clients, mobile, webhooks | App''s own React forms/buttons |
| HTTP methods | Full REST verbs | Always `POST` |
| Response control | Headers, status codes, streaming | Serialized value / revalidate |
| Caching | `GET` can be cached | Never cached |

---

## Interview Takeaways

- **Don''t `fetch()` your own `route.ts` from a Server Component:** Call shared service/DB helpers directly to avoid an extra HTTP hop and build-time URL issues.
- **Catch malformed JSON:** `req.json()` throws on invalid syntax—catching it returns `400` instead of a `500` crash.
- **Always enforce auth & ownership:** Never assume a `route.ts` is internal; check session, role, and resource `userId` in every handler.', 'markdown', 'Web-standard Request/Response HTTP method handlers in app/api/**/route.ts, Zod validation and malformed JSON handling, ownership checks on dynamic segments, raw-body webhook HMAC verification, and Route Handlers vs Server Actions.', 'gfg_aligned', NOW(), 1),
('t-27-6', 'c-27-3', 'Server Actions, Optimistic Updates & Keeping Secrets Strictly Server-Only', 'Intermediate', '## Overview

**Server Actions** are async functions marked with `''use server''` that execute strictly on the server and are called directly from React forms or event handlers. Next.js serializes arguments, dispatches a `POST` request, and lets you revalidate cached UI in one round-trip.

---

## Validated Server Action Pattern

Treat every Server Action as a **public HTTP `POST` endpoint**. Always verify authentication, [RBAC/ownership](topic://t-24-7), and [Zod](topic://t-18-9) validation inside the action.

```ts
// app/feedback/actions.ts
''use server'';
import { z } from ''zod'';
import { revalidatePath } from ''next/cache'';
import { db } from ''@/lib/db'';
import { getSessionUser } from ''@/lib/auth'';

const schema = z.object({
  title: z.string().trim().min(3).max(100),
  message: z.string().trim().min(10).max(1000),
});

export async function submitFeedback(_prev: { error?: string }, formData: FormData) {
  const user = await getSessionUser();
  if (!user) return { error: ''Sign in required.'' };

  const parsed = schema.safeParse({
    title: formData.get(''title''),
    message: formData.get(''message''),
  });
  if (!parsed.success) return { error: ''Invalid input'' };

  await db.feedback.create({ data: { ...parsed.data, authorId: user.id } });
  revalidatePath(''/feedback'');
  return { ok: true };
}
```

---

## Optimistic Updates

Combine Server Actions with `useOptimistic` and `useTransition` for instant [optimistic UI](topic://t-12-8) that rolls back automatically if the server rejects the write.

```tsx
''use client'';
import { useOptimistic, useTransition } from ''react'';
import { toggleUpvote } from ''@/app/feedback/actions'';

export function UpvoteButton({ id, count }: { id: string; count: number }) {
  const [pending, start] = useTransition();
  const [optCount, add] = useOptimistic(count, (c, d: number) => c + d);

  return (
    <button disabled={pending} onClick={() => start(async () => { add(1); await toggleUpvote(id); })}>
      ▲ {optCount}
    </button>
  );
}
```

---

## Keeping Secrets Strictly Server-Only

| Area | Safe Pattern | Unsafe Pattern |
| --- | --- | --- |
| Env vars | `DATABASE_URL` (server-only) | `NEXT_PUBLIC_API_SECRET` |
| Module guard | `import ''server-only'';` | Importing DB client in Client Component |
| Returned data | Explicit DTO (`{ id, name }`) | Returning raw row (`passwordHash`) |
| Errors | Generic message | Raw SQL / stack trace |

> Next.js checks `Origin` vs `Host` on Server Actions to help mitigate [CSRF](topic://t-24-10), while [`HttpOnly; Secure; SameSite`](topic://t-24-6) cookies protect the session.

---

## Interview Takeaways

- **Server Actions are public endpoints:** Anyone can invoke them with forged payloads—always re-check auth, Zod schemas, and rate limits server-side.
- **Prefer standalone `actions.ts` files:** Avoid capturing sensitive values in inline Client Component closures.
- **Don''t use them for reads:** Use Server Components for reads and `route.ts` for webhooks or external REST clients.', 'markdown', 'Authoring ''use server'' actions with mandatory auth/RBAC/Zod validation, optimistic UI using useOptimistic and useTransition, preventing NEXT_PUBLIC_ secret leaks, CSRF/origin checks, and avoiding Server Actions for read waterfalls.', 'gfg_aligned', NOW(), 2),
('t-27-7', 'c-27-3', 'Middleware/Proxy Guards & Media/Font Optimization (`next/image`, `next/font`)', 'Intermediate', '## Overview

Production Next.js apps combine lightweight request interception with built-in asset optimization. **Middleware** (called `proxy.ts` in newer Next.js releases) runs before route matching for redirects and headers, while `next/image` and `next/font` protect Core Web Vitals (LCP and CLS).

---

## Middleware / Proxy Guards

Keep `middleware.ts` narrow and fast using `config.matcher`—ideal for optimistic auth redirects, i18n routing, and security headers.

```ts
// middleware.ts
import { NextResponse, type NextRequest } from ''next/server'';

export function middleware(req: NextRequest) {
  const hasSession = Boolean(req.cookies.get(''session'')?.value);
  if (req.nextUrl.pathname.startsWith(''/dashboard'') && !hasSession) {
    return NextResponse.redirect(new URL(''/login'', req.url));
  }

  const res = NextResponse.next();
  res.headers.set(''X-Content-Type-Options'', ''nosniff'');
  res.headers.set(''X-Frame-Options'', ''DENY'');
  return res;
}

export const config = { matcher: [''/dashboard/:path*'', ''/admin/:path*''] };
```

> **Defense in depth:** A cookie existing does **not** prove it is valid or authorized. Always re-verify signatures, roles, and ownership inside Server Components, Route Handlers, and Server Actions.

---

## `next/image` & `next/font`

`next/image` generates [responsive `srcset`](topic://t-3-8) variants, WebP/AVIF formats, lazy loading, and aspect-ratio reservation. `next/font` self-hosts [web fonts](topic://t-5-8) at build time with metric-matched fallbacks to eliminate layout shift (CLS).

```tsx
// app/layout.tsx
import { Inter } from ''next/font/google'';
const inter = Inter({ subsets: [''latin''], variable: ''--font-inter'' });

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return <html lang="en" className={inter.variable}><body>{children}</body></html>;
}
```

```tsx
import Image from ''next/image'';
export function Hero() {
  return <Image src="/hero.jpg" alt="Workspace" width={1200} height={630} sizes="100vw" priority />;
}
```

Allowlist external hosts explicitly via `images.remotePatterns` in `next.config.ts` to prevent open proxy/[SSRF](topic://t-24-11) abuse.

---

## Feature Summary

| Feature | Problem Solved | Key Rule |
| --- | --- | --- |
| `middleware.ts` / `proxy.ts` | Redirects, headers, locale | Narrow `matcher`; no heavy DB calls |
| `next/image` | Oversized files & CLS | Use `priority` only on LCP hero image |
| `next/font` | Font flash & third-party hops | Self-hosted at build; use CSS variables |
| `images.remotePatterns` | Arbitrary host abuse | Allowlist exact trusted HTTPS domains |

---

## Interview Takeaways

- **Why keep middleware lightweight:** It executes ahead of matched routes on constrained runtimes—avoid heavy Node SDKs or slow database round-trips inside it.
- **Don''t put `priority` on every image:** It disables lazy loading and steals bandwidth from the actual hero LCP image.
- **Self-hosted fonts beat external `<link>` tags:** Zero runtime request to third-party font CDNs improves both LCP and privacy while preventing CLS.', 'markdown', 'Lightweight optimistic routing guards and security headers in middleware.ts/proxy.ts, defense-in-depth verification on the server, responsive next/image optimization with remotePatterns allowlisting, and zero-CLS self-hosted next/font setup.', 'gfg_aligned', NOW(), 3),
('t-29-1', 'c-29-1', 'Unit Tests with Jest/Vitest & Mocking External Dependencies', 'Beginner', '## Overview

Backend unit tests verify isolated business logic—services, validators, pricing rules, and token helpers—without starting Express, touching a database, or hitting external APIs. Forming the wide base of the [Testing Pyramid](topic://t-14-7), they run in milliseconds and catch logic regressions immediately.

---

## Writing Clean Unit Tests (AAA Pattern)

Structure every test as **Arrange → Act → Assert** with deterministic inputs and isolated state. Jest and [Vitest](topic://t-14-8) share nearly identical APIs (`describe`, `it`, `expect`, `vi.fn` / `jest.fn`), with Vitest providing fast native ESM and TypeScript support.

```ts
// tests/order.service.test.ts
import { describe, it, expect, vi, beforeEach } from ''vitest'';
import { createOrderService } from ''../src/services/order.service'';

describe(''OrderService.placeOrder'', () => {
  const repo = { save: vi.fn() };
  const mailer = { sendReceipt: vi.fn() };
  const service = createOrderService({ repo, mailer });

  beforeEach(() => vi.clearAllMocks());

  it(''applies discount, saves order, and sends receipt'', async () => {
    repo.save.mockResolvedValue({ id: ''ord_1'', totalCents: 9000 });

    const res = await service.placeOrder({ subtotalCents: 10000, discountPct: 10 });

    expect(repo.save).toHaveBeenCalledWith({ totalCents: 9000, status: ''CONFIRMED'' });
    expect(mailer.sendReceipt).toHaveBeenCalledTimes(1);
    expect(res.totalCents).toBe(9000);
  });

  it(''rejects invalid discount without saving'', async () => {
    await expect(service.placeOrder({ subtotalCents: 5000, discountPct: 120 })).rejects.toThrow(''Invalid discount'');
    expect(repo.save).not.toHaveBeenCalled();
  });
});
```

---

## Test Doubles Compared

| Double | Purpose | Example |
| --- | --- | --- |
| **Stub** | Returns canned data | `repo.findById.mockResolvedValue(user)` |
| **Mock** | Stub + verifies interactions | `expect(mailer.send).toHaveBeenCalledTimes(1)` |
| **Spy** | Wraps real code and records calls | `vi.spyOn(Date, ''now'')` |
| **Fake** | Lightweight working substitute | `new Map()` repository |

---

## Dependency Injection & Determinism

- Inject repositories, clocks, and mailers as parameters so tests avoid brittle global module mocks.
- Freeze time with `vi.useFakeTimers()` for token expiry, rate limits, and retry tests.
- Clear mocks in `beforeEach` so call counts never leak between cases.

---

## Interview Takeaways

- **Unit vs integration:** Unit tests prove isolated *logic* fast; they cannot prove SQL queries, middleware order, or DB constraints work—pair them with Supertest integration tests.
- **Avoid over-mocking:** Mock only **external boundaries** (DB, network, clock, filesystem); mocking internal helpers makes harmless refactors break tests.
- **Prioritize critical branches over 100% line coverage:** Focus assertions on validation, auth rules, money math, and error paths.', 'markdown', 'Isolated backend unit testing with Vitest/Jest using AAA structure, dependency injection for external boundaries, stubs vs mocks vs spies vs fakes, fake timers, mock cleanup, and avoiding over-mocking.', 'gfg_aligned', NOW(), 1),
('t-29-2', 'c-29-1', 'HTTP Integration Tests with Supertest Against a Test Database', 'Intermediate', '## Overview

**HTTP integration tests** run real Express middleware, [Zod validation](topic://t-18-9), route handlers, [centralized error handling](topic://t-18-7), and actual database queries end-to-end. Using **Supertest**, tests fire HTTP requests directly against your exported `app`—catching wrong [status codes](topic://t-18-3), broken middleware order, and DB constraint errors.

---

## Separating `app.ts` and `server.ts`

Export `app` without calling `listen()` so Supertest binds an ephemeral port automatically with zero `EADDRINUSE` conflicts.

```ts
// src/app.ts
import express from ''express'';
import { notesRouter } from ''./routes/notes.routes'';
import { errorHandler } from ''./middleware/errorHandler'';

export const app = express();
app.use(express.json());
app.use(''/api/v1/notes'', notesRouter);
app.use(errorHandler);
```

---

## Supertest Suite with Isolated Test DB

Point tests strictly at a dedicated database (`DATABASE_URL_TEST`)—never dev or production.

```ts
// tests/notes.integration.test.ts
import request from ''supertest'';
import { describe, it, expect, beforeEach, afterAll } from ''vitest'';
import { app } from ''../src/app'';
import { pool } from ''../src/db'';

beforeEach(async () => {
  await pool.query(''TRUNCATE TABLE notes RESTART IDENTITY'');
});

afterAll(async () => {
  await pool.end(); // close pool so Vitest/Jest exits cleanly
});

describe(''POST /api/v1/notes'', () => {
  it(''persists note and returns 201'', async () => {
    const res = await request(app)
      .post(''/api/v1/notes'')
      .send({ title: ''Integration testing'' })
      .expect(''Content-Type'', /json/)
      .expect(201);

    expect(res.body.data).toMatchObject({ id: 1, title: ''Integration testing'' });
    await request(app).get(''/api/v1/notes/1'').expect(200);
  });

  it(''rejects empty title with 400'', async () => {
    await request(app).post(''/api/v1/notes'').send({ title: '''' }).expect(400);
  });
});
```

---

## Test Database Isolation Strategies

| Strategy | Speed | Realism | Best For |
| --- | --- | --- | --- |
| **Container DB + `TRUNCATE`** | Fast | High | Default in CI & Compose |
| **Transaction `ROLLBACK`** | Very fast | High | Simple SQL queries |
| **Testcontainers** | Moderate | Highest | Disposable real DB per run |
| **In-memory mock (`pg-mem`)** | Fastest | Medium | Smoke checks (misses dialect quirks) |

---

## Interview Takeaways

- **Always close DB/Redis handles in `afterAll`:** Open sockets hang Jest/Vitest after tests pass.
- **No order dependency:** Reset state in `beforeEach` so any test passes in isolation.
- **Never mock the DB in integration tests:** The whole point is validating real migrations, constraints, and [ACID transactions](topic://t-22-7).', 'markdown', 'Separating Express app.ts from server.ts for testability, Supertest HTTP integration testing against an isolated test DB, cleanup/isolation strategies (TRUNCATE, transaction rollback, Testcontainers), and closing pools in afterAll.', 'gfg_aligned', NOW(), 2),
('t-29-3', 'c-29-1', 'Contract & Regression Testing Critical Auth/CRUD Flows', 'Intermediate', '## Overview

Happy-path tests alone don''t stop breaking API changes or auth holes. **Contract tests** enforce promised request/response shapes and headers for clients, while **regression tests** lock down critical auth, [RBAC](topic://t-24-7), and CRUD invariants—plus every fixed production bug—permanently.

---

## Critical Auth & Ownership Matrix

| Flow | Required Assertions |
| --- | --- |
| Signup / Login | Rejects duplicate email (`409`); never returns `passwordHash`; sets [`HttpOnly; Secure; SameSite`](topic://t-24-6) cookie or JWT |
| Token Refresh / Logout | Expired or revoked token returns `401`; old refresh token cannot be reused |
| Ownership / IDOR | User B mutating User A''s record returns `403` (or `404`) with DB unchanged |
| Mass Assignment | Sending `{ role: ''admin'' }` during signup does not escalate privileges |

```ts
// tests/auth.contract.test.ts
import request from ''supertest'';
import { z } from ''zod'';
import { describe, it, expect } from ''vitest'';
import { app } from ''../src/app'';

const userContract = z.object({
  data: z.object({ id: z.string().uuid(), email: z.string().email(), role: z.enum([''member'', ''admin'']) }),
}).strict(); // fails if passwordHash or extra fields leak!

describe(''Auth & CRUD contracts'', () => {
  it(''blocks privilege escalation and cross-user deletes'', async () => {
    const a = await request(app).post(''/api/v1/auth/register'')
      .send({ email: ''a@example.com'', password: ''StrongPassword!1'', role: ''admin'' }).expect(201);
    expect(userContract.parse(a.body).data.role).toBe(''member'');

    const b = await request(app).post(''/api/v1/auth/register'')
      .send({ email: ''b@example.com'', password: ''StrongPassword!1'' }).expect(201);

    const note = await request(app).post(''/api/v1/notes'')
      .set(''Authorization'', `Bearer ${a.body.accessToken}`)
      .send({ title: ''Private'' }).expect(201);

    await request(app).delete(`/api/v1/notes/${note.body.data.id}`)
      .set(''Authorization'', `Bearer ${b.body.accessToken}`).expect(403);
  });
});
```

---

## Contract & Regression Workflow

- **Strict schema assertions (Zod / OpenAPI):** `.strict()` catches accidental leaked columns immediately.
- **Consumer-driven contracts (Pact):** Clients publish expected schemas verified by providers in CI.
- **UI alignment:** Combine with [MSW mocks and Playwright E2E smoke tests](topic://t-14-9).
- **Bug regression loop:** Write a failing test reproducing the bug → apply minimal fix → keep it in CI forever.

---

## Interview Takeaways

- **Why `.strict()` protects security:** If a refactor accidentally returns a full ORM object instead of a DTO, CI fails instantly when `passwordHash` or reset tokens appear.
- **`401` vs `403` in auth suites:** Unauthenticated requests return `401 Unauthorized`; authenticated users lacking permission/ownership return `403 Forbidden`.
- **Always test negative paths:** Testing what callers *cannot* do catches more critical bugs than happy-path assertions alone.', 'markdown', 'Verifying 401 vs 403 auth/RBAC/ownership invariants, strict Zod response contracts catching leaked fields and mass-assignment bugs, consumer-driven contracts, and red-green-permanent regression test workflows.', 'gfg_aligned', NOW(), 3),
('t-29-4', 'c-29-2', 'Images, Containers, Layers & Multi-Stage `Dockerfile`', 'Beginner', '## Overview

Docker packages your app, Node.js runtime, dependencies, and OS libraries into an immutable **image** so it runs identically everywhere. A **container** is a lightweight running process sharing the host Linux kernel—booting in milliseconds unlike a full virtual machine.

```text
Dockerfile (recipe) --build--> Image (read-only layers) --run--> Container (isolated process)
```

---

## Core Concepts & Layer Caching

Each `FROM`, `RUN`, and `COPY` adds a cached immutable layer. Order instructions from *least* to *most* frequently changed for fast rebuilds.

| Concept | Description | Best Practice |
| --- | --- | --- |
| **Image** | Layered read-only template | Pin exact tags (`node:22-alpine`), never `:latest` |
| **Container** | Ephemeral running instance | Persist DB data via **volumes**, not container disk |
| **Layer cache** | Reuses unchanged build steps | Copy `package*.json` + `npm ci` **before** `COPY src` |
| **Container vs VM** | Shares host kernel (MBs) | VM emulates full guest OS + kernel (GBs) |

---

## Multi-Stage Production `Dockerfile`

Single-stage images bloat to ~1 GB by shipping TypeScript, `devDependencies`, and source files. A **multi-stage build** compiles in `builder` and copies only runtime artifacts into a slim `runner` image.

```dockerfile
# Stage 1: Build
FROM node:22-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY tsconfig.json ./
COPY src ./src
RUN npm run build && npm prune --omit=dev

# Stage 2: Minimal runtime
FROM node:22-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/package.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
EXPOSE 4000
CMD ["node", "dist/server.js"]
```

```bash
docker build -t buildora-api:1.0.0 .
docker run --rm -p 4000:4000 --env-file .env buildora-api:1.0.0
```

---

## Key Instruction Rules

- **`COPY` over `ADD`:** `COPY` is explicit; `ADD` adds hidden tar-extraction and remote-URL behavior.
- **JSON exec-form `CMD`:** `["node", "dist/server.js"]` delivers `SIGTERM` straight to Node for [graceful shutdown](topic://t-16-13) (shell form wraps in `/bin/sh` and swallows signals).
- **`npm ci` over `npm install`:** Ensures exact, reproducible lockfile installs.

---

## Interview Takeaways

- **Why copy `package*.json` first:** Editing files in `src/` reuses the cached `npm ci` layer instead of reinstalling dependencies every build.
- **Why multi-stage builds matter:** Up to 10× smaller images, faster CI pulls/deploys, and zero compilers or dev tools exposed in production.
- **Design stateless containers:** Local disk writes vanish on restart or [horizontal scaling](topic://t-30-1)—store uploads in S3/Cloudinary and data in managed DBs.', 'markdown', 'Docker images vs containers vs VMs, immutable layer caching optimization, multi-stage production Dockerfile with node:22-alpine and npm ci, COPY vs ADD, and JSON exec-form CMD for SIGTERM signal handling.', 'gfg_aligned', NOW(), 1),
('t-29-5', 'c-29-2', '`docker-compose.yml` (Frontend + Express + MongoDB/PostgreSQL + Redis)', 'Intermediate', '## Overview

Real full-stack apps rarely run as a single container. **Docker Compose** defines and wires an entire multi-service stack—frontend, Express API, PostgreSQL/MongoDB, and [Redis](topic://t-25-6)—in one declarative `docker-compose.yml` file so any teammate can start the complete environment with a single `docker compose up --build`.

```text
Browser (localhost:5173)
   └──> frontend (React / Next.js)
           └──> api (Express :4000)
                   ├──> db    (postgres:16-alpine :5432, named volume)
                   └──> redis (redis:7-alpine :6379)
```

---

## Full-Stack `docker-compose.yml` Example

Compose automatically creates an isolated private DNS network for the project, so services reach each other by **service name** (`db`, `redis`, `api`)—not `localhost`.

```yaml
services:
  api:
    build:
      context: ./backend
      dockerfile: Dockerfile
    ports:
      - "4000:4000"
    environment:
      NODE_ENV: development
      PORT: 4000
      DATABASE_URL: postgres://app:${DB_PASSWORD}@db:5432/buildora
      REDIS_URL: redis://redis:6379
    depends_on:
      db:
        condition: service_healthy
      redis:
        condition: service_healthy
    restart: unless-stopped

  frontend:
    build:
      context: ./frontend
    ports:
      - "5173:5173"
    environment:
      VITE_API_URL: http://localhost:4000/api/v1
    depends_on:
      - api

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: app
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: buildora
    volumes:
      - pg_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U app -d buildora"]
      interval: 5s
      timeout: 3s
      retries: 10

  redis:
    image: redis:7-alpine
    command: ["redis-server", "--appendonly", "yes"]
    volumes:
      - redis_data:/data
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 5s
      timeout: 3s
      retries: 5

volumes:
  pg_data:
  redis_data:
```

> **Note:** To run MongoDB instead of PostgreSQL, swap `db` with `image: mongo:7`, mount `/data/db` to a named volume, and check readiness with `mongosh --eval "db.adminCommand(''ping'')"`.

---

## Essential Compose Commands

| Command | Action |
| --- | --- |
| `docker compose up --build -d` | Build images and start all services in background |
| `docker compose logs -f api` | Tail live logs from a single service |
| `docker compose exec db psql -U app buildora` | Open a shell/client inside a running container |
| `docker compose down` | Stop and remove containers + network (**keeps volumes**) |
| `docker compose down -v` | Stop everything **and wipe database volumes** (careful!) |

---

## Interview Takeaways

- **Why `localhost` breaks inside containers:** Inside the `api` container, `localhost` points to the `api` container itself—not the database. Use the Compose service hostname (`db`, `redis`) for container-to-container traffic, while browsers on the host still use `localhost:<published-port>`.
- **`depends_on` alone does NOT wait for DB readiness:** Without `condition: service_healthy` paired with a `healthcheck`, Compose starts `api` as soon as the `db` container boots—before PostgreSQL accepts TCP connections.
- **Named volumes preserve DB data:** Without a named volume (`pg_data`), running `docker compose down` permanently destroys every row created during testing.', 'markdown', 'Orchestrating multi-container local stacks in docker-compose.yml, service-name DNS networking, named volumes for DB persistence, healthcheck-gated depends_on, and essential Compose CLI commands.', 'gfg_aligned', NOW(), 2),
('t-29-6', 'c-29-2', '`.dockerignore`, Health Checks & Non-Root Container Security', 'Intermediate', '## Overview

A `Dockerfile` that simply works locally is often **insecure, bloated, and blind to crashes** in production. Three small hardening practices—`.dockerignore`, explicit `HEALTHCHECK` probes, and running as a **non-root user**—dramatically reduce image size, secret-leak risk, and container breakout blast radius.

---

## `.dockerignore`: Keep Build Context Small & Secret-Free

Before Docker runs a single instruction, it uploads the entire build context directory to the daemon. Without `.dockerignore`, you accidentally ship gigabytes of `node_modules`, `.git` history, and—worst of all—`.env` secrets baked permanently into image layers (recoverable with `docker history`).

```text
# .dockerignore
node_modules
dist
coverage
.git
.env
.env.*
!.env.example
*.log
Dockerfile*
docker-compose*.yml
tests
```

> **Never bake secrets into `Dockerfile` `ENV` or `ARG`:** Image layers are readable by anyone with pull access. Always inject secrets strictly at **runtime** via platform secret stores or `--env-file` (see [secret hygiene](topic://t-24-2)).

---

## Hardened Non-Root Runner with `HEALTHCHECK`

By default, containers run as `root` (UID `0`). If an attacker exploits a vulnerability in your Node.js app, running as `root` gives them full privileges inside the container (and raises host-escape risk). Official `node:alpine` images already include a low-privilege `node` user (`UID 1000`).

```dockerfile
FROM node:22-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production

# Set ownership while copying so the non-root user never needs write access to /
COPY --chown=node:node --from=builder /app/package.json ./
COPY --chown=node:node --from=builder /app/node_modules ./node_modules
COPY --chown=node:node --from=builder /app/dist ./dist

# Drop root privileges permanently
USER node
EXPOSE 4000

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD node -e "fetch(''http://127.0.0.1:4000/api/health'').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

CMD ["node", "dist/server.js"]
```

---

## Liveness vs Readiness Health Endpoints

| Probe Type | Question Answered | Action When Unhealthy | Example Check |
| --- | --- | --- | --- |
| **Liveness (`/api/health/live`)** | Is the Node process alive (not deadlocked)? | Restart container | Returns `200 { ok: true }` with zero DB dependency |
| **Readiness (`/api/health/ready`)** | Can this container safely serve real traffic? | Remove from load balancer | Checks PostgreSQL/MongoDB `PING` and Redis connectivity |

```ts
app.get(''/api/health/live'', (_req, res) => {
  res.status(200).json({ status: ''ok'' });
});

app.get(''/api/health/ready'', async (_req, res) => {
  try {
    await pool.query(''SELECT 1'');
    res.status(200).json({ status: ''ready'' });
  } catch {
    res.status(503).json({ status: ''unavailable'' });
  }
});
```

---

## Interview Takeaways

- **Why `node -e "fetch(...)"` in `HEALTHCHECK`:** Minimal Alpine images don''t always ship `curl` or `wget`; using built-in Node `fetch` adds zero extra packages or attack surface.
- **Don''t trigger restarts from DB blips in liveness probes:** If a liveness probe fails during a brief database failover, orchestrators restart every healthy API container simultaneously and trigger a cascading outage. Put DB checks in **readiness** probes.
- **Bonus hardening:** Combine `USER node` with read-only root filesystem flags (`--read-only`) and image vulnerability scanning (e.g., Trivy / `docker scout`) in CI.', 'markdown', 'Keeping build contexts slim and secret-free with .dockerignore, running containers as non-root USER node, Node fetch-based HEALTHCHECK instructions, and separating liveness vs readiness probe endpoints.', 'gfg_aligned', NOW(), 3),
('t-29-7', 'c-29-3', 'GitHub Actions Pipelines (Lint -> Typecheck -> Test -> Build -> Deploy)', 'Intermediate', '## Overview

**CI (Continuous Integration)** automatically lints, typechecks, and tests every PR before merge. **CD (Continuous Delivery/Deployment)** promotes green builds to staging or production. GitHub Actions defines these pipelines as YAML inside `.github/workflows/`.

```text
Push / PR -> npm ci (cached) -> Lint -> tsc --noEmit -> Test (+ Postgres) -> Build -> Deploy (main)
```

---

## GitHub Actions CI/CD Workflow

This pipeline pairs [ESLint and `tsc --noEmit`](topic://t-1-20) with real [Supertest integration tests](topic://t-29-2) against an ephemeral PostgreSQL service container.

```yaml
# .github/workflows/ci.yml
name: CI Pipeline
on:
  pull_request: { branches: [main] }
  push: { branches: [main] }

permissions:
  contents: read

jobs:
  verify:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:16-alpine
        env:
          POSTGRES_USER: test
          POSTGRES_PASSWORD: test_password
          POSTGRES_DB: test_db
        ports: [5432:5432]
        options: --health-cmd pg_isready --health-interval 5s --health-retries 10
    env:
      DATABASE_URL_TEST: postgres://test:test_password@localhost:5432/test_db
      NODE_ENV: test
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 22, cache: npm }
      - run: npm ci
      - run: npm run lint
      - run: npx tsc --noEmit
      - run: npm test
      - run: npm run build

  deploy:
    needs: verify
    if: github.event_name == ''push'' && github.ref == ''refs/heads/main''
    runs-on: ubuntu-latest
    environment: production
    steps:
      - run: curl -fsSL -X POST "$DEPLOY_HOOK_URL"
        env:
          DEPLOY_HOOK_URL: ${{ secrets.DEPLOY_HOOK_URL }}
```

---

## Pipeline Best Practices

| Practice | Benefit |
| --- | --- |
| **Branch protection** | Blocks merging any [PR](topic://t-2-13) until `verify` passes |
| **Fail fast** | Run fast checks (`lint`, `typecheck`) before slow tests/builds |
| **Dependency cache** | `cache: npm` cuts install time dramatically |
| **Least privilege** | `permissions: contents: read` limits compromised tokens |
| **Encrypted secrets** | `${{ secrets.* }}` masked in logs with environment gates |

---

## Interview Takeaways

- **CI vs Delivery vs Deployment:** *CI* tests every merge; *Continuous Delivery* keeps releases ready for one-click deploy; *Continuous Deployment* ships every green `main` commit automatically.
- **Why run `npx tsc --noEmit` in CI:** Vite/esbuild/SWC strip types without full checking—only `tsc` guarantees repo-wide type safety.
- **Never expose secrets to fork PRs:** Keep deploy hooks and prod credentials inside protected `push`-only jobs with GitHub Environments.', 'markdown', 'GitHub Actions YAML pipeline with npm caching, least-privilege permissions, ephemeral PostgreSQL service container for Supertest CI, fail-fast lint/tsc/test/build stages, branch protection, and secret-safe deploys.', 'gfg_aligned', NOW(), 1),
('t-29-8', 'c-29-3', 'Cloud Deployment (Vercel/Netlify, Render/Railway/AWS & Atlas/Neon/RDS)', 'Beginner', '## Overview

Production full-stack apps split layers across managed cloud services instead of babysitting a single VPS: a **global CDN** for the frontend, a **Node/Docker host** for Express, and a **managed database** with automated backups and TLS.

```text
Browser
 ├──> Vercel / Netlify (React / Next.js CDN)
 └──> Render / Railway / AWS (Express / Docker API)
        ├──> Atlas / Neon / AWS RDS (Managed DB)
        └──> Upstash / Redis Cloud (Cache & Rate Limits)
```

---

## Hosting Tiers Compared

| Layer | Popular Choices | Best Fit | Watch Out For |
| --- | --- | --- | --- |
| **Frontend / Next.js** | Vercel, Netlify, CF Pages | SPAs, SSR/RSC, PR previews | Serverless timeouts & egress |
| **API (Node / Docker)** | Render, Railway, Fly.io, AWS | Express, Socket.io, workers | Free-tier idle cold starts |
| **PostgreSQL** | Neon, Supabase, AWS RDS | Relational ACID data | Connection limits (use pooler) |
| **MongoDB** | MongoDB Atlas | Document catalogs, replica sets | Restrict IP list + SRV TLS |
| **Redis** | Upstash, Redis Cloud, ElastiCache | Cache, [rate limiting](topic://t-25-6) | Eviction policy (`allkeys-lru`) |

---

## Production Express Deployment Checklist

```ts
// Required behind Render / Railway / AWS ALB reverse proxies
app.set(''trust proxy'', 1); // honors X-Forwarded-For / X-Forwarded-Proto

const PORT = Number(process.env.PORT ?? 4000);
app.listen(PORT, ''0.0.0.0'', () => console.log(`API on :${PORT}`));
```

1. **Bind `0.0.0.0` + `process.env.PORT`:** Lets cloud [reverse proxies](topic://t-1-22) route traffic into the container.
2. **Exact CORS origin:** Allow only `https://app.example.com` with `credentials: true`—never wildcard `*`.
3. **Env vars in dashboards:** Store `DATABASE_URL`, `JWT_SECRET`, and `FRONTEND_URL` in platform secrets, never Git.
4. **Release migrations:** Run idempotent migrations (`prisma migrate deploy` / SQL runner) before switching traffic.
5. **Health probe:** Configure `/api/health/ready` so unhealthy deploys abort automatically.

---

## Interview Takeaways

- **Why `trust proxy` matters:** Cloud load balancers terminate HTTPS and forward plain HTTP internally. Without `trust proxy`, Express refuses to set `Secure` cookies and sees one proxy IP for every user in rate limiters.
- **PaaS vs AWS:** Start fast on Vercel + Render/Railway + Atlas/Neon (managed TLS and auto-deploys); adopt AWS (ECS/RDS/VPC) for strict compliance, VPC isolation, or scale cost control.
- **Serverless DB pooling:** Short-lived serverless instances quickly exhaust Postgres connection caps—always use a pooled URL (PgBouncer / Neon pooler).', 'markdown', 'Managed full-stack cloud hosting tiers (frontend CDN, Node/Docker API, managed Postgres/Mongo/Redis), binding 0.0.0.0 with PORT, Express trust proxy for TLS cookies and rate limiting, CORS origin hygiene, and pre-deploy migrations.', 'gfg_aligned', NOW(), 2),
('t-29-9', 'c-29-3', 'Custom Domains, HTTPS/SSL, Secrets & Zero-Downtime Rollouts', 'Intermediate', '## Overview

Production readiness requires **custom domains with enforced HTTPS, strict secret management, and zero-downtime rollouts** so users never see expired certs, leaked credentials, or `502` errors during deploys.

---

## Custom Domains & HTTPS/TLS

Map your domain via DNS and let your host (Let''s Encrypt / ACM) auto-issue and renew [TLS certificates](topic://t-1-3).

| Record | Example | Purpose |
| --- | --- | --- |
| `A` / `AAAA` | `@ → 76.76.21.21` | Points root domain to IPv4 / IPv6 |
| `CNAME` | `api → my-api.onrender.com` | Aliases subdomain to managed host |
| `TXT` | `_verify → token` | Domain verification / SPF / DKIM |

Redirect all HTTP (`80`) to HTTPS (`443`) with `301`/`308` and enable HSTS (`helmet`) to stop protocol downgrades. Lower DNS TTL (e.g., 300s) before provider migrations.

---

## Secrets Hygiene & Fail-Fast Startup

Keep separate keys for `local`, `staging`, and `production`. Validate required environment variables at boot with Zod so misconfigurations fail immediately rather than mid-request.

```ts
// src/env.ts
import { z } from ''zod'';

const envSchema = z.object({
  NODE_ENV: z.enum([''development'', ''test'', ''production'']),
  PORT: z.coerce.number().int().positive().default(4000),
  DATABASE_URL: z.string().url(),
  JWT_SECRET: z.string().min(32),
  CORS_ORIGIN: z.string().url(),
});

export const env = envSchema.parse(process.env);
```

---

## Zero-Downtime Rollout Strategies

Pair [graceful shutdown (`SIGTERM`)](topic://t-16-13) with load-balanced rollout strategies:

| Strategy | Traffic Cutover | Rollback | Best Fit |
| --- | --- | --- | --- |
| **Rolling** | Replaces batches after readiness passes | Moderate | Default for Render/ECS/K8s |
| **Blue-Green** | Full new fleet beside old; flip router | **Instant** | High-risk releases |
| **Canary** | 1–5% traffic first, monitor, then ramp | Fast | High-traffic APIs |

---

## Interview Takeaways

- **Expand-and-contract DB migrations:** Never rename/drop a column in one deploy while old containers still read it. Add new column → dual-write → switch reads → drop old column in a later release.
- **If a secret leaks to GitHub:** Assume immediate compromise—**revoke and rotate it right away**; deleting it in a new commit still leaves it in Git history.
- **Why `SIGTERM` prevents dropped requests:** Stopping new connections while finishing in-flight responses and closing DB pools guarantees zero-error rollouts.', 'markdown', 'DNS A/AAAA/CNAME/TXT records, automated TLS certificates and HSTS, fail-fast Zod startup env validation, secret rotation rules, rolling vs blue-green vs canary deployments, and expand-and-contract DB migrations.', 'gfg_aligned', NOW(), 3),
('t-29-10', 'c-29-3', 'Structured Logging (Pino/Winston), Error Tracking (Sentry) & Uptime Alerts', 'Intermediate', '## Overview

You cannot watch terminal `console.log` output in production. **Observability** answers *what broke, why, and for whom* via three pillars: **structured JSON logs** (Pino/Winston), **error tracking** (Sentry), and **uptime alerts**—tied together with per-request correlation IDs.

```text
Request -> attach x-request-id
  ├──> JSON Log (Pino -> stdout -> log drain)
  ├──> 5xx Exception -> Sentry (stack trace + release + reqId)
  └──> External Monitor -> GET /api/health/live -> Slack/Email alert
```

---

## Structured Logging with Pino

Structured JSON logs are searchable, filterable, and alertable at scale—and **Pino** adds far less CPU overhead than heavier loggers.

```ts
// src/logger.ts
import pino from ''pino'';

export const logger = pino({
  level: process.env.LOG_LEVEL ?? ''info'',
  redact: {
    paths: [''req.headers.authorization'', ''req.headers.cookie'', ''*.password'', ''*.token''],
    censor: ''[REDACTED]'',
  },
  base: { service: ''buildora-api'', env: process.env.NODE_ENV },
});
```

```ts
// Request correlation ID middleware
import crypto from ''node:crypto'';
import type { Request, Response, NextFunction } from ''express'';
import { logger } from ''./logger'';

export function requestLogger(req: Request, res: Response, next: NextFunction) {
  const reqId = req.header(''x-request-id'') ?? crypto.randomUUID();
  const start = performance.now();
  res.setHeader(''x-request-id'', reqId);

  res.on(''finish'', () => {
    logger.info({
      reqId, method: req.method, path: req.originalUrl,
      status: res.statusCode, durationMs: Math.round(performance.now() - start),
    }, ''http_request'');
  });
  next();
}
```

---

## Observability Tools Compared

| Tool | Role | Key Strength |
| --- | --- | --- |
| **Pino** | Fast JSON logger | Low overhead, built-in `redact`, cloud `stdout` |
| **Winston** | Multi-transport logger | Rich ecosystem of custom transports |
| **Sentry** | Error tracker | Deduplicates exceptions via private [source maps](topic://t-1-20) |
| **Uptime Monitor** | Synthetic health check | Pings `/api/health/live` externally every minute |

Report only unexpected `5xx` errors to Sentry inside your Express error handler (avoid flooding alerts with expected `400`/`404` client errors).

---

## Interview Takeaways

- **Log to `stdout`/`stderr`, not files in Docker:** Ephemeral containers lose local log files; cloud platforms collect `stdout` centrally into Datadog, Loki, or CloudWatch.
- **Never log secrets or PII:** Always redact `Authorization`, cookies, passwords, tokens, and payment data before serialization.
- **Logs vs metrics vs alerts:** Logs explain *one* failed request; metrics track trends (`p95` latency, 5xx rate); alerts fire only on **actionable** threshold breaches.', 'markdown', 'Observability with structured JSON logging via Pino (correlation request IDs, secret redaction, stdout collection), Pino vs Winston, Sentry error tracking with private source maps, and external uptime monitoring alerts.', 'gfg_aligned', NOW(), 4),
('t-30-1', 'c-30-1', 'Vertical vs Horizontal Scaling, Load Balancing & Stateless Servers', 'Beginner', '## Overview

A single Express server and database handles an MVP, but soon hits CPU/RAM limits and creates a **single point of failure (SPOF)**. **Scaling** expands capacity for higher requests per second (RPS), while **stateless servers** and **load balancing** enable horizontal growth with zero downtime.

```text
                [DNS -> Load Balancer (L4 / L7)]
                 (Health checks: /api/health)
                 /            |             \
          [Express #1]  [Express #2]  [Express #3]   <- Stateless
                 \            |             /
            [Shared Redis]       [Database]          <- External State
```

---

## Vertical vs Horizontal Scaling

| Dimension | Vertical (Scale Up) | Horizontal (Scale Out) |
| --- | --- | --- |
| Mechanism | Bigger CPU/RAM/SSD on one host | More identical nodes behind a [load balancer](topic://t-1-22) |
| Ceiling | Hard hardware limit; steep cost | Nearly unbounded by adding nodes |
| Fault Tolerance | Low — one crash = downtime | High — healthy nodes absorb load |
| Complexity | Minimal | Needs statelessness, LB, service discovery |
| Downtime | Often restarts to resize | Zero-downtime rolling deploys |
| Best For | MVPs, single primary DB | Stateless Express APIs, replicas, workers |

---

## Stateless vs Stateful Servers

A **stateful** server stores sessions, uploads, or socket maps in local RAM/disk—routing the next request to another node breaks the user''s session. A **stateless** server externalizes state so *any* node can handle *any* request:

| Concern | Stateful Anti-Pattern | Stateless MERN Pattern |
| --- | --- | --- |
| Sessions | Express default `MemoryStore` | Redis sessions or JWTs ([Sessions vs JWT](topic://t-24-5)) |
| Uploads | Local `./uploads` folder | Direct signed uploads to S3 / Cloudinary |
| Rate Limits | In-memory JS `Map` | Shared Redis counters ([Redis](topic://t-25-6)) |
| Real-Time | Local Socket.io room map | Socket.io + Redis Pub/Sub adapter |

Load balancers route across healthy nodes via **Round Robin**, **Least Connections**, or **IP Hash** ([Load Balancers](topic://t-1-22)). Because Node.js runs JS on one event loop per process, scale across CPU cores via containers or [`cluster`](topic://t-16-14).

### Capacity & Trade-Off Check (SDE-1 Framing)
If one Express node sustains 1,000 RPS, serving **5,000 peak RPS** at ~70% utilization needs `ceil(5,000 / 700) = 8` stateless nodes across 2 availability zones. Note the **bottleneck shift**: 8× nodes open 8× DB connections—add connection pooling (`pg.Pool` / Mongoose `maxPoolSize`) and [read replicas](topic://t-30-2) next.

---

## Interview Takeaways

- **Scale up for simplicity, scale out for resilience:** Upgrade early, then go stateless and horizontal once SPOF or hardware ceilings matter.
- **Avoid sticky sessions:** Pinning users to one node skews load and drops logins on container restarts.
- **Drain gracefully:** On `SIGTERM`, stop accepting new traffic and finish in-flight requests during [zero-downtime rollouts](topic://t-29-9).', 'markdown', 'Vertical vs horizontal scaling trade-offs, eliminating single points of failure, stateless Express architecture (externalizing sessions, uploads, rate limits, and Socket.io state), load balancing placement, capacity framing, and graceful shutdowns.', 'gfg_aligned', NOW(), 1),
('t-30-2', 'c-30-1', 'Database Read Replicas, Partitioning, Sharding & Replication Lag', 'Intermediate', '## Overview

Because stateless Express nodes scale out easily, the **database** usually becomes the first real bottleneck. Scale data progressively using **read replicas** (read throughput), **partitioning** (logical splits), and **sharding** (horizontal splits across servers).

```text
               [Express API Fleet]
               /                 \
          (Writes)             (Reads)
              v                   v
       +--------------+    +--------------+
       |   Primary    |===>| Read Replica |  (async WAL / oplog)
       |  (Leader DB) |===>| Read Replica |
       +--------------+    +--------------+
```

---

## Read Replicas & Replication Lag

Most apps are **read-heavy** (80–95% reads). The **primary** accepts writes and replicates change logs (PostgreSQL WAL / MongoDB oplog) to **read replicas**, scaling read QPS, isolating analytics, and enabling failover.

- **Replication lag trade-off:** Async replication lags by ms to seconds, so an immediate reload after a write may return **stale data**.
- **Mitigations:**
  1. **Read-your-own-writes:** Route the author''s reads (e.g., 5 s after mutation) to the primary.
  2. **Monotonic reads:** Stick a user briefly to one replica so time never jumps backward.
  3. **Primary for critical reads:** Always read balances, auth state, and inventory from the primary.

---

## Partitioning vs Sharding

| Strategy | Meaning | Scope | Primary Benefit |
| --- | --- | --- | --- |
| **Vertical Partitioning** | Split columns into separate tables | Same/separate DB | Narrower hot rows, better cache hit rate |
| **Horizontal Partitioning** | Split rows into partitions (e.g., by month) | Usually **1** DB server | Pruning, fast archival & maintenance |
| **Sharding** | Split rows **across multiple DB servers** | Multi-node cluster | Scales **writes** and **total storage** |

```text
Shard Key: hash(user_id) % 3
  user 101 -> Shard 1    user 102 -> Shard 2    user 103 -> Shard 0
```

---

## Shard Key Pitfalls & Capacity Framing

- **Hotspots:** Sharding by `created_at` hammers only the newest shard; sharding by `country` overloads the largest market.
- **Scatter-gather:** Queries lacking the shard key must hit *every* shard.
- **Cross-shard complexity:** Joins, foreign keys, and [ACID transactions](topic://t-22-7) become slow or unsupported across nodes.
- **Rebalancing:** `hash % N` moves almost all keys when resizing; use **consistent hashing** with virtual nodes instead.

### Capacity & Trade-Off Check (SDE-1 Framing)
For 2 TB of orders at **8,000 read QPS** and **500 write QPS**, fix missing indexes ([ESR Rule](topic://t-20-12) / [`EXPLAIN ANALYZE`](topic://t-22-8)), add [Redis caching](topic://t-30-3), and deploy **2–3 read replicas** first. Shard only when single-primary **writes or disk/RAM** hit physical limits (see MongoDB [Replica Sets & Sharding](topic://t-20-14)).

---

## Interview Takeaways

- **Replica vs Shard:** Replicas *copy* identical data to scale reads; shards *split* disjoint subsets to scale writes and storage.
- **Sync vs Async replication:** Sync avoids data loss on failover at higher write latency; async keeps writes fast but adds lag.
- **Delay sharding:** Exhaust indexing, caching, vertical partitioning, and replicas before adding sharding complexity.', 'markdown', 'Scaling database reads with primary-replica topologies, mitigating replication lag (read-your-own-writes, monotonic reads), vertical vs horizontal partitioning vs sharding, shard key hotspots, consistent hashing, and delaying sharding pragmatically.', 'gfg_aligned', NOW(), 2),
('t-30-3', 'c-30-1', 'Multi-Layer Caching (Browser, CDN, Redis, DB Buffer) & Invalidation Strategies', 'Intermediate', '## Overview

**Multi-layer caching** keeps hot copies of data progressively closer to the user—cutting database load by 10–100× and slashing latency from tens of milliseconds to sub-millisecond reads. Every cache trades **freshness for speed**.

```text
[Browser] -> [CDN Edge] -> [Redis Cache] -> [DB Buffer Pool] -> [Disk]
 (~0 ms)    (~10-30 ms)     (~1-3 ms)          (~0.5 ms)      (5-20 ms)
```

---

## The Four Caching Layers

| Layer | Stores | Controlled By | Best For |
| --- | --- | --- | --- |
| **Browser** | Hashed JS/CSS, images, GETs | [`Cache-Control`, `ETag`](topic://t-1-8) | Static `immutable` assets |
| **CDN Edge** | Media, SSG/ISR pages, edge APIs | `s-maxage`, `Vary` | Global reads, DDoS shielding |
| **Redis** | Hot DB queries, sessions, feeds | App TTL + invalidation | Shared state across [stateless nodes](topic://t-30-1) |
| **DB Buffer Pool** | Hot index & table pages | `shared_buffers` / WiredTiger | Serving working set from RAM |

---

## Read & Write Strategies

| Pattern | Flow | Trade-Off |
| --- | --- | --- |
| **Cache-Aside** | Read cache → miss loads DB → write cache. Write updates DB & **deletes** key. | Default MERN pick ([Redis Cache-Aside](topic://t-25-5)); first read misses. |
| **Read-Through** | Cache proxy transparently fetches DB on miss. | Cleaner app code; couples cache to DB loader. |
| **Write-Through** | Write updates cache **and** DB synchronously. | Fresh cache; slower writes, caches cold keys. |
| **Write-Back** | Write hits cache only; flushes async to DB. | Fastest writes; **data loss risk** on crash. |

> **Delete, don''t overwrite on write:** Concurrent updates (`A` then `B`) can interleave and write stale `A` into Redis after `B` commits. Deleting forces the next read to refill authoritative DB state.

---

## Eviction & Classic Failure Modes

- **Eviction policies:** **LRU** (evict least recently used), **LFU** (keep hottest keys), and **TTL** (safety net against stale bugs).
- **Cache Stampede:** Hot key expires → thousands hit DB at once. *Fix:* mutex lock / request coalescing, stale-while-revalidate, or **TTL jitter**.
- **Cache Penetration:** Bad IDs miss Redis *and* DB repeatedly. *Fix:* cache short-TTL `null` sentinels or use a **Bloom filter**.
- **Cache Avalanche:** Keys seeded together expire together. *Fix:* randomize TTLs (`base + rand(0..60s)`).

### Capacity & Trade-Off Check (SDE-1 Framing)
At **10,000 read QPS** following the 80/20 rule, caching 1M hot 2 KB product docs requires only **`~2 GB` Redis RAM**. A **90% hit ratio** drops DB load from **10,000 → 1,000 QPS**, easily absorbed by one primary + one replica.

---

## Interview Takeaways

- **Start with Cache-Aside + explicit invalidation + TTL jitter:** Simple, resilient, and prevents concurrent stale overwrites.
- **Know what NOT to cache:** Strongly consistent transactional state (wallet balances, live inventory) belongs in the DB, not Redis.
- **Always name one failure mode** (stampede, penetration, or avalanche) and its fix during system design rounds.', 'markdown', 'Four caching layers (Browser, CDN, Redis, DB Buffer Pool), cache-aside vs read-through vs write-through vs write-back, why deleting beats overwriting on write, LRU/LFU/TTL eviction, and preventing stampede, penetration, and avalanche.', 'gfg_aligned', NOW(), 3),
('t-30-4', 'c-30-2', 'Rate Limiting Algorithms (Token Bucket & Sliding Window)', 'Intermediate', '## Overview

**Rate limiting** caps requests per client, IP, API key, or user inside a window. It blocks retry loops, scrapers, brute-force logins ([OWASP defenses](topic://t-24-11)), and traffic spikes—returning `429 Too Many Requests` ([HTTP Status Codes](topic://t-1-7)) with `Retry-After` and `X-RateLimit-*` headers.

```text
Request -> [Gateway / Express Middleware] -> Redis (atomic Lua script)
                                               /              \
                                          (Allow)          (Exceeded)
                                             v                 v
                                       [Controller]     [429 + Retry-After]
```

---

## Rate Limiting Algorithms

| Algorithm | How It Works | Memory / Key | Burst Behavior | Trade-Off |
| --- | --- | --- | --- | --- |
| **Fixed Window** | Increment `key:bucket`; reject if `> limit` | O(1) | Poor — **2× spike** across window edge | Simplest, edge bug |
| **Leaky Bucket** | FIFO queue drains at constant rate | O(queue) | Smooths strictly (no bursts) | Adds latency; drops overflow |
| **Token Bucket** | Capacity `B`, refills `R`/s; req takes 1 token | O(1) | **Controlled bursts** up to `B` | Industry default (AWS/Stripe) |
| **Sliding Window Log** | Sorted set of timestamps in `[now - W, now]` | O(req/W) | Exact — no edge spike | Expensive RAM at high limits |
| **Sliding Window Counter** | Weighted sum of previous + current window | O(1) | Smooth approximation | Best RAM/accuracy balance |

```text
Token Bucket (B=5, R=1/s):
  t=0s: 5 tokens -> 4 rapid reqs pass (1 left)
  t=1s: +1 refill -> 2 left; 3rd rapid req -> 429

Sliding Counter (100/60s, 15s elapsed = 25%):
  prev=80, curr=30 -> 80*(1-0.25) + 30 = 90 <= 100 (ALLOW)
```

---

## Distributed MERN Enforcement

Across multiple [stateless Express nodes](topic://t-30-1), an in-memory `Map` breaks because each node tracks only `1/N` of traffic. Use **Redis** ([Redis Rate Limiting](topic://t-25-6)) with an **atomic Lua script** so check-and-decrement never suffers read-modify-write races.

- **Placement:** Coarse IP caps at the API Gateway/edge; sensitive route limits in [Express middleware](topic://t-18-6) (e.g., `5 req / 15m` on `/auth/login`, `120 / min` on feeds).
- **Key choice:** `userId`/`apiKey` when authenticated; IP for anonymous routes (watch NAT/office false positives).
- **Redis outage policy:** **Fail-open** for public reads (preserve availability); **fail-closed** for OTP/login endpoints.

### Capacity & Trade-Off Check (SDE-1 Framing)
For 1M active users, **Token Bucket** needs ~64 bytes/user → **`~64 MB` Redis RAM**. **Sliding Window Log** storing 100 timestamps/user needs `>1 GB` RAM—15–20× costlier for marginal precision gain.

---

## Interview Takeaways

- **Pick Token Bucket by default** for general APIs: O(1) memory plus legitimate burst tolerance.
- **Highlight atomicity:** Always execute Redis read/refill/decrement inside a Lua script to prevent race conditions.
- **Limit by endpoint risk** and always return `429` with `Retry-After`.', 'markdown', 'Fixed window, leaky bucket, token bucket, sliding window log, and sliding window counter trade-offs; atomic Redis Lua scripts for distributed MERN rate limiting; key selection, fail-open vs fail-closed behavior, and HTTP 429 + Retry-After semantics.', 'gfg_aligned', NOW(), 1),
('t-30-5', 'c-30-2', 'Pagination at Scale (Offset vs Cursor) & Idempotency Keys', 'Intermediate', '## Overview

Two recurring backend failures hit growing MERN apps: **slow, drifting list pages** from high-offset pagination, and **duplicate mutations** (double charges/orders) when clients retry timed-out `POST` calls. **Cursor pagination** fixes list scale, and **idempotency keys** make retries safe.

```text
Offset (scans & discards 100,000 rows):
  SELECT * FROM posts ORDER BY id DESC LIMIT 20 OFFSET 100000;

Cursor / Keyset (jumps via index in O(log N)):
  SELECT * FROM posts WHERE id < 54321 ORDER BY id DESC LIMIT 20;
```

---

## Offset vs Cursor Pagination

| Aspect | Offset (`page`/`limit`, `$skip`) | Cursor / Keyset (`after`/`limit`) |
| --- | --- | --- |
| Complexity | O(`offset + limit`) — degrades | O(`log N + limit`) — constant deep speed |
| Random Page Jump | Yes (`?page=42`) | No — Next/Prev only |
| Live Inserts/Deletes | **Duplicates or skipped items** | **Stable** (anchored to sort key) |
| Tie-Breaker | Optional | **Required unique key** `(created_at, id)` |
| Best For | Small admin tables | Infinite scroll, feeds, chat history |

### Safe Cursor Implementation
- Always pair `created_at` with a unique `id` backed by a [composite index](topic://t-22-8) or [ESR compound index](topic://t-20-12).
- Encode cursors as opaque **Base64** tokens so APIs can evolve freely.
- Fetch `limit + 1` rows: if extra row exists, set `hasMore = true` and drop it—skipping expensive `COUNT(*)` ([REST Pagination](topic://t-18-8)).

---

## Idempotency Keys

`GET`, `PUT`, and `DELETE` are naturally **idempotent**, whereas `POST` is not ([HTTP Idempotency](topic://t-1-6)). On flaky networks, a successful `POST /api/orders` whose response drops gets retried and double-charges the user.

```text
Header: Idempotency-Key: 9b1deb4d-...
  Attempt 1: key missing -> insert IN_PROGRESS -> charge -> save 201 -> return 201
             (network drops response!)
  Attempt 2: key COMPLETED -> skip logic -> replay saved 201 response!
```

- **Enforce with a DB `UNIQUE (user_id, idempotency_key)` constraint**—Redis alone risks losing keys during eviction or failover.
- **Hash request body:** Same key + different payload → reject `422`/`409`.
- **In-flight retry:** If status is `IN_PROGRESS`, return `409 Conflict` rather than double-running.
- **Clean up** expired keys (e.g., 24 h) via batch job or [TTL index](topic://t-20-11).

### Capacity & Trade-Off Check (SDE-1 Framing)
At 10M rows, `OFFSET 500000` can spike latency past 500 ms; keyset pagination reads **20 index tuples (~1–3 ms)**. Storing 1M orders/day of 1 KB idempotency records with 24 h TTL takes only **`~1 GB` storage**.

---

## Interview Takeaways

- **Infinite scroll = cursor pagination** with `(created_at, id)` tie-breaker and `limit + 1` instead of `COUNT(*)`.
- **Every non-idempotent `POST`** (payments, bookings, webhooks) needs a DB-unique `Idempotency-Key`.
- **Disabling buttons client-side isn''t enough**—retries and timeouts still send duplicates over the network.', 'markdown', 'Offset vs cursor/keyset pagination performance and stability, composite unique tie-breakers, opaque Base64 cursors, limit+1 hasMore checks, and safe POST retries using unique DB-enforced Idempotency-Key records with payload hashing and TTL cleanup.', 'gfg_aligned', NOW(), 2),
('t-30-6', 'c-30-2', 'Async Message Queues, Retries with Exponential Backoff & Webhooks', 'Intermediate', '## Overview

Running emails, PDF generation, or slow third-party calls *inside* an Express route hurts latency and fails on downstream blips. **Async message queues** decouple slow work from HTTP responses, while **exponential backoff with jitter**, **dead-letter queues (DLQs)**, and **signed webhooks** keep background jobs reliable.

```text
[Express API] --enqueue--> [Queue: BullMQ / SQS / RabbitMQ]
      |                            |
  Return 202                [Worker Pool]
  Accepted                  /           \
                       (success)    (max retries)
                           v             v
                    [Send Email /   [Dead-Letter Queue]
                     Webhook]       (alert + replay)
```

---

## Sync vs Async Processing

| Aspect | Synchronous (In-Request) | Asynchronous (Queue + Worker) |
| --- | --- | --- |
| User Latency | High (waits for SMTP, PDF, S3) | Low — returns `202 Accepted` fast |
| Failure Handling | Fails if downstream is down | Persisted & retried automatically |
| Spike Absorption | API & DB saturate quickly | Queue buffers bursts (**load leveling**) |
| Scaling Unit | Scale entire API server | Scale workers independently |
| Consistency | Immediate | **Eventual consistency** |

---

## Delivery Semantics, Backoff & DLQs

Most brokers guarantee **at-least-once delivery**: if a worker crashes before sending `ACK`, the job is redelivered.
- **Make every worker idempotent** using a unique `jobId` or [idempotency key](topic://t-30-5).
- **Queue vs Pub/Sub:** A queue sends each job to *one* worker; pub/sub broadcasts events (e.g., `order.created`) to *all* subscribers.
- **DLQ:** After `maxAttempts` (e.g., 5), park poison messages in a DLQ and alert ([Observability](topic://t-29-10)) so healthy jobs keep moving.

### Exponential Backoff + Jitter
Fixed retries (`every 1s`) create **retry storms** during outages. Grow wait times exponentially with random jitter:

```text
delay = min(maxDelay, baseDelay * 2^attempt) + random_jitter
  Retry 1: ~1s | Retry 2: ~2s | Retry 3: ~4s | Retry 4: ~8s -> DLQ
```

Retry **only transient errors** (`429`, `500`, `502`, `503`, `504`, timeouts)—never `400`, `401`, or `404`.

---

## Webhook Reliability & Security

Webhooks push events via HTTP `POST` instead of polling ([Background Jobs](topic://t-25-7)).
- **Inbound:** Verify **HMAC-SHA256** over the **raw body** with `crypto.timingSafeEqual` ([Node `crypto`](topic://t-16-8)), reject stale timestamps (>5 min) to stop replays, deduplicate by `event.id`, and return `200 OK` fast before enqueuing work.
- **Outbound:** Deliver via queue with backoff, attach signature + `event_id` + timestamp, and disable chronically failing URLs.

### Capacity & Trade-Off Check (SDE-1 Framing)
At **1,000 orders/min** with 2 s SMTP calls, a sync API risks timeouts and holds ~34 concurrent SMTP sockets open per minute. Queue + 5 workers answers API calls in `<30 ms` and drains smoothly—scaling workers independently during sales.

---

## Interview Takeaways

- **At-least-once + idempotent consumers** is the standard distributed reliability contract.
- **Always pair exponential backoff with jitter and a DLQ** so retries heal incidents instead of amplifying them.
- **Verify HMAC on raw bytes, dedupe `event.id`, and ack webhooks fast.**', 'markdown', 'Decoupling slow work with queues and workers, at-least-once delivery requiring idempotent consumers, Dead-Letter Queues (DLQs), queue vs pub/sub, retries with exponential backoff and jitter, and secure HMAC-verified inbound/outbound webhooks.', 'gfg_aligned', NOW(), 3),
('t-30-7', 'c-30-3', 'Case Study: URL Shortener (Hashing, Redirects, Caching & Analytics)', 'Intermediate', '## Overview

A **URL Shortener** (like bit.ly) maps long URLs to compact aliases (e.g., `sho.rt/aB3x9K`) and redirects fast. It tests **capacity estimation**, **Base62 key generation**, **redirect semantics**, **caching**, and **async analytics** in one clean MERN design.

```text
Write: [Client] -> [API] -> [ID Gen / Base62] -> [DB] -> 201 Created
Read:  [Client] -> [LB] -> [API] -> [Redis?] --hit--> 302 Redirect
                                       | (miss)
                                       v
                                     [DB] -> fill Redis -> 302 Redirect
                                       |
                              (async queue) -> [Click Analytics Worker]
```

---

## Capacity Estimation (5-Year Horizon)

- **Traffic:** 100M new URLs/month (~40 writes/s), **100:1 read:write** → **4,000 reads/s** (peak ~10,000/s).
- **Storage:** `100M × 12 × 5 = 6B URLs`. At ~500 B/row → **`~3 TB`** total (shardable by `short_code` later).
- **Cache (80/20 rule):** Caching top 5–10M hot URLs needs **`~2.5–5 GB` Redis RAM**.
- **Base62 length (`a-z`, `A-Z`, `0-9`):**
  - 6 chars: `62^6 ≈ 56.8B` codes.
  - 7 chars: `62^7 ≈ 3.5T` codes (ample headroom for sparse IDs).

---

## Short-Code Generation Strategies

| Strategy | Mechanism | Collisions? | Pros | Cons |
| --- | --- | --- | --- | --- |
| **Hash + Truncate** | `MD5`/`SHA-256`, first 7 Base62 chars | **Yes** | Deterministic for same URL | Needs DB check + re-salt |
| **Auto-ID + Base62** | DB sequence / range allocator → Base62 | **No** | Zero collisions, fast | Predictable sequential codes |
| **Key Gen Service (KGS)** | Pre-generated pool of unique 7-char keys | **No** | Fast, non-predictable | Extra service to operate |

**Pragmatic pick:** Each Express node leases an ID range (e.g., `100001–101000`) from Redis/DB to encode locally via Base62 (optionally shuffled so competitors cannot guess volume).

---

## `301` vs `302` Redirects & Hot-Path Design

| Code | Semantics | Browser Behavior | Best For |
| --- | --- | --- | --- |
| **`301`** | Permanent ([Status Codes](topic://t-1-7)) | **Cached by browser**, bypasses server | Lower load; **breaks click tracking** |
| **`302`** (or `307`) | Temporary | Hits server **every click** | **Accurate analytics**, A/B tests, expiry |

- **Never increment clicks synchronously:** Row locks cripple viral links. Push click events to an [async queue](topic://t-30-6) and batch-update counts.
- **Indexing & Caching:** Unique index on `short_code` (`CHAR(7)`) + [Redis cache-aside](topic://t-30-3) + [TTL index](topic://t-20-11) for expiring links.
- **Safety:** Allow only `http:`/`https:` schemes (block `javascript:` XSS), [rate-limit](topic://t-30-4) `POST /api/urls`, and screen against phishing lists.

---

## Interview Takeaways

- **Show the Base62 math:** `62^7 ≈ 3.5T` proves 7 chars easily survive billions of links.
- **Compare `301` vs `302` explicitly:** Ties HTTP semantics directly to analytics accuracy vs load.
- **Keep redirects ultra-fast:** Redis lookup → `302` response → fire-and-forget click event to queue.', 'markdown', 'End-to-end URL shortener design covering Base62 math, capacity estimates, collision handling (hash truncation vs range allocator vs KGS), 301 vs 302 redirect semantics, Redis cache-aside reads, async click analytics queues, and abuse prevention.', 'gfg_aligned', NOW(), 1),
('t-30-8', 'c-30-3', 'Case Study: Real-Time Chat App (WebSockets, Redis Pub/Sub & Storage)', 'Advanced', '## Overview

A **Real-Time Chat App** (WhatsApp/Slack-lite) delivers low-latency 1:1 and group messages, presence, typing indicators, and durable history. Unlike request-response REST APIs, chat requires **persistent full-duplex sockets** ([Socket.io](topic://t-25-2)) and horizontal fan-out across gateway nodes.

```text
[Client A] --WS--> [Gateway #1] --PUBLISH--> [Redis Pub/Sub]
                                                    |
                                                SUBSCRIBE
                                                    v
[Client B] <--WS-- [Gateway #2] <-------------------+
                        |
          [Message Service] -> [DB: messages] (persist first!)
                            -> [Push Worker] (if B offline)
```

---

## Transport Choices

| Option | Direction | Fit for Chat |
| --- | --- | --- |
| **Short Polling** | Client → Server | Poor — wastes bandwidth, high latency |
| **SSE** | Server → Client | One-way only (needs HTTP `POST` to send — [Realtime](topic://t-25-1)) |
| **WebSockets** | **Full-duplex** | Best — sub-100 ms delivery, tiny frames |

Use **WebSockets** for live messages, ACKs, and typing; use **REST** for auth, history pagination, profiles, and signed S3/Cloudinary media uploads.

---

## Horizontal Scaling with Redis Pub/Sub

If Alice connects to `Gateway #1` and Bob to `Gateway #2`, `Gateway #1` has no handle to Bob''s socket. Pair Socket.io with **Redis Pub/Sub** ([Redis Pub/Sub](topic://t-25-6)):
- `Gateway #1` persists the message, delivers to local recipients, and publishes to Redis channel `chat:{conversationId}` so `Gateway #2` pushes it to Bob.
- Use L7 sticky routing only during the initial Socket.io handshake; Pub/Sub handles cross-node fan-out.

---

## Data Model, Ordering & Presence

| Aspect | Design Choice | Why |
| --- | --- | --- |
| **Storage** | MongoDB / Cassandra or sharded Postgres | High write rate, partitioned by `conversation_id` |
| **Message Key** | `(conversation_id, message_id)` using **ULID/Snowflake** | Time-sortable, avoids clock skew, enables [cursor pagination](topic://t-30-5) |
| **Receipts** | `Sent` → `Delivered` → `Read` (`last_read_msg_id`) | Single watermark per user beats N group rows |
| **Offline Sync** | Push notification (FCM/APNs) + `WHERE id > lastSeenId` | Recovers missed messages on reconnect |

- **Presence:** Clients send heartbeats every 20–30 s refreshing `presence:{userId}` in Redis with a 45 s TTL—crashed clients go offline automatically.

### Capacity & Trade-Off Check (SDE-1 Framing)
For **1M DAU × 40 msgs/day** (`~460 writes/s`, peak ~2,000/s) at 200 B/msg: **`8 GB/day` (`~2.9 TB/year` text)**; media lives on S3 + CDN. Holding **100K concurrent sockets** (~15 KB RAM each) needs `~1.5 GB` socket RAM across 4–5 gateway nodes for failover headroom.

---

## Interview Takeaways

- **Persist before sending `Sent` ACK** so gateway crashes never lose confirmed messages.
- **Avoid `O(N^2)` broadcasts:** Throttle typing events and scope presence to online friends/active threads.
- **Combine transports:** WebSockets for live chat + REST cursor pagination for history + object storage for media.', 'markdown', 'Real-time chat architecture combining WebSocket gateways scaled with Redis Pub/Sub, REST + cursor pagination for history, Snowflake/ULID message ordering, delivery/read watermarks, TTL-based presence heartbeats, and offline push notifications.', 'gfg_aligned', NOW(), 2),
('t-30-9', 'c-30-3', 'Case Study: E-Commerce Checkout / Flash Sale (Locking, ACID & Queues)', 'Advanced', '## Overview

In a **flash sale** (50,000 users racing for 100 items in 1 second), naive read-then-write updates cause **overselling**, **double charges**, and **DB lock collapses**. Reliable checkout combines **atomic inventory reservation**, **ACID transactions**, **idempotency keys**, and **async webhook reconciliation**.

```text
[50K Users] -> [CDN] -> [Rate Limit / Waiting Queue]
                              |
                      [Checkout Service]
                      1. Idempotency check
                      2. Atomic reserve (TTL)
                      3. Insert PENDING order
                              |
                  [Payment Gateway] --signed webhook--> [DB Tx: PAID]
                  (timeout sweeper  ------------------>  EXPIRED + release)
```

---

## Preventing Overselling

Never read `stock`, decrement in JS, and save—concurrent reads both see `stock = 1` and oversell.

| Strategy | Mechanism | Pros | Cons |
| --- | --- | --- | --- |
| **Conditional Atomic Update** | `UPDATE products SET stock = stock - 1 WHERE id = $1 AND stock >= 1` (or Mongo `findOneAndUpdate`) | Fast, simple, zero lost updates | Contends on 1 hot row at extreme RPS |
| **Pessimistic Lock** | `SELECT ... FOR UPDATE` in [ACID tx](topic://t-22-7) | Strict multi-row invariants | Holds locks; hurts spike throughput |
| **Optimistic Lock** | `WHERE id=$1 AND version=$v` + retry | Lock-free reads | Retry storms under heavy contention |
| **Redis Pre-Reserve** | Atomic Lua `DECR` before DB write | Absorbs 50K+ RPS in RAM | Must reconcile with DB on failure |

Add PostgreSQL `CHECK (stock >= 0)` as a hard DB safety net.

---

## Two-Phase Reservation & Expiry Race

Never hold a DB lock while a user completes external payment:
1. **Reserve:** Atomically decrement `available_stock` and create a `PENDING` order (`reserved_until = NOW() + 10m`) in one transaction.
2. **Pay:** Send the order''s [idempotency key](topic://t-30-5) to the payment gateway.
3. **Finalize via [signed webhook](topic://t-30-6):** Transition strictly on `WHERE id = $1 AND status = ''PENDING''` → `PAID`. If a timeout sweeper already marked it `EXPIRED` and restored stock, trigger an automatic **refund** instead of overselling!

---

## Flash-Sale Spike Absorption & Capacity

- Serve catalog pages/images from [CDN + Redis](topic://t-30-3); send only checkout writes to the primary.
- Put a **virtual waiting queue** (admission control) ahead of checkout and run invoices/emails on an [async queue](topic://t-30-6).
- **Capacity check:** With 50,000 req/s for 100 items, a **Redis Lua counter** rejects 49,900 requests in `<2 ms`—only **100 transactions** ever hit PostgreSQL.

---

## Interview Takeaways

- **Prefer SQL (PostgreSQL) for orders/ledgers** ([SQL vs NoSQL](topic://t-20-1)) for ACID guarantees, `CHECK` constraints, and row locks.
- **Never trust client price or stock:** Recompute totals strictly server-side inside the transaction.
- **Always explain the webhook-vs-expiry race** using atomic state transitions (`PENDING -> PAID | EXPIRED`).', 'markdown', 'Flash-sale checkout design preventing overselling via atomic conditional updates, pessimistic/optimistic locking, CHECK constraints, Redis Lua pre-reservation, two-phase reservation expiry, idempotent webhook state transitions, and virtual waiting queues.', 'gfg_aligned', NOW(), 3),
('t-30-10', 'c-30-3', 'Case Study: Social Feed (Fan-Out on Write vs Read & Cursor Pagination)', 'Advanced', '## Overview

A **Social Feed** (X/Instagram-lite) renders reverse-chronological posts from followed accounts. Its core challenge is **read-vs-write amplification** across skewed follower counts: regular users have hundreds of followers, while celebrities have millions. Production feeds combine **hybrid fan-out**, **Redis timeline caches**, and **cursor pagination**.

```text
Write (POST /api/posts):
  [Author] -> [Post Service] -> [Posts DB] -> [Async Queue Worker]
                                                 /             \
                                   (<10K followers)          (>10K celebrity)
                                          v                         v
                               Push postId to each          Skip push! Keep in
                               follower''s Redis inbox       celebrity outbox

Read (GET /api/feed):
  [Feed Service] -> Redis inbox + merge followed celebrities -> Batch hydrate
```

---

## Fan-Out on Write vs Read vs Hybrid

| Dimension | Write (Push) | Read (Pull) | **Hybrid (Standard)** |
| --- | --- | --- | --- |
| Write Cost | High (1 post → N inbox writes) | Low (1 DB insert) | Balanced (skip celebrities) |
| Read Latency | **Fast** — O(1) inbox slice | Slow — joins + sorts on read | Fast — inbox + tiny merge |
| Celebrity Problem | **Severe** (50M writes lag) | None | **Solved** (pull celebrities) |
| Inactive Users | Wastes RAM on idle feeds | Zero wasted RAM | Precompute active users only |
| Deletes / Unfollows | Needs cleanup/filtering | Automatic | Filter deleted IDs at read |

---

## Lightweight Pointers, Hydration & Pagination

- **Store only `postId` pointers** in Redis sorted sets (`ZADD feed:{userId} <ts> <postId>`), capped at ~500–800 items—never embed full text, images, or like counts (saves RAM and prevents stale edits).
- **Hydrate on read:** Fetch 20 `postId`s, then batch-load (`MGET` / `IN (...)`) full post/author objects and live counts from cache or [read replicas](topic://t-30-2).
- **Paginate with [cursors](topic://t-30-5)** on `(created_at, post_id)`—never `OFFSET`, which causes duplicate cards as new posts arrive.
- **Cold/inactive fallback:** If a user''s Redis inbox expired, query DB directly and re-warm cache.

### Capacity & Trade-Off Check (SDE-1 Framing)
For **10M DAU**, 200 avg followers, 1M posts/day (~12/s), 50M reads/day (~600/s, peak ~2,000/s):
- 500 `postId` entries/user at ~64 B Redis overhead → `10M × 500 × 64 B ≈ 320 GB` across a Redis cluster (or ~128 GB keeping 200 recent items for active users).
- A normal post fans out **200 pipelined `ZADD`s (~2 ms)**; a 10M-follower celebrity post does **1 DB write + 1 outbox write** instead of stalling queues for minutes.

---

## Interview Takeaways

- **Walk from Push & Pull straight to Hybrid** using a clear celebrity threshold (e.g., >10K followers) and async workers.
- **Cache IDs, not full post blobs** to control RAM and keep edits/likes fresh during hydration.
- **Pair cursor pagination with TTL pruning** so inactive accounts never bloat Redis memory.', 'markdown', 'Social timeline design comparing fan-out on write vs read and converging on hybrid push-pull for celebrity accounts, storing lightweight postId pointers in Redis sorted sets, batch hydration, cursor pagination, and TTL pruning for inactive users.', 'gfg_aligned', NOW(), 4);

INSERT INTO project_variants (id, step_id, variant_key, title, difficulty, order_index) VALUES
('step-4-choice-1', 'step-4', 'choice-1', 'Accessible Engineer Portfolio & Resume', 'Beginner', 1),
('step-4-choice-2', 'step-4', 'choice-2', 'Semantic Tech Blog & Article Archive', 'Intermediate', 2),
('step-4-choice-3', 'step-4', 'choice-3', 'Static Product Documentation Hub', 'Advanced', 3),
('step-6-choice-1', 'step-6', 'choice-1', 'Responsive E-Commerce Product Catalog Grid', 'Beginner', 1),
('step-6-choice-2', 'step-6', 'choice-2', 'Multi-Column Media Reader with Sticky Sidebar & Theme Toggle', 'Intermediate', 2),
('step-6-choice-3', 'step-6', 'choice-3', 'SaaS Analytics Dashboard Layout Matrix', 'Advanced', 3),
('step-9-choice-1', 'step-9', 'choice-1', 'Real-Time Weather & Currency Converter', 'Beginner', 1),
('step-9-choice-2', 'step-9', 'choice-2', 'Kanban Task Board with Drag-and-Drop & Local Storage', 'Intermediate', 2),
('step-9-choice-3', 'step-9', 'choice-3', 'Quiz, Flashcard & Analytics Engine', 'Advanced', 3),
('step-15-choice-1', 'step-15', 'choice-1', 'Type-Safe Task & Habit Tracker', 'Beginner', 1),
('step-15-choice-2', 'step-15', 'choice-2', 'E-Commerce Storefront UI with Cart & Checkout', 'Intermediate', 2),
('step-15-choice-3', 'step-15', 'choice-3', 'SaaS Analytics & Issue Tracker UI', 'Advanced', 3),
('step-17-choice-1', 'step-17', 'choice-1', 'CLI Markdown-to-HTML / File Batch Renamer Tool', 'Beginner', 1),
('step-17-choice-2', 'step-17', 'choice-2', 'Streaming Log Parser & Metrics Summarizer CLI', 'Intermediate', 2),
('step-17-choice-3', 'step-17', 'choice-3', 'Large CSV/JSON Transform Pipeline & Duplicate File Hasher CLI', 'Advanced', 3),
('step-19-choice-1', 'step-19', 'choice-1', 'Notes & Bookmarks REST API', 'Beginner', 1),
('step-19-choice-2', 'step-19', 'choice-2', 'Event Booking & Ticketing API', 'Intermediate', 2),
('step-19-choice-3', 'step-19', 'choice-3', 'Rate-Limited API Gateway & Webhook Receiver', 'Advanced', 3),
('step-21-choice-1', 'step-21', 'choice-1', 'Personal Expense & Budget Tagging API', 'Beginner', 1),
('step-21-choice-2', 'step-21', 'choice-2', 'E-Commerce Catalog & Inventory Analytics Backend', 'Intermediate', 2),
('step-21-choice-3', 'step-21', 'choice-3', 'Multi-Facet Search & Review Ranking API', 'Advanced', 3),
('step-23-choice-1', 'step-23', 'choice-1', 'Library & Course Enrollment Relational API', 'Beginner', 1),
('step-23-choice-2', 'step-23', 'choice-2', 'Ledger & Expense-Split Backend', 'Intermediate', 2),
('step-23-choice-3', 'step-23', 'choice-3', 'Job Board & Applicant Analytics Engine', 'Advanced', 3),
('step-26-choice-1', 'step-26', 'choice-1', 'Team Task Board with Auth, Roles & Live Socket.io Updates', 'Beginner', 1),
('step-26-choice-2', 'step-26', 'choice-2', 'Full-Stack Project Management / Blogging Platform', 'Intermediate', 2),
('step-26-choice-3', 'step-26', 'choice-3', 'Real-Time Chat & E-Learning / E-Commerce Marketplace', 'Advanced', 3),
('step-28-choice-1', 'step-28', 'choice-1', 'SEO-Optimized MDX Blog with Server-Rendered Comments', 'Beginner', 1),
('step-28-choice-2', 'step-28', 'choice-2', 'Authenticated Feedback & Product Roadmap Portal', 'Intermediate', 2),
('step-28-choice-3', 'step-28', 'choice-3', 'Multi-Tenant SaaS Starter', 'Advanced', 3),
('step-31-choice-1', 'step-31', 'choice-1', 'Production Knowledge Hub / Blogging Platform', 'Beginner', 1),
('step-31-choice-2', 'step-31', 'choice-2', 'Full-Stack SaaS Collaboration App', 'Intermediate', 2),
('step-31-choice-3', 'step-31', 'choice-3', 'High-Scale E-Commerce or Marketplace Platform', 'Advanced', 3);

INSERT INTO project_specs (id, variant_id, label, order_index) VALUES
('spec-step-4-c1-1', 'step-4-choice-1', 'Zero generic `div` soup — use semantic `header`, `nav`, `main`, `article`, `aside`, and `footer` landmarks.', 1),
('spec-step-4-c1-2', 'step-4-choice-1', 'Single `h1` and sequential `h1`–`h4` heading hierarchy with zero W3C HTML Validator errors.', 2),
('spec-step-4-c1-3', 'step-4-choice-1', 'Skip-to-main-content keyboard link visible on focus and full keyboard-only navigation.', 3),
('spec-step-4-c1-4', 'step-4-choice-1', 'Accessible skills/experience `table` using `caption`, `thead`, and `th` with `scope`.', 4),
('spec-step-4-c1-5', 'step-4-choice-1', 'Contact form with explicit `label` pairings, `fieldset`/`legend`, and native HTML5 validation.', 5),
('spec-step-4-c1-6', 'step-4-choice-1', 'Complete metadata (`description`, `canonical`, Open Graph tags, and clean Git commit history).', 6),
('spec-step-4-c2-1', 'step-4-choice-2', 'Multi-view semantic archive using `article`, `time` (`datetime`), and breadcrumb `nav`.', 1),
('spec-step-4-c2-2', 'step-4-choice-2', 'Embedded Schema.org JSON-LD `TechArticle` structured data on every article page.', 2),
('spec-step-4-c2-3', 'step-4-choice-2', 'Responsive images using `picture`/`srcset` with explicit `width` and `height`.', 3),
('spec-step-4-c2-4', 'step-4-choice-2', 'Native `dialog` subscribe/search modal and `details`/`summary` FAQ section.', 4),
('spec-step-4-c2-5', 'step-4-choice-2', 'Complete Open Graph and Twitter Card metadata for rich link previews.', 5),
('spec-step-4-c2-6', 'step-4-choice-2', 'Verified keyboard accessibility, skip links, and meaningful `alt` attributes throughout.', 6),
('spec-step-4-c3-1', 'step-4-choice-3', 'Multi-page static docs built with native `dialog`, `details`/`summary`, and `template` primitives.', 1),
('spec-step-4-c3-2', 'step-4-choice-3', 'Accessible API parameter tables, `code`/`kbd` semantics, and keyboard-navigable sidebar TOC.', 2),
('spec-step-4-c3-3', 'step-4-choice-3', 'Zero-JS progressive enhancement: every page readable and navigable with JS disabled.', 3),
('spec-step-4-c3-4', 'step-4-choice-3', 'WCAG 2.1 AA landmarks, ARIA live regions where appropriate, and clean focus management.', 4),
('spec-step-4-c3-5', 'step-4-choice-3', 'Structured JSON-LD (`TechArticle` + `BreadcrumbList`) and canonical tags across pages.', 5),
('spec-step-4-c3-6', 'step-4-choice-3', 'Clean GitHub workflow with `.gitignore`, atomic commits, and README documentation.', 6),
('spec-step-6-c1-1', 'step-6-choice-1', 'Fluid responsive layout from 320px to 1920px with zero horizontal scrollbars.', 1),
('spec-step-6-c1-2', 'step-6-choice-1', 'Product grid using CSS Grid `repeat(auto-fit, minmax())` without media-query bloat.', 2),
('spec-step-6-c1-3', 'step-6-choice-1', 'Flexbox card alignment for badges, prices, and action buttons with `min-width: 0`.', 3),
('spec-step-6-c1-4', 'step-6-choice-1', 'Global `box-sizing: border-box` and CSS custom property design tokens.', 4),
('spec-step-6-c1-5', 'step-6-choice-1', 'Consistent thumbnails with `aspect-ratio` and `object-fit: cover`.', 5),
('spec-step-6-c1-6', 'step-6-choice-1', 'Visible `:focus-visible` keyboard rings on every filter pill and card button.', 6),
('spec-step-6-c2-1', 'step-6-choice-2', 'Named `grid-template-areas` layout reflowing cleanly across mobile, tablet, and desktop.', 1),
('spec-step-6-c2-2', 'step-6-choice-2', 'Sticky header navigation and responsive sidebar drawer with smooth CSS transitions.', 2),
('spec-step-6-c2-3', 'step-6-choice-2', 'Fluid typography via `clamp()` and readable `65ch` prose column width.', 3),
('spec-step-6-c2-4', 'step-6-choice-2', 'CSS `subgrid` alignment keeping multi-column titles, excerpts, and metadata aligned.', 4),
('spec-step-6-c2-5', 'step-6-choice-2', 'Light/Dark theme tokens driven by `:root` and `[data-theme]` custom properties.', 5),
('spec-step-6-c2-6', 'step-6-choice-2', 'Component-scoped `@container` queries adapting story cards inside narrow sidebars.', 6),
('spec-step-6-c3-1', 'step-6-choice-3', 'CSS `@layer` cascade structure, logical properties, and WCAG-compliant dark/light contrast.', 1),
('spec-step-6-c3-2', 'step-6-choice-3', 'Multi-zone CSS Grid + `subgrid` matrix aligning nested KPI cards, tables, and chart panels.', 2),
('spec-step-6-c3-3', 'step-6-choice-3', 'Container-query (`@container`) metric widgets adapting automatically between stacked and row modes.', 3),
('spec-step-6-c3-4', 'step-6-choice-3', 'Sticky table headers and clean horizontal scroll wrappers on small screens.', 4),
('spec-step-6-c3-5', 'step-6-choice-3', 'GPU-composited transitions (`transform`, `opacity`) guarded by `prefers-reduced-motion`.', 5),
('spec-step-6-c3-6', 'step-6-choice-3', 'Clean semantic HTML foundation paired with organized modular CSS files.', 6),
('spec-step-9-c1-1', 'step-9-choice-1', 'Live public API integration via `fetch()` + `async`/`await` with explicit loading and error UI.', 1),
('spec-step-9-c1-2', 'step-9-choice-1', 'Debounced city/currency search inputs preventing redundant network requests.', 2),
('spec-step-9-c1-3', 'step-9-choice-1', 'In-flight request cancellation with `AbortController` when users switch queries quickly.', 3),
('spec-step-9-c1-4', 'step-9-choice-1', 'Safe DOM rendering via `textContent` (zero raw unsanitized `innerHTML` injection).', 4),
('spec-step-9-c1-5', 'step-9-choice-1', 'Favorite cities/currencies persisted cleanly inside `localStorage`.', 5),
('spec-step-9-c1-6', 'step-9-choice-1', 'Responsive accessible layout built with semantic HTML5 and CSS3.', 6),
('spec-step-9-c2-1', 'step-9-choice-2', 'Single-source-of-truth state module driving column rendering and counters.', 1),
('spec-step-9-c2-2', 'step-9-choice-2', 'Event delegation handling add, edit, move, and delete actions cleanly across dynamic cards.', 2),
('spec-step-9-c2-3', 'step-9-choice-2', 'Accessible drag-and-drop plus keyboard-friendly column move controls.', 3),
('spec-step-9-c2-4', 'step-9-choice-2', 'Search, priority filter, and undo-delete toast powered by pure array methods.', 4),
('spec-step-9-c2-5', 'step-9-choice-2', 'Durable JSON persistence in `localStorage` with corrupted-state recovery.', 5),
('spec-step-9-c2-6', 'step-9-choice-2', 'Clean modular ES Modules structure with zero global namespace pollution.', 6),
('spec-step-9-c3-1', 'step-9-choice-3', 'Timed quiz runner with pause/resume, keyboard shortcuts, and streak tracking.', 1),
('spec-step-9-c3-2', 'step-9-choice-3', 'Spaced-repetition flashcard review queue persisted in `localStorage`.', 2),
('spec-step-9-c3-3', 'step-9-choice-3', 'Score breakdown charts/bars computed with pure `map`/`filter`/`reduce` pipelines.', 3),
('spec-step-9-c3-4', 'step-9-choice-3', 'Custom error handling, import/export JSON decks with schema checks, and zero memory leaks.', 4),
('spec-step-9-c3-5', 'step-9-choice-3', 'Throttled window/scroll handlers and `IntersectionObserver` lazy rendering for large decks.', 5),
('spec-step-9-c3-6', 'step-9-choice-3', 'Clean modular ES architecture with documented state transitions.', 6),
('spec-step-15-c1-1', 'step-15-choice-1', 'Strict TypeScript interfaces across state, props, and custom hooks with zero `any`.', 1),
('spec-step-15-c1-2', 'step-15-choice-1', 'Multi-view navigation via React Router (`Today`, `Habits`, `Stats`, `404`).', 2),
('spec-step-15-c1-3', 'step-15-choice-1', 'Responsive Light/Dark UI built with Tailwind CSS design tokens.', 3),
('spec-step-15-c1-4', 'step-15-choice-1', 'Validated task creation/editing form using `react-hook-form` and Zod.', 4),
('spec-step-15-c1-5', 'step-15-choice-1', 'Persistent `localStorage` hook handling corrupted data gracefully.', 5),
('spec-step-15-c1-6', 'step-15-choice-1', 'At least 5 meaningful Vitest + React Testing Library tests passing.', 6),
('spec-step-15-c2-1', 'step-15-choice-2', 'Nested React Router layouts with URL-synced search, category, and sort query params.', 1),
('spec-step-15-c2-2', 'step-15-choice-2', 'Global shopping cart and wishlist managed cleanly with Redux Toolkit or Zustand.', 2),
('spec-step-15-c2-3', 'step-15-choice-2', 'Multi-step checkout form validated with `react-hook-form` + Zod and accessible errors.', 3),
('spec-step-15-c2-4', 'step-15-choice-2', 'Tailwind responsive catalog grid, drawer cart modal, and consistent dark/light tokens.', 4),
('spec-step-15-c2-5', 'step-15-choice-2', 'Route-level code splitting via `React.lazy` + `Suspense` with Error Boundary fallback.', 5),
('spec-step-15-c2-6', 'step-15-choice-2', 'Component/integration tests covering add-to-cart, filtering, and checkout validation.', 6),
('spec-step-15-c3-1', 'step-15-choice-3', 'Feature-based TypeScript + React architecture with compound reusable UI components.', 1),
('spec-step-15-c3-2', 'step-15-choice-3', 'Server-state caching, pagination, and optimistic updates powered by TanStack Query.', 2),
('spec-step-15-c3-3', 'step-15-choice-3', 'Mocked REST layer via MSW enabling realistic loading, latency, and error states.', 3),
('spec-step-15-c3-4', 'step-15-choice-3', 'Memoized expensive views verified with React DevTools Profiler and list virtualization.', 4),
('spec-step-15-c3-5', 'step-15-choice-3', 'Tailwind design-token system with keyboard-accessible modals/drawers and command palette.', 5),
('spec-step-15-c3-6', 'step-15-choice-3', 'Vitest + RTL tests plus a Playwright E2E smoke test covering core user flows.', 6),
('spec-step-17-c1-1', 'step-17-choice-1', 'Uses `fs/promises` and `path.join`/`path.resolve` cleanly across OS paths.', 1),
('spec-step-17-c1-2', 'step-17-choice-1', 'Parses CLI flags cleanly with `--help` usage documentation and dry-run option.', 2),
('spec-step-17-c1-3', 'step-17-choice-1', 'Zero synchronous `readFileSync`/`writeFileSync` inside runtime execution paths.', 3),
('spec-step-17-c1-4', 'step-17-choice-1', 'Handles missing input files and invalid arguments with clear stderr messages and exit code `1`.', 4),
('spec-step-17-c1-5', 'step-17-choice-1', 'Structured into focused ES Modules with clean error propagation.', 5),
('spec-step-17-c1-6', 'step-17-choice-1', 'Verified with sample fixtures and README usage examples.', 6),
('spec-step-17-c2-1', 'step-17-choice-2', 'Processes multi-hundred-MB log files safely via `createReadStream` and `stream.pipeline()`.', 1),
('spec-step-17-c2-2', 'step-17-choice-2', 'Implements custom `Transform` stream parsing JSON/text lines with constant memory usage.', 2),
('spec-step-17-c2-3', 'step-17-choice-2', 'Aggregates error rates, status counts, and latency percentiles into a clean summary report.', 3),
('spec-step-17-c2-4', 'step-17-choice-2', 'Handles malformed log lines gracefully without crashing the stream pipeline.', 4),
('spec-step-17-c2-5', 'step-17-choice-2', 'Supports graceful `SIGINT` termination flushing partial stats safely.', 5),
('spec-step-17-c2-6', 'step-17-choice-2', 'Includes automated sample log generator script to benchmark memory usage.', 6),
('spec-step-17-c3-1', 'step-17-choice-3', 'Streaming CSV-to-JSONL converter respecting backpressure via `stream.pipeline()`.', 1),
('spec-step-17-c3-2', 'step-17-choice-3', 'Computes SHA-256 content hashes via `crypto` streaming hashers to detect duplicate files.', 2),
('spec-step-17-c3-3', 'step-17-choice-3', 'Offloads CPU-heavy hashing batches safely using `worker_threads`.', 3),
('spec-step-17-c3-4', 'step-17-choice-3', 'Bounded concurrency pool preventing open-file-descriptor exhaustion.', 4),
('spec-step-17-c3-5', 'step-17-choice-3', 'Emits progress events cleanly via `EventEmitter` with structured summary JSON output.', 5),
('spec-step-17-c3-6', 'step-17-choice-3', 'Clean graceful shutdown and automated verification script.', 6),
('spec-step-19-c1-1', 'step-19-choice-1', 'Clean separation of `routes/`, `controllers/`, `services/`, and `middleware/`.', 1),
('spec-step-19-c1-2', 'step-19-choice-1', 'Full CRUD endpoints under `/api/v1` returning accurate `200`, `201`, `204`, `400`, `404` codes.', 2),
('spec-step-19-c1-3', 'step-19-choice-1', 'Runtime request validation with Zod for body, params, and query strings.', 3),
('spec-step-19-c1-4', 'step-19-choice-1', 'Search, tag filtering, sorting, and offset pagination with consistent response envelopes.', 4),
('spec-step-19-c1-5', 'step-19-choice-1', 'Centralized 4-argument error handler plus clean `404` catch-all route.', 5),
('spec-step-19-c1-6', 'step-19-choice-1', 'Exported Postman/Thunder Client collection documenting every endpoint.', 6),
('spec-step-19-c2-1', 'step-19-choice-2', 'Versioned Express REST API managing events, seat availability, and bookings.', 1),
('spec-step-19-c2-2', 'step-19-choice-2', 'Strict state-transition checks preventing invalid cancellations or overbooking.', 2),
('spec-step-19-c2-3', 'step-19-choice-2', 'Idempotency-Key header handling ensuring duplicate `POST` bookings never double-book.', 3),
('spec-step-19-c2-4', 'step-19-choice-2', 'Request correlation IDs, structured request logging (`morgan`), and `helmet` headers.', 4),
('spec-step-19-c2-5', 'step-19-choice-2', 'Centralized `AppError` hierarchy mapping domain errors cleanly to HTTP status codes.', 5),
('spec-step-19-c2-6', 'step-19-choice-2', 'Complete Postman test flow including edge-case validation and conflict (`409`) tests.', 6),
('spec-step-19-c3-1', 'step-19-choice-3', 'Custom sliding/window rate-limiting middleware returning `429` with `Retry-After` headers.', 1),
('spec-step-19-c3-2', 'step-19-choice-3', 'Webhook receiver verifying raw-body HMAC-SHA256 signatures via timing-safe comparison.', 2),
('spec-step-19-c3-3', 'step-19-choice-3', 'Strict Zod schema validation and payload size limits defending against oversized payloads.', 3),
('spec-step-19-c3-4', 'step-19-choice-3', 'Structured JSON request logs, graceful shutdown, and `/api/health` readiness endpoint.', 4),
('spec-step-19-c3-5', 'step-19-choice-3', 'Interactive OpenAPI/Swagger spec documenting every route and error schema.', 5),
('spec-step-19-c3-6', 'step-19-choice-3', 'Complete modular service layer ready to swap storage adapters cleanly.', 6),
('spec-step-21-c1-1', 'step-21-choice-1', 'Connected cleanly to MongoDB Atlas via environment variables with connection retry logging.', 1),
('spec-step-21-c1-2', 'step-21-choice-1', 'Mongoose schemas with strict validation, timestamps, and compound user/date indexes.', 2),
('spec-step-21-c1-3', 'step-21-choice-1', 'Full CRUD endpoints for expenses, categories, and monthly budgets.', 3),
('spec-step-21-c1-4', 'step-21-choice-1', 'Monthly spend summary and category breakdown powered by `$match` + `$group` aggregation.', 4),
('spec-step-21-c1-5', 'step-21-choice-1', 'Safe pagination and strict ObjectId validation returning `400`/`404` properly.', 5),
('spec-step-21-c1-6', 'step-21-choice-1', 'No unbounded arrays stored inside parent budget documents.', 6),
('spec-step-21-c2-1', 'step-21-choice-2', 'Intentional embedding (product variants/specs) vs referencing (orders/reviews) schema design.', 1),
('spec-step-21-c2-2', 'step-21-choice-2', 'Atomic inventory decrement updates preventing negative stock race conditions.', 2),
('spec-step-21-c2-3', 'step-21-choice-2', 'Multi-stage aggregation pipeline computing top sellers, revenue trends, and average ratings.', 3),
('spec-step-21-c2-4', 'step-21-choice-2', 'Compound indexes aligned to the ESR rule verified with `.explain("executionStats")`.', 4),
('spec-step-21-c2-5', 'step-21-choice-2', 'Zod request validation paired with centralized Mongoose duplicate-key (`11000`) error mapping.', 5),
('spec-step-21-c2-6', 'step-21-choice-2', 'Seed script populating realistic sample catalog and order documents.', 6),
('spec-step-21-c3-1', 'step-21-choice-3', 'Text and compound indexes powering keyword search with category, price, and rating facets.', 1),
('spec-step-21-c3-2', 'step-21-choice-3', 'Single-query `$facet` aggregation returning both filtered results and facet counts.', 2),
('spec-step-21-c3-3', 'step-21-choice-3', 'Cursor-based pagination avoiding slow high-offset `$skip` scans.', 3),
('spec-step-21-c3-4', 'step-21-choice-3', 'Multi-document ACID transaction updating reviews and parent aggregate scores atomically.', 4),
('spec-step-21-c3-5', 'step-21-choice-3', 'TTL index expiring stale draft/search records automatically.', 5),
('spec-step-21-c3-6', 'step-21-choice-3', 'Documented `.explain("executionStats")` before/after index benchmark in README.', 6),
('spec-step-23-c1-1', 'step-23-choice-1', 'Normalized 3NF PostgreSQL schema with explicit foreign keys and `CHECK` constraints.', 1),
('spec-step-23-c1-2', 'step-23-choice-1', 'All database queries parameterized cleanly via `pg` or Prisma (zero string interpolation).', 2),
('spec-step-23-c1-3', 'step-23-choice-1', 'Proper N:N join table modeling enrollments/loans with duplicate prevention.', 3),
('spec-step-23-c1-4', 'step-23-choice-1', 'REST endpoints returning joined details and aggregated counts using `GROUP BY`/`HAVING`.', 4),
('spec-step-23-c1-5', 'step-23-choice-1', 'Idempotent schema migration and seed script.', 5),
('spec-step-23-c1-6', 'step-23-choice-1', 'Clear error mapping for foreign-key (`23503`) and unique (`23505`) violations.', 6),
('spec-step-23-c2-1', 'step-23-choice-2', 'Atomic multi-row transfers wrapped in explicit `BEGIN`/`COMMIT`/`ROLLBACK` transactions.', 1),
('spec-step-23-c2-2', 'step-23-choice-2', 'Row-level locking or `CHECK (balance >= 0)` preventing concurrent overdraft race conditions.', 2),
('spec-step-23-c2-3', 'step-23-choice-2', 'Double-entry ledger table storing immutable credit/debit audit records.', 3),
('spec-step-23-c2-4', 'step-23-choice-2', 'Monthly net balance and settlement reports written cleanly with SQL CTEs (`WITH`).', 4),
('spec-step-23-c2-5', 'step-23-choice-2', 'Zod input validation rejecting negative or floating-point precision bugs (`NUMERIC`/cents).', 5),
('spec-step-23-c2-6', 'step-23-choice-2', 'Verified concurrent-request correctness test demonstrating zero lost updates.', 6),
('spec-step-23-c3-1', 'step-23-choice-3', 'Relational schema with composite and partial indexes tailored to active job searches.', 1),
('spec-step-23-c3-2', 'step-23-choice-3', 'Full-text search using PostgreSQL `tsvector`/`GIN` indexing ranked by relevance.', 2),
('spec-step-23-c3-3', 'step-23-choice-3', 'Hiring funnel and salary percentile metrics powered by window functions (`RANK`, `LAG`).', 3),
('spec-step-23-c3-4', 'step-23-choice-3', 'Keyset/cursor pagination avoiding slow large-offset scans.', 4),
('spec-step-23-c3-5', 'step-23-choice-3', 'Clean Prisma or `pg` migration workflow with repeatable seed data.', 5),
('spec-step-23-c3-6', 'step-23-choice-3', 'Documented `EXPLAIN ANALYZE` query plan comparison inside README.', 6),
('spec-step-26-c1-1', 'step-26-choice-1', 'End-to-end TypeScript React + Tailwind frontend connected securely to Express + DB.', 1),
('spec-step-26-c1-2', 'step-26-choice-1', 'Password hashing (`bcrypt`/`argon2`) with JWT/cookie auth and server-enforced protected routes.', 2),
('spec-step-26-c1-3', 'step-26-choice-1', 'Role/ownership checks preventing unauthorized edits or deletes (`403`).', 3),
('spec-step-26-c1-4', 'step-26-choice-1', 'Real-time board updates synced instantly across browser tabs via Socket.io rooms.', 4),
('spec-step-26-c1-5', 'step-26-choice-1', 'CORS configured strictly for frontend origin with `credentials: true` and `helmet` enabled.', 5),
('spec-step-26-c1-6', 'step-26-choice-1', 'Rate limiting on auth endpoints and clean Zod validation across frontend & backend.', 6),
('spec-step-26-c2-1', 'step-26-choice-2', 'Access + refresh token rotation (or Redis-backed sessions) stored safely in `HttpOnly` cookies.', 1),
('spec-step-26-c2-2', 'step-26-choice-2', 'Full RBAC (member/editor/admin) enforced in Express middleware and reflected in UI.', 2),
('spec-step-26-c2-3', 'step-26-choice-2', 'Signed direct image uploads via Cloudinary/S3 with strict MIME/size validation.', 3),
('spec-step-26-c2-4', 'step-26-choice-2', 'Redis cache-aside layer speeding up hot reads with explicit invalidation on mutations.', 4),
('spec-step-26-c2-5', 'step-26-choice-2', 'OWASP hardening: parameterized/sanitized queries, CSP/helmet headers, and rate limiting.', 5),
('spec-step-26-c2-6', 'step-26-choice-2', 'Real-time comment/notification feed via SSE or Socket.io.', 6),
('spec-step-26-c3-1', 'step-26-choice-3', 'Socket.io multi-room chat/notifications scaled cleanly with Redis pub/sub adapter.', 1),
('spec-step-26-c3-2', 'step-26-choice-3', 'Full auth/RBAC with OAuth login option, token revocation, and brute-force lockout.', 2),
('spec-step-26-c3-3', 'step-26-choice-3', 'Idempotent payment/checkout webhook handler with HMAC verification and async email queue.', 3),
('spec-step-26-c3-4', 'step-26-choice-3', 'Secure media pipeline using signed cloud URLs and automatic orphan asset cleanup.', 4),
('spec-step-26-c3-5', 'step-26-choice-3', 'Redis sliding-window rate limiting and hot catalog/query caching with TTL tuning.', 5),
('spec-step-26-c3-6', 'step-26-choice-3', 'Comprehensive security checklist documented in README verifying OWASP defenses.', 6),
('spec-step-28-c1-1', 'step-28-choice-1', 'App Router nested layouts, dynamic post routes, `loading.tsx`, and `error.tsx` boundaries.', 1),
('spec-step-28-c1-2', 'step-28-choice-1', 'Static generation (`SSG`/`ISR`) with dynamic `generateMetadata`, Open Graph, and `sitemap.xml`.', 2),
('spec-step-28-c1-3', 'step-28-choice-1', 'Server Actions submitting validated comments with Zod and triggering revalidation.', 3),
('spec-step-28-c1-4', 'step-28-choice-1', 'Zero secrets exposed in client bundles (`NEXT_PUBLIC_` hygiene verified).', 4),
('spec-step-28-c1-5', 'step-28-choice-1', 'Optimized images and typography via `next/image` and `next/font`.', 5),
('spec-step-28-c1-6', 'step-28-choice-1', 'Responsive Tailwind CSS dark/light reading UI.', 6),
('spec-step-28-c2-1', 'step-28-choice-2', 'Server Components fetching initial data with fine-grained `Suspense` streaming skeletons.', 1),
('spec-step-28-c2-2', 'step-28-choice-2', 'Protected admin moderation panel enforced server-side via role checks.', 2),
('spec-step-28-c2-3', 'step-28-choice-2', 'Zod-validated `route.ts` handlers with rate limiting and consistent error envelopes.', 3),
('spec-step-28-c2-4', 'step-28-choice-2', 'Optimistic upvote toggles rolling back cleanly on API failure.', 4),
('spec-step-28-c2-5', 'step-28-choice-2', 'Full database persistence using MongoDB or PostgreSQL with clean indexing.', 5),
('spec-step-28-c2-6', 'step-28-choice-2', 'Accessible keyboard navigation and mobile-friendly Tailwind layout.', 6),
('spec-step-28-c3-1', 'step-28-choice-3', 'Workspace/organization scoping enforced strictly on every server query and mutation.', 1),
('spec-step-28-c3-2', 'step-28-choice-3', 'RBAC matrix (owner/admin/member) verified inside both Server Actions and Route Handlers.', 2),
('spec-step-28-c3-3', 'step-28-choice-3', 'Streaming RSC dashboards combining fast shell rendering with cached dynamic analytics.', 3),
('spec-step-28-c3-4', 'step-28-choice-3', 'Proxy/middleware auth routing plus per-tenant metadata and billing/webhook route handler.', 4),
('spec-step-28-c3-5', 'step-28-choice-3', 'Strict TypeScript end-to-end with zero unsafe client-to-server data leaks.', 5),
('spec-step-28-c3-6', 'step-28-choice-3', 'Verified production `next build` with clean bundle and Core Web Vitals report.', 6),
('spec-step-31-c1-1', 'step-31-choice-1', 'Full-stack Next.js/React + Express app deployed live over HTTPS with custom env config.', 1),
('spec-step-31-c1-2', 'step-31-choice-1', 'Indexed MongoDB or PostgreSQL persistence with clean auth/RBAC and input validation.', 2),
('spec-step-31-c1-3', 'step-31-choice-1', 'Multi-stage `Dockerfile` and working `docker-compose.yml` for one-command local startup.', 3),
('spec-step-31-c1-4', 'step-31-choice-1', 'GitHub Actions CI running lint, typecheck, unit, and Supertest integration tests.', 4),
('spec-step-31-c1-5', 'step-31-choice-1', 'Structured JSON logging, `/api/health` readiness check, and error-tracking integration.', 5),
('spec-step-31-c1-6', 'step-31-choice-1', 'README including architecture diagram, API overview, and trade-off notes.', 6),
('spec-step-31-c2-1', 'step-31-choice-2', 'End-to-end TypeScript, Tailwind, React/Next.js, Express, DB, and Redis architecture.', 1),
('spec-step-31-c2-2', 'step-31-choice-2', 'Secure Auth/RBAC, rate limiting, signed media uploads, and real-time updates.', 2),
('spec-step-31-c2-3', 'step-31-choice-2', 'Automated unit, Supertest integration, and Playwright E2E smoke tests in CI/CD.', 3),
('spec-step-31-c2-4', 'step-31-choice-2', 'Multi-container Docker Compose running app, DB, and Redis with health checks and non-root user.', 4),
('spec-step-31-c2-5', 'step-31-choice-2', 'Structured logging, error alerting (Sentry), and zero-downtime deployment pipeline.', 5),
('spec-step-31-c2-6', 'step-31-choice-2', 'Complete System Design section covering scaling bottlenecks, caching, and indexing.', 6),
('spec-step-31-c3-1', 'step-31-choice-3', 'Full production architecture uniting MERN/Next.js, strict TypeScript, Tailwind, DB, and Redis.', 1),
('spec-step-31-c3-2', 'step-31-choice-3', 'Idempotent checkout/payment webhooks, atomic inventory safety, and async background jobs.', 2),
('spec-step-31-c3-3', 'step-31-choice-3', 'Multi-layer caching (CDN + Redis) with documented invalidation and rate-limiting strategy.', 3),
('spec-step-31-c3-4', 'step-31-choice-3', 'Comprehensive test suite (unit + integration + Playwright E2E) gated via GitHub Actions.', 4),
('spec-step-31-c3-5', 'step-31-choice-3', 'Hardened multi-stage Docker Compose deployment with non-root users, health probes, and observability.', 5),
('spec-step-31-c3-6', 'step-31-choice-3', 'Full System Design case-study README with capacity estimates, DB schema, and scaling diagram.', 6);

COMMIT;
