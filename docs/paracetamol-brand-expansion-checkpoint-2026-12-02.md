# MediSondhan medicine catalogue expansion checkpoint — 2026-12-02

## Current generic under review
**Paracetamol (প্যারাসিটামল)** — continue this generic before moving to the next one.

## Candidate-source findings (not publication counts)
- Curex BD currently reports **491 Paracetamol brand/product entries** in its independent directory. This is a discovery lead only, not a DGDA verification result.
- Medicine.info.bd currently lists **245 Paracetamol products**. Its page includes brand, strength, dosage form and manufacturer fields; this is a separate third-party count and must not be added to the Curex count.
- MedEx provides product-level listings for examples including Ace, Ace Power, Ace XR and others. These are useful cross-checks, not a substitute for the national regulatory record.
- User-prioritized names to check first: **Ace, Fast, Xcel, Reset, Renova**.

## Regulatory source of truth
DGHS's Bangladesh Core FHIR Implementation Guide v0.5.0 identifies the national DGDA Registered Drugs ValueSet and states that it contains 39,196 finished pharmaceutical drug product concepts maintained in the national OCL terminology server. The guide identifies DGDA as the registration-data source and DGHS as curator/mapper.

- ValueSet guide: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- National OCL collection: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/
- OCL API docs: https://docs.openconceptlab.org/en/latest/oclapi/apireference/collections.html

The OCL collection is the next verification source to query by product/brand. A third-party directory listing alone does not establish a DGDA registration match.

## Publication rule
- Do not promote a brand to verified or public alternatives until its exact active ingredient(s), strength, dosage form, manufacturer, human/veterinary category and national registry product identity are matched.
- Preserve each distinct strength and dosage form as a separate product record.
- Keep human allopathic, veterinary and traditional-medicine products separate.
- If no national registry match is found, label the record “DGHS/DGDA নথিতে মেলেনি”; do not invent a registration number.
- Keep unverified candidates pending; publish verified records in small batches without waiting for the entire generic.
- Do not publish prices without a dated, source-backed current price.

## Counts at this checkpoint
| Measure | Count | Status |
|---|---:|---|
| Curex Paracetamol discovery entries | 491 | Third-party candidates; not imported/published |
| Medicine.info.bd Paracetamol products | 245 | Separate third-party cross-check; not added to 491 |
| User-prioritized brand names | 5 | Ace, Fast, Xcel, Reset, Renova; verify product variants individually |
| Newly verified/published in this checkpoint | 0 | No direct national registry record match was obtained in this pass |

## Next actions
1. Query the national OCL collection for Paracetamol concepts and retrieve full concept details.
2. Match Ace, Fast, Xcel, Reset and Renova variants to the registry by product identity and exact formulation.
3. Stage only matched national-registry records; keep unresolved candidates pending.
4. Continue the remaining Paracetamol candidates until the generic is complete, then move to the next generic.
