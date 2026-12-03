# MediSondhan Production System Snapshot & Recovery Runbook

Snapshot date: 2026-12-03  
Status: Production search is reported working by the site owner. The production Worker deployment and API regression suite were last confirmed successful on 2026-12-03. Browser/UI behaviour was separately repaired in the public Pages repository; the site owner has now confirmed that search works.

> This document is an operational map, not a substitute for a tested off-site database backup. Never put secrets, API tokens, admin passwords, service-account private keys, or personal data dumps in this public repository.

## 1. Production topology

| Component | Production value |
|---|---|
| Public website | https://medisondhan.github.io/ |
| Website repository | medisondhan/medisondhan.github.io |
| Website branch | main |
| API / Cloudflare Worker | sjp-website-api |
| API base URL | https://sjp-website-api.shahjalalpramanik-bpl.workers.dev |
| Worker source repository | sjp-technologies/sjp-technologies.github.io |
| Worker production branch | production/medisondhan |
| Worker entry point | worker/src/index.js |
| Worker config | worker/wrangler.toml |
| Production D1 database | medisondhan-prod |
| Production D1 ID | 84035c0c-87bf-4f6f-802c-200d3b388c7f |
| Production D1 binding | MEDISONDHAN_DB (added by deployment workflow to generated config) |
| Durable Object | VISITOR_STORE / VisitorStore |
| Worker compatibility date | 2026-11-28 |
| GA4 property ID | 566065632 |

The source `worker/wrangler.toml` deliberately does not contain the production D1 binding. The production workflow creates a temporary `wrangler.production.toml` with the MEDISONDHAN_DB binding and production database ID. Do not add a second/duplicate binding to the source config.

## 2. Development isolation

- Development Worker branch: `feature/medisondhan-dev-worker`
- Development D1: `medisondhan-dev`
- Development D1 ID: `15f2d687-0633-4d81-8c71-ed282e390f3b`
- Development data and configuration must remain separate from production.
- Never point a development Worker at `medisondhan-prod`.

## 3. Deployment pipeline

Production workflow:
`.github/workflows/deploy-medisondhan-production.yml` in `sjp-technologies/sjp-technologies.github.io`, branch `production/medisondhan`.

Trigger: push affecting `worker/**` or the production workflow, or manual workflow dispatch.

Main pipeline stages:
1. Checkout the approved production branch.
2. Validate Worker JavaScript syntax and expected Wrangler baseline.
3. Resolve the existing `medisondhan-prod` D1 by name (create only if absent).
4. Build isolated production migrations and a temporary Wrangler config.
5. Apply ordered SQL migrations to the remote production D1.
6. Import the curated medicine catalogues using the repository's import scripts.
7. Deploy the Worker.
8. Run production API, schema, geography, medicine, doctor, diagnostic and search regression checks.

The workflow requires GitHub Actions secrets for Cloudflare credentials. Secret names are referenced by the workflow; values must never be copied into documentation, commits, chat, or logs.

Important: review the workflow diff before editing it. It performs remote migrations and catalogue imports as well as Worker deployment. Do not casually dispatch it to test a code change.

## 4. Database and migration rules

- D1 schema/data evolution is represented by ordered SQL files under `worker/migrations/`.
- The production workflow excludes only the development-only `0002_development_seed_records.sql` when building its production migration set; the rest of the migration files are copied in sorted order.
- Diagnostic search-index repair: `0081_index_verified_diagnostic_tests.sql` adds eight verified diagnostic tests to the unified search index with Bengali, English and Banglish aliases.
- Production D1 is authoritative. Never drop, recreate, reset, or overwrite it to solve an application bug.
- Never edit an already-applied migration to change production history. Add a new forward-only migration.
- Before a migration: inspect the target table, migration history, constraints, and whether the operation is idempotent. Prefer guarded INSERT/UPSERT and explicit verification.
- After a migration: run schema diagnostics and focused data/search checks.
- Do not seed unverified medical records as public/verified.

## 5. API routes and runtime behaviour

The Worker entry point is `worker/src/index.js`. It includes:
- `GET /health`: lightweight Worker health check.
- `GET /health-platform/diagnostics`: read-only schema, data-inventory and search-index diagnostics.
- `GET /health-platform/search`: unified public search endpoint. The public site passes `q`, `type`, optional `facility_type`, and `limit`.
- Admin and verification routes are also implemented in this Worker; inspect the current source before operating them.

Search supports Bengali, English and Banglish aliases. Search matching uses SQLite `INSTR` substring checks for Unicode/Bengali safety. Do not reintroduce broad wildcard `LIKE` matching for user-supplied search strings: a prior production issue caused SQLite `LIKE or GLOB pattern too complex` (HTTP 502).

CORS currently permits public browser access with wildcard origin. Public search does not rely on cookie credentials. Admin endpoints must continue to enforce token/session validation; do not weaken authorization while changing CORS.

## 5A. VisitorStore backup and restore routes

- `GET /admin/medisondhan-backup`: separately exports the `medisondhan-visitor-store` Durable Object.
- `POST /admin/medisondhan-restore`: separately restores only `medisondhan-visitor-store`; requires the same Central Admin-signed `ADMIN_PASSWORD` bearer token and an allowed site Origin. This is distinct from `POST /admin/restore`, which targets only `global-visitor-store`.
- Both visitor-store restore endpoints accept the backup JSON payload; perform `dryRun: true` validation first and restore only into the intended namespace. Never test restore against Production data; use a disposable local/development store.

## 6. Public website and frontend

- Repository: `medisondhan/medisondhan.github.io`
- Branch: `main`
- Entry page: `index.html`
- Public page: https://medisondhan.github.io/
- The frontend calls the production Worker API base URL.
- The category search flow merges results from Bengali/English alias queries, then renders the merged `results` array.
- Keep `data` scoped to each individual fetch callback. Outside that callback use the merged `results` array, not the callback-local `data` object.

Recent frontend incident:
- Commit `5ead12f97bb1d392ab73ba7ba729e72426fa8ae3` fixed out-of-scope `data.results` / `data.count` references by using the merged `results` array.
- GitHub Pages workflow run `47058482052` was observed in progress at the time of the previous handoff; the site owner subsequently confirmed the search works. Re-check the current deployment history before relying on that run's final state.
- Earlier JavaScript parse issue was fixed in commit `8a77bf5118997b02aa4949bde51890b1ee2f6db5`.

## 7. Verified production checks recorded on 2026-12-03

Production Worker workflow run: `144076983406` — completed successfully.

Recorded PASS checks:
- Production Worker health.
- Production D1 schema diagnostics (14 tables).
- Bangladesh geography and Chattogram mapping.
- Verified-only emergency 999 search.
- Medicine generic inventory and Bengali/English/Banglish searches.
- Public search for key Paracetamol brand names.
- CMC doctor data checks.
- Eight diagnostic tests indexed and searchable in Bengali, English and Banglish (24 language/query checks).

Diagnostic test records:
- CBC (Complete Blood Count)
- FBS (Fasting Blood Glucose)
- RBS (Random Blood Glucose)
- HbA1c (Hemoglobin A1c)
- Lipid Profile
- Serum Creatinine
- LFT (Liver Function Test)
- Urine R/E

Diagnostic indexing migration: `0081_index_verified_diagnostic_tests.sql`.

Search engine repair:
- Commit `62067e38a51e32d6ce5a94b6b4a7774e5cce69bc` replaced risky wildcard matching with `INSTR` matching for Unicode-safe searches.
- Production workflow tests confirmed all eight diagnostic tests across the three language forms.

## 8. Incident response / fast recovery checklist

When search or API fails:

1. **Do not immediately edit code or database.** Capture the exact query, category, browser error, HTTP status and timestamp.
2. Check `GET /health`.
3. Check `GET /health-platform/diagnostics`; inspect missing tables, inventory and index counts.
4. Call `GET /health-platform/search?q=<encoded-term>&type=<category>&limit=20` directly for the failing term. Compare API output with browser output.
5. If API works but browser fails, inspect frontend console/network and the current `index.html`; do not modify D1.
6. If API fails, inspect Worker logs and the most recent production workflow run before changing Worker code.
7. For a code-only fix, use the production branch, run `node --check worker/src/index.js`, inspect the diff, deploy through the existing workflow, then verify all categories.
8. For a data/index issue, inspect migration history and exact rows first; create a new idempotent migration. Do not edit historical migrations.
9. After any fix, run all-category smoke checks, not only the category that originally failed.
10. Record the incident, root cause, changed files, commit SHA, workflow run, checks and remaining risks in this runbook or a dated incident note.

Minimum category regression matrix:
- medicine (generic and brand)
- doctor
- facility / hospital / clinic
- diagnostic_center (facility subtype)
- diagnostic_test
- health_article
- emergency_service

For each category, test at least one English query, one Bengali query and one Banglish query where aliases exist. Confirm both API JSON and actual browser rendering.

## 9. Restore and backup cautions

GitHub preserves source history and migration scripts, but that alone is **not** a backup of live D1 records.

A proper D1 recovery plan needs a separate, access-controlled database export or Cloudflare-supported backup/PITR arrangement. Do not place a raw production SQL dump in this public repository because it may contain personal, administrative, or unpublished health-provider data. Store any database backup only in a private, encrypted, access-controlled destination; verify that restoration works in a separate temporary database before treating it as recoverable.

Before any production restore:
- confirm the target database ID and environment;
- preserve a fresh pre-restore export;
- restore to a temporary database first;
- verify schema, row counts, indexes and search;
- obtain explicit owner approval before touching production.

## 10. Change-control rules

- Production branch: `production/medisondhan`; public website branch: `main`.
- Never mix dev and production credentials or database IDs.
- Never commit secrets or raw production personal data.
- Never delete or replace production data without explicit approval.
- Prefer small, reviewable commits and preserve previous working commits.
- A successful deployment is not proof that the website UI works; test API and browser separately.
- Report only verified outcomes. Record what remains untested.
- Keep this snapshot current whenever routes, bindings, workflow stages, database identity, or recovery procedures change.

## 11. Key source files

- `worker/src/index.js` — Worker API and route logic.
- `worker/wrangler.toml` — Worker name, entry point, compatibility date, Durable Object binding.
- `worker/migrations/*.sql` — ordered schema and data migrations.
- `.github/workflows/deploy-medisondhan-production.yml` — production deploy, migrations, imports and smoke tests.
- `worker/scripts/import_*.py` — catalogue import pipelines.
- `medisondhan/medisondhan.github.io:index.html` — public search UI and frontend rendering.

---
This file is an evolving production runbook. It intentionally contains infrastructure identifiers and operational instructions, but no credentials or user-data export.
