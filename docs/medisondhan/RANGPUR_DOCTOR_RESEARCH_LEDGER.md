# Rangpur Medical College Hospital — Doctor Directory Research Ledger

Last updated: 2026-12-01 (Asia/Dhaka)
Repository: sjp-technologies/sjp-technologies.github.io
Working branch: production/medisondhan

## Non-negotiable workflow
- Finish Rangpur Medical College Hospital first. Do not start Dhaka Medical College until Rangpur work is completed.
- Do not block publication on BMDC lookup. Include a BMDC number only when a reliable source provides it; otherwise leave it NULL/blank and record "not checked" or "not found", never infer non-registration.
- Preserve every source URL, source title, access date, exact identity/qualification/designation claims, and review decision here. Do not repeat completed research after a conversation gap; resume from this ledger and verify only unresolved items.
- Distinguish (a) employed/teaching staff at Rangpur Medical College/Hospital, (b) doctors whose public profile/chamber is in Rangpur, and (c) directory entries merely tagged to the hospital. Do not conflate these.
- Do not add chamber, phone, serial, or schedule data without a source that specifically supports it.
- Publish only through the existing MediSondhan admin/approved production workflow. Never call a record published until production write and public search test both succeed.

## Production blocker / checkpoint
- Migration file exists on this branch: `worker/migrations/0076_add_rangpur_doctor_directory_batch2.sql`.
- File blob SHA: `64fc23a9e75d464257655e134dcaf78c174496c1`.
- Migration includes four doctor records plus search-index entries and an audit log statement.
- The preceding conversation reported GitHub Actions run `46603141873` failed because Cloudflare D1 daily Free-tier row-read limit was exhausted. Treat the four records as **queued in migration / not confirmed publicly published** until a later run applies successfully and public search confirms them.
- Do not rewrite or recreate this migration. When quota resets, inspect the run and apply/retry the existing migration using the repository's supported deployment process. Then search each Bengali and English name in production and record run ID, commit SHA, and results here.
- Previous conversation reported a successful deployment run `46596069551` and claimed three earlier doctors passed public-search checks. This ledger preserves that claim but the identities and evidence need to be reconciled against production data before using those three as a verified institutional roster; do not assume a successful frontend/worker deployment alone proves all three records remain published.

## Batch 2 — four queued doctor records
All four are in migration 0076, with source URLs and access date 2026-12-01. BMDC values intentionally NULL; no chamber/schedule claims added. The migration sets workplace_ids_json to [] so hospital employment linkage is not yet encoded as a verified workplace relation.

1. Bengali: ডা. শাফিকুস সালেহীন
   English: Dr. Shafiqus Saleheen
   Qualifications in migration: MBBS, BCS (Health), MD (Neurology)
   Designation in migration: Associate Professor (Neurology)
   Specialties: Neurology; Neuromedicine
   Sources:
   - healthindex.bd, "Assoc. Prof. Dr. Shafiqus Saleheen — Rangpur profile": https://healthindex.bd/en/doctor/shafiqus-saleheen-neurologist
   - iDoctor.bd, "Dr. Shafiqus Saleheen — Rangpur doctor profile": https://idoctor.bd/doctors/dr-shafiqus-saleheen
   BMDC: blank / not independently checked.
   Chamber/schedule: not asserted.
   Record ID: rangpur-shafiqus-saleheen

2. Bengali: ডা. সুকুমার রায়
   English: Dr. Sukumar Roy
   Qualifications in migration: MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)
   Designation in migration: Associate Professor (Neurology)
   Specialties: Neurology; Neuromedicine; Medicine
   Sources:
   - DoctorBangladesh.bd, "Dr. Sukumar Roy — Rangpur doctor profile": https://doctorbangladesh.bd/doctors/dr-sukumar-roy
   - healthindex.bd, "Associate Professor Dr. Sukumar Roy — Rangpur profile": https://healthindex.bd/en/doctor/sukumar-roy-neurologist
   BMDC: blank / not independently checked.
   Chamber/schedule: not asserted.
   Record ID: rangpur-sukumar-roy

3. Bengali: ডা. আশফাক আহমেদ
   English: Dr. Ashfaque Ahmmed
   Qualifications in migration: MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)
   Designation in migration: Assistant Professor (Neurology)
   Specialties: Neurology; Neuromedicine
   Sources:
   - healthindex.bd, "Dr. Ashfaque Ahmmed — Rangpur profile": https://healthindex.bd/en/doctor/ashfaque-ahmmed-neurologist
   - DoctorBangladesh.com, "Dr. Ashfaque Ahmmed — Rangpur doctor profile": https://www.doctorbangladesh.com/dr-ashfaque-ahmmed/
   BMDC: blank / not independently checked.
   Chamber/schedule: not asserted.
   Record ID: rangpur-ashfaque-ahmmed

4. Bengali: ডা. রাজকুমার রায়
   English: Dr. Rajkumar Roy
   Qualifications in migration: MBBS, MS (Neurosurgery)
   Designation in migration: Assistant Professor (Neurosurgery)
   Specialties: Neurosurgery; Spine Surgery
   Sources:
   - DoctorBangladesh.bd, "Dr. Rajkumar Roy — Rangpur doctor profile": https://doctorbangladesh.bd/doctors/dr-rajkumar-roy
   - healthindex.bd, "Assoc. Prof. Dr. Rajkumar Roy — Rangpur profile": https://healthindex.bd/en/doctor/rajkumar-roy-neurosurgeon
   BMDC: blank / not independently checked.
   Chamber/schedule: not asserted.
   Identity/designation discrepancy to resolve without redoing all research: healthindex title says Associate Professor while migration currently says Assistant Professor; DoctorBangladesh profile designation must be inspected. Do not silently choose either.
   Record ID: rangpur-rajkumar-roy

## Earlier directory research already gathered (do not repeat broad discovery)
- Official Rangpur Medical College site: https://rpmc.edu.bd/
- Official DGHS facility registry search result previously identified Rangpur Medical College Hospital, facility code 10001618, DGHS facility #1612. This confirms facility identity, not doctor roster.
- Third-party directory sources previously inspected:
  - healthindex.bd Rangpur Medical College Hospital directory: 14 entries; third-party chamber/facility directory, not official current payroll roster.
  - MediReviewz Rangpur Medical College Hospital directory: 125 doctor listings / 260 specialty placements; not a confirmed staff count.
  - doctors24.bd: 115 listings; third-party directory.
  - BdDoc24: 131 listings; third-party directory.
- Official 2023 Department of Medicine duty roster and 2021 Surgery duty roster are historical snapshots, not proof of current employment. Their names can be leads only, not automatically published as current staff.
- Official surgery teachers directory: https://surgeryrpmc.gov.bd/index.php/home/all_teachers

## Older three names mentioned as already published — reconcile, don't blindly trust
The previous assistant stated these three were published and public search passed under run 46596069551:
- Dr. Rayhan Ahmed — Neurology & Medicine; a later response gave BMDC A62771 and source ref turn334052search0.
- Dr. Md. Sajadur Rahman — Cardiology & Medicine.
- Dr. Abu Md. Towab — Cardiology & Diabetes.
However, earlier research notes had warned that institutional affiliation for Rayhan Ahmed and Sajadur Rahman was not reliably established, and Abu Md. Towab's Rangpur chamber/profile was found but hospital employment was not established. Therefore reconcile production records and source evidence before calling them confirmed Rangpur Medical College/Hospital staff. Preserve any existing public records; do not delete without review.

## Next actions, in order
1. Resume from migration 0076 and workflow run 46603141873; inspect failure and quota status. Do not rebuild batch 2.
2. Resolve Dr. Rajkumar Roy designation discrepancy from already cited profiles; update migration only if source evidence warrants it.
3. When D1 quota allows, apply migration 0076 via supported workflow; confirm all four records in production search (Bengali and English); record exact run/commit/search outcomes.
4. Reconcile the earlier three production records and their sources.
5. Continue gathering the next Rangpur batch from official department teacher lists and reliable cross-referenced professional profiles. Keep source provenance for every field.
6. At each batch checkpoint, update this ledger and commit it to this branch. Do not start Dhaka Medical College until Rangpur is complete.

## Status vocabulary
- Research lead: candidate only, not ready for publication.
- Source-checked: cited source supports identity/field(s), but institutional affiliation/currentness may remain unresolved.
- Queued: present in migration/import file, not yet proven in production.
- Published: production database write succeeded AND public search test succeeded.
- Rejected: identity/claim/source failed review; preserve reason and source trail.
