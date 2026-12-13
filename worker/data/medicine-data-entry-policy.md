# MediSondhan — Global Medicine Data Entry Policy

**Mandatory for every generic, brand, strength, and dosage form.**

## 1. Trusted-source ingestion and direct publication

- MedEx Bangladesh and other established medicine catalogues, official manufacturer product information, and recognized drug references are accepted data sources for catalogue ingestion.
- When a product's brand, generic, strength, dosage form, manufacturer, and available price are taken from an accepted established source, import and publish the catalogue record directly. Do not hold it in `pending_review` for a redundant second administrative review.
- Record source provenance internally. Do not expose source attribution or source links on public medicine pages.
- Do not claim a DGDA registry match unless one was actually established. Source-catalogue publication and DGDA registry matching are separate facts.
- A source-backed catalogue record may be published without a second review. This does not mean every clinical statement has been independently clinically approved.
- Never invent missing product facts, prices, or clinical doses. If a value is unavailable, show it as unavailable rather than blocking the whole catalogue record.
- This policy removes the routine second-review publication gate for source-backed medicine catalogue data. It does not remove the obligation to correct a demonstrable source error or a safety issue when discovered.

## 2. Doctor-first dosage visibility

Adult Dosage and Paediatric Dosage must contain the same complete shared generic-level reference for every brand of the same generic.

For every brand record belonging to the same generic:
- `adult_dosage` and `paediatric_dosage` must contain the same complete shared generic-level dosage-reference content.
- The shared content must clearly separate adult and paediatric guidance and cover relevant routes/forms/concentrations and age-/weight-based distinctions where applicable.
- Keep dosage content consistent across every brand, strength, and form of that generic. A doctor opening any product sees the generic-level reference.
- Never copy dosage content across different generics. Combination products require their own combination-specific reference.
- Dosage must be supported by authoritative clinical/product references. Preserve maximum-dose limits, contraindications, renal/hepatic adjustments, age/weight restrictions, route-specific cautions, and other clinically material qualifications.
- Do not invent, simplify away, or infer missing doses. Where a reliable dose is not established, state that it is not established in the reference material; do not fabricate one.
- These fields are clinician-facing reference data, not instructions for self-medication by the public.

## 3. Public safety warning

Display this exact Bengali warning prominently on every medicine detail view:

> রেজিস্টার্ড চিকিৎসকের পরামর্শ ব্যতীত কোন ওষুধ সেবন করবেন না

## 4. Mandatory 14 medicine information buttons

This policy defines the 14 mandatory medicine information buttons for every published brand detail.

Every medicine brand detail must show all 14 buttons, in this order:
1. Route of Administration
2. Indications
3. Mechanism of Action
4. Therapeutic Class
5. Adult Dosage
6. Paediatric Dosage
7. Side Effects
8. Contraindications
9. Warnings and Precautions
10. Drug Interactions
11. Pregnancy and Breastfeeding
12. Storage
13. Overdose Management
14. Price

The 14th Price button is always present on every medicine brand detail. Price is mandatory. Show the exact product price (brand + strength + form + pack size), currency, and last-checked date. If a reliable price is unavailable, still show the button and state “মূল্য পাওয়া যায়নি” / “Price information is currently unavailable”. Never guess or reuse a price from a different product.

## 5. Data integrity

- Preserve generic identity, active ingredient(s), strength, dosage form, manufacturer, and product identity as represented by accepted source catalogues.
- Source-backed records are published directly; do not assign `pending_review` solely to require a second review.
- Do not label structural field presence as clinical approval.
- Correct records promptly when a credible source correction or safety issue is identified.
- Keep provenance internally; do not show source names or promotional links on public pages.

**Policy owner:** MediSondhan product/data governance  
**Applies to:** All current and future generic medicines and all brand records.
