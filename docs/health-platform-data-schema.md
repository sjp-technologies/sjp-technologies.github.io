# Shared Health Platform Data Schema (Planning Draft)

Status: Draft for review. This document defines a platform-neutral data model for the Bengali-first health information website and Android app. It does not create a live database, publish the provisional product name, or authorize paid services.

## 1. Design principles
- One canonical data source shared by web and Android clients through a secured API.
- Bengali and English fields are first-class; Banglish is supported through normalized search aliases, not treated as the canonical display language.
- Every public record carries source references, verification status, and created/updated timestamps.
- Public clients are read-only. All create/update/delete operations require authenticated administrator authorization.
- Sensitive personal or patient data is out of scope for the initial release.

## 2. Core collections / tables

### doctors
- id (stable identifier)
- name_bn, name_en
- degrees_bn, degrees_en
- specialties[] (controlled specialty IDs)
- workplace_ids[]
- chamber_locations[] (structured address, area, city, map coordinates if verified)
- appointment_phone_public (optional, verified)
- profile_image (optional)
- source_refs[]
- verification_status: draft | pending_review | verified | rejected
- created_at, updated_at

### facilities
Hospitals, clinics, diagnostic centres and other care facilities.
- id, facility_type
- name_bn, name_en
- address_bn, address_en, area, city, district
- phone_public[], website (optional)
- services[] and linked_doctor_ids[]
- opening_hours (optional, verified)
- geo (optional)
- source_refs[], verification_status, created_at, updated_at

### diagnostic_tests
- id, name_bn, name_en, category_id
- description_bn, description_en
- preparation_bn, preparation_en
- price_amount (optional), currency (BDT), price_source, price_checked_at
- available_facility_ids[]
- source_refs[], verification_status, created_at, updated_at

### medicines
- id, generic_name_bn, generic_name_en
- brand_names_bn[], brand_names_en[]
- dosage_form, strength (where verified)
- general_information_bn, general_information_en
- warnings_bn, warnings_en
- source_refs[], verification_status, created_at, updated_at
- No individualized dosage recommendations or diagnosis/treatment decisions in public search results.

### health_articles
- id, title_bn, title_en
- summary_bn, summary_en
- body_bn, body_en
- category_id, tags[]
- author_or_reviewer, reviewed_at
- source_refs[], verification_status, created_at, updated_at

### emergency_services
- id, service_name_bn, service_name_en
- phone_number, coverage_area, operating_notes_bn, operating_notes_en
- source_refs[], verification_status, last_verified_at

### search_index
A denormalized index generated from verified public records:
- entity_type, entity_id
- display_bn, display_en
- aliases_bn[], aliases_en[], aliases_banglish[]
- normalized_tokens[]
- district, area, specialty_or_category
- searchable_text
- updated_at

### admin_users and audit_logs
- admin_users: uid, role, active, created_at
- audit_logs: actor_uid, action, entity_type, entity_id, before_snapshot, after_snapshot, timestamp
- Roles: editor, reviewer, administrator. Review/publish permission is separate from data entry.

## 3. Shared record metadata
All content records should include:
- verification_status
- source_refs: [{title, publisher, source_url, accessed_at}]
- created_at, updated_at
- created_by, updated_by
- last_verified_at
- data_version

## 4. Search behavior
- Search in Bengali script, English, and common Banglish transliterations.
- Normalize Unicode Bengali text, whitespace, punctuation, and case-fold English text.
- Store curated Banglish aliases for common names and specialties; do not rely only on automatic transliteration.
- Rank exact Bengali/English matches above aliases, then prefix matches, then broader text matches.
- Apply district, area, specialty, facility type and category filters.
- Return only verified records to public users; label pending or stale content only inside admin tools.

## 5. Access and security
- Public API: read-only access to verified, published records.
- Admin API: authenticated; role-based authorization; server-side validation.
- Never place service-account credentials or privileged database keys in the website or APK.
- Rate-limit search and write endpoints; validate and sanitize all inputs.
- Keep audit logs for every administrative change.
- Do not collect patient records, prescriptions, diagnoses, or private medical histories in the initial version.

## 6. API contract (initial)
- GET /api/search?q=&lang=&type=&district=&area=
- GET /api/doctors/{id}
- GET /api/facilities/{id}
- GET /api/tests/{id}
- GET /api/medicines/{id}
- GET /api/articles/{id}
- GET /api/emergency
- Admin write endpoints are intentionally omitted until authentication and review workflow are approved.

## 7. Suggested implementation sequence
1. Confirm database technology and hosting against existing project infrastructure.
2. Implement schema and indexes in a non-production environment.
3. Add admin authentication, roles, validation and audit logging.
4. Import a small verified seed dataset.
5. Connect website and Android clients to the same API.
6. Test Bengali, English and Banglish search, access control, backup and restore.

## 8. Explicitly not done
This draft does not provision a database, create credentials, publish content, enable paid services, or deploy any application changes.
