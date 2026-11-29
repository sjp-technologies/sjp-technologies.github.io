# DGDA registry staging import — development only

## Source and scope
The importer reads the DGHS national OCL collection:
`https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/concepts/`

DGHS documents this as the DGDA Registered Drugs ValueSet (39,196 finished pharmaceutical product concepts). OCL collection concepts are paginated; use a page size no greater than 100 and follow the next page until no results remain.

## Safety model
- Import route: `POST /admin/medicine-registry/import`
- Development Worker only: `https://sjp-website-api-dev.shahjalalpramanik-bpl.workers.dev`
- Requires the existing admin Bearer token and the approved website Origin.
- Each page is stored in `medicine_registry_staging` with the complete raw OCL concept JSON and source URL.
- Every row starts as `pending_review`.
- The importer does NOT create `medicine_brands` rows, does NOT alter the public search index, and does NOT publish alternatives.
- Re-importing a page updates only rows still pending review; reviewed/rejected rows are preserved.
- Page size is capped at 100; import one page per request to keep each D1 batch bounded.

## Request
Send JSON body:
```json
{"page":1,"limit":50}
```
with headers:
- `Content-Type: application/json`
- `Authorization: Bearer <admin-token>`
- `Origin: https://sjp-technologies.github.io`

Use the `nextPage` returned by the response for the next request. Stop when `nextPage` is null or the page returns no concepts. Do not assume every page contains exactly the requested limit.

## Review and publication
Before any record can become a public alternative brand, a reviewer must establish:
1. human-use product (not veterinary or unknown);
2. complete active ingredient/composition;
3. exact strength for every ingredient;
4. matching dosage form;
5. manufacturer and registration identity from the official source.

Only then may the product be associated with a generic medicine. Combination products must match the full ingredient set and strengths. Never infer generic equivalence from display name alone. Do not bulk-promote imported records.

## Deployment boundary
All code and schema changes remain on `feature/medisondhan-dev-worker` and the isolated `medisondhan-dev` D1 database. Do not merge PR #1 or deploy production as part of this import.
