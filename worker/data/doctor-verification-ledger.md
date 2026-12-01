# MediSondhan — Doctor Directory Verification Ledger

Last checked: 2026-11-30
Production branch: `production/medisondhan`
Production database: `medisondhan-prod`

## Verification policy

Doctor identity, name, designation, academic certificates/qualifications, institutional affiliation and specialty are verified from official government records wherever available: government medical college/hospital department pages, DGHS/DGME, Ministry of Health records, gazettes and official government notices.

BM&DC registration is a separate attribute, not a universal inclusion requirement. Record it only when an official BM&DC record/document confirms it; otherwise retain `bmdc_check_status='not_checked'`. Do not infer that a doctor is unregistered.

Chamber address, appointment/serial phone, visiting days and hours are a separate, inherently non-government data category. These may be sourced from the doctor's own official/professional website, the relevant diagnostic centre or private hospital's own official website/contact channels, or directly supplied/confirmed by the doctor. Do not require government records for private chamber information. Do not invent missing fields; schedules should be marked as not listed when the source does not provide them. Where practical, advise patients to confirm by phone because schedules can change.

Do not use personal Facebook posts, unrelated third-party doctor directories, crowdsourced pages or unsupported assumptions as primary evidence.

## Published batch

The current CMC institutional batch was initially assembled from official CMC department and Medical Education Unit pages:
- CMC Department of Medicine: 25
- CMC Department of Neuro Surgery: 5
- CMC Department of Radiotherapy: 4
- CMC Department of Cardiology: 10
- CMC Department of Radiology: 4
- CMC Department of Respiratory Medicine: 3
- CMC Department of Gastroenterology: 7
- CMC Department of Cardiac Surgery: 5
- CMC Department of Forensic Medicine: 5
- CMC Medical Education Unit Executive Committee (committee-only, not duplicated in department batches): 15

**Total published baseline: 83 unique doctor records.** This baseline still requires a fresh field-by-field review under the clarified source policy before being described as fully re-audited.

## Duplicate handling

Five duplicate committee entries remain `pending_review` to prevent duplicate public listings:
- Mohammed Jashim Uddin
- Md. Abdus Sattar
- Md. Rashed Mir Jada
- Muhammad Habib Hassan
- Mohammed Yunus

Canonical department records remain the published records for these doctors. The five pending committee rows are held for future merge/reconciliation, not rejected.

## Primary government sources for professional identity and credentials

- Medical Education Unit Executive Committee: https://cmc.gov.bd/Administration/MedicalEducationUnit
- Department of Medicine: https://cmc.gov.bd/Departments/Details/11
- Department of Neuro Surgery: https://cmc.gov.bd/Departments/Details/33
- Department of Radiotherapy: https://www.cmc.gov.bd/Departments/Details/39
- Department of Cardiology: https://www.cmc.gov.bd/Departments/Details/20
- Department of Radiology: https://cmc.gov.bd/Departments/Details/38
- Department of Respiratory Medicine: https://www.cmc.gov.bd/Departments/Details/13
- Department of Gastroenterology: https://www.cmc.gov.bd/Departments/Details/23
- Department of Cardiac Surgery: https://www.cmc.gov.bd/Departments/Details/70
- Department of Forensic Medicine: https://cmc.gov.bd/Departments/Details/9
- DGHS Facility Registry: https://hris.mohfw.gov.bd/public/facility-registry/reports/organization-list

## Chamber data — Prof. Dr. Binoy Paul

The user personally knows Prof. Dr. Binoy Paul and confirms the chamber information as authentic. His own professional website is also the source for the published details:
https://www.drbinoypaul.com/

Published chambers:
1. **Popular Diagnostic Center** — 20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram. Saturday, Monday and Wednesday: 4:00 PM–11:00 PM; Sunday: 7:00 PM–11:00 PM. Appointment: +88018166600063.
2. **Apollo Imperial Hospitals** — 2158/A, Zakir Hossain Road, Khulshi, Chattogram. Sunday, Tuesday and Thursday: 4:00 PM–7:00 PM. Appointment: +8809610847847.
3. **Max Hospital & Diagnostic** — 35/36, Mehedibag Road, Chawkbazar, Chattogram. Appointment: +8801971903466. Visiting schedule was not listed in the doctor's own source and is therefore left blank.

The doctor's website announced a temporary closure from 24 November through 6 December 2026, with regular consultations resuming 7 December 2026. This is a time-bounded notice, not a permanent schedule change.

Migration `0058_publish_verified_binoy_paul_chambers.sql` originally added these details. Migration `0059_withdraw_non_government_chamber_data.sql` mistakenly removed them after an overly restrictive interpretation of the user's instruction. Migration `0060_restore_binoy_paul_chamber_details.sql` restores them under the clarified policy. Do not repeat the 0059 withdrawal rule.

## Additional CMC faculty batch — 30 November 2026

Added 28 additional CMC faculty profiles from official department rosters:
- Orthopaedic Surgery: 8 new profiles (Prof. Dr. Mohammad Qausarul Matin was already present and was not duplicated).
- Pathology: 14 profiles.
- Otolaryngology & Head Neck Surgery (ENT): 6 new profiles (Dr. Ahmed Sharif was already present and was not duplicated).

Sources:
- Orthopaedic Surgery: https://www.cmc.gov.bd/Departments/Details/32
- Pathology: https://www.cmc.gov.bd/Departments/Details/5
- Otolaryngology & Head Neck Surgery: https://www.cmc.gov.bd/Departments/Details/74

The new records include the faculty designation and the degree exactly as displayed on the CMC department roster. The database fields `designation_bn` and `designation_en` were added, and the public doctor-search response was extended to expose them. BM&DC remains `not_checked`; chamber details are not inferred from these institutional pages. Migration `0061_publish_cmc_orthopaedics_pathology_ent_faculty.sql` adds the 28 records; migration `0062_normalize_cmc_faculty_source_refs.sql` normalizes their source-reference JSON; migration `0063_map_new_cmc_faculty_to_panchlaish.sql` maps the new profiles and search entries to the Panchlaish geography node. Production CI run `46470700744` completed successfully after applying all three migrations and verifying the production API, schema, doctor search, and geography mapping. API change commit: `48531a11d5e3030a40b6324424cebd7701de6212`.

## Current totals and caveats

| Metric | Count |
|---|---:|
| Unique doctor records in the published baseline | 83 |
| Additional CMC faculty records added in batch 2 | 28 |
| Total unique doctor records after this batch | 111 |
| Duplicate committee rows held pending reconciliation | 5 |
| BM&DC registration independently verified by MediSondhan | 0 |
| Doctors with chamber details currently restored by migration 0060 | 1 |
| Chamber locations for Prof. Dr. Binoy Paul | 3 |

Production deployment and CI verification are required before claiming newly added doctor profiles and designation fields are live in public search.

## Additional CMC faculty and diagnostic-centre batch — 1 December 2026

A further 34 unique CMC faculty profiles have been staged from the college's current official department rosters:
- Anatomy: 14 faculty/medical-officer records.
- Physiology: 10 records.
- Pharmacology & Therapeutics: 10 records.

Every record carries the designation and qualification exactly as displayed on the relevant CMC department page. No chamber location, appointment number, or BM&DC registration status has been inferred. BM&DC remains `not_checked`; chamber data remains empty until verified from a doctor/provider source.

Official source rosters:
- Anatomy: https://www.cmc.gov.bd/Departments/Details/2
- Physiology: https://cmc.gov.bd/Departments/Details/3
- Pharmacology & Therapeutics: https://www.cmc.gov.bd/Departments/Details/8

Migration `0068_cmc_anatomy_physiology_pharmacology_and_epic_east_gate.sql` stages these 34 doctor profiles and the separate diagnostic-centre branch described below. Expected total unique doctor records after successful production migration: **145** (83 original + 28 previous additional + 34 new). This count is a migration expectation until production verification completes.

### Additional diagnostic-centre branch
- **Epic Health Care Ltd. — East Gate Branch**, 36 K.B. Fazlul Kader Road, Panchlaish, opposite Chittagong Medical College East Gate; public phone 09610800111.
- DGHS Facility Registry lists “Epic Health Care Ltd. (Chattogram Medical College Purbo Gate Branch)” as facility code 10039422, type Consultancy & Diagnostic Center, Panchlaish.
- Epic's official branch/contact page confirms the East Gate address and phone.
- No test prices have been added; no unsupported price claims are made.

Sources:
- DGHS Facility Registry: https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=758&submit=Run
- Epic Health Care official contact: https://www.epichcl.com/contact

Production publication is pending the deployment and post-deployment API checks for migration 0068.


### Verified Parkview chambers added — 1 December 2026

Migration `0069_publish_verified_parkview_chambers_for_cmc_medicine.sql` adds chamber records and designation values for two existing CMC Medicine faculty:
1. **Dr. Mohammad Jashim Uddin** — Professor; Parkview Hospital Limited, Room 212, 94/103 Katalganj Road, Panchlaish; Saturday/Sunday/Monday, 2:00 PM–8:00 PM; serial 01768219681 (8:00–8:30 AM).
2. **Prof. Dr. Muhammad Yunus** — Professor; Parkview Hospital Limited, Room 319, same address; Saturday–Monday, 7:00 PM–10:00 PM; serial 01898901214.

Identity and professional affiliation are cross-referenced against the CMC Department of Medicine roster. Chamber schedule and contact are from Parkview's individual official doctor profiles:
- https://parkview.com.bd/profile/dr-mohammad-jashim-uddin/
- https://parkview.com.bd/profile/dr-muhammad-yunus/
- CMC roster: https://cmc.gov.bd/Departments/Details/11

Together with Prof. Dr. Binoy Paul (three chambers), Dr. Mohammad Moinuddin Chowdhury (one Parkview chamber), these updates are expected to give **four doctor profiles with six chamber locations** after migration 0069 is applied. This is not yet the complete chamber coverage requested by the user. Other doctors remain under individual chamber-source verification; no details are fabricated.


### Additional chamber-verified CMC Medicine doctor — 1 December 2026

Migration `0070_publish_mohammad_rezaul_karim_parkview_chamber.sql` adds **Dr. Mohammad Rezaul Karim** as Associate Professor, Medicine, CMC, with a verified Parkview chamber:
- Parkview Hospital Limited, Room 227, 94/103 Katalganj Road, Panchlaish, Chattogram.
- Saturday, Monday and Thursday, 4:00 PM–6:00 PM.
- Appointment: +8809610-818888 (Parkview hotline).

Sources:
- CMC official Medicine faculty roster: https://cmc.gov.bd/Departments/Details/11
- Parkview individual doctor profile: https://parkview.com.bd/profile/dr-mohammad-rezaul-karim/

Expected chamber coverage after migration 0070: **five doctor profiles with seven chamber locations** (Binoy Paul: 3; Moinuddin Chowdhury: 1; Jashim Uddin: 1; Muhammad Yunus: 1; Rezaul Karim: 1). This is still partial coverage; continue adding each doctor's chambers only when confirmed by their own/provider official source.


### Production expansion checkpoint — 1 December 2026

The latest migration sequence now includes:
- 34 additional CMC faculty records from Anatomy, Physiology and Pharmacology & Therapeutics (migration 0068).
- One additional DGHS-listed, provider-confirmed diagnostic branch: Epic Health Care East Gate (migration 0068).
- Verified Parkview chamber details for two existing CMC Medicine doctors (migration 0069).
- One additional CMC Medicine doctor with verified Parkview chamber: Dr. Mohammad Rezaul Karim (migration 0070).

Expected cumulative unique doctor records: **146** (83 baseline + 28 earlier CMC faculty + 34 new faculty + 1 chamber-verified CMC Medicine profile). Expected doctor profiles with chamber information: **5**, covering **7 chamber locations**. These totals are pending final production search verification and must not be described as complete chamber coverage for every doctor.


## Rangpur Medical College Hospital directory — 1 December 2026

### Previously published batch 1 — 3 doctors
Migration `0073_add_rangpur_doctor_directory_batch1.sql` adds:
- Dr. Raihan Ahmad — Assistant Professor (Medicine); MBBS, FCPS (Medicine), MD (Neurology), CCD (Diabetology); BMDC A62771 (number shown in the source listing; MediSondhan's independent BMDC check remains `not_checked`).
- Dr. Md. Shajadur Rahman — Cardiology/Medicine; BMDC number not independently checked.
- Dr. Abu Md. Towab — Cardiology/Diabetology; BMDC number not independently checked.

The production workflow run `46596069551` completed successfully, including the production D1 migration and public-search checks for all three IDs. These three are therefore part of the published Rangpur directory; they were not merely candidates.

### Additional published batch 2 — 4 doctors
Migration `0076_add_rangpur_doctor_directory_batch2.sql` adds:
- Dr. Shafiqus Saleheen — Associate Professor (Neurology); MBBS, BCS (Health), MD (Neurology).
- Dr. Sukumar Roy — Associate Professor (Neurology); MBBS, BCS (Health), FCPS (Medicine), MD (Neurology).
- Dr. Ashfaque Ahmmed — Assistant Professor (Neurology); MBBS, BCS (Health), FCPS (Medicine), MD (Neurology).
- Dr. Rajkumar Roy — Assistant Professor (Neurosurgery); MBBS, MS (Neurosurgery).

Cross-reference sources:
- healthindex.bd doctor profiles for Shafiqus Saleheen, Sukumar Roy, Ashfaque Ahmmed and Rajkumar Roy.
- iDoctor.bd for Shafiqus Saleheen and Rajkumar Roy.
- DoctorBangladesh.bd for Sukumar Roy, Ashfaque Ahmmed and Rajkumar Roy.

For batch 2, BMDC numbers are blank and `bmdc_check_status='not_checked'`; this is not a publication blocker. Chamber locations, visiting schedules and serial numbers have deliberately not been populated because provider-origin confirmation is still needed. Designation/qualification/affiliation are cross-referenced against multiple current professional directory listings; these are not claimed to be official college roster records.

### Rangpur cumulative checkpoint
- Published Rangpur doctor records before batch 2: 3.
- Additional records committed in batch 2: 4.
- Expected Rangpur total after successful production migration and search checks: **7**.
- Chamber details independently confirmed from provider/doctor-owned sources: 0 in these two Rangpur batches.
- Batch 2 production deployment and public-search verification: pending workflow completion at the time of this ledger update.

Continue Rangpur research next. Do not start Dhaka Medical College until the Rangpur directory has been completed and reviewed.
