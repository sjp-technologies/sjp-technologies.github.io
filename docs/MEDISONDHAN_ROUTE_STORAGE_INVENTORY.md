# MediSondhan route and storage inventory (migration checkpoint 1)

Date: 2026-12-03
Source inspected: `worker/src/index.js` on `production/medisondhan` at commit `1aae8a59a77d2b52e788c47527beae4bbf4330b4`.
This is a source-code inventory only; no runtime data was read or changed.

## Runtime bindings currently used

- `MEDISONDHAN_DB`: D1 relational database. Search, catalogues, provider records, admin accounts/sessions, verification queue, audit and diagnostics.
- `VISITOR_STORE`: Durable Object singleton `global-visitor-store`. Visitor tracking, online heartbeat, rate limiting, CMS/config, backup/restore, download clicks, audit events and admin statistics.
- `ADMIN_PASSWORD`, `MEDISONDHAN_ADMIN_PASSWORD`: server-side admin credential inputs; inspect exact use and secret precedence during security port.
- `GA4_PROPERTY_ID`, `GA4_SERVICE_ACCOUNT_JSON`: Google Analytics reporting.
- `ASSETS`: Cloudflare static-asset binding for API-root/preview handling; public site is independently on GitHub Pages.

The source currently contains about 30 `.prepare()` call sites and uses D1-style `.bind()`, `.first()`, `.all()`, `.run()` and `.batch()`. This confirms that a tested compatibility adapter is safer than rewriting every query while also migrating business logic.

## HTTP route inventory

### Public search and platform endpoints
- `GET /health` — lightweight API health.
- `GET /health-platform/diagnostics` — D1 schema/inventory/geography diagnostics.
- `GET /health-platform/detail` — verified-only public record details for doctors, facilities, diagnostic tests and medicines; newly staged in the migration branch because the current frontend already calls it but Production Worker does not implement it.
- `GET /health-platform/search` — unified public search; main relational DB.
- `POST /health-platform/visit`, `POST /visit` — visitor tracking; VisitorStore.
- `POST /health-platform/heartbeat`, `POST /heartbeat` — online presence; VisitorStore.
- `GET /health-platform/stats`, `GET /stats` — visitor counts; VisitorStore.
- `GET /site-config`, `GET /config` — public announcement/config; VisitorStore.
- `GET /site-content`, `GET /content` — public homepage content; VisitorStore.
- `GET /pages` — public page CMS content; VisitorStore.
- `POST /download-click` — download click metric; VisitorStore.
- `GET /download-report` — download report; VisitorStore.
- `GET /medisondhan-preview.html`, `GET /` — current Cloudflare asset passthrough; confirm whether these are still needed once API is hosted independently.

### Admin authentication and verification
- `POST /admin/login` — central admin login; DB + rate-limit state.
- `POST /admin/medisondhan-login` — MediSondhan admin login; DB + rate-limit state.
- `POST /admin/sso/exchange` — SSO exchange; DB session storage.
- `POST /admin/verification-access` — verification access control; DB.
- `GET /admin/verification-queue` — pending verification queue; DB.
- `POST /admin/verify-record` — review/publish/reject records; DB.
- `POST /admin/medicine-registry/import` — medicine catalogue import; DB.

### Admin reporting, audit and content management
- `GET /admin/ga4-report` — GA4 external API + audit event in VisitorStore.
- `POST /admin/download-report` — VisitorStore report.
- `GET /admin/stats` — VisitorStore visitor stats.
- `GET /admin/diagnostics` — VisitorStore diagnostics.
- `GET /admin/audit`, `GET /admin/backup`, `GET /audit`, `GET /backup` — VisitorStore audit/export.
- `GET /admin/medisondhan-backup` — newly staged protected export for the separate MediSondhan VisitorStore; not yet live.
- `POST /admin/restore`, `POST /restore` — VisitorStore restore; destructive operation must be protected and tested on isolated data only.
- `GET/POST /admin/site-config`, `GET /site-config` — VisitorStore config.
- `GET/POST /admin/page-cms`, `GET /pages` — VisitorStore page CMS.
- `GET/POST /admin/site-content`, `GET /site-content` — VisitorStore homepage content.
- `POST /admin/audit-event`, `POST /audit-event` — VisitorStore audit.
- `POST /login-rate-limit` — VisitorStore login rate limiting.

## Storage migration map

| Existing store/table group | Target |
|---|---|
| D1 domain tables, search index, geography, provider/catalogue records | Turso/libSQL |
| D1 admin users, SSO sessions, verification settings/queue and audit tables | Turso/libSQL |
| VisitorStore visitors, daily_visits, app_download_clicks | Turso/libSQL |
| VisitorStore site_config (announcement, page_cms, homepage_content) | Turso/libSQL |
| VisitorStore admin_audit | Turso/libSQL |
| VisitorStore admin_login_attempts | Turso/libSQL with atomic upsert/transaction; concurrency tests required |
| GA4 service-account credential | Deno Deploy encrypted environment secret |
| Public static website | Keep GitHub Pages unchanged for the pilot |

## Risks to close before writing the port

1. Verify all remaining DB helper abstractions and dynamic SQL call sites; this inventory's call counts are static source counts, not a complete query inventory.
2. Enumerate every SQL migration in exact order and classify schema-only vs data seed vs production catalogue import. Existing production workflow excludes a development-only seed migration; preserve that distinction.
3. Obtain private encrypted backups for both D1 and VisitorStore and test restore before target seeding.
4. Verify Turso/libSQL transaction and batch semantics for the adapter, including atomic login-rate updates and multi-row restore.
5. Verify Deno Deploy supports the chosen Turso HTTP client using standard HTTPS fetch; no Cloudflare bindings or Durable Object APIs may remain.
6. Inspect frontend source for all hard-coded API-base references before any cutover.
7. Preserve response contracts and public verified-only rules exactly.

## Completion status

- [x] Read production source and current production runbook.
- [x] Enumerate 43 original literal route paths in the Worker source.
- [x] Identify all 7 runtime environment binding names.
- [x] Confirm D1 and Durable Object responsibilities are both in migration scope.
- [ ] Enumerate and classify the full migration directory.
- [ ] Build/test D1 compatibility adapter.
- [ ] Verify Deno + Turso client pilot.
- [ ] Create and validate isolated target backup/restore.


## Backup coverage gap discovered during migration review

The Worker creates two distinct Durable Object namespaces by using different object IDs:
- `medisondhan-visitor-store` — MediSondhan visit, heartbeat and online-statistics state.
- `global-visitor-store` — main SJP website visitors, download metrics, CMS/config, audit, rate limiting and admin reports.

The current `/admin/backup` route exports only `global-visitor-store` and its `sjp-website-backup-v2` payload. It does **not** export the MediSondhan-specific visitor object. Therefore there is currently no verified backup path for MediSondhan visitor IDs, first/last seen timestamps and daily visit records. This is a hard migration blocker: before moving either namespace, add a protected export/dry-run/restore path for the MediSondhan namespace (or obtain an equivalent trusted Cloudflare Durable Object export), then validate it on isolated storage. Do not claim a complete backup until both namespaces are covered.


## Migration-branch implementation update

The migration branch now contains:
- `worker/src/libsql-d1-adapter.js` — D1-style `prepare/bind/first/all/run/batch` adapter over `@libsql/client`.
- `worker/src/turso-visitor-store.js` — async Turso replacement for the VisitorStore routes, with explicit `global-visitor-store` and `medisondhan-visitor-store` namespaces.
- `netlify/functions/api.mjs` — Netlify Functions wrapper that reuses the existing Worker route logic and injects Netlify's trusted `context.ip` into the Worker-compatible client-IP header.
- `GET /admin/medisondhan-backup` — protected route staged in the migration branch to export the separate MediSondhan Durable Object. It uses the existing Central Admin token check and the `medisondhan-visitor-store` object ID.
- `GET /health-platform/detail` — public verified-only record details using explicit public column allowlists; pending records and unverified medicine brands are excluded.

CI run **47140298429** passed 23/23 tests, bundled the Netlify API entry point, and validated both deployment workflow YAML files. It includes a test for the protected MediSondhan backup route against an isolated in-memory Turso-compatible store. **This route exists only in the migration branch; it is not live on the current Cloudflare Worker.** The actual old Durable Object data cannot be exported until this additive route (or an equivalent trusted export method) is deployed to the old Worker and the backup is downloaded and restore-tested. A guarded manual workflow, `.github/workflows/deploy-medisondhan-worker-code-only.yml`, is also staged; it deploys only Worker code, performs no D1 migrations or catalogue imports, and refuses to run unless the workflow is dispatched from the Production branch. Production has not been changed.


## Frontend/API contract audit

The public frontend is in the separate `medisondhan/medisondhan.github.io` repository. The current Cloudflare API host is hard-coded in three places:
- `index.html` — unified search, facility detail fallback, visitor tracking, heartbeat and stats.
- `record.html` — public single-record detail fetch.
- `android/app/src/main/java/com/sjptechnologies/medisondhan/MainActivity.kt` — WebView API-host allowlist (`API_HOST`).

No frontend API URL or Android allowlist has been changed. All three must be updated together only after the new API passes every migration gate and the user approves cutover.

### Existing detail-route mismatch found

The public website's `index.html` and `record.html` call `GET /health-platform/detail?type=...&id=...`, but the current Production Worker source does not contain this route. This is a pre-existing frontend/backend mismatch. The migration branch now adds a verified-only detail endpoint that returns an explicit public-field whitelist and includes only verified medicine brand products. CI tests doctors, facilities, diagnostic tests, medicines, pending-record rejection and invalid parameters. This route is staged only; it is not live on the current Worker. Include this additive endpoint in the old Worker backup-route deployment before cutover, then verify the public record page.
