# MediSondhan Doctor & Medicine Registration — Foundation Plan

Status: **Feature branch implementation in progress; not deployed and not applied to any database.**
Feature branch: `feature/doctor-medicine-registration-foundation`
Baseline: `8990f0477cea5fb6fc93f4858ae572fb7a9c1f05` (Production branch snapshot)

## Email provider assessment (13 Dec 2026)

| Provider | Free transactional allowance | Important condition | Assessment |
|---|---:|---|---|
| Brevo | 300 sends/day | Sender domain must be owned and authenticated; free messages carry Brevo branding | Best first candidate for a small launch |
| Resend | 3,000/month, 100/day | Custom sender domain must be verified for arbitrary recipients | Good developer API alternative |
| Cloudflare Email Sending | Free only to verified destinations on Workers Free; Workers Paid includes 3,000/month | Arbitrary recipients require Workers Paid | Not suitable for zero-cost public registration |

Official references:
- Brevo limits: https://help.brevo.com/hc/en-us/articles/208580669-FAQs-What-are-the-limits-of-the-Free-plan
- Brevo domain authentication: https://help.brevo.com/hc/en-us/articles/12163873383186-Authenticate-your-domain-with-Brevo-Brevo-code-DKIM-DMARC
- Resend pricing: https://resend.com/pricing
- Cloudflare pricing: https://developers.cloudflare.com/email-service/platform/pricing/

**Recommendation:** prepare a provider-neutral email adapter and use Brevo Free as first candidate only after the project has a domain it owns and can authenticate. Resend is the fallback. The existing `*.github.io` hostname is not a domain we control for DNS authentication. Do not sign up, buy a domain, add DNS records, or store provider secrets without explicit approval. No provider is connected yet.

## Authentication design

- First release: email + password account registration/login; email OTP is not mandatory initially.
- Store passwords only as PBKDF2-SHA-256 hashes (210,000 iterations, per-user random salt); never store or log plaintext passwords.
- Future phase after the user owns and authenticates a sending domain: enable mandatory email OTP or one-time login link. The OTP tables and provider-neutral adapter boundary are reserved now; real delivery is not active.
- Store only SHA-256 hashes of one-time tokens and session tokens; never store or log raw tokens.
- One-time token: 15-minute expiry, single use, purpose-bound, limited attempts.
- Session: opaque random token, hashed at rest, revocable, expiry and last-seen tracking.
- Normalize email server-side; enforce per-email and per-IP rate limits, resend cooldown, generic responses to prevent account enumeration, strict origin checks, and bot protection.
- Provider API key exists only as a Worker secret; never in HTML, JavaScript bundles, or APK.
- Provider failure must not mark an email verified or accept a submission.

## Doctor submission — approved scope

- Separate private submission queue; never write public submissions directly into the live `doctors` table.
- Submitter selects doctor themself or representative acting on the doctor's behalf.
- Active account session and all mandatory fields required; email verification is intentionally not mandatory in the first release. Server repeats every validation.
- Private payload storage and duplicate detection before review.
- Included categories: MBBS, BDS, Unani, Ayurvedic, and Homeopathic.
- Applicable professional registration number is mandatory for every included category:
  - MBBS/BDS: BM&DC registration.
  - Unani/Ayurvedic: Bangladesh Board of Unani and Ayurvedic Systems of Medicine registration.
  - Homeopathic: Bangladesh Homoeopathic Medical Education Council (BHMEC) registration under the 2023 Act.
- A typed number or format match alone is never proof. System may validate format and check official sources where technically available; AI may flag inconsistencies only; an authorized Admin makes the final verification decision.
- Designation and at least one workplace are mandatory.
- Institution, designation and at least one workplace are mandatory. Date of birth, personal address, profile photo, certificate images, additional identity documents, and experience remain optional in the first release.
- DGHS facility licence is a workplace/facility attribute, not a substitute for an individual practitioner's professional registration.
- Generate MediSondhan internal Doctor ID only when an approved record is created; keep it private.
- No public profile or verified badge before formal credential verification and reviewer approval.
- Verification and publication approval are separate decisions.

## Medicine submission

- Separate private queue; never write directly into `medicines` or `medicine_brands`.
- Collect generic, brand, manufacturer, composition, strength, dosage form, pack size, price range and DGDA registration details when available.
- DGDA matching is an internal review aid, not an automatic publication blocker by itself.
- Detect duplicates against existing generic and brand records.
- Reviewers curate the canonical generic clinical profile; submitters are not asked to author locked clinical sections.
- Merge approved product details without overwriting existing verified clinical content.
- Preserve 13 clinical sections plus Price; use `price_min_amount` / `price_max_amount`.

## Review and audit

- Dedicated doctor and medicine queues; do not repurpose the existing facility/doctor verification queue.
- Statuses: pending_review, reviewing, needs_changes, approved, rejected.
- Doctor professional verification states must distinguish not_checked, system_match_candidate, manual_review, verified, failed, and evidence_requested.
- Every reviewer action records actor, timestamp, note, and before/after state in the audit trail.
- Approval checks mandatory data, duplicate resolution, and professional/product verification.
- Unreviewed records never enter public search.

## API outline (not implemented yet)

Account: POST `/health-platform/auth/register`, POST `/health-platform/auth/login`, POST `/health-platform/auth/logout`, GET `/health-platform/auth/session`. Future OTP: provider-neutral verification request/consume endpoints, disabled until a sending domain/provider is configured.
Contributions: POST `/health-platform/doctor-submissions`, GET `/health-platform/my-doctor-submissions`, POST `/health-platform/medicine-submissions`, GET `/health-platform/my-medicine-submissions`.
Admin: GET/POST `/admin/doctor-submissions`; GET/POST `/admin/medicine-submissions`.

## Shared website and Android

- Same Worker API and central database for both clients.
- Website gets sign-in/registration pages and navigation links.
- Android app gets explicit Doctor Registration and Medicine Registration entries and uses shared API/session logic.
- Both clients feed the same Admin queues.
- Server-side schema/API updates need no APK update; native navigation/UI changes may need a new APK.

## Implementation gates

1. Owned sending domain and email provider required before production email delivery; development can use a non-delivering mock adapter.
2. Mandatory doctor fields and included practitioner categories approved by user.
3. Apply migration only to isolated Dev; test schema, validation, rate limits, duplicates and access control.
4. Implement Worker auth/email adapter and submission endpoints.
5. Build website forms and Admin queues.
6. Add Android navigation/integration and device-test.
7. Test staging end-to-end; only then plan production release.

## Safety boundary

This branch contains the proposed SQL foundation and planning documents only. No database migration was executed, no email provider account was created, no secrets were changed, no production files were modified, and no deployment was triggered.


## Implementation progress (13 Dec 2026)

- Added `worker/src/public-registration.js` on the feature branch with email/password registration, PBKDF2 password hashing, rate-limited login/register, hashed 14-day bearer sessions, logout/session lookup, doctor and medicine private submission endpoints, user submission history, and Admin-only queue/review status endpoints.
- Wired the handler into the Worker request router and allowed the central owner Admin token to access the private queues.
- Updated migration 0184 to store password hashes. It remains unapplied.
- Added `contribute.html` to the public frontend feature branch with account, doctor and medicine forms, and links from the doctor/medicine landing pages.
- Added private doctor/medicine submission queues to the owner Admin feature branch.
- Not yet complete: full automated integration/security tests, Admin credential-evidence verification and final approval/curation-to-public-record workflow, complete privacy-policy update, staging migration and end-to-end tests, Android navigation, production merge/deploy.
- Do not enable public submission links on the live site until the backend migration and frontend are deployed together and the full staging test passes.
