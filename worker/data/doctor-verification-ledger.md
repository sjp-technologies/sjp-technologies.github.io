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

## Chamber and appointment publication — first verified record
- Doctor: Prof. Dr. Binoy Paul (CMC Gastroenterology faculty record: `cmc-gastro-binoy-paul`).
- Primary chamber source: the doctor's own official website, https://www.drbinoypaul.com/ (accessed 2026-11-30).
- CMC institutional department roster remains the supporting source for his institutional affiliation.
- Published chamber locations:
  1. Popular Diagnostic Center, 20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram — Saturday, Monday, Wednesday 4:00 PM–11:00 PM; Sunday 7:00 PM–11:00 PM; appointment +88018166600063.
  2. Apollo Imperial Hospitals, 2158/A, Zakir Hossain Road, Khulshi, Chattogram — Sunday, Tuesday, Thursday 4:00 PM–7:00 PM; appointment +8809610847847.
  3. Max Hospital & Diagnostic, 35/36, Mehedibag Road, Chawkbazar, Chattogram — appointment +8801971903466; hours not published because the doctor's official site did not specify them.
- The doctor's own website currently notes a temporary chamber closure from 24 November through 6 December 2026, with regular consultations resuming 7 December 2026. Patients should confirm by phone.
- BM&DC registration remains `not_checked`; this chamber publication does not imply license verification.
- Migration: `0058_publish_verified_binoy_paul_chambers.sql`.
- Public search API now returns structured `chambers` and `appointment_phone_public` for verified doctor records.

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

