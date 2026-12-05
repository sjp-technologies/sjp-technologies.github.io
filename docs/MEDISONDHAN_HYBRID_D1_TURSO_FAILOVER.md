# MediSondhan Hybrid D1 + Turso Failover

Status: implementation in progress; this document is not a production cutover authorization.

## Goal

Keep the existing Cloudflare Worker and Production D1 database working as the normal path, while automatically routing MediSondhan database traffic to the existing Turso Production database when D1 returns a recognized daily-quota or availability error. New writes must remain recoverable and automatically reconciled; no operator reminder or manual copy should be required.

## Non-negotiable safety rules

- Do not change or delete the Production D1 database during implementation.
- Do not route Production traffic to Turso until a verified initial snapshot exists and the failover/reconciliation tests pass.
- Do not silently acknowledge a write unless at least one durable database has committed it.
- Do not claim the two databases are synchronized merely because both connections work.
- Do not treat arbitrary SQL errors, validation errors, authorization errors, or constraint violations as a failover signal.
- Preserve all existing IDs, foreign keys, indexes, triggers, and SQLite semantics.
- Keep Turso credentials in runtime secrets only; never commit tokens or include them in logs.

## Target request routing

1. Cloudflare Worker remains the API runtime.
2. D1 is the preferred read/write path while it is healthy and within quota.
3. A narrow error classifier recognizes D1 quota exhaustion (including Cloudflare D1 error 7500) and genuine transient database unavailability.
4. Once D1 is in a quota-exhausted state, the Worker routes eligible reads and writes to Turso without asking the user to intervene.
5. A health/recovery probe controls return to D1; do not switch back based on a single successful ping if reconciliation is pending.

## Consistency design required before enabling writes

A two-database system cannot safely dual-write arbitrary SQL and assume atomicity. D1 and Turso do not share a transaction. The implementation must therefore include a durable, idempotent change journal and a replay/reconciliation mechanism, with explicit event IDs and crash-safe checkpoints. It must cover both directions:
- D1-committed changes that have not reached Turso.
- Turso-committed changes made while D1 is quota-limited, which must be applied to D1 after recovery.

The journal/replay mechanism must handle inserts, updates, deletes, audit rows, batches, retries, and process termination between the two database commits. A failed replay must remain pending and retry automatically. Conflict policy must be deterministic and tested. If exact replay cannot be guaranteed for a SQL shape, that operation must not be advertised as failover-safe until it has an explicit handler.

## Implementation stages

- [x] Create an isolated feature branch from the current Production branch.
- [x] Audit the current Worker: it directly uses the D1 binding at many call sites; the existing libSQL compatibility adapter and snapshot importer are present only on a separate migration branch and are not wired into the Production Cloudflare Worker.
- [x] Add a narrow D1 quota/transient-error classifier and unit tests (CI passed).
- [x] Add a request-scoped D1-primary/Turso-read fallback adapter; tests confirm healthy D1 reads, quota-triggered Turso reads, and non-quota errors do not switch. Writes deliberately fail closed while synchronization is not ready.
- [ ] Implement the durable journal and bidirectional idempotent replay (not yet implemented; required before any Turso write failover).
- [x] Upgrade the snapshot importer to compare per-table SHA-256 checksums over canonicalized, order-independent row encodings after row-count checks. This is code-only; it has not been run against Production.
- [ ] Reconcile table counts, row checksums, foreign keys, indexes, triggers, and critical MediSondhan API responses.
- [ ] Add automated recovery probes and scheduled retry/reconciliation.
- [ ] Run failure-injection tests (D1 quota, Turso unavailable, partial dual-write, duplicate retry, replay interruption).
- [ ] Enable the adapter in a non-production test environment first.
- [ ] Enable Production only after every gate above passes; retain D1 as rollback source.

## Worker mutation audit (2026-12-06)

A source audit of `worker/src/index.js` found 36 direct D1 `prepare()`/`batch()` call sites. They are not all writes: most are reads. The current mutation paths that a durable journal must cover are:

- DGDA registry staging: batched idempotent upserts into `medicine_registry_staging`, followed by a separate audit-log insert.
- MediSondhan SSO session creation: lazy table creation, expiry cleanup delete, and session insert.
- Verification access: lazy `admin_settings` table creation, upsert, and separate audit-log insert.
- Facility/doctor review: conditional status update followed by a separate audit-log insert.
- Lazy DDL: `medisondhan_sso_sessions` and `admin_settings` are created at runtime and therefore must be represented in the initial snapshot/schema migration, not left as untracked failover-time writes.

Important consequence: current multi-step write flows are not atomic as a whole (for example, a record update can commit before its audit insert fails). The failover journal must make the business mutation and its journal event atomic on the active database, and replay the audit record consistently. A generic wrapper around arbitrary SQL is not sufficient. Until each listed path has an explicit transaction-aware handler and crash/retry tests, production write failover remains disabled.

The snapshot checksum implementation was also changed to page through rows ordered by all selected columns and stream length-prefixed canonical row encodings into SHA-256. This avoids holding every row and its encoded copy in memory. The test fixture now exercises one-row pages.

## Progress checkpoint (2026-12-06)

- Failover classifier and read-routing tests passed in GitHub Actions run `47568413512`.
- Snapshot importer now performs per-table SHA-256 content verification after import in addition to row counts; importer has not yet been executed against any Production database.
- The read adapter is not wired into the live Worker and is not deployed.
- Turso writes are intentionally blocked by the adapter after D1 failover until durable bidirectional synchronization is implemented and tested.

## Current deployment state

Production remains on the existing Cloudflare Worker + D1 binding. No Production Worker configuration, D1 data, or Turso Production data is changed by this branch.

## Snapshot export workflow checkpoint (2026-12-06)

- Added a manual-only GitHub Actions workflow `.github/workflows/medisondhan-production-d1-snapshot-export.yml` on the isolated feature branch. It resolves exactly one Cloudflare D1 database named `medisondhan-prod`, performs `wrangler d1 export --remote`, converts the SQL dump to a SQLite file, runs `PRAGMA integrity_check` and `PRAGMA foreign_key_check`, computes a SHA-256 file hash, records per-table row counts, and uploads a 14-day artifact.
- The workflow is read-only with respect to D1 and does not contact or write to Turso. It requires the existing `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` GitHub Actions secrets. It has not yet been dispatched, so no Production snapshot artifact exists yet.
- Cloudflare documents that a D1 export blocks other database requests while it runs; dispatch this only during a quiet maintenance window. Official command reference: https://developers.cloudflare.com/d1/wrangler-commands/ and https://developers.cloudflare.com/d1/best-practices/import-export-data/.
