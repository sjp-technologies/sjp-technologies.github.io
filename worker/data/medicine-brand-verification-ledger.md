# Medicine brand expansion — verification ledger

> **Mandatory standing rule:** Before every medicine data change, read [`medicine-data-entry-policy.md`](./medicine-data-entry-policy.md). The global doctor-first dosage rule, identical shared Adult/Paediatric dosage reference across all brands/forms of a generic, exact public safety warning, and all 14 mandatory buttons including the product-specific Price button apply to every generic and every brand. The production workflow prints and checks this policy on every run.

Updated: 2026-12-05

## Publication policy
A product may be published when the manufacturer's official product information confirms the exact active ingredient, strength, dosage form and manufacturer, and at least one independent reputable medicine catalogue corroborates the same product. DGDA/DGHS registration lookup is supplementary, not a release blocker. Never claim DGDA approval or registration unless independently confirmed. verification_status='verified' means product identity/data are corroborated; it does NOT mean DGDA registration was verified. Keep registry_match_status='not_checked' if the official registry has not been matched.

## Sequential workflow
Process one generic at a time. Complete verification and publish each confirmed brand for that generic before moving to the next generic. Keep unresolved candidates private. Maintain cumulative totals by generic and overall.

## Current checkpoint: Paracetamol — practical verification batch staged for production (2026-12-05)
The current DGHS FHIR guide identifies the DGDA Registered Drugs ValueSet as 39,196 finished-product concepts maintained in the national OCL terminology server. It specifies product validation through OCL $lookup / $validate-code, and says full ValueSet expansion is unsupported due to registry size.

New technical discovery (2026-11-30):
- Official OCL API Swagger: https://api.tr.ocl.dghs.gov.bd/swagger/
- Official OCL collection browser path: https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/
- OCL API collection concept search pattern (per OCL API docs): GET https://api.tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/concepts/?q={brand}&verbose=true
- OCL collection concepts support q text search; the API reference documents this operation.
- Attempted direct retrieval of the collection/API query through the current web retrieval channel; requests were blocked/timed out. This is a transport/access limitation, not evidence that the brands are absent.
- The API route is now identified, but no exact concept records have yet been retrieved and matched. Do not treat this discovery as product verification.

### All 11 Paracetamol candidates — latest decision
| Brand | Strength/form | Manufacturer | Evidence status and decision |
|---|---|---|---|
| Napa | 500 mg tablet | Beximco Pharmaceuticals PLC. | Manufacturer annual report + MedEx match; verified; migration 0084 stages publication |
| Pamix | 500 mg tablet | Ziska Pharmaceuticals Ltd. | Manufacturer product page + MedEx match; verified; migration 0084 stages publication |
| Fap | 500 mg tablet | Beacon Pharmaceuticals PLC. | MIMS + MedEx corroborate product; official Beacon product evidence not located; pending |
| Nipa | 500 mg tablet | Nipa Pharmaceuticals Ltd. | Curex + RxAI corroborate; manufacturer product evidence not located; pending |
| Depol | purported 500 mg tablet | Desh Pharmaceuticals Ltd. | Rejected as a plain 500 mg candidate: manufacturer confirms Depol Extended 665 mg ER and Depol Extra Paracetamol 500 mg + Caffeine 65 mg; neither is plain Paracetamol 500 mg |
| Cetam | 500 mg tablet | Pacific Pharmaceuticals Ltd. | MedEx + Medicine.info.bd corroborate; official Pacific manufacturer product evidence not located; pending |
| Ace | 500 mg tablet | SQUARE Pharmaceuticals PLC. | Manufacturer + MedEx/MedSheba; verified; migration 0080 already exists |
| Fast | 500 mg tablet | The ACME Laboratories Ltd. | Manufacturer page/PDF + MedEx; verified; migration 0083 |
| Xcel | 500 mg tablet | ACI Limited | Manufacturer PDF/product list + MedEx; verified; migration 0083 |
| Reset | 500 mg tablet | Incepta Pharmaceuticals Ltd. | Manufacturer product page + MedEx; verified; migration 0083 |
| Renova | 500 mg tablet | Opsonin Pharma Ltd. | Manufacturer page/document + MedEx; verified; migration 0083 |

### Cumulative product verification status (not yet live-published)
| Generic | Candidates researched | Product-verified and staged | Pending further corroboration | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 7 | 3 | 1 |
| Cetirizine | 3 | 0 | 3 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **7** | **11** | **1** |

Seven Paracetamol brands are product-verified and staged in migrations 0080, 0083 and 0084. They are not counted as live/public until the production workflow applies the migrations and live search confirms them. Curex-only catalogue rows are now imported as pending_review, never auto-verified. Fap, Nipa and Cetam remain private pending manufacturer evidence. Depol 500 mg plain Paracetamol is rejected; correct products should be catalogued separately as Depol Extended 665 mg ER and Depol Extra (Paracetamol 500 mg + Caffeine 65 mg).

## Production visibility
A focused production branch has been created from production/medisondhan to avoid merging unrelated changes from the long-running feature branch. It contains migrations 0083–0084, the safe Curex importer change, and updated production validation requiring only corroborated brands to be publicly searchable. Live publication remains pending production deployment and search validation.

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


## Production deployment and live-search confirmation — 2026-12-05 (latest checkpoint)

The production workflow was inspected after the 2026-12-05 release. This resolves the older entries above that said the medicines were only staged or that 0 brands were live; those entries describe earlier checkpoints and are superseded by this section.

- Production workflow run: https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/47490130171
- Run ID: 47490130171; branch: `production/medisondhan`; commit: `e80d2c162ed0a4c00fbe012d6e71ab3317a813f7`.
- Result: completed successfully. The workflow steps for production D1 migrations, six catalogue imports, Worker deployment, and production API/schema/geography/search validation all completed successfully.
- The production validation explicitly searched for all seven product-verified Paracetamol brands: Napa, Pamix, Ace, Fast, Xcel, Reset and Renova. All seven brand-search checks passed.
- The validation also confirmed the 25-generic medicine catalogue and Bengali, English and Banglish search checks; Metformin, Omeprazole and Esomeprazole alternative-brand checks; diagnostic test and emergency-search checks; and production D1 schema/geography checks.
- Therefore the current production status is **7 product-verified Paracetamol brands publicly searchable**, not 0. This does not claim that their DGDA DAR numbers were independently matched; registry status remains `not_checked` where no primary DGDA record was retrieved.

### Latest re-audit of the three remaining Paracetamol candidates

| Candidate | New evidence reviewed on 2026-12-05 | Decision |
|---|---|---|
| Fap 500 mg tablet — Beacon Pharmaceuticals PLC | Beacon's official product-list page was searched; Fap was not present in the official list returned. Independent sources (MedEx, MIMS, RxAI, MedJar and BD Medicine) consistently identify Fap as Paracetamol 500 mg tablet by Beacon; BD Medicine lists third-party DAR candidate 341-0014-006. | Keep pending. The third-party identity/DAR listings are corroboration, not a substitute for manufacturer confirmation or official DGDA concept match. |
| Nipa 500 mg tablet — Nipa Pharmaceuticals Ltd | Nipa's official product-list page was reviewed; it did not show a Nipa Paracetamol 500 mg tablet. DIMS and BD Medicine list the product; BD Medicine lists third-party DAR candidate 174-0030-006. | Keep pending. Manufacturer product evidence and official DGDA concept match remain unconfirmed. |
| Cetam 500 mg tablet — Pacific Pharmaceuticals Ltd | Multiple independent medicine catalogues (MedEx, RxAI, DIMS/MedOS-style catalogues and pharmacy references) identify Paracetamol 500 mg tablet by Pacific; Pacific's official product source was not located in this search. Third-party DAR candidate previously recorded as 160-0025-006. | Keep pending until manufacturer or official DGDA primary evidence is obtained. Keep Cetam Plus (Paracetamol 500 mg + Caffeine 65 mg) separate. |

Sources reviewed in this pass:
- Beacon official product list: https://beaconpharma.com.bd/products
- Nipa official product list: https://www.nipapharma.com/our-products.html
- Fap independent listings: https://medex.com.bd/brands/23396/fap-500-mg-tablet and https://mimsbangladesh.com/brands/fap-500
- Fap third-party DAR listing: https://bdmedicines.com/medicine/fap-500-500mg-tablet
- Nipa independent listing: https://v2.dimsbd.com/brand/nipa-tablet
- Nipa third-party DAR listing: https://bdmedicines.com/medicine/nipa-500mg-tablet
- Cetam independent listing: https://medex.com.bd/brands/10415/cetam-500-mg-tablet/en
- Pacific manufacturer catalogue corroboration from an independent manufacturer-indexed directory: https://practice.rxai.bd/drug-manufacturers/229-pacific-pharmaceuticals-ltd
- Cetam third-party DAR listing: https://bdmedicines.com/medicine/cetam-500mg-tablet

### Correct cumulative status at this checkpoint

| Generic | Candidates researched | Verified and publicly searchable | Pending | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol (locked 11-brand roster) | 11 | 7 | 3 | 1 |
| Cetirizine | 3 | 0 | 3 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **7** | **11** | **1** |

Depol's plain Paracetamol 500 mg candidate remains rejected/misclassified; Depol Extended 665 mg ER and Depol Extra (Paracetamol 500 mg + Caffeine 65 mg) are separate product identities. The next task remains to close the three pending Paracetamol candidates using manufacturer/primary-registry evidence before advancing to the next generic. Do not publish Fap, Nipa or Cetam based only on third-party catalogues.


## Updated evidence policy and expanded brand details — 2026-12-05

The user's clarified source policy supersedes earlier manufacturer-only publication blockers:
- MedEx and MIMS Bangladesh are accepted as principal trusted references for product identity: brand, generic/active ingredient, strength, dosage form and manufacturer.
- When MedEx and MIMS agree on those identity fields, publish the product as product-identity verified. DGDA registration matching remains a separate field and stays `not_checked` until the official registry product concept is matched.
- Manufacturer sources are useful corroboration, but their absence alone is not a publication blocker when MedEx and MIMS agree.
- Conflicting product identity or ambiguous formulation remains pending. Different strengths, extended-release products and combination products must remain separate.

### Fap 500 mg — product identity verified; production deployment pending
- MedEx identifies Fap as Paracetamol 500 mg Tablet by Beacon Pharmaceuticals PLC, unit price ৳0.70, strip price ৳7.00, pack 50 x 10 tablets ৳350. It includes indications, mechanism, dosage, side effects, precautions and pregnancy/lactation text: https://medex.com.bd/brands/23396/fap-500-mg-tablet
- MIMS Bangladesh independently identifies FAP-500 as Paracetamol 500 mg tablet by Beacon Pharmaceuticals PLC and lists pack 10 x 20 at Tk 160, with prescribing information: https://mimsbangladesh.com/brands/fap-500
- Product identity fields agree across MedEx and MIMS; therefore Fap is now `verified` for product identity. This is not a DGDA registration claim; `registry_match_status='not_checked'`.
- Price discrepancy is retained transparently: MedEx current listing gives ৳0.70/unit and 50x10 ৳350, while MIMS lists 10x20 Tk160 (৳0.80/unit). The MedEx value is the primary displayed reference price; both sources are retained for recheck.
- A new migration, `0085_publish_fap_paracetamol_500_and_extend_brand_details.sql`, was committed as `a651878bbef99322284252b691b0159b313b6f73`. It publishes Fap, records price and source provenance, and adds structured fields for pack price, age limit, pregnancy category, mechanism, effectiveness and approved uses. The formal Pregnancy Category is `Not classified` because neither product page provides a letter category; the separate pregnancy note preserves the clinical text.
- Worker API commit `89672a6e4b6cd72b50cf64b93a92c685d4d010f0` exposes the expanded brand fields. Frontend commit `36fc3f629ff82345261f202e2966baf7c623e0eb` adds a selected-brand detail view with price, adult/child dose, age, pregnancy category, efficacy, mechanism, uses, side effects, cautions and source links.
- Do not count Fap as live/public until the production migration and Worker deployment succeed and the public search check confirms it.

### Next unresolved Paracetamol candidates
- Nipa: MedEx/MIMS exact dual-source identity match still needs to be retrieved and checked. Keep pending until both agree.
- Cetam: MedEx listing is confirmed; retrieve exact MIMS entry before deciding. Keep pending until both agree.
- Depol plain 500 mg remains rejected/misclassified unless MedEx and MIMS both show a plain Paracetamol 500 mg product. Depol Extended 665 mg ER and Depol Extra (Paracetamol 500 mg + Caffeine 65 mg) remain separate products.

### Expanded medicine-brand data contract
Every published brand detail should expose, when source-supported: unit price, pack size/price and price date/source; adult dose; child dose; approved age range; pregnancy category (exactly `Not classified` when no formal category is provided); pregnancy/lactation note; effectiveness; mechanism; approved uses; side effects; cautions; manufacturer; strength/form; and source references. Missing clinical values remain blank/pending rather than invented. Dose and age statements are source-prescribing information, not personalised advice.


### Deployment progress — 2026-12-05 14:06 UTC
- Production deployment workflow run 47528497487: migration-apply step completed successfully, so migration 0085 has been applied to the dedicated production D1 database.
- Remaining production workflow steps (catalogue imports, Worker deploy, and API/search validation) were still running at the last status check. Fap must not yet be counted as publicly searchable.
- Worker API detail-field commit is waiting in code-only deployment workflow run 47528538265. Frontend Pages source commit is 36fc3f629ff82345261f202e2966baf7c623e0eb.


## Production confirmation — 2026-12-05 14:05 UTC

The production deployment workflow run [47528497487](https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/47528497487) completed successfully on commit `a651878bbef99322284252b691b0159b313b6f73`. All deployment steps succeeded, including production D1 migrations, the six catalogue imports, Worker deployment, and production API/schema/geography/search validation. Migration `0085_publish_fap_paracetamol_500_and_extend_brand_details.sql` was included in the production migration set and the migration step succeeded. Therefore Fap 500 mg Tablet is now included in the production product-identity-verified batch; DGDA registry status remains `not_checked` and is not represented as a DGDA approval.

This supersedes the earlier deployment-pending note above. The successful workflow's validation checks establish that the production API and search tests passed; the workflow did not individually assert the Fap brand search result by name. Do not overstate that specific brand's independent live search unless checked separately.

## Public source-display policy — 2026-12-05

Competitor catalogue names, logos and promotional links (including MedEx/MIMS and other competing medicine directories) must not be shown in MediSondhan's public product-source area. Keep full, accurate provenance and source URLs in the internal `source_refs_json` and audit records. Public product details may link to DGDA/DGHS official records and manufacturer-approved documents. Where the underlying product identity was cross-checked using non-government catalogues and no public-appropriate official/manufacturer document exists, show a neutral MediSondhan verification note; do not falsely attribute the information to DGDA and do not display a competitor name or link. DGDA registration matching remains a separate status and must remain `not_checked` until an official product-level match is obtained.


### Corrected cumulative ledger after migration 0085 — 2026-12-05

| Generic | Candidates researched | Product-identity verified and production-published | Pending | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 8 | 2 | 1 |
| Cetirizine | 3 | 0 | 3 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **8** | **10** | **1** |

Paracetamol's eight published product-identity-verified brands are Napa, Pamix, Ace, Fast, Xcel, Reset, Renova and Fap. Nipa and Cetam remain private/pending because the required dual-reference identity match is not yet established. Plain Depol 500 mg remains rejected/misclassified; its 665 mg extended-release and 500 mg + 65 mg caffeine variants must remain separate product identities. All eight published brands still have DGDA registry matching status `not_checked` unless an exact official match is separately recorded.


## Corrected production checkpoint — 2026-12-05 (migration 0086)
The earlier summary table above is superseded by the production publication batch:
- Paracetamol: 11 locked candidates; 8 product-identity verified and published (Napa, Pamix, Ace, Fast, Xcel, Reset, Renova, Fap); 2 pending (Nipa, Cetam); 1 rejected/misclassified (plain Depol 500 mg).
- Cetirizine: 3 candidates pending individual product verification.
- Metformin: 2 candidates pending individual product verification.
- Azithromycin: 3 candidates pending individual product verification.
- Overall: 19 candidates; 8 verified/published; 10 pending; 1 rejected/misclassified.
- DGDA/DGHS exact registry match remains not_checked for the eight published Paracetamol products. Product identity verification is not a claim of DGDA registration.

Migration 0086 (worker/migrations/0086_complete_english_paracetamol_brand_details.sql) adds the missing English clinical-information fields and completes adult/child dose, pregnancy/lactation note, mechanism, therapeutic class, indications, precautions, contraindications, interactions and brand-specific price/pack details for the eight verified Paracetamol 500 mg tablets. Clinical monograph content is shared at generic level; strength/form-specific age caveats are retained. Prices are reference values checked 2026-12-05 and may change.

The Worker medicine detail endpoint was updated to expose the new English fields to the medicine detail page. Public medicine detail remains English-only. Third-party catalogue provenance stays internal; the frontend suppresses those source hosts in public source links.

Production deployment and live API verification for migration 0086 must be marked complete only after workflow run 47536829594 succeeds and a live detail response confirms all eight brand records contain the English fields. Do not mark that final runtime verification complete before then.


## Live publication and detail verification completed — 2026-12-05
- Production migration workflow 47536829594: completed successfully. Migration 0086 applied and production Worker deployed.
- Production code-only workflow 47536838789: completed successfully, deploying the detail API fields.
- Read-only production acceptance workflow 47537043446: completed successfully. It queried the live Paracetamol detail API and confirmed all eight expected 500 mg tablet brands are present, and each contains adult dose, child dose, pregnancy/lactation note, mechanism, therapeutic class, side effects, cautions, warnings, contraindications and interactions in English. It also confirmed pregnancy category remains `Not classified` and registry status remains `not_checked` (no unsupported DGDA claim).
- Therefore the eight Paracetamol brands are now live-published with the requested English detail fields. The two pending Paracetamol candidates (Nipa and Cetam) remain private; plain Depol 500 mg remains rejected/misclassified.


## Corrected live catalog checkpoint — 2026-12-05 (after migration 0086)
The previous historical checkpoint tables are superseded by the live production acceptance record below.

### Paracetamol locked roster (11)
- Product identity verified and live-published: 8 — Napa, Pamix, Ace, Fast, Xcel, Reset, Renova, Fap (all 500 mg tablets).
- Pending: 2 — Nipa 500 mg tablet (MedEx exact product listing not found; MIMS product-level listing not found in reviewed catalogue; third-party/DIMS/RxAI listings are corroboration only), Cetam 500 mg tablet (MedEx and DIMS exact product listings agree, but MIMS does not list Cetam as an individual product in its Available Brands; MIMS generic monograph is not treated as brand-level confirmation).
- Rejected/misclassified: 1 — plain Depol 500 mg Paracetamol candidate; do not merge with Depol Extended 665 mg ER or Depol Extra Paracetamol 500 mg + Caffeine 65 mg.
- DGDA registry match for the eight published products remains `not_checked`; product identity verification is not a DGDA registration claim.

### Cetirizine candidate verification
- Alatrol 10 mg Tablet — MIMS + MedEx exact brand/product match; Square manufacturer corroboration. Approved for publication.
- Alatin 10 mg Tablet — MIMS + MedEx exact brand/product match. Approved for publication.
- Acitrin 10 mg Tablet — MIMS + MedEx exact brand/product match; ACI manufacturer product list/PDF corroboration. Approved for publication.
- All three records include English adult/child dose guidance, pregnancy/lactation note, mechanism, therapeutic class, indications, adverse effects, cautions, warnings, contraindications, interactions and price/pack reference. Pregnancy category is `Not classified`; DGDA registry match is `not_checked`.

### Migration 0087
`worker/migrations/0087_publish_cetam_and_cetirizine_verified_brands.sql` stages the Cetam and three Cetirizine products. Cetam is intentionally left pending under the stricter MedEx + MIMS brand-level policy; it is not included in migration 0087's publish batch. Nipa remains private/pending. Do not count migration 0087 as production-published until deployment and live API acceptance succeed.


## Verified publication checkpoint — 2026-12-05 (migrations 0087–0090)

### Paracetamol locked roster (11 candidates)
| Status | Brands |
|---|---|
| Verified and live-published (8) | Napa, Pamix, Ace, Fast, Xcel, Reset, Renova, Fap — each Paracetamol 500 mg Tablet |
| Pending (2) | Nipa 500 mg Tablet; Cetam 500 mg Tablet |
| Rejected/misclassified (1) | Plain Depol 500 mg Paracetamol; manufacturer-confirmed Depol Extended 665 mg ER and Depol Extra (Paracetamol 500 mg + Caffeine 65 mg) are separate product identities |

Nipa remains pending because a product-level MedEx/MIMS match was not established. Cetam remains pending because MedEx and DIMS agree on the product identity but MIMS does not list Cetam as an individual brand product in its available-brand list; its generic monograph is not treated as brand-level evidence. Neither candidate is included in the verified brand detail list. DGDA registry matching for the eight published brands remains `not_checked`.

### Cetirizine candidate batch
- Alatrol 10 mg Tablet — verified from MIMS + MedEx exact product identity, with Square manufacturer corroboration; live-published.
- Alatin 10 mg Tablet — verified from MIMS + MedEx exact product identity; live-published.
- Acitrin 10 mg Tablet — verified from MIMS + MedEx exact product identity, with ACI manufacturer corroboration; live-published.
- Each canonical record contains English adult/child dose guidance, pregnancy/lactation note, mechanism, therapeutic class, indications, adverse effects, cautions, warnings, contraindications, interactions and current reference price/pack data. Pregnancy category is `Not classified`; DGDA registry match is `not_checked`.
- All Curex-only Cetirizine catalogue rows are now `pending_review` and excluded from public search. The importer no longer auto-verifies them. It also excludes the three canonical verified tablets from re-import.
- Migrations 0088–0089 updated the three canonical IDs and permanently removed six duplicate 10 mg tablet rows (Curex copies + staging copies). Canonical IDs retained: `brand-cetirizine-alatrol-10`, `brand-cetirizine-alatin-10`, `brand-cetirizine-acitrin-10`.

### Paracetamol duplicate cleanup
- Migration 0090 keeps one canonical row for each of the locked Paracetamol 500 mg tablet products, sets Nipa/Cetam pending, marks Curex discovery rows pending, and removes non-canonical duplicates for the locked products.
- The Paracetamol Curex importer excludes the nine matching locked product rows that exist in the source catalogue (Fast was not among the nine matching source rows); the remaining discovery rows are private/pending_review.

### Locked candidate totals
| Generic | Researched locked candidates | Verified/live-published | Pending | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 8 | 2 | 1 |
| Cetirizine | 3 | 3 | 0 | 0 |
| Metformin | 2 | 0 | 2 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **11** | **7** | **1** |

### Production acceptance
- Production deployment workflow 47540812499: success (migrations and catalogue import completed).
- Production Worker detail/search acceptance workflow 47540979093: success. It confirms exactly eight canonical Paracetamol 500 mg tablets, exactly one canonical row each for Alatrol/Alatin/Acitrin 10 mg tablets, all required English detail fields populated, no duplicate canonical identities in those detail lists, and Nipa/Cetam excluded from verified Paracetamol detail results.

Next generic in the locked sequential queue: Metformin (Formet, Metarin). Do not begin Azithromycin until Metformin's candidates have been individually decided and any verified products published with full detail.


## Metformin publication checkpoint — 2026-12-05 (migration 0091)

- Formet 500 mg Tablet — verified and live-published. Product identity matches MIMS + MedEx; Biopharma manufacturer product page independently confirms Metformin Hydrochloride BP 500 mg film-coated tablet.
- Metarin 500 mg Tablet — verified and live-published. Product identity matches MIMS + MedEx for Popular Pharmaceuticals PLC.
- Both canonical rows contain English adult and paediatric dosing guidance, pregnancy/lactation notes, mechanism, therapeutic class, indications, side effects, cautions, warnings, contraindications, interactions, unit/pack prices, and source provenance. Both show pregnancy category `B` as listed by MIMS; the detail note explicitly records that MedEx gives more cautious pregnancy/lactation guidance. Neither is represented as risk-free.
- MedEx and MIMS price references differ for both products. Stored prices use the MedEx product listing (Formet BDT 4.00/unit, 100s pack BDT 400; Metarin BDT 4.00/unit, 60s pack BDT 240) and the source note flags the MIMS pack-price discrepancy for pharmacy confirmation.
- Curex-only Metformin discovery rows remain `pending_review`; the importer no longer auto-verifies them and excludes the two canonical verified 500 mg tablets from re-import.
- Migration 0091 updated canonical IDs `brand-metformin-formet-500` and `brand-metformin-metarin-500`, removed any duplicate 500 mg immediate-release tablet rows, and logged the verification.

### Updated locked candidate totals
| Generic | Researched locked candidates | Verified/live-published | Pending | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 8 | 2 | 1 |
| Cetirizine | 3 | 3 | 0 | 0 |
| Metformin | 2 | 2 | 0 | 0 |
| Azithromycin | 3 | 0 | 3 | 0 |
| **Total** | **19** | **13** | **5** | **1** |

Production migration workflow 47541175109 completed successfully. Production Worker acceptance workflow 47541298317 completed successfully and verified the two canonical Metformin records, all required English details, pregnancy category and registry status, unique product identity, and Formet search resolution.

Next generic in the locked sequential queue: Azithromycin (Azimex, Azilit, Azin).


## Azithromycin publication checkpoint — 2026-12-05 (migration 0092)

- Azin 500 mg Tablet — verified and live-published. MIMS identifies Azin as an ACME brand and lists the 500 mg tablet variant; MedEx confirms the exact Azithromycin Dihydrate 500 mg tablet, ACME Laboratories Ltd., unit price BDT 55 and 12-tablet pack BDT 660.
- Full English detail fields added: adult dose regimens (clearly labelled as infection-specific reference information), paediatric weight-based regimen with suspension-only caveat, pregnancy category B and cautious pregnancy/lactation note, mechanism, effectiveness, approved uses, therapeutic class, side effects, precautions, warnings, contraindications and interactions. DGDA registry match remains `not_checked`.
- Azimex 500 mg Tablet (Drug International Ltd.) and Azilit 500 mg Tablet (Desh Pharmaceuticals Ltd.) remain private/pending. MedEx product identity is available, but an exact individual MIMS product listing was not established in the reviewed MIMS catalogue; no unsupported verification claim was made.
- Migration 0092 updated canonical row `brand-azithromycin-azin-500`, removed duplicate Azin 500 mg tablet rows, and explicitly retained Azimex/Azilit as pending.
- Production migration workflow 47541533503 completed successfully. Production Worker detail/search acceptance workflow 47541704444 completed successfully, confirming the unique Azin canonical row, all required English detail fields, category B, registry status not_checked, and exclusion of Azimex/Azilit from verified detail results.

### Final locked candidate totals for this batch
| Generic | Researched locked candidates | Verified/live-published | Pending | Rejected/misclassified |
|---|---:|---:|---:|---:|
| Paracetamol | 11 | 8 | 2 | 1 |
| Cetirizine | 3 | 3 | 0 | 0 |
| Metformin | 2 | 2 | 0 | 0 |
| Azithromycin | 3 | 1 | 2 | 0 |
| **Total** | **19** | **14** | **4** | **1** |

All individually corroborated brands in the locked 19-candidate batch have now been published with English detail information. The four pending candidates remain private until product-level evidence is sufficient; the single rejected/misclassified Depol candidate remains separate from its verified variants. DGDA registry matching is still not_checked for the published products unless separately matched in an official registry.

## Shared clinical-guideline architecture — 2026-12-06

The product identity rule is now implemented in code and a production D1 migration has been added:
- Guideline identity is exact `medicine_id` (the generic or combination) + `active_ingredients_json` + `strength` + `dosage_form`.
- Every matching verified brand links to one shared `medicine_clinical_guidelines` record through `medicine_brands.clinical_guideline_id`.
- Brand name, manufacturer, registration status, price and pack remain brand-specific.
- The public Worker detail API returns the shared guideline under each brand's `clinical_guideline` object. Existing flat fields remain for backward compatibility.
- The first seeded groups are Paracetamol 500 mg Tablet (8 brands), Cetirizine 10 mg Tablet (3), Metformin 500 mg Tablet (2), Azithromycin 500 mg Tablet (1), and the separate Paracetamol 500 mg + Caffeine 65 mg Tablet combination (Napa Extra).
- Napa Extra is intentionally marked `incomplete` until its combination-specific clinical monograph is reviewed; no clinical values are invented or borrowed from plain Paracetamol.
- Other strengths, forms and combinations will receive separate guideline records; a new brand with an exact matching identity reuses the existing guideline.

Implementation commits on `production/medisondhan`:
- Migration 0093: `efe329708a87c0237c78c7ef7f72342460135a38`
- Worker API guideline payload: `57753aedbc37a92a6252fa78d2e1b061fba8514c`
- Worker compatibility guard while migration is pending: `d8866537285a2b5df77c942a71bac480a70f5146`
- Shared-guideline acceptance checks: `84517a09f310574e395f557b97f2571249dc0abe`
- Acceptance deferral until D1 schema is present: `25da50e5345dea6bc352258c49cd4009eae4ae66`

Deployment note:
- Production migration run 47554553799 failed at the D1 migration step because Cloudflare reported that the account exceeded the D1 Free tier daily row-read limit (error 7500). The migration was not confirmed as applied.
- An intermediate code-only deploy run 47554595979 deployed the Worker but its live detail check returned HTTP 502 while the database migration was still absent. A backward-compatible Worker fallback was committed so medicine detail continues to work before migration 0093.
- Code-only run 47554717905 also failed its live detail validation during the same D1 read-limit window. The latest acceptance workflow now defers only the new shared-guideline assertions until migration 0093 is present.
- Therefore: schema/API implementation is committed, but Production D1 application and live shared-guideline acceptance remain pending. Do not count the architecture as production-live until the migration workflow and live acceptance succeed.


## Locked medicine-catalogue completion standard (2026-12-06)

The project owner has locked the full medicine-catalogue completion roadmap. The authoritative acceptance contract is [`docs/MEDISONDHAN_MEDICINE_CATALOGUE_LOCKED_ROADMAP.md`](../../docs/MEDISONDHAN_MEDICINE_CATALOGUE_LOCKED_ROADMAP.md). It requires all 15 shared generic + exact strength + dosage-form clinical sections, including detailed Pregnancy (trimester-specific) and Lactation guidance, plus complete brand/product-specific identity, manufacturer, pack/price, source provenance, verification, and production publication checks. No brand may be called complete until it meets that definition of done. DGDA registry matching remains supplementary and must not block otherwise evidence-backed product verification.



## Full 15-section profile implementation started — 2026-12-06

The first additive implementation layer is committed:
- Migration 0112 adds persistent structured fields for all 15 clinical sections, detailed pregnancy/lactation JSON, per-section review state, evidence quality, reviewer, review date and completion-check date.
- The existing legacy columns remain intact for compatibility. Empty structured JSON is explicitly incomplete; it is not interpreted as safe, verified or not applicable.
- Public medicine detail API now detects whether the new columns exist and returns them when available, while retaining a backward-compatible response before the migration is applied.
- Detail-route tests now cover structured profile payloads and preserve the legacy-schema compatibility path.

Commits on `production/medisondhan`:
- Migration 0112: `da2a7a37fda46c20920b054def5e7398ef152552`
- API structured profile payload: `581d3728aeab5c633e9d48e4acd846ee74ae3946`
- API test coverage: `b98ab88d002f9aabe9b00b76127cfc458d5110f6`

This is a schema/API foundation only. It does NOT complete any existing brand's clinical profile and does NOT prove migration/deployment/live API acceptance. Next work is to verify the production workflow, audit every currently published exact generic/strength/form profile, and complete evidence-backed sections one exact profile at a time. Existing profiles must not be marked complete merely because legacy flat fields are populated.


## Clinical monograph drafting checkpoint — 2026-12-06 (latest)

Four evidence-backed draft monographs are now present in `docs/clinical-profile-drafts/`:
1. `paracetamol-500mg-immediate-release-tablet.json`
2. `cetirizine-10mg-immediate-release-tablet.json`
3. `metformin-500mg-immediate-release-tablet.json`
4. `azithromycin-500mg-immediate-release-tablet.json`

Each file contains all 15 required sections plus the mandatory Mode of Action section, a source list, explicit limitations and a publication gate. The Cetirizine, Metformin and Azithromycin drafts were further updated with current LactMed/MotherToBaby/FDA label evidence for lactation and pregnancy where available.

**These are drafts, not completed or published profiles.** Their publication gates remain `draft_needs_clinical_review`. Product-specific Bangladesh inserts, clinician review and unresolved brand-specific data still need completion. No Production database/API write or Turso query/write/failover was performed for this drafting checkpoint.

### Reconciliation warning — do not count 14 as live from the old aggregate

The older shared-guideline seed plan lists Paracetamol 500 mg tablet as 8 brands, Cetirizine 10 mg tablet as 3, Metformin 500 mg tablet as 2 and Azithromycin 500 mg tablet as 1 (aggregate 14), but the brand verification ledger's detailed candidate table currently supports only 7 named Paracetamol candidates as product-verified/staged and explicitly states that they are not live-published. The ledger's earlier sections also contain superseded, contradictory status snapshots. Therefore the aggregate 14 is a planned/seeded association count, **not proof of 14 currently verified or live-published products**. Before any batch publication, reconcile the exact brand IDs, product identity evidence and Production state from the authoritative migrations/records. Do not invent the eighth Paracetamol brand or claim the batch is live.

### Next required work

- Complete clinician/local-label review for the four exact generic-strength-form profiles.
- Create and review a separate combination profile for Paracetamol 500 mg + Caffeine 65 mg (Napa Extra); never reuse plain Paracetamol guidance.
- Reconcile exact brand IDs and identity details (manufacturer, pack, price/date, DGDA match status) against the current product records.
- Keep all incomplete records private. Publish as one batch only after every profile and brand record passes the locked roadmap gates.
- Production deployment/live confirmation must be reported separately from GitHub commits. Avoid any workflow that runs the Turso failover proof unless separately authorised; the owner explicitly asked to preserve the Turso monthly quota.


## Production reconciliation and next batch — 2026-12-07

### Paracetamol — reconciled against the production medicine detail API
The production detail endpoint was read through the successful read-only diagnostic run on 2026-12-07. It returned **8 verified 500 mg tablet brands** linked to the shared Paracetamol 500 mg Tablet clinical profile:
- Ace — Square Pharmaceuticals PLC.
- Fap — Beacon Pharmaceuticals PLC.
- Napa — Beximco Pharmaceuticals Ltd.
- Pamix — Ziska Pharmaceuticals Ltd.
- Renova — Opsonin Pharma Ltd.
- Reset — Incepta Pharmaceuticals Ltd.
- Xcel — ACI Limited.
- Fast — The ACME Laboratories Ltd.

The previous 2026-12-05 ledger count of 7 verified brands was stale. Current observed production detail count is 8. The locked 11-brand roster therefore reconciles as 8 verified, 2 pending (Nipa and Cetam), and 1 rejected as a plain 500 mg product (Depol; its documented variants are Depol Extended 665 mg ER and Depol Extra Paracetamol 500 mg + Caffeine 65 mg). All eight records still have registry_match_status='not_checked'; do not describe them as individually DAR-matched.

### Cetirizine — 10 mg tablet
The existing catalogue migrations publish three product-verified brands:
- Alatrol — Square Pharmaceuticals PLC.
- Alatin — Concord Pharmaceuticals Ltd.
- Acitrin — ACI Limited.

Alatrol has an exact DGDA/ADR product match: DAR 321-2-21. The official registry also contains product-level entries for Cezin 10 Tablet (238-30-21), Arcet Tablet (352-20-21), and Rotazin 10 Tablet (24-51-21). Manufacturer product information plus independent exact-product listings corroborate their 10 mg tablet presentations:
- Cezin — Medicon Pharmaceuticals Ltd.; manufacturer confirms Cetirizine Dihydrochloride BP 10 mg per tablet.
- Arcet — NIPRO JMI Pharma Limited; manufacturer confirms Cetirizine Dihydrochloride tablet presentation; MIMS/MedEx corroborate 10 mg tablet.
- Rotazin — National Drug Company Ltd.; manufacturer insert confirms Cetirizine Dihydrochloride BP 10 mg per tablet.

Migration 0119 stages these three records with exact DAR numbers and official source references. They are intentionally **pending_review**, not public, until the shared Cetirizine 10 mg Tablet clinical monograph is completed against the locked 15-section standard, including trimester-specific pregnancy and detailed lactation evidence. The existing structured clinical JSON fields are empty in the current record; do not treat the legacy guideline_status='verified' as satisfying the new completion contract.

Additional DGDA Cetirizine entries such as Alater, Terzin, Allerzine, Rinzin and others must be individually checked for exact strength/form and manufacturer product evidence before publication. A DGDA registry entry that omits strength does not alone verify a 10 mg variant.

### Deployment note
- Production branch: production/medisondhan.
- New migration: worker/migrations/0119_stage_cetirizine_dgda_matched_products.sql
- Production-branch copy committed in 92f7c58783150755ae7ee40beee1097f5e7c0986; the initial 3abb595 commit was on the default branch and is not the production deployment reference.
- Production deployment and database application must be confirmed from the corresponding GitHub Actions run before counting the three staged rows as present in production.
- Production architecture at the last successful deploy used D1 with Turso failover; the 2026-12-06 run's smoke test reported 31 generic medicines and 166 verified diagnostic tests. Do not infer medicine brand totals from the generic count.


## Production deployment and Paracetamol clinical-profile checkpoint — 2026-12-07

### Production database / Worker
- Production branch migration sequence now includes 0119, 0120, 0121 and 0122.
- 0119/0120 staged Cezin, Arcet and Rotazin 10 mg tablets for Cetirizine with exact DGDA DAR identifiers and manufacturer provenance; all three remain pending_review.
- 0121 populated the shared Paracetamol 500 mg Tablet clinical monograph with all 15 required structured sections, pregnancy trimester 1/2/3 evidence, and detailed lactation exposure/infant information.
- 0122 added the second 500 mg product SmPC referenced by the paediatric/geriatric sections.
- The shared Paracetamol guideline intentionally remains guideline_status='incomplete' and reviewer_id='ai-curation-pending-pharmacist-signoff'. AI evidence curation is not a substitute for qualified pharmacist/clinician sign-off.
- The production API verification workflow run 47842660756 completed successfully: 15 clinical sections present; three pregnancy trimester sections present; lactation exposure/infant fields present; 8 verified Paracetamol brands returned; 3 verified Cetirizine brands returned; Cezin/Arcet/Rotazin were not exposed in the public verified list.
- Production deployment run 47842274578 completed successfully. Its smoke test passed against the Turso failover database: Worker health OK, 15 tables, 31 generic medicines, Paracetamol search passed, 48 diagnostic search checks passed, and 166 verified diagnostic tests.
- D1 daily write quota was exhausted, so the production deployment used Turso failover. The Worker was redeployed successfully with the Turso secret configured. The normal D1-only API verification step is skipped while failover is active; the dedicated read-only API verification workflow above passed.

### Inventory snapshot at migration 0122
The migration runner reported before the six discovery-import jobs completed:
- Generic medicines: 31
- Brand products: 2,260
- Shared clinical guidelines: 18
- Diagnostic tests: 166
- Brand statuses: 209 verified, 2,050 pending_review, 1 rejected

The six pending-candidate import jobs run after the migration snapshot and may increase pending_review counts. Do not treat the above pending count as the post-import final total.

### Paracetamol publication state
- Production API still returns the 8 product-verified brands: Ace, Fap, Napa, Pamix, Renova, Reset, Xcel and Fast.
- Their shared clinical profile now has 15 populated sections, but the guideline remains incomplete pending professional sign-off. Do not describe it as clinically approved.
- The 0121 profile was API-verified; 0122 provenance update was applied successfully and the production smoke test passed.

### Next locked step
Finish the Paracetamol 500 mg tablet review/sign-off gate before advancing the public catalogue to the next generic. Cetirizine Cezin, Arcet and Rotazin remain staged privately; do not publish until the Cetirizine shared clinical profile also passes the 15-section professional review gate.


## Recovered 25-generic / DGDA–metadata reconciliation checkpoint — 2026-12-07

This section supersedes the assumption that medicine work was still only the old Paracetamol/Cetirizine/Metformin/Azithromycin batch. The production migration history contains a larger sequential brand-verification batch, and a read-only live API audit has now confirmed the 13 additional generic groups below.

### Additional product-verified brands — live production detail API confirmed

The following migrations are present on `production/medisondhan` and the production medicine detail API was read successfully in GitHub Actions run 47845467972 (commit `ba40eac7acafba2773510fd3be06573d65c56104`). All 13 generic detail endpoints returned the expected verified brand records:

| Generic | Verified product(s) | Count |
|---|---|---:|
| Ibuprofen 400 mg tablet | Advel — Opsonin Pharma Limited; Flamex — ACI Limited | 2 |
| Omeprazole 20 mg enteric-coated capsule | Seclo — Square Pharmaceuticals PLC | 1 |
| Pantoprazole 40 mg enteric-coated tablet | Pantonix — Incepta Pharmaceuticals Ltd. | 1 |
| Famotidine 20 mg tablet | Famodin — The ACME Laboratories Ltd. | 1 |
| Loratadine 10 mg tablet | Loratin — Square Pharmaceuticals PLC | 1 |
| Amlodipine 5 mg tablet | Camlodin — Square Pharmaceuticals PLC | 1 |
| Losartan 50 mg film-coated tablet | Angilock — Square Pharmaceuticals PLC | 1 |
| Atorvastatin 10 mg coated tablet | Atasin — Advanced Chemical Industries PLC | 1 |
| Montelukast 10 mg film-coated tablet | Monas — The ACME Laboratories Ltd. | 1 |
| Esomeprazole 20 mg enteric-coated capsule | Nexum — Square Pharmaceuticals PLC | 1 |
| Salbutamol 100 mcg/actuation metered-dose inhaler | Salmolin — The ACME Laboratories Ltd. | 1 |
| Doxycycline 100 mg capsule | Doxy-A — The ACME Laboratories Ltd. | 1 |
| Albendazole 400 mg chewable tablet | Ben-A — The ACME Laboratories Ltd. | 1 |
| **Total additional batch** | **13 generic groups** | **14 products** |

Evidence/implementation migrations:
- 0096 Ibuprofen: Advel + Flamex.
- 0097 Omeprazole: Seclo.
- 0098 Pantoprazole: Pantonix.
- 0099 Famotidine: Famodin.
- 0100 Loratadine: Loratin.
- 0101 Amlodipine: Camlodin.
- 0102 Losartan: Angilock.
- 0103 Atorvastatin: Atasin.
- 0104 Montelukast: Monas.
- 0105 Esomeprazole: Nexum.
- 0106 Salbutamol: Salmolin MDI.
- 0107 Doxycycline: Doxy-A.
- 0108 Albendazole: Ben-A.

The live API verification run confirmed 13/13 generic detail endpoints and 14/14 expected brand entries. The same run reconfirmed 8 Paracetamol brands and 3 Cetirizine brands in the live detail API. Earlier production acceptance records confirm 2 Metformin brands and 1 Azithromycin brand (Azin). Thus the reconciled known production batch is 17 generic groups and 28 product records (14 earlier + 14 additional), subject to the remaining caveats below.

### Azithromycin hold decision
- Azin 500 mg tablet remains the verified product from the earlier batch.
- Azimex and Azilit 500 mg tablets were explicitly returned to `pending_review` by migration 0109 because their exact official registration/product match was not established. Do not count them as published.

### DGDA 39,195/39,196 vs metadata 51,755 — keep this as a separate unfinished reconciliation stream

The source manifest and README establish:
- Secondary metadata snapshot total: 51,755 records across all medicine systems.
- Allopathic subset: 35,015 rows; 34,843 unique DARs; 172 duplicate-DAR extra rows; 0 missing DAR; 3 missing brand names; 0 missing generic or manufacturer.
- Other categories: Ayurvedic 5,138; Herbal 858; Homeopathic + Biochemic 2,481; Unani 8,263. These are not part of the allopathic DGDA product comparison and must not be mixed into the allopathic match denominator.
- The national DGHS/DGDA OCL target is documented as 39,196 finished pharmaceutical product concepts. Earlier work used 39,195 as the collected/working count; the later exporter correction explicitly targeted all 39,196.

Important status correction:
- The 2026-12-06 staging README still reports direct OCL concepts retrieved = 0 and DAR reconciliation completed = 0 at the saved snapshot checkpoint.
- A full DAR reconciliation script now exists at `worker/scripts/reconcile-dgda-ocl.py`, and the workflow `.github/workflows/reconcile-dgda-ocl.yml` is configured, but no generated `reconciliation-report-2026-12-06.md` or duplicate-review JSON is present in the production branch tree. Therefore the 39,196-vs-35,015 full reconciliation must still be run and its output reviewed.
- Earlier 30/30 sample matches and the prior 34,828 unique-DAR figure are superseded by the corrected source manifest count of 34,843 unique DARs; do not treat the sample as full reconciliation.
- Product-verification migrations 0096–0108 relied on manufacturer product information plus independent exact-product references. Their product records explicitly retain `registry_match_status='not_checked'`; they must not be described as individually matched to DGDA DARs.

### Locked next sequence
1. Preserve the 25-generic seed scope and the above 13-generic/14-product verified batch; do not restart the old Paracetamol-only roster.
2. Complete the official OCL export/reconciliation against the 35,015 allopathic metadata rows using DAR as the primary join, then resolve duplicate/conflicting DARs and product-field mismatches.
3. Keep generic/product identity verification separate from DGDA registration matching. Update registry status only where an exact official product concept is confirmed.
4. Continue the remaining generic queue sequentially, with the locked clinical-profile and product publication gates unchanged.
