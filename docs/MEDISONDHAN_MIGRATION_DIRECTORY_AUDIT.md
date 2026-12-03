# MediSondhan migration directory audit

Date: 2026-12-03
Source: `worker/migrations/` on `production/medisondhan`, source head `1aae8a59a77d2b52e788c47527beae4bbf4330b4`.
Scope: filename/size inventory only. SQL contents have not all been semantically audited or executed.

## Inventory summary

- Migration SQL files found: **83**
- Explicit development-only seed excluded by the existing production workflow: **1** (`0002_development_seed_records.sql`)
- Files copied by the current production workflow into `migrations-production`: **82**
- Numeric prefix `0002` occurs twice.
- Numeric prefix `0056` occurs twice.
- Numeric prefix `0047` is absent.
- Numeric prefix `0048` follows `0046`; the missing 0047 may be intentional but must be confirmed from Git history.
- The current workflow sorts filenames lexicographically and copies every SQL file except the development-only seed. Do not infer the actual Production D1 applied state from the directory listing alone.

## Important migration-order findings

### Duplicate numeric prefixes
- `0002_development_seed_records.sql` (development-only; explicitly excluded in production)
- `0002_seed_verified_emergency_services.sql` (included in production)
- `0056_paracetamol_registry_match_status.sql` (included in production)
- `0056_publish_verified_cmc_faculty.sql` (included in production)

The current workflow's lexicographic sort orders these files deterministically by full filename, but the duplicate numeric prefixes create avoidable ambiguity for migration tooling and future maintainers. Before importing to Turso, compare the exact applied migration-name ledger and confirm how Wrangler recorded these names. Do not rename historical migration files or change applied history. For the new target, use a separately generated ordered manifest and record the source filename + checksum + target application status for each migration.

### Missing prefix
- No `0047_*.sql` file appears in the production branch directory. Check Git history and the D1 migration ledger to determine whether it was deleted, renamed, or intentionally skipped. Do not create a fake 0047 migration.

## Grouped filename inventory

### Initial schema, seeds and medicine registry (0001–0006)
- `0001_initial.sql`
- `0002_development_seed_records.sql` — development-only, exclude from production.
- `0002_seed_verified_emergency_services.sql`
- `0003_medicine_alternative_brands.sql`
- `0004_medicine_brand_search_aliases.sql`
- `0005_medicine_regulatory_provenance.sql`
- `0006_medicine_registry_staging.sql`

### Provider and diagnostic catalogue seeds (0007–0035)
- `0007_dghs_chattogram_hospital_seed.sql`
- `0008_cmc_doctor_directory_seed.sql`
- `0009_dghs_chattogram_facility_batch2.sql`
- `0010_dghs_chattogram_private_hospital_batch.sql`
- `0011_dghs_chattogram_facility_batch3.sql`
- `0012_dghs_chattogram_private_facility_batch2.sql`
- `0013_cmc_faculty_directory_batch2.sql`
- `0014_dghs_chattogram_private_facility_batch3.sql`
- `0015_dghs_chattogram_diagnostic_centres_batch1.sql`
- `0016_dghs_chattogram_diagnostic_centres_batch2.sql`
- `0017_dghs_chattogram_diagnostic_centres_batch3.sql`
- `0018_dghs_chattogram_diagnostic_centres_batch4.sql`
- `0019_dghs_chattogram_facilities_batch5.sql`
- `0020_cmc_medicine_faculty_batch1.sql`
- `0021_cmc_medicine_faculty_batch2.sql`
- `0022_dghs_chattogram_diagnostic_centres_batch5.sql`
- `0023_dghs_chattogram_facilities_batch6.sql`
- `0024_cmc_neurosurgery_faculty_batch1.sql`
- `0025_cmc_radiotherapy_faculty_batch1.sql`
- `0026_dghs_chattogram_facilities_batch7.sql`
- `0027_cmc_cardiology_faculty_batch1.sql`
- `0028_cmc_radiology_faculty_batch1.sql`
- `0029_dghs_chattogram_facilities_batch8.sql`
- `0030_cmc_respiratory_medicine_faculty_batch1.sql`
- `0031_cmc_medicine_faculty_batch1.sql`
- `0032_cmc_gastroenterology_faculty_batch1.sql`
- `0033_cmc_cardiac_surgery_faculty_batch1.sql`
- `0034_dghs_panchlaish_shishu_general_hospital.sql`
- `0035_cmc_forensic_medicine_faculty_batch1.sql`

### Bangladesh geography and mapping (0036–0049; 0047 absent)
- `0036_bangladesh_geography_hierarchy.sql`
- `0037_bangladesh_geography_seed_01.sql`
- `0038_bangladesh_geography_seed_02.sql`
- `0039_bangladesh_geography_seed_03.sql`
- `0040_bangladesh_geography_seed_04.sql`
- `0041_bangladesh_geography_seed_05.sql`
- `0042_bangladesh_geography_seed_06.sql`
- `0043_bangladesh_geography_seed_07.sql`
- `0044_bangladesh_geography_seed_08.sql`
- `0045_chattogram_city_corporation_areas.sql`
- `0046_map_chattogram_records_to_geography.sql`
- `0048_divisional_city_corporation_folders.sql`
- `0049_remove_unneeded_chattogram_ward_folders.sql`

### Medicine review queue and brand verification (0050–0056)
- `0050_seed_generic_medicines_review_queue.sql`
- `0051_verify_and_publish_25_generic_medicines.sql`
- `0052_add_ors_search_aliases.sql`
- `0053_stage_napa_brand_candidate_pending.sql`
- `0054_stage_multi_company_brand_candidates.sql`
- `0055_lock_paracetamol_brand_candidate_roster.sql`
- `0056_paracetamol_registry_match_status.sql`

### Doctor/facility publication and subsequent feature updates (0056–0082)
- `0056_publish_verified_cmc_faculty.sql`
- `0057_complete_unique_cmc_doctor_publication.sql`
- `0058_publish_verified_binoy_paul_chambers.sql`
- `0059_withdraw_non_government_chamber_data.sql`
- `0060_restore_binoy_paul_chamber_details.sql`
- `0061_publish_cmc_orthopaedics_pathology_ent_faculty.sql`
- `0062_normalize_cmc_faculty_source_refs.sql`
- `0063_map_new_cmc_faculty_to_panchlaish.sql`
- `0064_publish_mahmudur_rahman_official_chamber.sql`
- `0065_publish_verified_chattogram_diagnostic_centres.sql`
- `0066_map_chattogram_diagnostic_centres_to_panchlaish.sql`
- `0067_publish_parkview_diagnostic_and_moinuddin_chamber.sql`
- `0068_cmc_anatomy_physiology_pharmacology_and_epic_east_gate.sql`
- `0069_publish_verified_parkview_chambers_for_cmc_medicine.sql`
- `0070_publish_mohammad_rezaul_karim_parkview_chamber.sql`
- `0071_normalize_cmc_english_designations.sql`
- `0072_allow_manufacturer_specific_brand_variants.sql`
- `0073_add_rangpur_doctor_directory_batch1.sql`
- `0074_add_esomeprazole_generic.sql`
- `0075_add_unified_inline_detail_fields.sql`
- `0076_add_rangpur_doctor_directory_batch2.sql`
- `0077_publish_napa_extra_price_and_pack.sql`
- `0078_seed_common_diagnostic_tests_batch1.sql`
- `0079_add_napa_extra_combination_generic_and_brand.sql`
- `0080_publish_verified_ace_paracetamol_500.sql`
- `0081_index_verified_diagnostic_tests.sql`
- `0082_import_chattogram_diagnostic_candidates.sql`

## Required next actions before any target migration

1. Retrieve the exact Production D1 migration ledger and compare it to the 82-file production candidate set. This is currently blocked by the D1 free-tier quota and must not be worked around by repeated expensive queries.
2. Review all 82 production candidate SQL files for D1-specific SQL, non-idempotent statements, data dependencies, foreign keys, indexes, triggers and JSON1 usage.
3. Verify whether 0002/0056 duplicate prefixes were accepted as two separate names in the applied D1 ledger.
4. Recover the history/reason for missing 0047.
5. Build a target migration manifest that preserves the exact logical order and stores a checksum per file. Never execute development-only seed data in the target production database.
6. Apply and validate the schema/data on a disposable local or development Turso DB first; verify record counts and search parity before production export/import.

## Current production workflow behaviour (observed from source)

- Creates a temporary `migrations-production` folder.
- Copies every `*.sql` file except `0002_development_seed_records.sql`, using lexicographic filename sort.
- Applies the result with Wrangler against `medisondhan-prod`.
- Then imports several external medicine catalogues and deploys the existing Worker.
- Therefore the production workflow must never be used to test this migration branch; it is a live deployment workflow with data mutations.


## Reconciled migration history using production deployment logs (2026-12-03)

The repository history and successful Production workflow logs clarify the earlier filename anomalies:

### Prefix 0047 was a deliberately removed geography seed
- Created as `0047_chattogram_official_ward_folders.sql` in commit `7bd3f0d4e0aa2597c33918ac932fd8c7df294b3b`. It inserted 41 Chattogram City Corporation ward folders, all with `verification_status='pending_review'`.
- Deleted in commit `e2dd5f09dbd069b17914fa1878705825f275b862` when the project removed the unnecessary ward-level dataset.
- The follow-up `0049_remove_unneeded_chattogram_ward_folders.sql` deletes rows with parent `geo-ctg-city-corporation` and source code `CTG-CCC-WARD-%`. Its SQL comment explicitly says it is safe whether 0047 was applied or not.
- Therefore the missing 0047 is not a current-data blocker: 0049 neutralizes those records either way. For the Turso baseline, do not reintroduce the 41 pending ward folders. The exact historical D1 ledger may still contain or omit 0047; that distinction is not needed to reconstruct current data after 0049.

### Duplicate prefix 0056 was accepted in Production
- Both `0056_publish_verified_cmc_faculty.sql` and `0056_paracetamol_registry_match_status.sql` are present in the current production migration directory.
- Successful Production run **47055287767** (commit `62067e38`) ran `wrangler d1 migrations apply` and returned `No migrations to apply!` while both 0056 files were in the production migration set. This confirms Wrangler recognizes the current 0056 files as already applied; duplicate numeric prefixes are not a reason to renumber or rewrite them.

### Current Production migration baseline and pending 0082
- Successful Production run **47055287767**, created 2026-12-03 07:06 UTC at commit `62067e38`, completed all migration/import/deploy/regression steps. Its migration apply output was `No migrations to apply!`; the branch at that commit contained migrations through `0081_index_verified_diagnostic_tests.sql`.
- Migration `0082_import_chattogram_diagnostic_candidates.sql` was added later in commit `1aae8a59`. The next Production run **47078105628** stopped at the migration-apply step with Cloudflare D1 error 7500 (daily row-read quota). Its log shows the quota error before any migration list or SQL execution output.
- Thus the safe working baseline for the data migration is Production D1 through **0081**. Treat **0082** as pending and apply it only to the isolated Turso target after data parity/validation; do not assume it was applied to Production.

These findings supersede the earlier broad warning: 0047 is safely superseded by 0049, and duplicate 0056 is accepted by the existing Wrangler production workflow. The remaining source-of-truth check before copying live data is a fresh private D1 export/backup and verification of the current schema/data counts; no need to replay historical migrations over a live data import.


## Baseline-versus-pending migration validation

CI run **47137938056** now builds the current live baseline separately from the pending migration:
- 81 production migrations through 0081 executed in isolated SQLite.
- 0082 executed only after that baseline and verified exactly 17 facility candidates, all `pending_review`, with exactly 17 search-index rows.
- SQLite integrity and foreign-key checks passed after both stages.
- The full CI suite passed 17/17 adapter, VisitorStore and Netlify API tests, and the Netlify API bundle check.

This is the correct target preparation sequence: restore a private Production D1 snapshot (baseline through 0081) first, then apply pending 0082 on the isolated Turso target. Do not replay the 81 historical migrations over an already-restored live-data dump.
