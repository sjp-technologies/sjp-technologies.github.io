# Medicine brand expansion — verification ledger

Updated: 2026-11-30

## Publication policy
A product may be published only after an exact product-level match against the official DGDA/DGHS registry: trade name, generic/active ingredient, strength, dosage form, manufacturer, and current registration identity. Third-party directories are discovery leads only. Do not infer a DAR number or mark a brand verified from a third-party listing.

## Sequential workflow
Process one generic at a time. Complete verification and publish each confirmed brand for that generic before moving to the next generic. Keep unresolved candidates private. Maintain cumulative totals by generic and overall.

## Current checkpoint: Paracetamol — verification blocked at official registry access
Candidates already staged privately in production (all `pending_review`, not publicly searchable):
| Brand | Strength/form candidate | Manufacturer candidate | Evidence status |
|---|---|---|---|
| Napa | 500 mg tablet | Beximco Pharmaceuticals PLC. | Third-party corroboration; DAR candidate 186-0030-006 not independently confirmed in official registry |
| Pamix | 500 mg tablet | Ziska Pharmaceuticals Ltd. | Third-party corroboration only |
| Fap | 500 mg tablet | Beacon Pharmaceuticals PLC. | Third-party generic brand list only; exact product row not confirmed |
| Nipa | 500 mg tablet | Nipa Pharmaceuticals Ltd. | Third-party corroboration only |
| Depol | 500 mg tablet | Desh Pharmaceuticals Ltd. | Third-party generic brand list only; exact product row not confirmed |
| Cetam | 500 mg tablet | Pacific Pharmaceuticals Ltd. | Third-party corroboration only |

### Product-level cross-check completed (third-party, not official authorization)
A fresh cross-check of the Paracetamol 500 mg tablet candidates was completed against Curex BD's product pages and generic brand index. The directory consistently lists Depol, Nipa, Fap, Pamix and Cetam as Paracetamol 500 mg tablets with the manufacturers already recorded above; individual Depol and Cetam pages also display DGDA registration status/code. This materially corroborates the product identity and manufacturer, but Curex is an independent directory, not DGDA itself, so this does NOT satisfy the strict official-registry publication gate.

- Depol product page displays DAR 268-0004-006, Paracetamol 500 mg Tablet, Desh Pharmaceuticals Ltd.
- Pamix product page lists Paracetamol 500 mg Tablet, Ziska Pharmaceuticals Ltd., and marks DGDA registered.
- Cetam product page lists Paracetamol 500 mg Tablet, Pacific Pharmaceuticals Ltd., and marks DGDA registered.
- Curex's Paracetamol brand index lists Depol, Nipa, Fap, Cetam, Pamix and Napa with matching 500 mg tablet form and manufacturers.

Sources:
- Curex Paracetamol brand index: https://curex.bd/generics/10415/paracetamol/brand-names
- Depol product record: https://mail.curex.bd/brands/200098/depol-500-mg
- Pamix product record: https://curex.bd/brands/147418/pamix-500-mg
- Cetam product record: https://curex.bd/brands/147354/cetam-500-mg
- Oushodh DGDA-import overview and Napa sample record: https://oushodh.dev/

### Official verification attempts
DGHS's current FHIR guide (v0.5.0) identifies the DGDA Registered Drugs ValueSet as the national registry vocabulary, containing 39,196 finished-product concepts, and states that exact product validation is performed through the national OCL terminology server using `$lookup` / `$validate-code`; full `$expand` is not supported due to registry size. The OCL collection endpoint and direct lookup could not be retrieved in this session (timeout / inaccessible response). Searches of the official DGDA domain did not return product-level records for these six brands. Therefore none of the six can responsibly be marked verified or published yet.

Official technical reference:
- DGHS DGDA Registered Drugs ValueSet: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- OCL collection endpoint: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/
- DGHS code system identity: https://fhir.dghs.gov.bd/core/NamingSystem-dgda-drug-registry-bd.html

Third-party discovery references:
- Pamix: https://curex.bd/brands/147418/pamix-500-mg
- Cetam: https://curex.bd/brands/147354/cetam-500-mg
- Paracetamol brand directory: https://medex.com.bd/generics/860/paracetamol/brand-names
- Paracetamol brand directory: https://curex.bd/generics/10415/paracetamol/brand-names
- Napa candidate corroboration: https://oushodh.dev/ and https://www.pharmasys.app/dashboard


## Additional Paracetamol brand research — manufacturer-level evidence (2026-11-30)
The following five additional brands have now been cross-checked against manufacturer-owned product information and MedEx's Bangladesh Paracetamol directory. This confirms product identity/manufacturer and listed presentations, but it is not a substitute for an exact current DGDA registry match. Therefore these are research-confirmed candidates only; do not publish as DGDA-verified yet.

| Brand | Manufacturer | Manufacturer-confirmed presentations | Evidence status |
|---|---|---|---|
| Ace | SQUARE Pharmaceuticals PLC. | Paracetamol 500 mg tablet; 665 mg XR tablet; syrup/suspension and other forms | Official SQUARE product page confirms Paracetamol and tablet 500 mg; MedEx lists Bangladesh presentations. |
| Fast | The ACME Laboratories Ltd. | Paracetamol 500 mg tablet; 1000 mg tablet; 120 mg/5 ml suspension; 80 mg/ml drops; 125/250/500 mg suppositories; 665 mg XR | Official ACME brand page confirms composition and presentations. |
| Xcel | Advanced Chemical Industries PLC. (ACI) | Paracetamol 500 mg tablet; 120 mg/5 ml syrup/suspension; 80 mg/ml pediatric drops; dispersible tablet and other forms | Official ACI product PDF confirms composition and manufacturer. |
| Reset | Incepta Pharmaceuticals Ltd. | Paracetamol 500 mg tablet; 120 mg/5 ml syrup; 80 mg/ml drops; 665 mg ER | Official Incepta product pages confirm Reset and Reset ER compositions. |
| Renova | Opsonin Pharma Ltd. | Paracetamol 500 mg tablet; 120 mg/5 ml syrup; 80 mg/ml drops; 10 mg/ml infusion; suppositories; 665 mg XR; 1000 mg Max | Official Opsonin product page confirms Renova is Paracetamol; MedEx lists the specific presentations. |

Manufacturer sources:
- Ace (SQUARE): https://www.squarepharma.com.bd/product-details.php?pid=147
- Fast (ACME): https://www.acmeglobal.com/products/pharmaceuticals/brand/fast/
- Xcel (ACI): https://www.aci-bd.com/Generic/Paracetamol.pdf
- Reset (Incepta): https://inceptapharma.com/product-details.php?pid=111
- Reset ER (Incepta): https://inceptapharma.com/product-details.php?pid=702
- Renova (Opsonin): https://www.opsonin-pharma.com/product-details.php?pid=268
- Bangladesh brand/presentation cross-check (MedEx): https://medex.com.bd/generics/860/paracetamol/brand-names

Correction/precision note: Fast is ACME, not a generic label; Xcel is ACI; Reset is Incepta; Renova is Opsonin. Ace is SQUARE. Ace Plus / Fast Plus / Reset Plus are combination products (Paracetamol + caffeine) and must be recorded separately from Paracetamol-only brands. Do not merge combination products into the Paracetamol-only record.

## Cumulative totals
| Generic | Candidate brands staged | Verified and published | Pending review | Rejected |
|---|---:|---:|---:|---:|
| Paracetamol | 6 | 0 | 6 | 0 |
| Cetirizine | 3 | 0 | 3 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **14** | **0** | **14** | **0** |

Note: only Paracetamol is the active sequential verification target. Candidates for the next generics were staged earlier but must not be treated as verified. Do not start their publication until Paracetamol is completed.

## Production visibility
The production deployment workflow last passed checks confirming:
- 25 verified generic records indexed;
- 75 Bengali/English/Banglish generic-search checks passed;
- all 14 pending-review brand candidates remain hidden from public search;
- production Worker health, D1 schema, Bangladesh geography, and emergency 999 search passed.

Latest passing workflow run: https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/46445727246

No brand has been published as verified in this checkpoint.
