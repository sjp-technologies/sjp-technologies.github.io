# MediSondhan — Doctor Directory Verification Ledger

Last checked: 2026-11-30
Production branch: `production/medisondhan`
Production database: `medisondhan-prod`

## Scope and publication rule
The published batch contains CMC institutional faculty-directory records only. The official Chittagong Medical College website was used to cross-check each published doctor's displayed name, department/specialty, faculty designation and the academic qualifications shown on the department roster where available.

**Important distinction:** This batch is verified against CMC's official institutional directory. It is NOT an independent BM&DC registration verification. The database field `bmdc_check_status` remains `not_checked`; no BM&DC registration number or active-registration claim is asserted. The official BM&DC notice says third parties cannot certify registration verification themselves; formal verification must be issued by BM&DC with registrar signature, seal and date.

Private chambers, appointment phone numbers, visiting schedules and consultation fees were not present in the CMC source pages used here. They were not invented and are not part of this published batch.

## Published batch
- CMC Department of Medicine: 25
- CMC Department of Neuro Surgery: 5
- CMC Department of Radiotherapy: 4
- CMC Department of Cardiology: 10
- CMC Department of Radiology: 4
- CMC Department of Respiratory Medicine: 3
- CMC Department of Gastroenterology: 7
- CMC Department of Cardiac Surgery: 5
- CMC Department of Forensic Medicine: 5
- CMC Medical Education Unit Executive Committee (committee-only, not duplicated in the department batches): 15

**Total published: 83 unique doctor records.**

## Duplicate handling
Five duplicate committee entries were deliberately left `pending_review` to prevent duplicate public listings:
- Mohammed Jashim Uddin
- Md. Abdus Sattar
- Md. Rashed Mir Jada
- Muhammad Habib Hassan
- Mohammed Yunus

The canonical Medicine department records for these five doctors are published from migration 0031. Dr. Mohammad Ibrahim Chowdhury is published from the MEU record because the Cardiology seed explicitly excluded him as already seeded in migration 0013. Five repeated INSERT attempts in migration 0031 used IDs already present in migrations 0020/0021; SQLite `INSERT OR IGNORE` ignored those repeats, so they did not create extra database rows.

The five pending committee rows were not rejected; they remain held for future merge/reconciliation.

## Primary official CMC sources
- Medical Education Unit Executive Committee: https://cmc.gov.bd/Administration/MedicalEducationUnit
- Department of Medicine: https://cmc.gov.bd/Departments/Details/11
- Department of Neuro Surgery: https://cmc.gov.bd/Departments/Details/33
- Department of Radiotherapy: https://www.cmc.gov.bd/Departments/Details/39
- Department of Cardiology: https://www.cmc.gov.bd/Departments/Details/20
- Department of Radiology: https://cmc.gov.bd/Departments/Details/38
- Department of Respiratory Medicine: https://www.cmc.gov.bd/Departments/Details/13
- Department of Gastroenterology: https://www.cmc.gov.bd/Departments/Details/23
- Department of Cardiac Surgery: https://cmc.gov.bd/Departments/Details/70
- Department of Forensic Medicine: https://cmc.gov.bd/Departments/Details/9

## Production migration
Migrations: `0056_publish_verified_cmc_faculty.sql` and `0057_complete_unique_cmc_doctor_publication.sql`.
Migration 0056 published the first 77 canonical records; migration 0057 added the remaining 6 unique profiles. Final production total: 83 records with `verification_status='verified'`; all retain `bmdc_check_status='not_checked'`. The public search endpoint exposes only records whose institutional data status is `verified`.

## Chamber data review — government-source-only rule (2026-11-30)
- The earlier chamber details for Prof. Dr. Binoy Paul were gathered from a personal/clinic website, not a government-issued record; they are therefore withdrawn and must not be shown as verified or published.
- Rollback migration: `0059_withdraw_non_government_chamber_data.sql`.
- The temporary public-search API extension for chamber fields is retained but will return empty chamber data until supported by government records.
- New verification policy: use only government-issued documents, government gazettes, official government health-institution directories, DGHS/DGME/Ministry datasets, or other official government records. Private chamber websites, social pages, clinic listings, directories and crowdsourced sources are not verification evidence.
- BM&DC registration is not a universal eligibility gate for inclusion in the directory. Record BM&DC registration only when an official BM&DC record/document specifically establishes it; otherwise leave `bmdc_check_status='not_checked'` and do not infer non-registration.
- Institutional affiliation, designation, qualifications and specialty are published only to the extent directly supported by official government records. Chamber address, serial/appointment phone and consultation schedule remain unpublished unless an official government record explicitly confirms them.

## Current totals
| Metric | Count |
|---|---:|
| Doctor INSERT rows across migration sources (including repeated IDs) | 93 |
| Doctor rows stored in production D1 | 88 |
| Unique canonical records published | 83 |
| Duplicate rows held pending reconciliation | 5 |
| BM&DC registration independently verified by MediSondhan | 0 |
| Private chamber/visiting-hour listings verified in this batch | 0 |

CI production verification asserts at least 83 verified doctor records, 5 duplicate committee rows held pending, sample English/Bengali doctor search, and invisibility of all 19 pending medicine-brand candidates.

Production D1 inventory after migration 0057: 88 stored doctor rows; 83 verified/published unique records; 5 duplicate committee rows remain pending. Production CI verified these counts and sample English/Bengali doctor searches successfully in run 46463581955.

