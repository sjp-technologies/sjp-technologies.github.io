# MediSondhan: Turso + independent API migration plan

Date: 2026-12-03
Status: Planning branch only. No production resource, database, secret, DNS, or deployment has been changed.

## Decision

Prepare a staged move from Cloudflare D1 to Turso (libSQL), with Netlify Functions Free as the first independent API-hosting candidate for a measured pilot. Do not migrate production until every gate below passes.

Why this route:
- Turso currently advertises a $0 Free plan with 5 GB storage, 500 million rows read/month, 10 million rows written/month, 3 GB monthly sync, and 100 databases. Confirm current limits and overage/billing controls at account setup; free quotas are not unlimited.
- Netlify Functions Free currently uses a 300-credit monthly hard cap with no auto-recharge; compute, bandwidth, requests and production deploys all consume credits. This strict cap can stop service, so a measured budget with at least 30% headroom is mandatory.
- Vercel Hobby is explicitly aimed at personal/non-commercial use; it is not selected for this public service.
- Cloudflare D1's free-tier daily row-read/write enforcement is the immediate operational blocker. Cloudflare Workers also has a 100,000 requests/day Free limit, so merely changing D1 would not remove every Cloudflare limit.

Official references:
- Turso pricing: https://turso.tech/pricing
- Netlify pricing: https://www.netlify.com/pricing/
- Netlify credit metering: https://docs.netlify.com/manage/accounts-and-billing/billing/billing-for-credit-based-plans/how-credits-work/
- Vercel Hobby acceptable-use scope: https://vercel.com/docs/plans/hobby
- Deno Deploy sunset notice: https://docs.deno.com/deploy/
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
- Rebuild the API entry point for Netlify Functions (or another verified free host) without depending on Cloudflare Worker bindings, Durable Objects, or Cloudflare-only APIs.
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

- [x] Checkpoint 0 — Architecture inventory and quota review.
- [x] Checkpoint 1 — Inspect API routes, storage responsibilities and migration directory; endpoint/table map and migration-order risks documented. Checksum manifest generator added; production history reconciled: 0047 was removed and neutralized by 0049, 0056 duplicates were accepted by Wrangler, and live migration baseline is through 0081 with 0082 pending.
- [x] Checkpoint 2 — Build D1-compatible libSQL adapter and test it. CI passed 9/9 tests, including a real in-memory libSQL integration test and atomic batch rollback. CI also executes all 82 production-candidate migrations against isolated SQLite.
- [x] Checkpoint 3 — Build and CI-bundle a Netlify Functions API wrapper using the existing Worker routes, Turso D1 adapter and namespaced VisitorStore. CI passed 23/23 tests and the Netlify API bundle check, including a protected MediSondhan VisitorStore backup route. This is still an in-memory/synthetic test; remote Turso connectivity, secrets and credit usage remain untested.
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

## First technical deliverables — completed

- Route-to-storage map created in `docs/MEDISONDHAN_ROUTE_STORAGE_INVENTORY.md`.
- Migration directory audit created in `docs/MEDISONDHAN_MIGRATION_DIRECTORY_AUDIT.md`.
- D1-shaped libSQL adapter created at `worker/src/libsql-d1-adapter.js` with mock and real-client tests.
- Isolated SQLite migration-sequence test created at `worker/scripts/test-migration-sequence.py`.
- CI run 47135950746 passed: 82 production-candidate migrations executed on a fresh in-memory SQLite database; 12 tables and 24 explicit indexes; integrity and foreign-key checks passed; 9/9 adapter tests passed.

A detailed export/restore and cutover runbook is now in `docs/MEDISONDHAN_D1_TO_TURSO_DATA_CUTOVER.md`. CI run 47140298429 validated the 81-migration live baseline through 0081 and pending 0082 (17 pending-only candidates), passed 23/23 adapter/visitor/importer/detail/API tests, bundled the Netlify API, and syntax-validated both deployment workflows. The SQLite snapshot importer was tested with generated columns, foreign keys, indexes, views, triggers and sequence preservation; remote Turso credentials/import are still untested.

Important remaining blockers: (1) current `/admin/backup` exports the global SJP VisitorStore only, not the separate MediSondhan VisitorStore. A protected `/admin/medisondhan-backup` export route is now staged and tested on the migration branch, but it must still be deployed additively to the old Worker and the real backup downloaded and restore-tested before migration; (2) historical migration anomalies have now been reconciled from Git history and production logs: 0047 was deliberately removed and its data safely deleted by 0049; both 0056 migrations are recognized as applied by Wrangler. Production's last successful migration baseline is through 0081, while 0082 is pending; (3) remote Turso database, Netlify account deployment, secure secrets, live quota usage and end-to-end public search/admin parity have not yet been tested. In-memory SQLite success is syntax/order validation, not production parity. The deployment flow is also being separated: source-code-only Worker changes deploy without D1 migration/import steps, while schema/data and catalogue changes continue through the full migration workflow. A frontend audit also found that `index.html`, `record.html` and the Android WebView host allowlist hard-code the old API host; they will be switched together only after approval. It also found that `record.html` calls a detail endpoint missing from the current Worker; a verified-only implementation is staged and tested in the migration branch. No production resource or data has been changed. The staged backup and detail routes are not yet live.


## Hosting decision update (2026-12-03)

**Do not use Deno Deploy for this migration.** Current official Deno documentation states Deno Deploy will be sunset in April 2027. It is not a sensible long-lived production target. Reference: https://docs.deno.com/deploy/.

**First independent-host candidate: Netlify Functions Free, subject to a strict pilot.** The current Free plan is $0/month, has a hard limit of 300 credits/month and no auto-recharge; when the limit is reached, usage stops rather than generating a bill. Current meter rates: 15 credits per production deploy, 10 credits per GB-hour of function compute, 20 credits per GB of bandwidth, and 2 credits per 10,000 web requests. Default Netlify Function memory is 1 GB, so compute consumption must be measured. References: https://www.netlify.com/pricing/ and https://docs.netlify.com/manage/accounts-and-billing/billing/billing-for-credit-based-plans/how-credits-work/.

Netlify is a pilot candidate, not automatic production approval. A hard 300-credit cap could stop API calls until the next cycle, so model and measure expected search/admin traffic first. Keep auto-recharge disabled. Require at least 30% credit headroom; if the workload cannot fit, do not cut over or enable billing.

Vercel Hobby is not selected because its official policy describes it as personal/non-commercial use, while MediSondhan is a public service project: https://vercel.com/docs/plans/hobby.

Turso remains the database candidate. Its official Free plan currently lists $0/month without a credit card, 5 GB storage, 500 million monthly rows read, 10 million monthly rows written and 3 GB monthly sync. Verify overage settings before use: https://turso.tech/pricing.

### Updated hosting gates
- [ ] Netlify Free account terms and 300-credit hard cap verified at setup; no auto-recharge/payment activation.
- [ ] Calculate realistic request, compute and bandwidth budget from measured MediSondhan traffic; retain at least 30% free-credit headroom.
- [ ] Prove API cold starts, function timeouts, CORS, secrets and Turso HTTP access in a private/branch deployment.
- [ ] If the Free budget or reliability is inadequate, do not cut over; compare other free hosting options.
