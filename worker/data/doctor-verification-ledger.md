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