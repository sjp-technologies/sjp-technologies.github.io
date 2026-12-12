# MediSondhan — Doctor Professional Verification Protocol

Status: implementation specification; no government registry integration has been connected and no practitioner has been verified by this document.

## 1. Authority mapping (Bangladesh)

| Practitioner category | Relevant authority | Official reference / verification starting point |
|---|---|---|
| MBBS | Bangladesh Medical & Dental Council (BM&DC) | https://www.bmdc.org.bd/ and https://reg.bmdc.org.bd/ |
| BDS | Bangladesh Medical & Dental Council (BM&DC) | https://www.bmdc.org.bd/ and https://reg.bmdc.org.bd/ |
| Unani | Bangladesh Board of Unani and Ayurvedic Systems of Medicine | https://bbuasm.portal.gov.bd/ |
| Ayurvedic | Bangladesh Board of Unani and Ayurvedic Systems of Medicine | https://bbuasm.portal.gov.bd/ |
| Homeopathic | Bangladesh Homoeopathic Medical Education Council (BHMEC) | https://bhmec.gov.bd/ and https://www.bhmec.gov.bd/home/forms |

Legal/official basis:
- BM&DC describes its statutory role in registering doctors and maintaining standards: https://www.bmdc.org.bd/
- The Unani/Ayurvedic Board is a statutory body under the Ministry of Health and Family Welfare and registers practitioners under the 1983 Ordinance: https://bbuasm.portal.gov.bd/
- The Bangladesh Homoeopathic Practitioners Ordinance, 1983 was repealed by the Bangladesh Homoeopathic Medical Education Act, 2023. The 2023 Act assigns the Council responsibility to register practitioners and maintain/publish the register: https://bdlaws.minlaw.gov.bd/act-1482/act-chapter-print-2510.html and https://bdlaws.minlaw.gov.bd/act-print-1482.html
- BHMEC official site identifies the Council and publishes doctor registration forms: https://bhmec.gov.bd/

Important: Do not use the repealed 1983 Homoeopathic Ordinance as the current legal basis. Use the 2023 Act and current BHMEC process.

## 2. Verification responsibility

1. **System** — validates required fields, category-specific number presence, safe input format, duplicate submissions, and whether an official lookup integration is available. A format pass is not a credential verification.
2. **Official-source check** — when a lawful, reliable public register or authorized API is available, retrieve only the minimum matching information. Save the source URL/identifier, lookup timestamp, and match outcome. Do not scrape behind login, bypass CAPTCHA, or claim an unavailable source was checked.
3. **AI assistance** — may compare submitted name/category/qualification against retrieved official data and flag discrepancies for a human. AI cannot mark a practitioner verified or approve publication.
4. **Admin** — checks evidence and resolves uncertain/mismatched records; final authority for MediSondhan's verification decision and publication approval.

## 3. Verification outcomes

- `not_checked`: no official check attempted.
- `system_match_candidate`: official source returned a plausible match; requires Admin confirmation unless a future audited policy explicitly permits a narrower automated approval.
- `manual_review`: official source unavailable, incomplete, or ambiguous.
- `evidence_requested`: additional evidence or clarification requested.
- `verified`: Admin confirmed the applicable professional registration and identity.
- `failed`: reliable evidence establishes a mismatch, invalid/removed registration, or non-eligible credential; reason must be recorded.

Submission/review status is separate:
- `pending_review`, `reviewing`, `needs_changes`, `approved`, `rejected`.

A doctor must not receive a public verified badge or be published as a verified doctor until professional verification is `verified` and the profile is approved. Do not equate `system_match_candidate` with `verified`.

## 4. Evidence record to retain

For each verification attempt:
- submission ID and practitioner category;
- authority code (BMDC, BBUASM, BHMEC);
- submitted registration number (restricted access);
- method: official_public_register, official_written_response, official_document_review, or manual_contact;
- source URL/reference and checked_at timestamp;
- result and concise discrepancy note;
- checker identity and Admin decision identity/timestamp.

Do not store full identity-document images unless necessary and specifically requested. Prefer a minimal verification note and a restricted evidence reference. Never expose internal evidence or reviewer notes on the public profile.

## 5. Category-specific notes

### BM&DC (MBBS/BDS)
Use the official BM&DC website and its medical/dental registration entry points. Do not use unrelated third-party registration lookup sites as authoritative proof. BM&DC's Telemedicine Guidelines state that technology platforms must conduct due diligence before listing registered medical doctors and provide their name, qualification, registration number, and contact details.

### Unani/Ayurvedic
The official Board's mandate includes registration of Unani and Ayurvedic practitioners. The 1983 Ordinance recognizes separate Category A and Category B registers. Capture the category/classification when the official register provides it; do not treat an educational certificate alone as proof of current registration.

### Homeopathic
Use the current BHMEC authority under the Bangladesh Homoeopathic Medical Education Act, 2023. The previous 1983 Ordinance is repealed. Verify the practitioner against the Council's current register/list or obtain confirmation from its Registrar. A course certificate alone is not equivalent to current practitioner registration.

## 6. Operational limitations and launch gate

At this stage, the official sources have been identified, but no public lookup API or stable machine-readable registry has been confirmed for all three authorities. Therefore:
- do not promise automatic verification at launch;
- use system-assisted checks only where a real official lookup is technically accessible;
- route unavailable/ambiguous lookups to Admin manual review;
- contact the relevant Registrar/authority to establish a documented verification channel before claiming automated verification;
- maintain the final Admin decision and audit history.

No external authority has endorsed MediSondhan, and this protocol does not imply an official partnership.
