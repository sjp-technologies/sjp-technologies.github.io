# MediSondhan D1 → Turso data cutover runbook

Status: prepared, not executed. No production database has been exported, imported, modified, or switched.

## Confirmed source baseline

- Latest successful Production deployment: workflow run `47055287767`, commit `62067e38`, 2026-12-03 07:06 UTC.
- Wrangler output in that run: `No migrations to apply!`.
- Therefore the last successfully deployed migration baseline is through `0081_index_verified_diagnostic_tests.sql`.
- `0082_import_chattogram_diagnostic_candidates.sql` was added later and its next Production run stopped at the migration step with Cloudflare D1 Error 7500 (daily row-read limit). Treat 0082 as pending, not live.
- CI run `47140298429` reproduced 81 migrations through 0081 on an isolated SQLite database, then applied 0082 separately and verified exactly 17 `pending_review` facility records plus 17 search-index rows. All integrity and foreign-key checks passed. The local SQLite-to-Turso importer also passed tests for foreign keys, generated columns, indexes, views, triggers, autoincrement sequence preservation, and refusing non-empty targets. These are in-memory/local tests; a remote Turso import has not yet been performed.

## Critical maintenance warning

Cloudflare documents that a D1 export can make the source database unavailable while the export is running. The export must be scheduled for a quiet maintenance window, after confirming the free-tier quota has reset. Do not run repeated SELECTs as a workaround for the quota error.

Official export references:
- Wrangler D1 export command: https://developers.cloudflare.com/d1/wrangler-commands/
- D1 import/export guide: https://developers.cloudflare.com/d1/best-practices/import-export-data/
- D1 export API notes that the database may be unavailable while export is in progress: https://developers.cloudflare.com/api/resources/d1/subresources/database/methods/export/

## Phase A — create a private source backup

1. Confirm current Production D1 database is still `medisondhan-prod` (ID recorded in the runbook) and confirm the most recent successful migration baseline.
2. In a controlled maintenance window, use Wrangler `d1 export` to export the full remote database schema and data to a private temporary file. Never write the dump to a public GitHub repository or workflow log.
3. Encrypt the dump immediately with a user-controlled secret before storing or transferring it. Keep the unencrypted copy only in the ephemeral runner while validation is in progress.
4. Record SHA-256 checksum, export timestamp, source database ID, file size, and the successful export bookmark/time.
5. Verify the export file is complete and non-empty. Inspect its header/footer and SQL transaction structure before import.
6. Restore the export to a disposable local SQLite database. Run `PRAGMA integrity_check`, `PRAGMA foreign_key_check`, enumerate all user tables/indexes, and record exact row counts by table and verification status.
7. Compare the restored schema to the live Production diagnostics baseline. A successful export alone is not accepted until this restore drill passes.

## Phase B — back up both Durable Object namespaces

The old Worker has two independent Durable Object IDs:
- `global-visitor-store` — main SJP website visitor metrics, CMS/config, downloads, audit and login rate limiting.
- `medisondhan-visitor-store` — MediSondhan visitor IDs, daily visits and online activity.

The existing `/admin/backup` only exports the global store. A protected `/admin/medisondhan-backup` route has been implemented and tested on the migration branch, but it is not yet live on the old Cloudflare Worker. Deploy that additive route separately (without running the production migration/import workflow), then export both namespaces and validate each backup using dry-run and restore into isolated Turso storage. Do not cut over if either namespace is missing.

## Phase C — restore into isolated Turso development database

1. Create a separate Turso development database; do not use a production database token in tests.
2. Confirm the database is within the Turso Free storage and request budget; disable any paid overage/auto-billing options.
3. Import the restored local SQLite file into the isolated Turso database using `worker/scripts/import-sqlite-snapshot-to-turso.mjs`. It requires `TURSO_TARGET_ROLE=development`, refuses a non-empty target, creates schema first, streams rows in bounded batches within a write transaction, then creates indexes/views/triggers and checks row counts and foreign keys. It never drops or resets a target database.
4. Keep the live source schema/data baseline through 0081. Apply 0082 only after the D1 snapshot is restored and schema parity is confirmed. This adds 17 Chattogram facility candidates as `pending_review`; they must remain unpublished until separate verification.
5. Restore both VisitorStore namespace backups through the Turso-backed VisitorStore restore endpoint. Verify each namespace independently.

## Phase D — data and behaviour parity

Compare, at minimum:
- Table names, column names/types, indexes, uniqueness constraints and foreign keys.
- Exact row counts for every table, plus verified/pending/rejected counts for doctors, facilities, diagnostic tests and medicine brands.
- Medicine generic/brand catalogue counts and representative IDs.
- Search-index counts and deterministic search result IDs for Bengali, English and Banglish queries.
- Geography hierarchy and Chattogram mappings.
- Admin users/session records, verification queue and audit history.
- Both VisitorStore namespaces, daily visitor counts, CMS pages, announcements, download clicks and login-rate-limit behaviour.
- Public verified-only filtering: pending 0082 facility candidates must not become publicly visible.

Run the full existing production regression suite against the isolated Turso API, including admin login/SSO, verification, publishing, CMS, backup/restore, GA4 and search. Measure Netlify credits, Turso row reads/writes and API latency under expected and burst traffic. Require at least 30% Netlify Free credit headroom.

## Phase E — cutover and rollback

1. Keep GitHub Pages unchanged; only the API base URL will eventually change.
2. Keep the old Cloudflare Worker and D1 intact and serving traffic until the new API passes all gates.
3. Schedule a brief write freeze for the final source export/import so no admin updates are lost between snapshot and cutover.
4. Run final parity checks, then obtain explicit user approval before changing the frontend API URL.
5. After cutover, smoke-test search, admin login, visitor stats and CMS. Keep the old endpoint available for rollback.
6. If any critical check fails, revert the frontend API URL to the old Worker. Do not delete or reset the source D1.

## Stop conditions

- D1 export is blocked by quota or cannot be completed safely.
- Either Durable Object namespace cannot be exported and restored.
- Source schema/counts differ from target without a documented explanation.
- Any pending record becomes public, or any verified record disappears.
- Turso Free storage/row limits or Netlify Free credits are insufficient with 30% headroom.
- A provider asks to enable a paid plan, payment method, automatic top-up or overage.
- Any credential or personal/provider data would need to be placed in a public repository.

Any stop condition means no Production cutover. The old service stays active.