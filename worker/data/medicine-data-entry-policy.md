# MediSondhan — Global Medicine Data Entry Policy

**Mandatory for every generic, every brand, every strength, and every dosage form.** This is a standing product/data rule, not a one-time Paracetamol exception.

## 1. Doctor-first dosage visibility

Doctors and registered healthcare professionals are primary users of MediSondhan medicine details. Dosage information is a clinician-facing reference. A doctor opening any brand/form of a generic must be able to see the complete generic-level dosage reference immediately, without having to search for a separate tablet, syrup, suspension, drops, or suppository product.

For every brand record belonging to the same generic:
- `adult_dosage` and `paediatric_dosage` must contain the **same complete, identical shared dosage-reference content**.
- That shared content must include clearly separated adult and paediatric guidance, and all relevant routes/forms/concentrations and weight-/age-based distinctions where applicable. It must not be limited to the currently opened brand's form.
- Keep the dosage content consistent across every brand, strength, and form of that generic. A doctor opening a tablet, syrup, suspension, or drops brand sees the same complete generic-level reference.
- Never copy dosage content across different generics. Combination products require their own combination-specific reference.
- Dosage must be supported by authoritative clinical/product sources and must preserve relevant maximum-dose limits, contraindications, renal/hepatic adjustments, age/weight restrictions, route-specific cautions, and other clinically material qualifications. Do not invent, simplify away, or infer missing doses.
- If evidence is insufficient, mark the dosage reference for clinical review; do not fabricate a value to satisfy completeness.
- These two fields are clinician-facing reference data, not instructions for self-medication by the public.

## 2. Public safety warning — mandatory on every medicine

Display this exact Bengali warning prominently on every generic/brand/form medicine detail view:

> রেজিস্টার্ড চিকিৎসকের পরামর্শ ব্যতীত কোন ওষুধ সেবন করবেন না

The warning supplements, and never replaces, the clinician-facing dosage reference or the 13 mandatory medicine information sections.

## 3. Mandatory 13 medicine information sections

Every medicine brand detail must retain all 13 required sections:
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

The Adult Dosage and Paediatric Dosage sections must follow Section 1 above and carry the same shared generic-level dosage reference. Price remains a separate field/button and must include a sourced product-specific price, pack size, source, and checked date; never guess or reuse a price from a different strength/form/pack.

## 4. Data integrity and publication

- Preserve exact generic identity, active ingredient(s), strength, dosage form, manufacturer, and product identity checks.
- Pending/unverified candidates may have sourced price/reference data collected, but must remain pending and unpublished until identity verification is complete.
- Never change verification status merely because dosage fields or prices have been filled.
- Do not label structural field presence as clinical approval. Clinical content requires appropriate professional review/sign-off before being described as clinically approved.
- Every import, migration, batch update, and UI change must be checked against this policy before it is accepted.

## 5. Required update checklist

Before completing any medicine-data update, confirm:
- [ ] This policy has been read.
- [ ] All 13 mandatory sections are present and meaningful.
- [ ] Adult Dosage and Paediatric Dosage contain the same complete generic-level reference for every brand/form of that generic.
- [ ] A doctor can reach all relevant form/route doses from any brand detail without searching another form.
- [ ] The exact public Bengali safety warning is displayed.
- [ ] Price is product/strength/form/pack-specific, sourced, and dated; no guessed or cross-form price.
- [ ] Pending records remain pending; no accidental publication or verification-status change.
- [ ] Production data and public UI have been checked after deployment.

**Policy owner:** MediSondhan product/data governance  
**Applies to:** All current and future generic medicines and all brand records.
