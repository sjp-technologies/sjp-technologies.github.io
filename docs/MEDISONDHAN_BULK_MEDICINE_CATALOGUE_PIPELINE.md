# MediSondhan Bulk Medicine Catalogue Pipeline
Status: Phase 1 source and read-only exporter committed  
Branch: `production/medisondhan`  
Date: 2026-12-06

## Why this replaces manual one-brand-at-a-time research

The national DGHS FHIR implementation guide identifies a DGDA registered-drug value set containing **39,196 finished pharmaceutical product concepts**, maintained in the Ministry of Health and Family Welfare's national OCL terminology server. The guide states that the registry data originate from DGDA and are curated/mapped by DGHS. This is the primary bulk source to ingest, not a reason to manually research every brand from scratch.

Primary source:
- DGHS/DGDA registered drugs ValueSet: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs
- National OCL collection: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/

The ValueSet's `$expand` is explicitly unsupported because of its size. The collection's OCL concepts endpoint is therefore used for paginated read-only export.

## Phase 1 implemented

Script: `worker/scripts/export_dgda_ocl_catalogue.py`

- Reads the DGHS-curated DGDA OCL collection in pages (default 500; maximum 1,000).
- Follows server pagination and detects pagination loops.
- Preserves each complete raw concept, stable source identifier, retrieval timestamp and source collection.
- Writes JSON Lines plus a machine-readable manifest.
- Supports a bounded pilot with `--max-records`; default is full pagination.
- Has no database client and cannot write to D1 or Turso.
- Marks every record `pending_normalization`; it does not publish anything.

Example:
```bash
python3 worker/scripts/export_dgda_ocl_catalogue.py --max-records 100
python3 worker/scripts/export_dgda_ocl_catalogue.py --out data/dgda-ocl-raw.jsonl
```

The first command is the small read-only pilot. The second is the full export after the pilot response shape and completeness have been checked.

## Phase 2 — normalization and deduplication (next)

Normalize into a staging schema without losing raw fields:
- DGDA/DGHS concept code and DAR/registration identifier, if supplied
- brand/product name and Bengali aliases (aliases only when sourced)
- generic / active ingredient(s), preserving combination ingredients
- strength per ingredient
- dosage form, route, release type
- manufacturer / marketing authorization holder
- human/veterinary category
- pack size, MRP and unit basis when explicitly present
- source URI, retrieval date, source payload hash
- field-level provenance and confidence

Deduplicate by product identity, **not brand name alone**. Core identity key:
normalized ingredient set + strength per ingredient + dosage form + route + release type + manufacturer + source registration/product identifier. Different strengths, dosage forms, release types, combination products and veterinary products must remain distinct.

A normalization exception queue handles missing ingredients, ambiguous strength units, manufacturer aliases, duplicate registrations and conflicting records. Do not silently guess missing values.

## Phase 3 — evidence enrichment

Use the following evidence hierarchy:
1. DGDA/DGHS product registry for registration/product identity.
2. Manufacturer's official current product catalogue, approved insert or PIL for composition, presentation, pack and storage.
3. Recognized Bangladesh medicine references (for cross-checking, not to override official contradictions).
4. International regulator labels and authoritative monographs for clinical evidence, with jurisdiction and date retained.

Every field stores its own source and retrieval date. A source that lists a brand is not by itself proof of every clinical claim. Third-party directories are discovery/corroboration sources only. No source value means null / unavailable, not an estimate.

Potential secondary sources for discovery:
- Oushodh API: https://oushodh.dev/ (read-only catalogue; API access/rate limits and licence/terms must be reviewed before integration)
- Curex Bangladesh directory: https://curex.bd/ (independent directory; not a regulatory authority)

The public descriptions of these services report different catalogue sizes and import dates; those counts are not interchangeable with the DGHS ValueSet count and must not be added together.

## Phase 4 — publication gates

Separate product-catalogue status from clinical-profile status.

Product record:
- `raw_import`: private, untouched source concept
- `pending_normalization`: identity fields not yet mapped
- `pending_review`: normalized candidate with one or more unresolved fields
- `product_verified`: exact product identity supported by registry plus suitable product evidence
- `rejected_or_superseded`: mismatch, duplicate, withdrawn or invalid record (retain audit trail)

Clinical profile:
- separate by exact generic/ingredient combination + strength + form + route + release
- shared across all brands only when exact clinical identity matches
- all required clinical sections and Mode of Action pass the locked roadmap
- qualified clinical review recorded before clinical publication

A product may be searchable as a clearly labelled catalogue record only after the product identity gate. It must not display unsupported dosage, pregnancy/lactation advice, indications or claims. Pending records remain private. Search alternatives only across exact compatible product identities.

## Phase 5 — continuous updates

- Keep source snapshot, checksum, import timestamp and record counts.
- Re-import read-only and compare source identifiers/hashes; process only additions/changes.
- Flag removed/withdrawn source concepts; do not delete history.
- Human review only for new, changed, conflicting or low-confidence records.
- Generate an audit report: raw imported, normalized, duplicate, product verified, pending, rejected/superseded, clinical profiles complete, published.
- Do not run a full database import until a separate approved deployment plan exists.

## Safety and cost guardrails

- This phase is GitHub-only and read-only against the public source.
- No Production D1 query/write, migration, deployment, Turso query/write, or failover test was run.
- Do not use the existing Turso migration/import/failover scripts for this catalogue pipeline.
- Before connecting any external API, check its licence, attribution, privacy, rate limits and commercial-use terms.
- DGDA registration is not a clinical endorsement. The catalogue is informational and does not replace a registered clinician or pharmacist.

## Current completion status

- [x] Confirmed national DGHS/DGDA bulk source and its published scope (39,196 concepts).
- [x] Added read-only paginated OCL raw exporter.
- [ ] Run and inspect 100-record pilot; validate actual API response shape.
- [ ] Run full export and reconcile record count against source metadata.
- [ ] Implement deterministic normalizer, identity matching and duplicate reports.
- [ ] Build private review queue and field-level provenance.
- [ ] Prepare separate low-risk staged database import after storage/quota plan review.
- [ ] Publish only after product and clinical gates are independently passed.
