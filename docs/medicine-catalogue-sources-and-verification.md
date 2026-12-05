# MediSondhan medicine catalogue — source and verification policy

## Preferred regulatory source
- Directorate General of Drug Administration (DGDA), Bangladesh: https://dgda.gov.bd/
- Bangladesh DGHS FHIR implementation guide, DGDA Registered Drugs ValueSet: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- DGHS terminology/OCL service: https://tr.ocl.dghs.gov.bd/
- OCL API documentation: https://api.tr.ocl.dghs.gov.bd/swagger/

The DGHS FHIR ValueSet describes 39,196 finished pharmaceutical drug product concepts and identifies DGDA registration data as the source, curated/mapped by DGHS. Treat this as the authoritative regulatory vocabulary for product identity, not as clinical advice.

## Ingestion rules
1. Import human allopathic finished products only into the public-facing alternative-brand catalogue. Keep veterinary and traditional-medicine segments separate.
2. Preserve source concept/code, brand, manufacturer, generic composition, strength and dosage form as supplied. Do not infer missing values.
3. Every imported product starts as `pending_review`; no bulk auto-promotion to `verified`.
4. Alternative brands are grouped only when active ingredient(s)/composition, strength and dosage form match. Combination products must match the complete ingredient set and strengths.
5. If strength, dosage form, ingredient composition or human/veterinary category is missing or ambiguous, do not show as an alternative.
6. Keep registry identity separate from editorial Bangla/Banglish transliterations. Transliterations are search aliases, not proof of product equivalence.
7. Never infer a manufacturer's identity from a brand name. Preserve exact registry spelling and source record.
8. Do not display price unless a current, dated, source-backed price field is available.
9. Show the source and last verification date in product details. Warn users not to change medicines without a doctor/pharmacist.
10. Keep the original source snapshot and import date for audit/reconciliation; update records by stable regulatory code, not brand text.

## Research notes (not an import source)
The peer-reviewed BDMedData article (Scientific Data, published 14 Nov 2026) describes a DGDA registry-derived dataset with over 50,000 entries. Its article is CC BY-NC-ND 4.0; do not copy, adapt, or redistribute its derived dataset without checking the exact data-file licence and obtaining permission where required. Use the official DGHS/DGDA registry as the ingestion source instead.

## Current status
- Schema supports brand, manufacturer, strength, dosage form, registration number and multilingual aliases.
- Regulatory code, active-ingredient composition, product category and source record identity are now represented in schema.
- No bulk medicine catalogue has been imported yet. All current product examples remain isolated development seed data and must not be treated as a populated alternatives catalogue.


## Public source presentation and competitor neutrality

- Preserve complete source provenance, original URLs, access dates and evidence notes in the internal record and audit trail.
- Do not display competitor catalogue names, logos, promotional links or branded source labels in public MediSondhan product details. This includes third-party medicine directories used only as internal cross-checks.
- Public-facing source links may point to DGDA/DGHS official records, official government documents, and the relevant manufacturer's approved product information or leaflet.
- If a product identity is supported by internal cross-checking but there is no suitable public official/manufacturer document, use a neutral note such as “MediSondhan-এর সম্পাদকীয় যাচাই রেকর্ডে সংরক্ষিত”; do not invent a DGDA source or imply official registration.
- Keep product-identity verification separate from DGDA registration matching. `registry_match_status='not_checked'` remains explicit until an exact official product-level record is matched.
- This presentation rule does not permit deleting or falsifying internal provenance. The full source trail remains available to authorized reviewers for audit.
