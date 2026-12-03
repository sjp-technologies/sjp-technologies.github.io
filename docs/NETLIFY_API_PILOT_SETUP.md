# MediSondhan independent API pilot — setup and safety

This directory is prepared for a private Netlify branch deployment only. It is not connected to the live website and contains no credentials.

## Host and routing
- Netlify Functions entry: `netlify/functions/api.mjs`
- Function route: `/*` (dedicated API-only Netlify site)
- Runtime: Node.js 22
- Database client: pinned `@libsql/client@0.18.0`
- Existing API route logic: reused from `worker/src/index.js`
- D1-compatible adapter: `worker/src/libsql-d1-adapter.js`
- Durable Object replacement: `worker/src/turso-visitor-store.js`
- Static MediSondhan website remains on GitHub Pages; no frontend API URL is changed in this branch.

## Required runtime environment variables

Set these in Netlify site configuration under runtime Functions scope. Use secret type for credentials:
- `TURSO_DATABASE_URL` — development database URL only for a branch deployment.
- `TURSO_AUTH_TOKEN` — development database token only.
- `ADMIN_PASSWORD` — central admin password, if the current API requires it.
- `MEDISONDHAN_ADMIN_PASSWORD` — MediSondhan admin password.
- `GA4_PROPERTY_ID` — analytics property ID.
- `GA4_SERVICE_ACCOUNT_JSON` — service-account JSON string; store as a secret, never in Git.

Do not configure production database credentials in a preview/branch deploy. Do not copy secrets into repository files, build logs, test fixtures, or client-side code.

## Free-plan safety
- Netlify Free has a hard cap of **300 credits/month** and no auto-recharge. When the limit is reached, projects pause until the next billing cycle.
- Meter rates: web requests 2 credits per 10,000 requests; bandwidth 20 credits/GB; Functions compute 10 credits/GB-hour; each production deploy 15 credits.
- Therefore 300 credits equals at most 1.5 million web requests only if compute, bandwidth and production deploys consume zero credits. Actual API capacity will be lower because Functions compute and response bandwidth also consume credits.
- Do not enable auto-recharge, paid add-ons, paid plan, or billing overage.
- Keep the first deploy private/branch-only; do not point a custom domain at it.
- A Netlify Free hard cap can pause the API and other projects on the same team when exhausted. Require at least 30% credit headroom after measured traffic before considering production. If the forecast cannot maintain this margin, do not use Netlify Free for production.

## Deployment acceptance checks
1. Build succeeds using Node.js 22 and `@libsql/client@0.18.0`.
2. `GET /health` returns the expected service health response.
3. Public search and every existing route preserve status codes, CORS, JSON shape and verified-only filters.
4. MediSondhan and global visitor stores remain namespace-isolated.
5. Admin origin checks, login token checks and rate limiting work.
6. No credentials or private data appear in deployed bundle or logs.
7. Usage dashboard confirms the hard Free cap and auto-recharge remains off.

Before any public cutover:
- Production data backup and restore drill must be complete.
- The separate MediSondhan VisitorStore must have a verified export path; the old `/admin/backup` only covers the global SJP store.
- D1 migration ledger must be reconciled against duplicate prefix 0056 and missing prefix 0047.
- Full search/admin/data parity and load tests must pass.
- The user must explicitly approve the public API URL switch.

## Local tests
CI runs isolated migration manifest/SQLite checks and adapter, VisitorStore and Netlify wrapper tests. Tests use in-memory SQLite and synthetic records only; they do not access production data.