# MediSondhan Production Turso Backup & Recovery

## Backup policy

- Source of truth: the pinned production Turso database `medisondhan-prod`.
- Schedule: daily at 20:30 UTC (02:30 Asia/Dhaka), plus manual dispatch.
- Destination: private Cloudflare R2 bucket; never store database dumps in this public GitHub repository or as GitHub Actions artifacts.
- Retention: objects older than 30 days are pruned after a successful upload and checksum round-trip.
- Export: Turso's authenticated `/dump` endpoint, gzip-compressed, SHA-256 manifest.
- The workflow fails closed if credentials, endpoint pinning, dump content, upload, or round-trip checksum validation fail.

## Required GitHub Actions configuration

Repository Variables:
- `TURSO_DATABASE_URL`: `libsql://medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io`
- `MEDISONDHAN_BACKUP_BUCKET`: name of an existing **private** Cloudflare R2 bucket.

Repository Secrets:
- `TURSO_AUTH_TOKEN`: read-capable token for the production Turso database.
- `R2_ACCOUNT_ID`
- `R2_ACCESS_KEY_ID`
- `R2_SECRET_ACCESS_KEY`: R2 S3 API credentials scoped to this backup bucket.

Do not use a public bucket, public object URLs, repository files, or GitHub Actions artifacts for SQL dumps. Give the R2 key only the minimum object read/write/delete permissions needed for backup and retention.

## Recovery procedure (non-destructive first)

1. Open the R2 bucket and locate the desired date under `medisondhan/production/YYYY/MM/DD/`.
2. Download `medisondhan-production.sql.gz`, `SHA256SUMS`, and `manifest.json` to a trusted recovery workstation.
3. Verify the checksum before extracting:
   `sha256sum -c SHA256SUMS`
   (run from the directory containing the downloaded dump and checksum file; adjust the checksum filename/path if needed).
4. Decompress the SQL dump. Restore it into a **new, isolated Turso recovery database**, never directly over the live production database. Turso supports creating a database from a SQL dump with `turso db create <recovery-name> --from-dump <dump.sql>`.
5. Verify schema, row counts, stable IDs, search indexes, and critical public endpoints against the recovery database.
6. Only after the owner explicitly approves a recovery cutover should Worker secrets/variables be changed to the recovery database. Keep the original production database untouched until recovery is accepted.

## Important scope distinction

The existing authenticated Worker route `/admin/medisondhan-backup` and `/admin/medisondhan-restore` export/restore the MediSondhan VisitorStore Durable Object. They are **not** a Turso SQL database backup or restore. The new workflow covers the Turso SQL database. Do not treat a VisitorStore backup as a full MediSondhan database backup.

## Current rollout status

The workflow and runbook are committed, but a real backup is not confirmed until the private R2 bucket and the listed Actions variables/secrets are configured and a scheduled/manual run completes with a successful checksum round-trip. No production restore or database replacement is performed automatically.
