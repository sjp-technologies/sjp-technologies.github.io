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


## 9. Existing infrastructure audit (repository inspection: 2026-11-29)

The existing SJP Technologies website repository contains a Cloudflare Worker under `worker/`:
- Worker name: `sjp-website-api` (from `worker/wrangler.toml`).
- The Worker currently binds a SQLite-backed Durable Object named `VISITOR_STORE`.
- The current Durable Object is used by the website's visitor statistics, admin audit/configuration, page CMS and site-content APIs.
- The deployment workflow validates the Worker JavaScript, deploys with Wrangler, then checks the Worker health endpoint and three public CMS read endpoints.
- The checked-in Wrangler configuration has no D1 database, KV namespace, or R2 bucket binding.
- Searches of the repository's indexed default-branch code found no Firebase/Firestore configuration or health-platform API implementation.

This audit inspects repository configuration and source code only. It does not reveal or validate Cloudflare dashboard resources, Worker secrets, Firebase console settings, live database instances, or the result of the most recent production deployment. No secret values were read or exposed. The deployment workflow's existence is not proof that a live deployment currently succeeds.

## 10. Recommended backend decision

Recommendation: keep the existing website Worker as the shared API entry point, but create a **separate Cloudflare D1 database** for the health platform after explicit approval. Keep the existing `VISITOR_STORE` Durable Object and its website data isolated; do not put health records into the visitor/CMS database.

Why:
- The health data model is relational: doctors link to facilities, tests link to facilities, and search results need filters and review states.
- D1 provides SQL tables, constraints, indexes and transactions suited to these relationships.
- The existing Worker can expose the same secured API to the website and Android app, so neither client needs database credentials.
- This avoids coupling healthcare content to the website's visitor-counter/CMS storage.

D1 is a recommendation based on the repository evidence, not a verified existing resource. Before implementation, confirm current Cloudflare account limits/pricing and create a separate non-production database only after approval. Do not enable paid services without explicit permission. Firebase/Firestore remains a possible alternative, but no health-platform Firebase integration was found in this repository; the already configured Firebase permissions mentioned for other SJP website controls must not be treated as proof that this platform's database exists.

## 11. Next implementation gate

Before creating resources or changing the deployed Worker:
1. Confirm the target Cloudflare account has D1 available under the intended free/no-paid setup.
2. Create a dedicated development D1 database and bind it to the Worker in a non-production branch/environment.
3. Add schema migrations, then test read-only public endpoints and authenticated admin writes.
4. Keep private/patient health records out of scope; seed only a small set of independently verified public information.


## 12. Development database provisioned (2026-11-29)

The user created the dedicated Cloudflare D1 database and supplied its dashboard details:
- Database name: `medisondhan-dev`
- Database ID: `15f2d687-0633-4d81-8c71-ed282e390f3b`
- Dashboard reports 0 tables, 0 queries, 0 rows read/written, and 12.29 kB current storage at the time shared.
- The database is separate from the existing `VISITOR_STORE` Durable Object.
- The user selected Asia Pacific as the location hint; the pasted overview does not independently expose a location field.

A first SQL migration has been committed at `worker/migrations/0001_initial.sql`. It defines the initial public-information schema and indexes for facilities, doctors, diagnostic tests, medicines, health articles, emergency services, search indexing, admin users and audit logs. It contains no patient-record tables or seed data.

Verified D1 schema status (2026-11-29):
- The user applied the initial schema SQL in the dedicated `medisondhan-dev` D1 Console.
- A fresh `sqlite_master` query verified all 9 application tables: `facilities`, `doctors`, `diagnostic_tests`, `medicines`, `health_articles`, `emergency_services`, `search_index`, `admin_users`, and `audit_logs`.
- A fresh index query verified all 10 expected `idx_*` indexes: `idx_facilities_verified_type_district`, `idx_doctors_verified_name_bn`, `idx_tests_verified_name_bn`, `idx_medicines_verified_generic_bn`, `idx_articles_verified_category`, `idx_emergency_verified`, `idx_search_type_district_area`, `idx_search_display_bn`, `idx_search_display_en`, and `idx_audit_actor_created`.
- Cloudflare's internal `_cf_KV` and SQLite's `sqlite_sequence` also appear in the table listing; these are not application tables.
- The Worker has NOT yet been bound to this D1 database or redeployed.
- No API routes have been changed.
- Do not deploy or run writes against the production Worker until a controlled development binding and deployment plan has been reviewed.
