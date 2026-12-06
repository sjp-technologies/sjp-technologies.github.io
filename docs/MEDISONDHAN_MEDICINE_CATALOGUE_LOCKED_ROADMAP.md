# MediSondhan Medicine Catalogue — Locked Completion Roadmap

**Status: LOCKED — mandatory acceptance standard**  
**Locked on: 2026-12-06**  
**Applies to:** every generic, exact strength, dosage form, and every brand product in the MediSondhan medicine catalogue.

This document is the authoritative completion contract for medicine-catalogue work. Do not silently omit, weaken, or replace any section. A medicine brand is not considered complete merely because its brand name, generic, strength, and manufacturer have been entered.

## 1. Canonical data model and reuse
1. Store the clinical monograph once for each exact generic/active-ingredient composition + strength + dosage form identity.
2. Link every matching brand product to that shared clinical monograph.
3. Brand-specific fields remain on the brand/product record: brand names and aliases, manufacturer, registration/product identity, pack size, price, product-specific source evidence, and verification status.
4. Combination products must match the complete active-ingredient set and each ingredient's strength. Do not group a combination product with a single-ingredient product.
5. Different strengths or dosage forms require separate clinical monographs when the clinical guidance or product identity differs.
6. Reuse the shared monograph across alternative brands only when the exact identity matches. Never copy a tablet monograph to a syrup, drops, suspension, injection, or modified-release product without appropriate evidence.
7. Keep Bengali, English, and Banglish search aliases separate from canonical ingredient/product identity.

## 2. Mandatory Generic Clinical Profile — all 15 sections
Every exact generic + strength + dosage-form profile must contain all sections below. Each section must have a clear evidence-backed value, a documented not-applicable reason, or an explicit unavailable/needs-review status. Do not invent missing facts.

1. **Identification & Composition** — generic name, active ingredient(s), exact strength per unit or concentration, dosage form, route, release characteristics, and relevant excipients where documented.
2. **Indications** — approved indications distinguished from other evidence-supported/off-label uses.
3. **Dosage** — adult and pediatric dose where applicable; indication-specific dose, maximum dose, interval, duration, renal/hepatic adjustment, and relevant weight/age basis. No individualized patient prescription.
4. **Administration** — route, preparation/reconstitution, with/without food, administration technique, missed-dose guidance where appropriate, and handling instructions.
5. **Contraindications** — absolute contraindications and known hypersensitivity.
6. **Precautions** — clinically important cautions, monitoring parameters, organ impairment, comorbidities, and relevant risk factors.
7. **Side Effects** — common, less common, serious, and urgent adverse effects, with frequency/strength of evidence where available.
8. **Drug Interactions** — clinically significant drug, food, alcohol, and supplement interactions; interaction severity and management where supported.
9. **Pregnancy Guidelines** — see mandatory detail in section 3.
10. **Lactating Mothers Guidelines** — see mandatory detail in section 4.
11. **Pediatric Use** — age limits, neonatal/infant/child/adolescent considerations, evidence gaps, and age/weight-specific safety constraints.
12. **Geriatric Use** — older-adult risks, dose considerations, organ function, falls/sedation or other age-relevant issues, and monitoring.
13. **Overdose Management** — expected toxicity, emergency actions, assessment, treatment/antidote where established, and when urgent hospital care is required.
14. **Storage** — temperature, light/moisture protection, after-opening/reconstitution stability, cold-chain requirements if any, and disposal where documented.
15. **Sources & Verification Date** — source title, publisher/author, exact URL or document identifier, access/review date, evidence note, reviewer/status, and profile last-verified date.

## 3. Mandatory Pregnancy Guidelines
Pregnancy information is mandatory for every exact generic + strength + dosage-form profile and must include:
- Pregnancy risk information and evidence quality/limitations.
- First, second, and third trimester considerations separately.
- Potential fetal risks and the evidence supporting or not supporting those risks.
- Potential maternal risks.
- Whether use is generally avoid, may be considered, or may be used when clinically indicated; explain that this is not a substitute for an individualized clinician decision.
- Risk-benefit considerations, lowest effective exposure/duration where supported, and required maternal/fetal/clinical monitoring.
- Pregnancy Exposure Registry name, eligibility/contact or official source when one exists; explicitly state when none is identified or information is unavailable.
- **Legacy Pregnancy Category A/B/C/D/X** only when a reliable historical/older official label actually states it. Do not infer or convert a modern narrative into a letter category.
- **Current Pregnancy Risk** as a detailed narrative, not an obsolete letter.
- **Clinical Recommendation** with source-backed precautions and clinician-supervision requirements.

Do not assume all trimesters have the same risk. If trimester-specific evidence is absent, say so explicitly rather than extrapolating.

## 4. Mandatory Lactating Mothers Guidelines
Every exact generic + strength + dosage-form profile must include:
- Whether the drug or active metabolite enters human milk; distinguish human data from animal/theoretical data.
- Measured milk concentration, milk-to-plasma ratio, relative infant dose (RID), or other exposure estimate when reliable data exist; state when unavailable.
- Potential effects on the breastfed infant and evidence quality.
- Infant-age-specific risk: premature/newborn, young infant, older infant, and child where relevant; account for infant health and drug clearance when evidence supports it.
- Whether breastfeeding can generally continue, requires caution/monitoring, or temporary interruption/avoidance may be advised; explain the basis.
- Practical timing/precautions around doses only when evidence supports them.
- Infant monitoring signs and when medical assessment is needed.
- Whether a safer or better-studied alternative may be considered, without implying an automatic substitution.
- **Lactation Risk** narrative and a source-backed **Clinical Recommendation**.

Do not claim “safe” or “unsafe” without explaining exposure, infant factors, evidence, and uncertainty. Do not recommend stopping breastfeeding or a prescribed medicine without clinician advice.

## 5. Pregnancy labelling policy — current PLLR approach
The database must reflect that the US FDA Pregnancy and Lactation Labeling Rule (PLLR) replaced the old A/B/C/D/X letter categories in applicable US prescription-drug labelling with narrative risk summaries and detailed subsections. Therefore:
- Store a legacy A/B/C/D/X value only when it appears in a reliable historical label, and identify it as legacy.
- Store current pregnancy risk as narrative evidence, including trimester-specific information when available.
- Store lactation risk separately from pregnancy risk.
- Do not map a letter category to a modern risk conclusion, and do not use a legacy letter as the current clinical recommendation.
- Regulatory labelling from one jurisdiction must not be represented as Bangladesh DGDA approval or as a universal guideline.

## 6. Brand/product completion record
Each brand and each distinct marketed product variant must have:
- Brand name (English and Bengali where verified) and searchable aliases.
- Exact generic/active ingredient composition.
- Strength/concentration and dosage form, route, and release type.
- Manufacturer/marketing authorization holder as distinct fields when known; manufacturer location/address where verified.
- Pack size and unit presentation where available.
- Current price, currency, price basis (unit/pack), source, and checked date; otherwise no displayed price.
- Product identity evidence and exact source provenance.
- DGDA registration number and official match status when found. Registry matching is supplementary and is not a blocker to product-identity verification; never claim registration if not confirmed.
- Product verification status, reviewer, decision note, and last-verified date.
- Link to the exact shared clinical profile.
- Brand-specific leaflet/instructions and storage/after-opening details where product-specific.

## 7. Evidence, verification, and publication gates
1. Prefer official manufacturer product information, approved product leaflets, official government/regulatory sources, and recognized clinical references appropriate to the subject.
2. Cross-check product identity using independent reputable sources where possible. A catalogue listing alone is not sufficient where manufacturer evidence is reasonably available.
3. Record exact sources and access dates internally. Do not fabricate a source, registration number, strength, price, or clinical statement.
4. Keep product-identity verification separate from DGDA registry matching.
5. A brand can be marked product-verified only when its exact active ingredient(s), strength, dosage form/release type, and manufacturer/product identity are adequately corroborated.
6. A shared clinical profile can be marked verified only when all 15 sections have been reviewed against suitable evidence; unknown or inapplicable items must be explicitly represented and justified.
7. Publish only when both the brand/product record and its linked shared clinical profile meet their respective publication gates. Unresolved candidates remain private/pending review; mismatches are rejected with a reason.
8. Never present general database guidance as individualized diagnosis, prescribing, or a substitute for a qualified clinician/pharmacist.
9. Preserve a full audit trail for every change, verification decision, publication, and correction.

## 8. Sequential execution and reporting
- Work on one generic at a time.
- For each generic, identify candidate brands and product variants, verify the product identity, complete or link the exact shared clinical profile, and publish each fully eligible product before moving to the next generic.
- Do not pause all work merely because an optional DGDA registry lookup is unavailable.
- Keep uncertain claims explicitly pending; do not let one uncertain brand block other independently verified products.
- Maintain cumulative counts by generic and overall: candidates researched, product-verified, profile-complete, published, pending, rejected, and registry-matched.
- Report database writes and live publication separately. A migration staged or deployed is not proof that the public API/search exposes the record; verify production read/search after deployment.

## 9. Technical acceptance requirements
- The database/API must persist the full 15-section shared clinical profile, including structured pregnancy and lactation subsections, evidence/source metadata, review status, and last-verified date.
- Brand/product rows must reference the shared profile by stable ID and exact identity.
- The public API must expose the shared profile with the matching brand/product details; admin tools must show missing sections and incomplete evidence.
- Validation must prevent a profile from being marked verified/published when mandatory sections are absent, silently blank, or unsupported. Explicitly justified “not applicable” and “no reliable data identified” values are permitted.
- Search alternatives must return only products with matching complete composition, strength, and dosage form/release type.
- Add migration and API/admin/public-search tests before considering the roadmap implemented.
- Maintain backward compatibility where possible; do not silently delete legacy fields before a migration plan and data reconciliation.

## 10. Definition of done
A brand/product is **complete** only when its product-specific identity and fields are verified, it links to the correct shared clinical profile, all 15 clinical sections (including Pregnancy and Lactation) have evidence-backed content or explicit justified unavailable/not-applicable states, sources and dates are stored, validation passes, and production read/search confirms the intended publication state.

**No brand is to be called complete merely because its name and generic have been added. This roadmap is locked and remains the acceptance standard unless the project owner explicitly changes it.**