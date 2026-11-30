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
Migration: `0056_publish_verified_cmc_faculty.sql`
The migration sets the 77 canonical records to `verification_status='verified'`, records the verification timestamp, and explicitly retains `bmdc_check_status='not_checked'`. The public search endpoint exposes only records whose institutional data status is `verified`.

## Current totals
| Metric | Count |
|---|---:|
| Doctor INSERT rows across migration sources (including repeated IDs) | 93 |
| Doctor rows stored in production D1 | 88 |
| Unique canonical records published | 83 |
| Duplicate rows held pending reconciliation | 5 |
| BM&DC registration independently verified by MediSondhan | 0 |
| Private chamber/visiting-hour listings verified in this batch | 0 |

CI production verification was expanded to assert the 77 verified doctor count, 16 duplicate rows held pending, sample English/Bengali doctor search, and invisibility of all 11 locked Paracetamol candidates plus the other pending brands.

Production D1 inventory after migration 0057: 88 stored doctor rows; 83 verified/published unique records; 5 duplicate committee rows remain pending. Production CI is set to assert these exact minimum counts and test sample doctor searches.

CI search assertion uses the CMC roster's official spelling 'Mohammad Yunus' (not the alternate transliteration 'Mohammed Yunus').

Canonical search-index ID for the Medicine faculty member is `cmc-medicine-mohammad-yunus`; English display spelling is `Mohammad Yunus`.

Final production search-test correction: the public index uses the exact doctor entity ID and display spelling from the official CMC roster.
