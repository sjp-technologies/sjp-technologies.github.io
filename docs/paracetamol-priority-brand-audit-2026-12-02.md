# Paracetamol priority brand audit — 2026-12-02

## Scope and outcome
User-prioritized brand families: **Ace, Fast, Xcel, Reset, Renova**. The audit now follows the approved policy: DGDA registration lookup is not a prerequisite when reliable manufacturer documentation and a trusted medicine directory agree on product identity.

- **48 product variants** added to the development database as `verified` in migration `0053_paracetamol_priority_brands_batch1.sql`.
- Each dosage form and strength is a separate product record.
- Registration number is left NULL where no independently verified number was recorded.
- Combination products (for example, Fast Plus / Renova Plus) are excluded because they are not Paracetamol-only products.
- No claim is made that these 40 records have direct DGDA registry confirmation.

## Product counts by brand family

| Brand family | Published variants | Included forms |
|---|---:|---|
| Ace / Ace Power / Ace XR | 10 | Tablet 500 mg; syrup and suspension 120 mg/5 ml; drops 80 mg/ml; suppositories 125/250/500 mg; IV infusion 10 mg/ml; Ace Power 1000 mg tablet; Ace XR 665 mg ER tablet |
| Fast / Fast One / Fast XR | 8 | Tablet 500 mg; Fast One 1000 mg tablet; suspension 120 mg/5 ml; drops 80 mg/ml; suppositories 125/250/500 mg; Fast XR 665 mg ER tablet |
| Xcel | 7 | Tablet 500 mg; syrup and suspension 120 mg/5 ml; drops 80 mg/ml; dispersible tablet 120 mg; suppositories 125/250 mg |
| Reset / Reset ER | 5 | Tablet 500 mg; syrup 120 mg/5 ml; drops 80 mg/ml; IV infusion 10 mg/ml; Reset ER 665 mg tablet |
| Renova / Renova IV / Renova Max | 11 | Tablet 500 mg; XR 665 mg ER tablet; syrup and suspension 120 mg/5 ml; drops 80 mg/ml; suppositories 60/125/250/500 mg; IV infusion 10 mg/ml |
| Napa | 7 | Tablet 500 mg; syrup and suspension 120 mg/5 ml; drops 80 mg/ml; suppositories 125/250/500 mg |
| **Total** | **48** | |

## Variants held back
These candidates were not included in the 40 verified records because the available cross-check was insufficiently clear or manufacturer evidence did not align on the exact presentation:
- Xcel ER 665 mg tablet — listed by third-party directories, but not included in this batch without a matching manufacturer product monograph.


Xcel ER 665 mg remains a pending candidate, not a rejected product. Renova Max 1000 mg has now been added after its manufacturer insert confirmed Paracetamol BP 1000 mg per tablet.

## Verification sources
Manufacturer sources used as primary product evidence:
- Square Pharmaceuticals — Ace composition leaflet: https://squarepharma.com.bd/downloads/AceXR.pdf
- ACME Laboratories — Fast composition leaflet: https://www.acmeglobal.com/wp-content/uploads/2025/01/Fast-Final.pdf
- ACME Laboratories — Fast XR product page: https://www.acmeglobal.com/products/pharmaceuticals/brand/fast-xr/
- ACI — Xcel Paracetamol product leaflet: https://www.aci-bd.com/Generic/Paracetamol.pdf
- ACI — product portfolio confirming Xcel dispersible tablet and suppositories: https://www.aci-bd.com/ACIProductList.pdf
- Incepta Pharmaceuticals — Reset: https://www.inceptapharma.com/product-details.php?pid=111
- Incepta Pharmaceuticals — Reset ER: https://www.inceptapharma.com/product-details.php?pid=702
- Incepta Pharmaceuticals — Reset IV: https://www.inceptapharma.com/product-details.php?pid=490
- Opsonin Pharma — Renova composition leaflet: https://www.opsonin-pharma.com/uploads/pdf/pdf_1613639592.pdf
- Opsonin Pharma — Renova IV composition leaflet: https://www.opsonin-pharma.com/uploads/pdf/pdf_1765190217.pdf
- Opsonin Pharma — Renova Max 1000 mg tablet composition insert: https://www.opsonin-pharma.com/uploads/pdf/pdf_1765190522.pdf
- MedEx Bangladesh — cross-check of brand names, dosage forms, strengths and manufacturers: https://medex.com.bd/generics/860/paracetamol/brand-names

## Development deployment
Migration: `worker/migrations/0053_paracetamol_priority_brands_batch1.sql`
Branch: `feature/medisondhan-dev-worker`
Commit: `956c156e99c7adf81d66d0256e313aa101b7bd12`

The latest migration commit is on the development branch and matches the isolated development deployment workflow's push trigger. The connected GitHub status endpoint has not yet exposed a run/check result, so D1 application and live search are **not yet confirmed**. Production remains untouched.


## Deployment retry trigger — 2026-12-02
A new development-branch commit was created to re-trigger the isolated development deployment workflow for migration 0053. This is a deployment request/retry record only; it does not itself prove that the migration ran. Confirm the workflow result and live D1/search before calling the records published.


## Latest catalogue addition
- Added **Renova Max 1000 mg tablet** as product row `paracetamol-renova-max-tablet-1000-mg` in migration 0053.
- Manufacturer insert confirms each tablet contains Paracetamol BP 1000 mg; manufacturer: Opsonin Pharma Limited.
- Registration number remains NULL because no independently verified registration number was recorded.
- Migration commit: `7d70a9147ff9b4e11a1806a884e8291fe7d58d6b`.


## Napa addition — 2026-12-02
- Added 7 Beximco Napa Paracetamol-only product presentations to migration 0053: tablet 500 mg; syrup 120 mg/5 ml; oral suspension 120 mg/5 ml; paediatric drops 80 mg/ml; suppositories 125 mg, 250 mg and 500 mg.
- Primary source: Beximco official Napa monograph: https://beximco-pharma.com/cdn/bpl/product/pdf/napa.pdf
- Secondary cross-checks: RxAI Practice, MedEx Bangladesh and Medicine.info.bd (links recorded per product row).
- Napa Extra was excluded because it contains caffeine in addition to paracetamol. Napa IV, Napa One and Napa Extend are separate named variants and will be added as separate product entries in a subsequent pass if included in the user's requested Napa family scope.
- Migration update commit: `576a946a30c610f4b8b8c09ec6b7441806fbe2a9`.


## Napa Extra — separate combination generic added
- Added **Napa Extra Tablet** as a separate medicine generic, not under Paracetamol-only: `med-paracetamol-caffeine-generic`.
- Composition: Paracetamol 500 mg + Caffeine 65 mg; dosage form: tablet; manufacturer: Beximco Pharmaceuticals PLC.
- Added brand record: `napa-extra-tablet-paracetamol-500-caffeine-65-mg`.
- Manufacturer's official monograph confirms both ingredients and strengths; MIMS Bangladesh and RxAI Practice independently cross-check the product identity.
- Source links: https://beximco-pharma.com/cdn/bpl/product/pdf/napa.pdf ; https://www.mimsbangladesh.com/brands/napa-extra ; https://practice.rxai.bd/drugs/brands/23810-napa-extra
- This is **one separate combination product**, not an addition to the 48 Paracetamol-only variants.
- Migration commit: `16ea20eb148b53be37860228edf492ada2eb339b`.


## Additional Napa family additions
Added five further Beximco Paracetamol-only product records in migration 0053:
1. Napa IV — IV infusion 10 mg/ml.
2. Napa One — tablet 1000 mg.
3. Napa Extend — extended-release tablet 665 mg.
4. Napa Rapid — rapid tablet 500 mg.
5. Napa DT — dispersible tablet 500 mg.

Evidence: Beximco Pharmaceuticals Annual Report 2023-24 (official portfolio) confirms Napa IV, Napa One, Napa Extend and Napa Rapid; Napa One also has its own official monograph. RxAI Practice and MedEx corroborate Napa DT and brand/product identities.
Sources:
- https://beximco-pharma.com/investor/annual-report-2023-24.pdf
- https://beximco-pharma.com/cdn/bpl/product/pdf/napa-One.pdf
- https://practice.rxai.bd/drugs/brands?letter=N&page=3
- https://medex.com.bd/index.php/companies/14/beximco-pharmaceuticals-plc/brands/n

Current count: 53 Paracetamol-only product variants (48 prior + 5 additional) and 1 separately catalogued Paracetamol + Caffeine combination product (Napa Extra). This is a code/migration count, not a confirmed live D1 count.
Migration commit: 421c1e49acf8b075536efade17dc730d92a560c5.


## Napa combination products — 2026-12-02
Added two additional Napa-family combination product records in migration 0054, each under its own generic (not counted as Paracetamol-only):
1. **NapaDol Tablet** — Paracetamol 325 mg + Tramadol Hydrochloride 37.5 mg; Beximco Pharmaceuticals PLC. Official Beximco Annual Report 2023-24 confirms the brand, form and composition; MedEx cross-checks the same strength.
2. **Napa Soft Tablet** — Paracetamol 500 mg + DL-Methionine 100 mg; Beximco Pharmaceuticals Ltd. Official Beximco Therapeutic Guide confirms the composition and commercial pack. The guide is historical; current retail availability is not established, so this is verified product identity, not a claim of current stock/marketing.

Both records have NULL registration numbers because no reliable registration number was found; this does not block catalogue inclusion. NapaDol and Napa Soft have separate generic records and searchable aliases.

Sources:
- Beximco Annual Report 2023-24: https://beximco-pharma.com/investor/annual-report-2023-24.pdf
- Beximco Therapeutic Guide (Napa Soft): https://beximco-pharma.com/cdn/bpl/publications/pdf/bexinfo_Therapeutic_Index.pdf
- MedEx NapaDol cross-check: https://medex.com.bd/brands/10768/napadol-325-mg-tablet

Updated code/migration totals: **53 Paracetamol-only product variants + 3 separately catalogued combination products** (Napa Extra, NapaDol, Napa Soft) = **56 product records** across these categories. Migration 0054 commit: ea17b3ae02e97d47d178f5a4f67680e4bce59292. This is a committed development migration count, not a confirmed live D1 count.


## Additional Paracetamol brands — batch 2 (2026-12-02)
Added 11 product variants under the existing Paracetamol generic in migration 0055:
- Momodol suppositories: 125 mg, 250 mg, 500 mg (Drug International Ltd.)
- Momodol XR extended-release tablet: 665 mg (Drug International Ltd.)
- M-Pol tablet 500 mg and oral suspension 120 mg/5 ml (Modern Pharmaceuticals Ltd.)
- Nebs oral suspension 120 mg/5 ml (Ethical Drugs Limited)
- Neopara tablet 500 mg (Bristol Pharmaceuticals Ltd.)
- Nipa tablet 500 mg, oral suspension 120 mg/5 ml, paediatric drops 80 mg/ml (Nipa Pharmaceuticals Ltd.)

Each product row records MedEx and RxAI Practice as cross-check sources for product name, manufacturer, strength and form. DGDA registration numbers remain NULL where not independently found; this does not block inclusion.

Sources:
- MedEx Bangladesh Paracetamol brand list: https://medex.com.bd/generics/860/paracetamol/brand-names
- RxAI Practice Paracetamol brand index: https://practice.rxai.bd/drugs/brands/33251-paracetamol
- RxAI Nebs entry: https://practice.rxai.bd/drugs/brands/33696-nebs

Updated code/migration totals: **64 Paracetamol-only product variants + 3 separately catalogued combination products** (Napa Extra, NapaDol, Napa Soft) = **67 product records** across these categories. Migration 0055 commit: 9e539b0de0dd141ed87a48232fe74411af22a6f9. This is committed development migration data, not a confirmed live D1 count.


## Additional Paracetamol brands — batch 3 (2026-12-02)
Added 25 product variants in migration `0056_paracetamol_additional_brands_batch3.sql`, using the current MedEx Bangladesh Paracetamol brand index for exact listed brand, dosage form, strength and manufacturer:
- A-One suspension 120 mg/5 ml; A-One XR extended-release tablet 665 mg (Apex Pharma Ltd.)
- Aceto tablet 500 mg (Reliance Pharmaceuticals Ltd.)
- Act tablet 500 mg, suspension 120 mg/5 ml and paediatric drops 80 mg/ml (Ambee Pharmaceuticals PLC.)
- Action XR extended-release tablet 665 mg (Albion Laboratories Limited)
- Actol suspension 120 mg/5 ml (Somatec Pharmaceuticals Ltd.)
- Adol tablet 500 mg and suspension 120 mg/5 ml (Union Pharmaceuticals Ltd.)
- Benalgin XR extended-release tablet 665 mg (Benham Pharmaceuticals Ltd.)
- Bepol suspension 120 mg/5 ml (Bengal Drugs Ltd.)
- Centamol tablet 500 mg and suspension 120 mg/5 ml (Central Pharmaceuticals Ltd.)
- Cetal suspension 120 mg/5 ml (Supreme Pharmaceutical Ltd.)
- Cetam tablet 500 mg and suspension 120 mg/5 ml (Pacific Pharmaceuticals Ltd.)
- Cetol tablet 500 mg and suspension 120 mg/5 ml (Aztec Pharmaceuticals Ltd.)
- Cpmol tablet 500 mg (Cosmo Pharma Laboratories Ltd.)
- D-Cetamol tablet 500 mg and suspension 120 mg/5 ml (Decent Pharma Laboratories Ltd.)
- Depol Extended tablet 665 mg (Desh Pharmaceuticals Ltd.)
- Dola tablet 500 mg and suspension 120 mg/5 ml (Millat Pharmaceuticals Ltd.)

Source: [MedEx Bangladesh Paracetamol brand list](https://medex.com.bd/generics/860/paracetamol/brand-names), accessed 2026-12-02. DGDA numbers are NULL where not independently sourced. These records are committed to the development migration; remote D1 application is not yet confirmed.

Updated code/migration totals: **89 Paracetamol-only variants + 3 separately catalogued combination products** (Napa Extra, NapaDol, Napa Soft) = **92 product records** across these categories. Migration commit: `e435f2daaeeb57feb36a719d4196808f5a8149fc`.


## Final Paracetamol brand-index completion — 2026-12-02
Completed the remaining brand/presentation rows found in the full MedEx Bangladesh Paracetamol index snapshot in two final migrations:
- `0057_paracetamol_final_brand_completion.sql`: 81 product presentations, including Acep, Aceta, Alkaparol, Ampol, Analpain, Asta, Atopen, ATP, Enyl, Fap, Feva, Fevac, Fevimol, Fevnil-P, Fibi, G-Paracetamol, Gesic, Hepa, Longpara, Nofeva, Nova, Painil, Pamix, Panol, Para, Paret, PM, Pol, Prefer, Premol, Promel, Pyrac, Pyralgin, Pyrenol XR, Pyrex, Tydenol, Tylen, Ucet, Windol, X-mol ER and Xpa.
- `0058_paracetamol_final_residual_brands.sql`: 7 remaining presentations — Parajor tablet and suspension, Parajor XR, Paramol suspension, Parasic XR, Paratam Extend and Paratop tablet.

The two migrations add 88 further product rows. Together with earlier Paracetamol-only migrations 0053 (53), 0055 (11) and 0056 (25), the committed catalogue now contains **177 Paracetamol-only product presentation rows**. The 3 combination products (Napa Extra, NapaDol and Napa Soft) remain separate generics, bringing the total across these groups to **180 records**.

Source index: [MedEx Bangladesh — Paracetamol available brands](https://medex.com.bd/generics/860/paracetamol/brand-names), accessed 2026-12-02. Combination products were excluded from the Paracetamol-only count. Registration numbers are optional and left NULL when not independently found. This completion means the indexed MedEx brand/presentation list has been transcribed into committed development migrations; it does not assert that every product is currently marketed or in stock, and it does not establish remote D1 deployment. All changes are confined to the development branch; production remains untouched.

Migration commits: `5fb06f672803129a8f399b221b42eec44e84a430` (0057) and `d8e8bb8d49eb4a32e483049ea19f63b27165e402` (0058).
