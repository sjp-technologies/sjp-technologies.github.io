# MediSondhan production operations — locked policy

This is the permanent operating baseline for the MediSondhan production website and API. Do not replace it with an ad-hoc deployment path.

## 1. Single source of truth
- Production Worker: `sjp-website-api`.
- Production D1: `medisondhan-prod`.
- Approved production Worker source: `feature/medisondhan-dev-worker`.
- The only workflow authorized to deploy the shared production Worker is `.github/workflows/publish-medisondhan-production.yml`.
- Do not re-enable legacy/general Worker deployment workflows or create another workflow that deploys to the same Worker.
- Website pages are published from `main` through GitHub Pages.

## 2. Change and release discipline
- Make changes in the approved source branch, review them, then use the controlled production workflow.
- Keep production database bindings explicit. Never point production to the development D1.
- Do not delete, recreate, seed over, or bulk-replace production data as part of a routine deploy.
- Apply only tracked, forward-compatible D1 migrations. Back up before any destructive schema/data operation.
- Serialize production deployments; never run competing Worker deployments concurrently.
- Do not report a release as successful until the workflow and post-deploy checks are green.

## 3. Required automated checks
The production publish workflow must continue to check Worker health, all four search API types (medicine, doctor, facility, diagnostic_test), detail API, CORS, published page/API wiring, and live catalogue inventory.

The separate `.github/workflows/medisondhan-browser-regression.yml` is the browser acceptance monitor. It:
- runs after relevant published-page or workflow changes;
- runs daily on a schedule and can be started manually;
- uses a real Chromium browser;
- submits a live search on medicine, doctor, facility and diagnostic-test pages;
- opens detail pages for categories with verified results;
- verifies the diagnostic-test empty state without inserting fake records;
- fails on browser JavaScript or network request errors.

## 4. Public-data safety
- Only records with verified status may be exposed publicly.
- Pending or rejected records remain private.
- An empty verified category is a valid state; show a clear empty message. Never add dummy catalogue records just to make a page look populated.
- Preserve stable entity IDs and detail URLs.

## 5. Incident response
If any required workflow fails:
1. Treat the release/acceptance check as failed; do not claim the site is fully verified.
2. Inspect the failed job logs and identify the first failing step.
3. Fix the underlying source/configuration issue; do not bypass the failing check.
4. Re-run the relevant workflow and verify it is green before closing the incident.
5. For production data changes, take a backup and verify record counts before and after.

## 6. Reliability statement
This policy, the single production deploy path, serialized deployments, API checks and scheduled browser regression reduce the risk of recurrence and provide early detection. No software deployment can honestly guarantee that outages or third-party platform failures will never happen; failures must be detected, contained and repaired using the steps above.
