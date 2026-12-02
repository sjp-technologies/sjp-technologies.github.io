---
name: worker-dev-safety
description: Safely inspect and validate the MediSondhan isolated Cloudflare development Worker without touching production.
---

# Development Worker safety

1. Confirm branch is exactly `feature/medisondhan-dev-worker`.
2. Read `docs/medisondhan-dev-worker.md`, both Wrangler configs and the guarded workflow.
3. For MediSondhan dev, use only `worker/wrangler.dev.toml`; never use default `worker/wrangler.toml`.
4. Confirm Worker name `sjp-website-api-dev`, D1 database `medisondhan-dev`, and expected database ID before deployment.
5. Prefer static validation and tests. Deploy only when explicitly requested.
6. Never change production Worker, secrets, DNS, or production D1.
7. Verify health/search smoke tests after a permitted deployment; report exact URLs/status and test timestamp.
