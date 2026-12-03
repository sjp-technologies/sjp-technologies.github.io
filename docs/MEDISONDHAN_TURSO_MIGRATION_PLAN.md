# MediSondhan: Turso + independent API migration plan

Date: 2026-12-03
Status: Planning branch only. No production resource, database, secret, DNS, or deployment has been changed.

## Decision

Prepare a staged move from Cloudflare D1 to Turso (libSQL), with Deno Deploy as the first free API-hosting candidate. Do not migrate production until every gate below passes.

Why this route:
- Turso currently advertises a $0 Free plan with 5 GB storage, 500 million rows read/month, 10 million rows written/month, 3 GB monthly sync, and 100 databases. Confirm current limits and overage/billing controls at account setup; free quotas are not unlimited.
- Deno Deploy currently advertises a $0 Free plan with 1 million inbound requests/month, 20 GiB egress, 10 active CPU hours and 150 GiB-hours memory. Its documentation says the public beta has no uptime guarantee. Therefore it is a candidate for a controlled pilot, not a promise of uninterrupted production service.
- Vercel Hobby is explicitly aimed at personal projects; it is not the preferred host for a public health-information service. Netlify's credit-based Free plan needs a separate workload/credit calculation.
- Cloudflare D1's free-tier daily row-read/write enforcement is the immediate operational blocker. Cloudflare Workers also has a 100,000 requests/day Free limit, so merely changing D1 would not remove every Cloudflare limit.

Official references:
- Turso pricing: https://turso.tech/pricing
- Deno Deploy pricing: https://deno.com/deploy/pricing
- Deno Deploy pricing/limits: https://docs.deno.com/deploy/pricing_and_limits/
- Deno Deploy beta reliability note: https://docs.deno.com/deploy/pricing_and_limits/
- Cloudflare D1 free-tier enforcement: https://developers.cloudflare.com/changelog/post/2026-09-01-d1-free-tier-limit-enforcement/
- Cloudflare Workers limits: https://developers.cloudflare.com/workers/platform/limits/

## Current production baseline (do not alter during preparation)

- Public website: https://medisondhan.github.io/
- Website repo/branch: medisondhan/medisondhan.github.io, main
- API: https://sjp-website-api.shahjalalpramanik-bpl.workers.dev
- API repo/branch: sjp-technologies/sjp-technologies.github.io, production/medisondhan
- API source: worker/src/index.js
- Current database: Cloudflare D1 medisondhan-prod
- Current secondary state store: Durable Object VISITOR_STORE / VisitorStore
- Development branch/database must remain isolated from production.
- Production search has previously passed 24 diagnostic-language checks and the user confirmed the website search works.
- Production D1 migration workflow most recently stopped on Cloudflare Error 7500 (daily D1 free-tier row-read quota). Do not blindly rerun it.

## Scope inventory: components that must move together

### A. Main relational database (D1 -> Turso)
The Worker currently uses D1-style calls throughout the API: prepare/bind/first/all/run/batch and SQLite schema/migration operations. Turso is SQLite/libSQL compatible, but its client API is not a drop-in D1 binding. Build and test a small compatibility adapter first; avoid a risky mass rewrite of business logic.

Required coverage:
- public unified search and verified-only filtering
- doctors, facilities, diagnostic centres/tests, medicines/brands, articles, emergency services and Bangladesh geography
- search index and Bengali/English/Banglish aliases
- admin authentication/SSO sessions and verification controls
- verification queues, approve/reject/publish flows
- medicine catalogue import/upsert workflows
- audit and administrative reporting
- schema diagnostics and health endpoints

### B. Durable Object (VISITOR_STORE) replacement
The existing Durable Object owns more than visitor counts. It also stores:
- visitors, daily visits, heartbeats and online counts
- download-button click metrics
- admin login rate-limit attempts
- audit events and audit history
- announcement/site configuration
- homepage content and page CMS
- website backup/export and restore

All of these functions and their existing data formats must be mapped. Use relational Turso tables with transactions and uniqueness constraints for durable records. Evaluate Deno KV only for ephemeral coordination/rate limiting if required; do not split durable state across stores without a clear recovery plan. Preserve Bangladesh timezone behaviour and current API response shapes.

### C. Runtime and deployment
- Rebuild the API entry point for Deno Deploy (or another verified free host) without depending on Cloudflare Worker bindings, Durable Objects, or Cloudflare-only APIs.
- Keep static website hosting on GitHub Pages initially; change only its API base URL after the replacement API passes all tests.
- Keep GA4 reporting and secrets in server-side environment variables. Never put secrets in frontend code or public repository files.
- Do not change public DNS or the current API endpoint during the pilot.

## Mandatory safety gates

1. **Freeze and inventory:** record current production migration history, schema, table counts, index counts, key catalogue counts and all route contracts. Confirm the last failed deployment's actual applied migration state before any retry.
2. **Backup:** create a fresh, private, encrypted export of production D1 and the Durable Object state. Validate the export format and row counts. Never commit personal, admin, visitor or unpublished health-provider data to a public repository.
3. **Restore drill:** restore those exports into isolated temporary databases and prove that schema, row counts, indexes, search results and CMS/config state match. A backup is not accepted until restore is tested.
4. **Compatibility adapter:** implement and unit-test the D1-shaped adapter against local SQLite/libSQL fixtures. Test nulls, booleans, numeric values, batches, transactions, uniqueness conflicts, pagination and errors.
5. **Schema conversion:** generate an ordered, repeatable Turso schema setup from the existing migration history. Do not edit applied historical migration files. Keep data import idempotent and checkpointed.
6. **Development-only pilot:** create separate Turso development database and Deno development deployment. Never point a development service at production data.
7. **Full data parity:** compare source and target counts by table and verification status; compare critical records and deterministic search result IDs. No public result may become visible unless its existing verified/published status says so.
8. **Regression suite:** all categories (medicine generic/brand, doctor, facility/hospital/clinic, diagnostic centre, diagnostic test, health article, emergency service) must pass English, Bengali and Banglish search tests where aliases exist. Also test admin login/SSO, rate limits, queue review, publishing, CMS, announcements, backup dry-run/restore, stats, online visitors, download reports and GA4.
9. **Load and quota test:** estimate reads/writes per search and per admin operation; simulate expected normal and burst traffic. Add request throttling, query limits, indexes, cache where safe, and quota alerts. Do not claim quotas are unlimited.
10. **Security review:** verify admin password/session handling, token expiry, CORS/origin restrictions for privileged routes, input validation, rate limiting, secret storage, and no sensitive data in logs.
11. **Cutover rehearsal:** document exact steps to switch the frontend API URL, health checks, smoke tests, and rollback. Keep old Worker + D1 untouched and recoverable.
12. **Explicit production approval:** only after the user sees the test report and approves the cutover may production data be copied and the public site switched.

## Implementation order (small, reversible checkpoints)

- Checkpoint 0 — Architecture inventory and quota review. (This document)
- Checkpoint 1 — Inspect all D1 call patterns, Durable Object routes/state, migrations, import scripts and frontend API references; produce an endpoint/table map.
- Checkpoint 2 — Create local adapter prototype and tests; no external account needed.
- Checkpoint 3 — Prove Deno Deploy can run the selected Turso HTTP/libSQL client and secure environment variables. Measure cold start and query latency.
- Checkpoint 4 — Create isolated development Turso database and Deno deployment only when required credentials are available.
- Checkpoint 5 — Port the API behind a compatibility layer and run regression tests against synthetic/development data.
- Checkpoint 6 — Port VisitorStore state and test backup/restore and concurrency.
- Checkpoint 7 — Run full parity, security, performance and quota checks; publish a detailed pass/fail report.
- Checkpoint 8 — Backup and restore rehearsal with production export, still without public cutover.
- Checkpoint 9 — Obtain explicit approval, then controlled cutover with rollback window.

## Non-negotiable rules

- Free-only for this project at this stage. Do not enable a paid plan, automatic top-up, billing overage, or paid add-on.
- Never run a destructive command against production.
- Never use production credentials in development or expose secrets in GitHub.
- Never run the existing production deploy workflow just to test code; it applies migrations, imports catalogue data and deploys the live Worker.
- Never change the public website API URL until the replacement passes all gates and the user explicitly approves.
- If any free-tier provider requires a payment method or can incur automatic charges, stop and report before enabling it.
- If Deno Deploy's beta reliability is unacceptable after pilot testing, compare another genuinely free host before cutover; do not silently choose a paid plan.

## First technical deliverable

Produce a complete route-to-storage map and a local D1-compatibility adapter test suite. This is the safest first coding step and avoids moving live data or changing the public service prematurely.
