# Clinical monograph checkpoint — 2026-12-06

## Separate Paracetamol + Caffeine profile

- Draft: `docs/clinical-profile-drafts/paracetamol-500mg-caffeine-65mg-immediate-release-tablet.json`
- Commit: `69483ec55cda588864c58280e3510910bd4be839`
- Product identity: Paracetamol 500 mg + Caffeine 65 mg immediate-release oral tablet.
- Candidate association: Napa Extra — Beximco Pharmaceuticals PLC.
- Contains all 15 required clinical sections plus Mode of Action.
- Pregnancy and lactation sections account for caffeine from the tablet plus all dietary/medicinal sources, placental transfer, breastmilk transfer, and slower caffeine clearance in newborn/preterm infants.
- Manufacturer product PDF supports the exact strength and commercial pack; MedEx/MIMS corroborate local product information. WHO, NIH/ODS, MotherToBaby, LactMed and CDC support the caffeine evidence.
- Status: `draft_needs_clinical_review`. Local approved leaflet, clinician review, exact DGDA registration and brand-specific storage details remain unconfirmed.
- This combination profile must not be reused for plain Paracetamol 500 mg.

## Resource and deployment guardrails

No Production D1 query/write, Turso query/write, migration, or failover workflow was run. This is a GitHub draft only; it is not live-published.

## Next

Review all five clinical drafts and reconcile exact brand records before one batch publication. Do not run any Turso failover proof; preserve monthly quota.
