-- 0088: normalize Cetirizine brand verification and permanently remove
-- duplicate 10 mg tablet rows. Curex-only records remain private pending_review.
-- Canonical brand IDs pre-existed in the review queue; retain those IDs.

UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND id LIKE 'curex-cet-%';

UPDATE medicine_brands
SET brand_name_bn='Alatrol',
    brand_name_en='Alatrol',
    manufacturer_name_en='Square Pharmaceuticals PLC',
    dosage_form='Tablet',
    strength='10 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Alatrol","url":"https://www.mimsbangladesh.com/brands/alatrol","scope":"Exact brand identity by Square Pharmaceuticals PLC; 10 mg tablet also available; prescribing monograph."},
      {"title":"MedEx — Alatrol 10 mg Tablet","url":"https://medex.com.bd/brands/11914/alatrol-10-mg-tablet","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, Square Pharmaceuticals PLC; unit price BDT 3.01."},
      {"title":"Square Pharmaceuticals — Alatrol product information","url":"https://www.squarepharma.com.bd/pdts.php?bc=894001220033","scope":"Manufacturer confirms Cetirizine 10 mg tablet, tablet form, pack size 15x10."},
      {"title":"Square Pharmaceuticals — Alatrol prescribing information","url":"https://www.squarepharma.com.bd/downloads/1602347602_pdoc_Alatrol.pdf","scope":"Manufacturer prescribing information and dosage guidance."}
    ]',
    active_ingredients_json='[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=3.01,
    currency='BDT',
    price_source='MedEx Bangladesh listing; recheck at pharmacy',
    price_pack_size='15 x 10 tablets',
    price_pack_amount=451.50,
    price_checked_at='2026-12-05',
    minimum_age_years=6,
    age_limit_note_en='The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
    pregnancy_category='Not classified',
    pregnancy_note_en='No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
    mechanism_of_action_en='Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
    effectiveness_en='Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
    approved_uses_en='Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
    therapeutic_class_en='Piperazine derivative; second-generation H1 antihistamine.',
    indications_en='Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
    adult_dose_en='Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
    child_dose_en='The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not split or give a full 10 mg tablet to a younger child without professional advice.',
    side_effects_en='Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
    cautions_en='Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
    warnings_en='Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
    contraindications_en='Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
    interactions_en='Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-cetirizine-alatrol-10'
  AND medicine_id='gen-cetirizine';

UPDATE medicine_brands
SET brand_name_bn='Alatin',
    brand_name_en='Alatin',
    manufacturer_name_en='Concord Pharmaceuticals Ltd.',
    dosage_form='Tablet',
    strength='10 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Alatin","url":"https://www.mimsbangladesh.com/brands/alatin","scope":"Exact brand identity: Cetirizine Hydrochloride 10 mg tablet by Concord Pharmaceuticals Ltd.; pack and prescribing information."},
      {"title":"MedEx — Alatin 10 mg Tablet","url":"https://medex.com.bd/brands/11913/alatin-10-mg-tablet","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, Concord Pharmaceuticals Ltd.; unit price BDT 2.50."}
    ]',
    active_ingredients_json='[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=2.50,
    currency='BDT',
    price_source='MedEx Bangladesh listing; recheck at pharmacy',
    price_pack_size='10 x 10 tablets',
    price_pack_amount=250.00,
    price_checked_at='2026-12-05',
    minimum_age_years=6,
    age_limit_note_en='The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
    pregnancy_category='Not classified',
    pregnancy_note_en='No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
    mechanism_of_action_en='Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
    effectiveness_en='Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
    approved_uses_en='Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
    therapeutic_class_en='Piperazine derivative; second-generation H1 antihistamine.',
    indications_en='Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
    adult_dose_en='Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
    child_dose_en='The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not give a full 10 mg tablet to a younger child without professional advice.',
    side_effects_en='Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
    cautions_en='Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
    warnings_en='Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
    contraindications_en='Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
    interactions_en='Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-cetirizine-alatin-10'
  AND medicine_id='gen-cetirizine';

UPDATE medicine_brands
SET brand_name_bn='Acitrin',
    brand_name_en='Acitrin',
    manufacturer_name_en='ACI Limited',
    dosage_form='Tablet',
    strength='10 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Acitrin Tablet","url":"https://www.mimsbangladesh.com/brands/acitrin-tab","scope":"Exact brand identity: Cetirizine Hydrochloride 10 mg tablet by ACI Ltd.; prescribing information."},
      {"title":"MedEx — Acitrin 10 mg Tablet","url":"https://medex.com.bd/brands/11908/acitrin-10-mg-tablet/en","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, ACI Limited; unit price BDT 3.01."},
      {"title":"ACI — Acitrin prescribing information","url":"https://www.aci-bd.com/Brand/Acitrin.pdf","scope":"Manufacturer confirms Cetirizine preparation and 10 mg tablet presentation."},
      {"title":"ACI — Product list","url":"https://www.aci-bd.com/ACIProductList.pdf","scope":"Manufacturer product list identifies Acitrin Tablet as Cetirizine 10 mg."}
    ]',
    active_ingredients_json='[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=3.01,
    currency='BDT',
    price_source='MedEx Bangladesh listing; recheck at pharmacy',
    price_pack_size='10 x 10 tablets',
    price_pack_amount=301.00,
    price_checked_at='2026-12-05',
    minimum_age_years=6,
    age_limit_note_en='The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
    pregnancy_category='Not classified',
    pregnancy_note_en='No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
    mechanism_of_action_en='Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
    effectiveness_en='Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
    approved_uses_en='Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
    therapeutic_class_en='Piperazine derivative; second-generation H1 antihistamine.',
    indications_en='Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
    adult_dose_en='Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
    child_dose_en='The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not give a full 10 mg tablet to a younger child without professional advice.',
    side_effects_en='Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
    cautions_en='Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
    warnings_en='Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
    contraindications_en='Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
    interactions_en='Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-cetirizine-acitrin-10'
  AND medicine_id='gen-cetirizine';

-- Remove the six duplicate product rows (three Curex copies and three newly staged copies).
-- The canonical pre-existing IDs above retain the product identity and relationships.
DELETE FROM medicine_brands
WHERE id IN (
 'brand-cetirizine-alatrol-10-tablet',
 'brand-cetirizine-alatin-10-tablet',
 'brand-cetirizine-acitrin-10-tablet',
 'curex-cet-b192627fa646acd7460e7769',
 'curex-cet-f83a2100f03d796747f646ca',
 'curex-cet-3754ad756bb54b46154094d2'
);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','verify_cetirizine_brands_and_deduplicate','medicine_brand','cetirizine-10mg-tablet-batch-2026-12-05',
 '{"verified":["Alatrol 10 mg Tablet","Alatin 10 mg Tablet","Acitrin 10 mg Tablet"],"pending":"Curex-only catalogue records remain pending_review","deduplicated":["Alatrol","Alatin","Acitrin"],"deleted_duplicate_rows":6,"dgda_registry_match":"not_checked","date":"2026-12-05"}'
);
