# Medicine brand expansion — verification ledger

Updated: 2026-11-30

## Publication policy
A product may be published after its exact product identity (trade name, active ingredient, strength, dosage form, manufacturer) is corroborated by the manufacturer's official product information AND at least one independent reputable medicine catalogue (e.g. MedEx). DGDA/DGHS registration lookup is supplementary, not a release blocker. Never claim DGDA approval or registration unless independently confirmed. `verification_status='verified'` means product identity/data are corroborated; it does NOT mean DGDA registration was verified. If registry lookup has not succeeded, keep `registry_match_status='not_checked'`.

## Sequential workflow
Process one generic at a time. Complete verification and publish each confirmed brand for that generic before moving to the next generic. Keep unresolved candidates private. Maintain cumulative totals by generic and overall.

## Current checkpoint: Paracetamol — practical product verification and staged publication batch (2026-12-05)
The current DGHS FHIR guide identifies the DGDA Registered Drugs ValueSet as 39,196 finished-product concepts maintained in the national OCL terminology server. It specifies product validation through OCL $lookup / $validate-code, and says full ValueSet expansion is unsupported due to registry size.

New technical discovery (2026-11-30):
- Official OCL API Swagger: https://api.tr.ocl.dghs.gov.bd/swagger/
- Official OCL collection browser path: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/
- OCL API collection concept search pattern (per OCL API docs): GET https://api.tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/concepts/?q={brand}&verbose=true
- OCL collection concepts support q text search; the API reference documents this operation.
- Attempted direct retrieval of the collection/API query through the current web retrieval channel; requests were blocked/timed out. This is a transport/access limitation, not evidence that the brands are absent.
- The API route is now identified, but no exact concept records have yet been retrieved and matched. Do not treat this discovery as product verification.

### All 11 Paracetamol candidates
| Brand | Strength/form under review | Manufacturer candidate | Evidence status |
|---|---|---|---|
| Napa | 500 mg tablet | Beximco Pharmaceuticals PLC. | Third-party corroboration; DAR candidate 186-0030-006 not independently confirmed in official registry |
| Pamix | 500 mg tablet | Ziska Pharmaceuticals Ltd. | Third-party corroboration only |
| Fap | 500 mg tablet | Beacon Pharmaceuticals PLC. | Third-party generic brand list only; exact product row not confirmed |
| Nipa | 500 mg tablet | Nipa Pharmaceuticals Ltd. | Third-party corroboration only |
| Depol | 500 mg tablet | Desh Pharmaceuticals Ltd. | Third-party corroboration; DAR candidate 268-0004-006 shown by third-party source |
| Cetam | 500 mg tablet | Pacific Pharmaceuticals Ltd. | Third-party corroboration only |
| Ace | 500 mg tablet (other presentations separately reviewable) | SQUARE Pharmaceuticals PLC. | Manufacturer product page confirms brand/generic; DGDA product record not independently retrieved |
| Fast | 500 mg tablet (other presentations separately reviewable) | The ACME Laboratories Ltd. | Manufacturer product page confirms brand/generic; DGDA product record not independently retrieved |
| Xcel | 500 mg tablet (other presentations separately reviewable) | Advanced Chemical Industries PLC. | Manufacturer product information confirms brand/generic; DGDA product record not independently retrieved |
| Reset | 500 mg tablet (ER presentation separately reviewable) | Incepta Pharmaceuticals Ltd. | Manufacturer product page confirms brand/generic; DGDA product record not independently retrieved |
| Renova | 500 mg tablet (other presentations separately reviewable) | Opsonin Pharma Ltd. | Manufacturer product page confirms brand/generic; DGDA product record not independently retrieved |

### Third-party product-level cross-checks (not official authorization)
- Curex Paracetamol brand index: https://curex.bd/generics/10415/paracetamol/brand-names
- Depol product record: https://mail.curex.bd/brands/200098/depol-500-mg
- Pamix product record: https://curex.bd/brands/147418/pamix-500-mg
- Cetam product record: https://curex.bd/brands/147354/cetam-500-mg
- Oushodh DGDA-import overview and Napa sample record: https://oushodh.dev/
These sources corroborate candidate product identity and some DAR fields but remain third-party sources, not direct official DGDA confirmation.

### Manufacturer-owned evidence for five additional candidates
- Ace (SQUARE): https://www.squarepharma.com.bd/product-details.php?pid=147
- Fast (ACME): https://www.acmeglobal.com/products/pharmaceuticals/brand/fast/
- Xcel (ACI): https://www.aci-bd.com/Generic/Paracetamol.pdf
- Reset (Incepta): https://inceptapharma.com/product-details.php?pid=111
- Reset ER (Incepta): https://inceptapharma.com/product-details.php?pid=702
- Renova (Opsonin): https://www.opsonin-pharma.com/product-details.php?pid=268
- Bangladesh brand/presentation cross-check (MedEx): https://medex.com.bd/generics/860/paracetamol/brand-names

Combination products such as Ace Plus / Fast Plus / Reset Plus contain Paracetamol + caffeine and must be catalogued separately from Paracetamol-only products.

## Current cumulative totals
| Generic | Candidate brands researched | Verified and published | Pending official product match | Rejected |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 0 | 11 | 0 |
| Cetirizine | 3 | 0 | 3 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **0** | **19** | **0** |

Only Paracetamol is the active sequential verification target. Candidates for the next generics were staged earlier but must not be treated as verified. Do not start their publication until Paracetamol is completed.

## Production visibility
All brand candidates remain pending-review and must remain hidden from public search until the product-level verification gate is satisfied. The production deployment workflow last passed checks confirming 25 verified generic records, 75 Bengali/English/Banglish generic-search checks, and that all 19 pending candidates are hidden from public search.

Latest passing workflow run: https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/46463581955

No brand has been published as verified in this checkpoint.


## Official DGHS OCL API live lookup attempt — 2026-11-30
A read-only GitHub Actions runner was configured and executed against the documented OCL API collection concepts route for all 11 Paracetamol brands. Workflow run:
- Run ID: 46453039724
- Status: completed successfully (the runner and artifact upload succeeded)
- Run: https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/46453039724
- Raw response artifact: dgda-ocl-paracetamol-lookup (artifact ID 15395760225)

Result: the OCL concepts endpoint returned HTTP 502 Bad Gateway for every query (Napa, Pamix, Fap, Nipa, Depol, Cetam, Ace, Fast, Xcel, Reset, Renova). No concept records were returned. This is a server/gateway access failure, not a negative match and not evidence that any product is unregistered. No candidate is verified or rejected based on this attempt. All 11 remain pending official product-level confirmation and must remain hidden from public search.

Research automation source:
- .github/workflows/research-dgda-registry.yml
- research/dgda-ocl-lookup.py


## Official OCL route diagnosis — second attempt (2026-11-30)
A broader read-only probe was run from GitHub Actions against both official hostnames, including the Swagger/OpenAPI document, collection root, collection concepts search, FHIR metadata, and FHIR CodeSystem lookup route.
- Workflow run: https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/46457800312
- Run ID: 46457800312 — completed successfully (probe + artifact upload)
- Artifact ID: 15397332369 — `dgda-ocl-paracetamol-lookup`
- Commit: 5f017fe66bee20b784d675cdc1d2edc16c066ced

Observed result: every official OCL host/path probe returned HTTP 502 Bad Gateway, including both `api.tr.ocl.dghs.gov.bd` and `tr.ocl.dghs.gov.bd`. The Swagger document was also unavailable (502), so no OpenAPI route definitions could be extracted. All 11 Paracetamol brand queries returned 502 on both hosts. This confirms a current OCL gateway/service outage or access failure across the tested routes; it does not indicate that any brand is absent or unregistered.

The public DGDA homepage search result currently exposes general DGDA services and a Traditional Medicine Database link, but no public allopathic finished-product search endpoint was identified in the reviewed page. The DGHS FHIR guide remains the official documentation source for the national registry and its OCL lookup method. No official product concept/DAR record has been retrieved in this attempt.

### Updated decision
- Paracetamol candidates: 11 researched; 0 officially product-matched; 11 pending; 0 rejected.
- Verified/published brands: 0.
- Public search visibility: all pending candidates remain hidden.
- Do not publish on the strength of third-party listings or manufacturer pages alone; resume exact product-level DAR matching when the official OCL service becomes reachable or an alternative official DGDA data channel is available.


## Locked Paracetamol brand candidate roster — 2026-11-30
The candidate roster is now frozen at 11 names for this audit cycle. No additional names are to be added, and none removed without a deliberate review decision:
1. Napa — Beximco Pharmaceuticals PLC.
2. Pamix — Ziska Pharmaceuticals Ltd.
3. Fap — Beacon Pharmaceuticals PLC.
4. Nipa — Nipa Pharmaceuticals Ltd.
5. Depol — Desh Pharmaceuticals Ltd.
6. Cetam — Pacific Pharmaceuticals Ltd.
7. Ace — SQUARE Pharmaceuticals PLC.
8. Fast — The ACME Laboratories Ltd.
9. Xcel — ACI Limited.
10. Reset — Incepta Pharmaceuticals Ltd.
11. Renova — Opsonin Pharma Limited.

All 11 are locked as pending candidates, NOT verified/published medicine brands. Manufacturer product pages were added as corroborating evidence for Ace, Fast, Xcel, Reset and Renova. This confirms product identity/ingredient/500 mg tablet presentation from manufacturer sources, but does not replace exact DGDA/DGHS registry/DAR matching. Public search remains restricted to verified brands. The five newly staged candidates are in migration 0055; the six earlier candidates remain pending.


## Medicine verification resumed — 1 December 2026

The official DGHS Bangladesh Core FHIR Implementation Guide v0.5.0 was rechecked. It confirms:
- The DGDA registered-drug value set contains 39,196 finished-product concepts maintained on the national OCL terminology server.
- Product concept identifiers use a DAR-number plus trade-name slug.
- Exact product verification must use OCL FHIR `$lookup` / `$validate-code`; full value-set expansion is unsupported.
- This provides a precise official matching route, but does not itself verify any of the 11 Paracetamol candidates.

Official reference:
- https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- https://fhir.dghs.gov.bd/core/0.5.0/artifacts.html

Current limitation: the earlier official OCL API/collection attempts returned HTTP 502 on both official hostnames. No exact DAR concept record has been retrieved yet. Therefore the 11 locked Paracetamol candidates remain pending, and 0 brand products are verified/published. Do not substitute a third-party DAR number or manufacturer product page for an official registry match.

Sequential rule remains unchanged: finish Paracetamol first, then move to Cetirizine, Metformin and Azithromycin. Do not publish any pending brand candidate.


## DGDA-derived MedOS cross-check — 2026-12-01

A new source was found for product-level discovery: MedOS describes itself as a national medicine grid and states that its medicine data is published by DGDA. Its Paracetamol generic page lists 50 registered brands, and its brand pages expose trade name, generic, strength, dosage form and manufacturer. This is stronger corroboration than ordinary pharmacy listings, but the pages reviewed do not expose the individual DAR/registry concept identifier. Under the locked publication rule, this is not yet sufficient to mark any of the 11 products verified.

Official-source context:
- DGHS FHIR guide defines the national DGDA registered-drug value set and states that it contains 39,196 finished-product concepts; exact validation is via OCL lookup/validate-code: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- MedOS Paracetamol generic page: https://medos.sasthosetu.com/en/generic/paracetamol
- MedOS Paracetamol brand index: https://medos.sasthosetu.com/en/alternatives/paracetamol

New product-level corroboration captured:
| Locked candidate | MedOS observation | Assessment |
|---|---|---|
| Napa | Napa 500 mg Tablet, Paracetamol, Beximco Pharmaceuticals Ltd. appears in the generic page and an individual product page. | Product identity corroborated; no DAR concept/code shown. |
| Depol | Depol 500 mg Tablet, Paracetamol, Desh Pharmaceuticals Ltd. individual page. | Product identity corroborated; no DAR concept/code shown. |
| Nipa | Nipa 500 mg Tablet, Paracetamol, Nipa Pharmaceuticals Ltd. individual page. | Product identity corroborated; no DAR concept/code shown. |
| Fap | Fap 500 mg Tablet, Paracetamol, Beacon Pharmaceuticals PLC individual page. | Product identity corroborated; no DAR concept/code shown. |
| Cetam | Cetam 500 mg Tablet, Paracetamol, Pacific Pharmaceuticals Ltd. individual page. | Product identity corroborated; no DAR concept/code shown. |
| Ace | Ace 500 mg Tablet, Paracetamol, Square Pharmaceuticals individual page; separate index item showed an anomalous Ace 120 mg Tablet entry. | 500 mg tablet corroborated; 120 mg tablet listing is inconsistent and must not be imported. No DAR code shown. |
| Fast | Fast 500 mg Tablet, Paracetamol, The ACME Laboratories Ltd. individual page; separate 500 mg suppository also exists. | 500 mg tablet corroborated; preserve dosage-form distinction. No DAR code shown. |
| Xcel | Generic page lists Xcel as a Paracetamol tablet; a separate individual page found was Xcel 120 mg/5 ml syrup. | Tablet corroboration only from generic index; syrup is a different product. No DAR code shown. |
| Reset | Paracetamol generic page lists Reset / Incepta Pharmaceuticals Ltd. as a tablet brand. | Strength and product-level page not independently confirmed in this pass; pending. |
| Renova | A Fast 500 mg page lists Renova 500 mg / Opsonin Pharma Limited among matched alternatives. | Third-party page's alternative listing only; pending exact product record and DAR code. |
| Pamix | Not found in the MedOS Paracetamol brand index search result reviewed. | Existing Curex/MedEx corroboration only; absence from this result is not evidence of non-registration. |

Important disambiguation:
- Do not confuse Paracetamol-only products with combination products containing Paracetamol + Caffeine (for example Napa Extra / Fast Plus-type products).
- Do not treat Fast 500 mg suppository as the locked Fast 500 mg tablet.
- Do not treat Xcel syrup as the locked Xcel 500 mg tablet.
- Do not infer DAR numbers from third-party pages or prices.

Source pages:
- Napa 500 mg tablet: https://medos.sasthosetu.com/en/medicine/napa-500mg-tablet-beximco-pharmaceuticals-ltd
- Depol 500 mg tablet: https://medos.sasthosetu.com/en/medicine/depol-500-mg-tablet-desh-pharmaceuticals-ltd
- Nipa 500 mg tablet: https://medos.sasthosetu.com/en/medicine/nipa-500-mg-tablet-nipa-pharmaceuticals-ltd
- Fap 500 mg tablet: https://medos.sasthosetu.com/en/medicine/fap-500-mg-tablet-beacon-pharmaceuticals-plc
- Cetam 500 mg tablet: https://medos.sasthosetu.com/en/medicine/cetam-500-mg-tablet-pacific-pharmaceuticals-ltd
- Ace 500 mg tablet: https://medos.sasthosetu.com/en/medicine/ace-500mg-tablet-square-pharmaceuticals
- Fast 500 mg tablet: https://medos.sasthosetu.com/en/medicine/fast-500-mg-tablet-the-acme-laboratories-ltd-2
- Xcel 120 mg/5 ml syrup (not the locked tablet): https://medos.sasthosetu.com/en/medicine/xcel-120-mg-5-ml-syrup-advanced-chemical-industries-plc
- Reset generic listing: https://medos.sasthosetu.com/en/generic/paracetamol
- Renova 500 mg is only seen in the Fast product page's alternatives list during this pass; exact product page not yet located.

### Revised checkpoint
- Paracetamol candidate roster remains locked at 11.
- Official exact DAR/product concept matches retrieved: 0.
- Verified and published: 0.
- Pending official product match: 11.
- Rejected: 0.
- Public search: all 11 remain hidden.
- Next action: obtain exact DAR/concept identity for each locked product from the DGDA registry/OCL or another directly attributable official DGDA export. Do not move to the next generic or publish candidates before Paracetamol is complete.


## DAR candidate discovery pass — 2026-12-01

A further targeted search found DAR-number candidates for 10 of the 11 locked products in Bangladesh medicine directories. These are **third-party transcriptions of DAR values**, not records retrieved directly from DGDA/OCL. They improve the match queue but do not pass the current publication gate.

| Brand | DAR candidate(s) found | Source / issue |
|---|---|---|
| Napa 500 mg Tablet | 186-0030-006; another directory also reports 186-0479-006 | Conflicting candidate numbers; 186-0479-006 is also shown for Napa DT in a separate listing. Must resolve against official registry. |
| Pamix 500 mg Tablet | Not found in this pass | Remains pending. |
| Fap 500 mg Tablet | 341-0014-006 | BD Medicine / ZaraPOS third-party listing. |
| Nipa 500 mg Tablet | 174-0030-006 | BD Medicine / ZaraPOS third-party listing. |
| Depol 500 mg Tablet | 268-0004-006 | BD Medicine third-party listing. |
| Cetam 500 mg Tablet | 160-0025-006 | MedRx / BD Medicine third-party listing. Keep separate from Cetam 65 mg + 500 mg (combination product). |
| Ace 500 mg Tablet | 012-0049-006 (Square Pabna); 321-0001-006 (Square Gazipur); another separate listing gives 372-0012-006 for Square Formulations Ltd. | Multiple manufacturers/plant records; do not merge into one product or select a code without exact official match. |
| Fast 500 mg Tablet | 036-0042-006 | BD Medicine / Swastho third-party listing. Distinguish ACME's tablet from suppository and combination presentations. |
| Xcel 500 mg Tablet | 005-0071-006 | BD Medicine third-party listing. Manufacturer listed as Advanced Chemical Industries Limited. |
| Reset 500 mg Tablet | 116-0115-006 | BD Medicine / Swastho third-party listing. |
| Renova 500 mg Tablet | 025-0017-006 | BD Medicine / Swastho third-party listing. Distinguish Renova Max, Renova IV and combination variants. |

DAR candidate source pages:
- Fap: https://bdmedicines.com/medicine/fap-500-500mg-tablet
- Nipa: https://bdmedicines.com/medicine/nipa-500mg-tablet
- Depol: https://bdmedicines.com/medicine/depol-500mg-tablet
- Cetam: https://bdmedicines.com/medicine/cetam-500mg-tablet
- Ace (Square Pabna): https://bdmedicines.com/medicine/ace-500mg-tablet
- Ace (Square Gazipur): https://www.bdmedicines.com/medicine/ace-500mg-tablet-square
- Fast: https://bdmedicines.com/medicine/fast-500mg-tablet
- Xcel: https://bdmedicines.com/medicine/xcel-500mg-tablet
- Reset: https://bdmedicines.com/medicine/reset-500mg-tablet
- Renova: https://www.bdmedicines.com/medicine/renova-500-500mg-tablet
- Napa conflicting listings: https://bdmedicines.com/medicine/napa-500mg-tablet and https://www.medrx.bd/brand/napa-500-mg-tablet/

### DAR-candidate audit decision
- 10/11 products now have at least one third-party DAR candidate; Pamix remains without one.
- These DAR values are not promoted into the production medicine_brands.registration_number field and are not treated as verified.
- Napa and Ace have material record ambiguity requiring official resolution.
- Current verified/published remains 0; pending remains 11; rejected remains 0.
- Next action: reconcile these candidate DARs against a directly attributable DGDA export/OCL product concept. No public medicine brand publication yet.


## Fast reconciliation pass — 2026-12-01 (web cross-check)

A targeted web search located product pages showing exact 500 mg tablet identity, manufacturer and DAR candidate for 9 locked candidates; Napa's candidate DAR 186-0030-006 is also shown in the DGDA-import data example published by Oushodh. Pamix still has no DAR candidate found. These are secondary directory / DGDA-import-derived records, not direct DGDA/OCL concept retrieval; they are recorded as corroboration only and not promoted to verified status.

| Brand | 500 mg Paracetamol tablet DAR candidate | Manufacturer shown | Cross-check |
|---|---|---|---|
| Napa | 186-0030-006 | Beximco Pharmaceuticals PLC. | Oushodh DGDA-import sample; prior secondary corroboration |
| Pamix | Not located | Ziska Pharmaceuticals Ltd. (candidate) | Pending |
| Fap | 341-0014-006 | Beacon Pharmaceuticals PLC | BD Medicine product page |
| Nipa | 174-0030-006 | Nipa Pharmaceuticals Ltd. | BD Medicine product page |
| Depol | 268-0004-006 | Desh Pharmaceuticals Ltd. | BD Medicine and Curex product pages |
| Cetam | 160-0025-006 | Pacific Pharmaceuticals Ltd. | BD Medicine / MedRx product pages |
| Ace | 012-0049-006 | Square Pharmaceuticals PLC, Pabna | BD Medicine product page; distinct plant code ambiguity retained |
| Fast | 036-0042-006 | The ACME Laboratories Ltd. | BD Medicine / ZaraPOS product pages |
| Xcel | 005-0071-006 | Advanced Chemical Industries Limited | BD Medicine product page |
| Reset | 116-0115-006 | Incepta Pharmaceuticals Ltd. | BD Medicine / ZaraPOS product pages |
| Renova | 025-0017-006 | Opsonin Pharma Limited | BD Medicine / ZaraPOS product pages |

Additional caution:
- Ace code 012-0049-006 is explicitly associated with Square Pharmaceuticals PLC, Pabna. A separate code from a different plant/company must not be merged into this row without primary evidence.
- Cetam 65 mg + 500 mg, Fast Plus, Reset Plus, Renova 65 mg + 500 mg and similar caffeine combinations are separate generics/products and excluded from this Paracetamol-only roster.
- Fast 500 mg suppository and other strengths/forms are separate presentations.
- The product-page DAR values are not being inserted into the medicine_brands registration_number field pending primary registry confirmation.

Source references:
- Napa DGDA-import sample: https://oushodh.dev/
- Fap: https://bdmedicines.com/medicine/fap-500-500mg-tablet
- Nipa: https://bdmedicines.com/medicine/nipa-500mg-tablet
- Depol: https://bdmedicines.com/medicine/depol-500mg-tablet
- Cetam: https://bdmedicines.com/medicine/cetam-500mg-tablet
- Ace: https://bdmedicines.com/medicine/ace-500mg-tablet
- Fast: https://bdmedicines.com/medicine/fast-500mg-tablet
- Xcel: https://bdmedicines.com/medicine/xcel-500mg-tablet
- Reset: https://bdmedicines.com/medicine/reset-500mg-tablet
- Renova: https://www.bdmedicines.com/medicine/renova-500-500mg-tablet
- Depol independent corroboration: https://mail.curex.bd/brands/200098/depol-500-mg
- Cetam independent corroboration: https://medrx.bd/brand/cetam-500-mg-tablet/

### Current checkpoint after reconciliation
- Locked candidates: 11.
- Candidates with at least one DAR candidate: 10 (including Napa).
- Candidates without a DAR candidate found: 1 (Pamix).
- Exact primary DGDA/OCL concept matches retrieved in this session: 0.
- Verified and published: 0.
- Pending primary confirmation: 11.
- Rejected: 0.
- Public search visibility: unchanged; pending brands remain hidden.


## Practical publication policy adopted — 2026-12-05

DGDA registry lookup is supplementary and is not a publication blocker. A brand is eligible for catalogue publication when the manufacturer's own product information confirms the exact ingredient, strength, dosage form and manufacturer, and an independent reputable medicine catalogue corroborates the same product row. No DGDA approval/registration claim is made unless an official registry match is independently obtained.

### Verified Paracetamol 500 mg tablets in migration 0081
| Brand | Manufacturer | Manufacturer evidence | Independent cross-check | Decision |
|---|---|---|---|---|
| Fast | ACME Laboratories Ltd. | ACME official product page + prescribing PDF confirm Paracetamol BP 500 mg tablet | MedEx lists Fast 500 mg tablet, ACME, BDT 1.20 | Verified; staged in migration 0081 |
| Xcel | ACI Limited | ACI official Paracetamol PDF + product list confirm Xcel tablet Paracetamol 500 mg | MedEx lists Xcel 500 mg tablet, ACI, BDT 1.20 | Verified; staged in migration 0081 |
| Reset | Incepta Pharmaceuticals Ltd. | Incepta official product page confirms Reset Tablet Paracetamol BP 500 mg | MedEx lists Reset 500 mg tablet, Incepta, BDT 1.20 | Verified; staged in migration 0081 |
| Renova | Opsonin Pharma Ltd. | Opsonin official product page + product document identify Renova/Paracetamol | MedEx lists Renova 500 mg tablet, Opsonin, BDT 1.20 | Verified; staged in migration 0081 |
| Ace | SQUARE Pharmaceuticals PLC. | Square official product page + product PDF confirm Paracetamol BP 500 mg | MedEx + MedSheba | Verified; staged in migration 0080 |

Migration files 0080 and 0081 are committed to the feature branch. This is staged code/data work only; it is not counted as live/public until the production migration workflow applies it and the public search endpoint returns the records. For all five products, DGDA registry status remains not checked and no registration claim is made.

The Curex 491-row importer currently marks rows verified solely from a third-party listing while setting registry status to not_checked. This conflicts with the practical two-source publication policy above and must be corrected before a production deployment can safely import the full catalogue. Those rows must not be treated as corroborated solely because they appear in Curex.

### Current practical checkpoint
- Paracetamol 500 mg brands with manufacturer + independent catalogue corroboration: 5 (Ace, Fast, Xcel, Reset, Renova).
- Publication migrations staged: 5 brands total across 0080 and 0081.
- Live/public confirmation: pending production migration and search validation.
- Other 6 locked candidates (Napa, Pamix, Fap, Nipa, Depol, Cetam): pending equivalent source-pair review.
