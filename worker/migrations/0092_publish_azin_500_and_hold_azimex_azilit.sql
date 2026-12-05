-- 0092: publish Azin 500 mg tablet after MIMS + MedEx product-level match.
-- Azimex and Azilit remain pending because MIMS product-level brand listings
-- were not established in the reviewed catalogue.

UPDATE medicine_brands
SET brand_name_bn='Azin',
    brand_name_en='Azin',
    manufacturer_name_en='The ACME Laboratories Ltd.',
    dosage_form='Tablet',
    strength='500 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Azin","url":"https://mimsbangladesh.com/brands/azin","scope":"Exact brand identity by The ACME Laboratories Ltd.; 500 mg tablet listed among available variants; antibiotic monograph."},
      {"title":"MedEx — Azin 500 mg Tablet","url":"https://medex.com.bd/brands/8590/azin-500-mg-tablet","scope":"Exact product identity: Azithromycin Dihydrate 500 mg tablet, ACME Laboratories Ltd.; unit price BDT 55.00, 12-tablet pack BDT 660."}
    ]',
    active_ingredients_json='[{"name":"Azithromycin Dihydrate","strength":"500 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=55.00,
    currency='BDT',
    price_source='MedEx Bangladesh product listing; confirm current retail price with pharmacy',
    price_pack_size='12 tablets (2 x 6)',
    price_pack_amount=660.00,
    price_checked_at='2026-12-05',
    minimum_age_years=NULL,
    age_limit_note_en='Children older than 6 months may receive weight-based azithromycin dosing using an appropriate paediatric formulation. A 500 mg tablet is not suitable for every child; paediatric treatment must be prescribed by a clinician.',
    pregnancy_category='B',
    pregnancy_note_en='MedEx lists Pregnancy Category B. There are no adequate, well-controlled studies in pregnant women; use during pregnancy only when adequate alternatives are not available and a clinician decides it is necessary. It is not known whether azithromycin is secreted in breast milk; use caution during breastfeeding.',
    mechanism_of_action_en='Azithromycin binds to the 50S ribosomal subunit of susceptible bacteria and interferes with bacterial protein synthesis, inhibiting bacterial growth.',
    effectiveness_en='An antibiotic effective against susceptible bacteria. It does not treat viral infections such as the common cold or influenza. Effectiveness depends on the organism and its susceptibility.',
    approved_uses_en='Infections caused by susceptible organisms, including lower respiratory tract infections (bronchitis and pneumonia), upper respiratory tract infections (sinusitis, pharyngitis and tonsillitis), otitis media, skin and soft-tissue infections, and selected sexually transmitted infections such as chlamydial non-gonococcal urethritis and cervicitis.',
    therapeutic_class_en='Macrolide antibiotic.',
    indications_en='Treatment of susceptible bacterial respiratory tract, ear, skin and soft-tissue infections and selected sexually transmitted infections, according to the approved product information and antimicrobial guidance.',
    adult_dose_en='For some adult infections, the reviewed monograph lists 500 mg once daily for 3 days, or 500 mg on day 1 followed by 250 mg once daily on days 2–5. Other infections require different regimens. The correct dose and duration depend on the diagnosed infection, susceptibility and clinical guidance; do not self-prescribe or use leftover antibiotics.',
    child_dose_en='The reviewed monograph lists 10 mg/kg body weight once daily for 3 days for children older than 6 months. This is a weight-based paediatric regimen and should be given using an appropriate suspension, not by assuming a 500 mg tablet is suitable. A clinician must select the regimen for the infection.',
    side_effects_en='Common or reported effects include nausea, vomiting, abdominal discomfort, flatulence, diarrhoea, headache, dizziness and skin rash or photosensitivity. Reversible liver enzyme elevations may occur. Rare serious allergic reactions and liver injury have been reported; prolonged high-dose exposure has been associated with reversible hearing impairment.',
    cautions_en='Use only for a diagnosed or strongly suspected susceptible bacterial infection. Use caution in severe renal impairment and in patients with a history of macrolide allergy or liver problems. Seek urgent care for facial/throat swelling, breathing difficulty, severe rash or signs of liver injury.',
    warnings_en='Unnecessary antibiotic use promotes antimicrobial resistance. Complete the prescribed regimen as directed; do not share or reuse antibiotics. Separate azithromycin from aluminium- or magnesium-containing antacids by at least 1 hour before or 2 hours after. Do not use in hepatic disease according to the reviewed product monograph.',
    contraindications_en='Hypersensitivity to azithromycin or other macrolide antibiotics; concomitant ergot derivatives; hepatic disease, according to the reviewed product monograph.',
    interactions_en='Aluminium- or magnesium-containing antacids reduce absorption if taken together; separate administration. Use caution and monitoring with cyclosporine, digoxin, theophylline and warfarin (including prothrombin-time monitoring). Ergot derivatives are contraindicated. Review all medicines with a pharmacist or prescriber.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-azithromycin-azin-500'
  AND medicine_id='gen-azithromycin';

DELETE FROM medicine_brands
WHERE medicine_id='gen-azithromycin'
  AND brand_name_en='Azin'
  AND strength='500 mg'
  AND dosage_form='Tablet'
  AND id<>'brand-azithromycin-azin-500';

UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN ('brand-azithromycin-azimex-500','brand-azithromycin-azilit-500');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','publish_azin_500_and_hold_unmatched_brand_candidates','medicine_brand','azithromycin-500mg-tablet-batch-2026-12-05',
 '{"published":["Azin 500 mg Tablet"],"pending":["Azimex 500 mg Tablet","Azilit 500 mg Tablet"],"basis":"Azin exact product identity confirmed by MIMS + MedEx; MIMS product-level match not established for Azimex/Azilit","pregnancy_category":"B per MedEx","dgda_registry_match":"not_checked","date":"2026-12-05"}'
);
