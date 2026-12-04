# MediSondhan production backup restore validation

Date: 2026-12-04  
Source export: `medisondhan-prod-backup-20261203T194453Z.sql`  
Target: local disposable SQLite restore only  
Production D1: unchanged; no import or cutover performed.

## Validation

- SQLite integrity check: `ok`
- Foreign-key violations: `0`
- Restored SQLite file size: `3,690,496` bytes
- Restored SQLite SHA-256: `42c9545e3c47bebaefc22c2688a5fa92bbd22dddd38eb13cf95ecd5066ccf86b`
- User tables restored: `13`
- Total rows across user tables: `5,598`

## Exact row counts

| Table | Rows |
|---|---:|
| admin_users | 0 |
| audit_logs | 61 |
| d1_migrations | 92 |
| diagnostic_tests | 8 |
| doctors | 193 |
| emergency_services | 4 |
| facilities | 63 |
| geography_nodes | 585 |
| health_articles | 0 |
| medicine_brands | 2,259 |
| medicine_registry_staging | 0 |
| medicines | 31 |
| search_index | 298 |

## Next gate

This validates the SQL export's local SQLite restoration only. It does not prove remote Turso import, API/search/admin parity, Durable Object namespace backup, or production cutover. The Turso development import remains blocked until the verified local SQLite snapshot can be transferred privately to the GitHub Actions runner (or an equivalent secure execution path is available). Never place the database snapshot in the public repository or workflow logs. Keep Production D1 and the old Worker serving traffic.
