# MediSondhan Development Worker

This configuration is intentionally separate from the production website Worker.

## Resources

- Worker name: `sjp-website-api-dev`
- D1 binding: `MEDISONDHAN_DB`
- D1 database: `medisondhan-dev`
- D1 database ID: `15f2d687-0633-4d81-8c71-ed282e390f3b`
- Durable Object binding: `VISITOR_STORE` (a new namespace belonging only to the development Worker)

## Deploy the isolated development Worker

A guarded, manual-only GitHub Actions workflow is now available at `.github/workflows/deploy-medisondhan-dev.yml` on `main`. To start it, open the repository Actions tab, choose **Deploy MediSondhan Development Worker**, click **Run workflow**, select branch `feature/medisondhan-dev-worker`, then run it. The workflow refuses to deploy from any other branch and validates the Worker name, D1 database name, and database ID before deploying.

It deploys only with `wrangler.dev.toml` and then checks `/health` plus `/health-platform/search?q=paracetamol` to confirm the D1 binding responds. It uses the existing repository secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`; it does not copy or alter production Worker secrets.

For a manual local deployment from the `worker/` directory, use only:

```sh
npx wrangler@4 deploy --config wrangler.dev.toml
```

Do not use the default `wrangler.toml` for MediSondhan development. The default configuration targets the existing production Worker `sjp-website-api`.

## Safety notes

- This development deployment has its own manual-only workflow; it is not wired to the production deployment workflow.
- Do not merge development configuration into `main` or deploy it with the default config.
- The D1 schema has already been applied and verified separately (9 application tables and 10 indexes).
- The development-branch Worker source includes a read-only MediSondhan search route. It is not deployed; no live D1 requests have been made.
- Admin write routes must not be added until authentication, authorization, validation, and audit handling are designed and tested.
- Development Worker secrets (if later needed) must be configured separately; production secrets are not copied automatically.

## Read-only search API (prepared, not deployed)

A first public endpoint has been added to `worker/src/index.js`:

- `GET /health-platform/search?q=<term>`
- Optional: `type` (doctor, facility, diagnostic_test, medicine, health_article, emergency_service), `district`, and `limit` (1–30).
- Searches the curated `search_index` fields, including Bengali, English, and Banglish alias columns.
- Results are returned only when the corresponding source row has `verification_status='verified'`.
- The endpoint is read-only. It does not create, edit, or delete records.
- D1 binding missing returns HTTP 503; invalid query returns HTTP 400.

The endpoint has been committed on the development branch only. It has not been deployed or live-tested against Cloudflare yet. A verified D1 search-index data set is still required for meaningful search results.

## Automated validation

The branch includes `.github/workflows/validate-medisondhan-dev.yml`. On branch pushes and pull requests it checks Worker JavaScript syntax, executes the D1 migration against SQLite, verifies the search-index/source-table schema contract, and checks that the development Worker remains separately named. The first run passed all checks. This validates code and schema consistency, not Cloudflare deployment or live D1 connectivity.
