# MediSondhan Development Worker

This configuration is intentionally separate from the production website Worker.

## Resources

- Worker name: `sjp-website-api-dev`
- D1 binding: `MEDISONDHAN_DB`
- D1 database: `medisondhan-dev`
- D1 database ID: `15f2d687-0633-4d81-8c71-ed282e390f3b`
- Durable Object binding: `VISITOR_STORE` (a new namespace belonging only to the development Worker)

## Deploy the isolated development Worker

A guarded GitHub Actions workflow is available at `.github/workflows/deploy-medisondhan-dev.yml` on this development branch and `main`. It deploys automatically when this feature branch changes and can also be started manually. It refuses to deploy from any other branch and validates the Worker name, D1 database name, and database ID before deploying.

It deploys only with `wrangler.dev.toml` and then checks `/health`, confirms the expected D1 tables exist, and calls `/health-platform/search?q=paracetamol`. It uses the existing repository secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`; it does not copy or alter production Worker secrets.

For a manual local deployment from the `worker/` directory, use only:

```sh
npx wrangler@4 deploy --config wrangler.dev.toml
```

Do not use the default `wrangler.toml` for MediSondhan development. The default configuration targets the existing production Worker `sjp-website-api`.

## Safety notes

- This development deployment has its own isolated workflow; it is not wired to the production deployment workflow. Automatic deployment is limited to pushes on `feature/medisondhan-dev-worker`.
- Do not merge development configuration into `main` or deploy it with the default config.
- The D1 schema has already been applied and verified separately (9 application tables and 10 indexes).
- The development Worker is deployed at `https://sjp-website-api-dev.shahjalalpramanik-bpl.workers.dev`. The latest deployment and live D1 search smoke test passed.
- Admin write routes must not be added until authentication, authorization, validation, and audit handling are designed and tested.
- Development Worker secrets (if later needed) must be configured separately; production secrets are not copied automatically.

## Read-only search API (deployed and smoke-tested)

A first public endpoint has been added to `worker/src/index.js`:

- `GET /health-platform/search?q=<term>`
- Optional: `type` (doctor, facility, diagnostic_test, medicine, health_article, emergency_service), `district`, and `limit` (1–30).
- Searches the curated `search_index` fields, including Bengali, English, and Banglish alias columns.
- Results are returned only when the corresponding source row has `verification_status='verified'`.
- The endpoint is read-only. It does not create, edit, or delete records.
- D1 binding missing returns HTTP 503; invalid query returns HTTP 400.

The endpoint is deployed on the development Worker only. The initial six-way `UNION ALL` query exceeded D1's compound-SELECT limit; it was replaced with a single SELECT using verified-row `EXISTS` checks. Live smoke test now returns a valid response. The current database has no seeded search records, so a zero-result response is expected until reviewed public data is inserted.

## Automated validation

The branch includes `.github/workflows/validate-medisondhan-dev.yml`. On branch pushes and pull requests it checks Worker JavaScript syntax, executes the D1 migration against SQLite, verifies the search-index/source-table schema contract, and checks that the development Worker remains separately named. The branch validation and deployment workflows both passed on the latest commit. The deployment workflow verifies live D1 schema visibility and search endpoint response.
