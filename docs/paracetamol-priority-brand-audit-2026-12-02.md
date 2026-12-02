# Paracetamol priority-brand audit — 2026-12-02

## Scope
First-priority user-requested brands: Ace, Fast, Xcel, Reset, Renova. This is a candidate-level audit only. No product is marked verified or published by this note.

## Findings from current public cross-checks

| Brand family | Publicly listed candidate variants | Manufacturer shown by public directory | Evidence status |
|---|---|---|---|
| Ace | IV infusion 10 mg/ml; 1 gm/100 ml; other Ace/Ace XR/Ace Power variants require exact per-product review | Square Pharmaceuticals PLC | Third-party candidate evidence only |
| Fast | Tablet 665 mg; drops 80 mg/ml; syrup 120 mg/5 ml; suppositories 125/250/500 mg; Fast One 1000 mg tablet; other variants need exact review | ACME Laboratories Ltd. | Third-party candidate evidence only |
| Xcel | Syrup/suspension 120 mg/5 ml; suppository 125 mg; Xcel 500 suppository; Xcel ER 665 mg tablet; Xcel PD drops 80 mg/ml | Advanced Chemical Industries PLC (ACI) | Third-party candidate evidence only |
| Reset | Tablet 500 mg; suspension/syrup 120 mg/5 ml; paediatric drops 80 mg/ml; IV infusion 10 mg/ml (1 gm/100 ml); Reset ER 665 mg tablet | Incepta Pharmaceuticals Ltd. | Third-party candidate evidence only |
| Renova | Tablet 500 mg; syrup/suspension 120 mg/5 ml; paediatric drops 80 mg/ml; suppositories 60/125/250/500 mg; IV infusion 10 mg/ml (1 gm/100 ml); Renova Max 1000 mg tablet; Renova XR 665 mg tablet | Opsonin Pharma Ltd. | Third-party candidate evidence only |

## Important verification boundary
- DGHS's Bangladesh Core FHIR IG v0.5.0 identifies the national DGDA Registered Drugs ValueSet as containing 39,196 finished pharmaceutical product concepts maintained in the national OCL terminology server.
- The official ValueSet page says validation/lookup is performed against the national OCL terminology server and that full ValueSet expansion is not supported due to size.
- The official OCL collection web UI loads as a JavaScript app in the available browser view; direct concept-query results were not retrievable in this pass.
- Third-party directories (RxAI Practice, MedEx, Curex BD, DIMS) list the candidate products and, in some cases, display DGDA registration claims/IDs. These are discovery/cross-check leads, not a substitute for a direct national registry concept match.
- Therefore **0 of these priority brand variants are promoted to verified/published in this pass**. No registration number is inferred or copied as an official confirmation.

## Next verification actions
1. Obtain searchable access to the national OCL concept endpoint or an official DGDA/OCL export.
2. Search each exact brand and manufacturer; retrieve full concept metadata for every strength/form.
3. Match generic, active ingredient, strength, dosage form, manufacturer, product identity and registration identifier.
4. Publish only individually matched records; retain all others as pending_review.
5. Continue with the remaining Paracetamol candidates only after the five priority brand families have been processed.

## Sources consulted
- DGHS DGDA Registered Drugs ValueSet: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- National OCL collection: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/
- OCL collections API reference: https://docs.openconceptlab.org/en/latest/oclapi/apireference/collections.html
- OCL concepts API reference: https://docs.openconceptlab.org/en/latest/oclapi/apireference/concepts.html
- RxAI Practice Paracetamol brand listings: https://practice.rxai.bd/drugs/brands/41692-reset and https://practice.rxai.bd/drugs/brands/33251-paracetamol
- MedEx Paracetamol brand listings: https://medex.com.bd/index.php/generics/860/paracetamol/brand-names
- Curex BD Reset IV listing: https://curex.bd/brands/147479/reset-10-mgml
- Curex BD Renova IV listing: https://curex.bd/brands/212638/renova-iv-1-gm100-ml
