# MediSondhan Development Worker

This configuration is intentionally separate from the production website Worker.

## Resources

- Worker name: `sjp-website-api-dev`
- D1 binding: `MEDISONDHAN_DB`
- D1 database: `medisondhan-dev`
- D1 database ID: `15f2d687-0633-4d81-8c71-ed282e390f3b`
- Durable Object binding: `VISITOR_STORE` (a new namespace belonging only to the development Worker)

## Deploy manually

From the `worker/` directory, deploy only the development configuration:

```sh
npx wrangler@4 deploy --config wrangler.dev.toml
```

Do not use the default `wrangler.toml` for MediSondhan development. The default configuration targets the existing production Worker `sjp-website-api`.

## Safety notes

- This file is not wired to the production deployment workflow.
- Do not merge development configuration into `main` or deploy it with the default config.
- The D1 schema has already been applied and verified separately (9 application tables and 10 indexes).
- The current Worker source does not yet expose MediSondhan D1 API routes. The binding is prepared only; no D1 records are read or written yet.
- Admin write routes must not be added until authentication, authorization, validation, and audit handling are designed and tested.
- Development Worker secrets (if later needed) must be configured separately; production secrets are not copied automatically.
