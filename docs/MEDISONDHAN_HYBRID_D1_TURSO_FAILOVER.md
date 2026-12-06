# MediSondhan Hybrid D1 + Turso Failover

Status: isolated live Staging failover/recovery passed and the hybrid Worker was deployed to Production on 2026-12-06 using the code-only release workflow.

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
- [x] Implement the durable Durable Object write journal, ordered claims/leases, idempotent DB apply markers, bidirectional replay, retry, and D1/Turso mode control. CI failure-injection tests pass; live staging remains a separate gate.
- [x] Upgrade and execute the snapshot importer against the exact Production Turso target; all 13 tables, 3,602 rows, 24 indexes, per-table SHA-256 checksums, and foreign-key checks verified.
- [x] Reconcile table counts, row checksums, foreign keys, and indexes. Snapshot contains 0 views and 0 triggers; foreign-key errors: 0. Live API validation remains part of staging.
- [x] Add five-minute scheduled retry/reconciliation, D1 read+write recovery probes, and a requirement that both journal backlogs reach zero before D1 becomes primary again.
- [x] Run CI failure-injection tests for D1 read/write quota, Turso unavailable/retry, duplicate idempotency, atomic multi-statement batches, and recovery replay. Live Cloudflare/Turso staging failure tests remain pending.
- [x] Deploy a separate Staging Worker with isolated Cloudflare D1, Turso database, and Durable Object namespace.
- [x] Seed both staging databases from the immutable 13-table / 3,602-row Production snapshot and verify the imported Turso table checksums.
- [x] Inject a staging-only D1 Error 7500 write failure; verify the journal moved writes to Turso and retained the pending D1 replay.
- [x] Restore D1, replay the journal, verify the probe row in both live databases, and confirm both journal backlogs returned to zero with D1 primary restored.
- [x] Deploy the hybrid Worker to Production using the code-only workflow; no D1 migrations or catalogue imports ran as part of the cutover.

## Worker mutation audit (2026-12-06)

A source audit of `worker/src/index.js` found 36 direct D1 `prepare()`/`batch()` call sites. They are not all writes: most are reads. The mutation paths now pass through the durable journal adapter. Multi-step business/audit writes are batched atomically where the handler has both statements:

- DGDA registry staging: idempotent upserts and the corresponding audit row are now one journaled batch.
- MediSondhan SSO session creation: table creation, expiry cleanup, and idempotent session upsert are now one journaled batch.
- Verification access: lazy `admin_settings` table creation is journaled; setting upsert and audit row are one atomic journaled batch.
- Facility/doctor review: conditional status update and conditional audit insert are one atomic journaled batch.
- Lazy DDL: `medisondhan_sso_sessions` and `admin_settings` are created at runtime and therefore must be represented in the initial snapshot/schema migration, not left as untracked failover-time writes.

The Worker adapter durably appends every `.run()` and `.batch()` mutation before applying it. A per-database unique applied-event marker is committed in the same transaction as the business SQL, so a crash between database commit and journal acknowledgement is safe to replay. The identified multi-statement business/audit flows now use one batch. Read failover catches up Turso before serving data and fails closed rather than serving a stale replica.

The snapshot checksum implementation was also changed to page through rows ordered by all selected columns and stream length-prefixed canonical row encodings into SHA-256. This avoids holding every row and its encoded copy in memory. The test fixture now exercises one-row pages.

## Progress checkpoint (2026-12-06)

- Failover classifier and read-routing tests passed in GitHub Actions run `47568413512`.
- Snapshot importer was executed against the exact Turso Production database and verified per-table SHA-256 content, row counts, indexes, and foreign keys.
- The read adapter is not wired into the live Worker and is not deployed.
- Turso writes are intentionally blocked by the adapter after D1 failover until durable bidirectional synchronization is implemented and tested.

## Current deployment state

Production D1 remains untouched and is still the rollback source. The Production Turso database `medisondhan-prod` now contains the verified initial snapshot. The new Worker adapter and Durable Object are committed only to the isolated feature branch; no Production Worker deployment or traffic cutover has occurred. The existing `medisondhan-test` database was not changed.

## Snapshot export workflow checkpoint (2026-12-06)

- Added a GitHub Actions workflow `.github/workflows/medisondhan-production-d1-snapshot-export.yml` with both `workflow_dispatch` and a feature-branch push trigger. It resolves exactly one Cloudflare D1 database named `medisondhan-prod`, performs `wrangler d1 export --remote`, converts the SQL dump to SQLite, runs integrity and foreign-key checks, computes a SHA-256 file hash, records per-table row counts, and uploads a 14-day artifact.
- The workflow is read-only with respect to D1. It ran successfully as GitHub Actions run `47575637861` and produced artifact `15955538364`. The subsequent guarded import to the exact Turso Production database succeeded as run `47578212519`; `medisondhan-test` was not touched.
- Cloudflare documents that a D1 export blocks other database requests while it runs; dispatch this only during a quiet maintenance window. Official command reference: https://developers.cloudflare.com/d1/wrangler-commands/ and https://developers.cloudflare.com/d1/best-practices/import-export-data/.


## Verified Production snapshot and import (2026-12-06)

- D1 export workflow run: `47575637861`.
- Production D1 database: `medisondhan-prod`, UUID `84035c0c-87bf-4f6f-802c-200d3b388c7f`.
- Snapshot artifact ID: `15955538364`; SHA-256: `4d56d34a7e0641138b52b1ce273d6c93cdea1f585aeb25ffd5eef6567d08ce72`.
- Source snapshot: 13 tables / 3,602 rows; SQLite integrity `ok`; foreign-key check empty.
- Turso import workflow run: `47578212519`; exact target host was pinned to `medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io`. Importer refused non-empty targets; this target passed the empty-target guard.
- Import verification: 13 tables, 24 indexes, 0 views, 0 triggers, 3,602 rows, 0 foreign-key errors. All per-table SHA-256 checksums matched the source. `medisondhan-test` was not contacted or modified.
- The original `TURSO_DATABASE_URL` repository secret referenced the test endpoint; the import workflow therefore pins the Production URL directly in the workflow and uses the existing `TURSO_AUTH_TOKEN` secret. The token itself is never logged or committed.

## Durable Write Journal implementation checkpoint (2026-12-06)

- Added `MediSondhanWriteJournal` as a dedicated SQLite-backed Durable Object, separate from the existing visitor-store object.
- Journal events have unique IDs, monotonic sequence numbers, payload validation/size limits, per-target applied flags, retry counters, leases, and failure records.
- Every MediSondhan D1 `.run()` and `.batch()` call in the Worker now passes through `createHybridDatabase`. The event is durably appended before DB application. A unique `_medisondhan_applied_events` marker is applied in the same transaction as each event's SQL, protecting against a crash after DB commit but before journal acknowledgement.
- D1 remains primary. D1 read/write quota exhaustion (including Error 7500) and classified transient failures switch writes/reads to Turso. Turso read failover first drains the pending journal and fails closed if the replica is unavailable or stale.
- A five-minute scheduled task retries pending replication, probes D1 with an actual table read and write, and restores D1 primary only when both D1 and Turso journal backlogs are zero. Only fully synchronized events older than 30 days are eligible for pruning.
- DGDA import+audit, SSO session create/cleanup/upsert, verification setting+audit, and facility/doctor review+conditional audit now use atomic journal batches.
- Latest CI run `47580702840` passed the focused failover tests and Wrangler dry-run. It includes D1 read/write quota, Turso outage/retry, duplicate idempotency, atomic batch, and recovery replay coverage.

## Remaining release gate

The implementation is not live yet. Before merging PR #5 or deploying the Worker, it still requires a separate isolated Cloudflare/Turso staging environment and real runtime tests of the Durable Object, credentials, D1 quota failover, Turso outage, and recovery. The existing `medisondhan-test` database remains off-limits. Production cutover is intentionally blocked until that gate passes.


## Live isolated Staging proof (2026-12-06)

- GitHub Actions run: `47609553775` — **success**.
- Staging Worker: `sjp-website-api-medisondhan-staging` (separate Cloudflare Worker and Durable Object namespace).
- Staging D1: `medisondhan-staging` (UUID `1de79c5e-77b2-43bf-abf6-9be576339083`).
- Staging Turso: dedicated `medisondhan-staging` database, hostname pinned to the same AWS region as Production.
- Both staging databases seeded from the immutable Production snapshot: 13 tables, 3,602 rows. Turso import row counts and per-table SHA-256 checksums passed.
- Live fault injection returned D1 Error 7500 only inside the isolated staging Worker. Journal state after failover: `mode=turso-primary`, `pendingD1=1`, `pendingTurso=0`.
- D1 recovery replay completed. Final state: `mode=d1-primary`, `pendingD1=0`, `pendingTurso=0`; the unique probe row was independently verified in both live D1 and live Turso.
- Production D1 and Production Worker were not changed by the staging run. `medisondhan-test` was not targeted.
- The Production deployment workflow was adjusted so a Worker config/source change uses the code-only deployment path and does not accidentally launch the full catalogue/migration workflow.


## Production cutover completed (2026-12-06)

- PR #5 merged to `production/medisondhan` as commit `68d750c10d69f207dbb8f02ba5ea877cb044560f`.
- Production deployment workflow: [GitHub Actions run 47609842545](https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/47609842545) — **success**.
- Production Worker `sjp-website-api` deployed, version `5e7efaa8-9f3a-4cd0-949e-1450a89c3c80`.
- Runtime bindings confirmed: Production D1 `medisondhan-prod`, Durable Object `MediSondhanWriteJournal`, and the existing VisitorStore Durable Object.
- Production Turso auth secret was configured from the existing repository secret; the configured URL remains pinned to `medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io`.
- The deployment used the code-only workflow: no D1 migrations, no catalogue imports, and no Production D1 data rewrite were performed.
- Post-deployment live API checks passed, including Worker health and the existing verified medicine brand/detail/search checks.
- Production D1 remains intact as the rollback source. The isolated staging Worker and staging databases remain separate. `medisondhan-test` remains untouched.
