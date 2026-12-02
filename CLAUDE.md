# MediSondhan — Claude Code Project Guide

## Project status and identity
- Working title: MediSondhan (মেডিসন্ধান), provisional only; not a final brand approval.
- This repository also contains the SJP Technologies public website. Keep MediSondhan work scoped to its approved files and feature branch.
- Active development branch: `feature/medisondhan-dev-worker`.
- Development Worker: `sjp-website-api-dev`, config `worker/wrangler.dev.toml`, D1 database `medisondhan-dev`.
- Production Worker: `sjp-website-api`, config `worker/wrangler.toml`. Production must remain unchanged unless the owner explicitly authorizes a production task.

## Mandatory safety rules
1. Inspect branch, working tree, latest commit, workflow files, Worker config and relevant docs before edits.
2. Keep development and production resources strictly separate. For MediSondhan development deployment use only `wrangler.dev.toml` and the guarded workflow on `feature/medisondhan-dev-worker`.
3. Never run `wrangler deploy` with default config. Never merge the dev Worker config into production or deploy from another branch.
4. Do not change production Worker, DNS, domains, branding, public launch state, paid services, or publish MediSondhan without explicit approval.
5. The product name is provisional. Do not finalize it, buy a domain, or rebrand existing pages.
6. Public client access is read-only. Any future write route requires authentication, authorization, validation, rate limits and audit logging.
7. Do not collect patient records or sensitive personal health data in the initial public information platform.
8. Do not present generated content as medical advice, diagnosis, individualized dosage or treatment. Use authoritative sources and human review.
9. Never infer missing medicine ingredients, strength, dosage form, manufacturer, regulatory code, or human/veterinary category.
10. Every medicine product begins as pending_review. Publish/mark verified only after matching authoritative regulatory identity and all required fields.
11. Alternative-brand equivalence requires exact active ingredient set, strength and dosage form match. Combination products must match all ingredients and strengths.
12. Bangla/Banglish transliterations are search aliases, not proof of medicine equivalence.
13. Preserve source snapshots, source references, import dates and verification timestamps. Do not display prices without current dated evidence.
14. Never expose or commit Cloudflare tokens, Firebase credentials, service-account JSON, database secrets, passwords or personal data.
15. Do not claim live deployment, health checks, API tests, D1 verification or security tests unless outputs prove them.
16. Keep changes small, review diffs, run relevant tests, and report exact evidence in Bengali.

## Known data and source policy
Read `docs/health-platform-data-schema.md`, `docs/medicine-catalogue-sources-and-verification.md`, and `docs/medisondhan-dev-worker.md` before schema, catalogue or deployment changes. Follow official DGDA/DGHS registry identity and the documented source/verification policy. Research articles are not automatically reusable datasets.

## Development deployment guard
The documented development deployment uses `worker/wrangler.dev.toml` and a guarded GitHub Actions workflow. Confirm the exact branch, Worker name and D1 database ID before any deploy action. Do not run deployments as part of ordinary audits.

## User communication
Give concise Bengali reports with: সম্পন্ন / বাকি / যাচাই. Clearly separate static review from live verification. End with one next actionable task.
