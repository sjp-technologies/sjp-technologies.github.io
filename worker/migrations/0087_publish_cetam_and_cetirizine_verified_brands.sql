-- 0087: publish three independently corroborated
-- Cetirizine 10 mg tablets. Product identity verification is separate from DGDA matching.
-- Nipa 500 mg remains pending because MedEx and MIMS product-level identity
-- corroboration could not be established in this pass.

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,verification_status,source_refs_json,last_verified_at,
 aliases_bn_json,aliases_en_json,aliases_banglish_json,active_ingredients_json,
 product_category,registry_match_status,price_amount,currency,price_source,
 price_pack_size,price_pack_amount,price_checked_at,minimum_age_years,age_limit_note_en,
 pregnancy_category,pregnancy_note_en,mechanism_of_action_en,effectiveness_en,
 approved_uses_en,therapeutic_class_en,indications_en,adult_dose_en,child_dose_en,
 side_effects_en,cautions_en,warnings_en,contraindications_en,interactions_en
)
VALUES
(
 'brand-cetirizine-alatrol-10-tablet','gen-cetirizine','Alatrol','Alatrol',
 'Square Pharmaceuticals PLC','Square Pharmaceuticals PLC',
 'Tablet','10 mg','verified',
 '[
  {"title":"MIMS Bangladesh — Alatrol","url":"https://www.mimsbangladesh.com/brands/alatrol","scope":"Exact brand identity by Square Pharmaceuticals PLC; 10 mg tablet also available; prescribing monograph."},
  {"title":"MedEx — Alatrol 10 mg Tablet","url":"https://medex.com.bd/brands/11914/alatrol-10-mg-tablet","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, Square Pharmaceuticals PLC; unit price BDT 3.01."},
  {"title":"Square Pharmaceuticals — Alatrol product information","url":"https://www.squarepharma.com.bd/pdts.php?bc=894001220033","scope":"Manufacturer confirms Cetirizine 10 mg tablet, tablet form, pack size 15x10."},
  {"title":"Square Pharmaceuticals — Alatrol prescribing information","url":"https://www.squarepharma.com.bd/downloads/1602347602_pdoc_Alatrol.pdf","scope":"Manufacturer prescribing information and dosage guidance."}
 ]',
 '2026-12-05','[]','[]','[]',
 '[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]','human','not_checked',
 3.01,'BDT','MedEx Bangladesh listing; recheck at pharmacy',
 '15 x 10 tablets',451.50,'2026-12-05',6,
 'The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
 'Not classified',
 'No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
 'Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
 'Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
 'Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
 'Piperazine derivative; second-generation H1 antihistamine.',
 'Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
 'Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
 'The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not split or give a full 10 mg tablet to a younger child without professional advice.',
 'Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
 'Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
 'Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
 'Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
 'Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.'
),
(
 'brand-cetirizine-alatin-10-tablet','gen-cetirizine','Alatin','Alatin',
 'Concord Pharmaceuticals Ltd.','Concord Pharmaceuticals Ltd.',
 'Tablet','10 mg','verified',
 '[
  {"title":"MIMS Bangladesh — Alatin","url":"https://www.mimsbangladesh.com/brands/alatin","scope":"Exact brand identity: Cetirizine Hydrochloride 10 mg tablet by Concord Pharmaceuticals Ltd.; pack and prescribing information."},
  {"title":"MedEx — Alatin 10 mg Tablet","url":"https://medex.com.bd/brands/11913/alatin-10-mg-tablet","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, Concord Pharmaceuticals Ltd.; unit price BDT 2.50."}
 ]',
 '2026-12-05','[]','[]','[]',
 '[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]','human','not_checked',
 2.50,'BDT','MedEx Bangladesh listing; recheck at pharmacy',
 '10 x 10 tablets',250.00,'2026-12-05',6,
 'The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
 'Not classified',
 'No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
 'Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
 'Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
 'Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
 'Piperazine derivative; second-generation H1 antihistamine.',
 'Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
 'Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
 'The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not give a full 10 mg tablet to a younger child without professional advice.',
 'Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
 'Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
 'Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
 'Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
 'Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.'
),
(
 'brand-cetirizine-acitrin-10-tablet','gen-cetirizine','Acitrin','Acitrin',
 'ACI Limited','ACI Limited',
 'Tablet','10 mg','verified',
 '[
  {"title":"MIMS Bangladesh — Acitrin Tablet","url":"https://www.mimsbangladesh.com/brands/acitrin-tab","scope":"Exact brand identity: Cetirizine Hydrochloride 10 mg tablet by ACI Ltd.; prescribing information."},
  {"title":"MedEx — Acitrin 10 mg Tablet","url":"https://medex.com.bd/brands/11908/acitrin-10-mg-tablet/en","scope":"Exact product identity: Cetirizine Hydrochloride 10 mg tablet, ACI Limited; unit price BDT 3.01."},
  {"title":"ACI — Acitrin prescribing information","url":"https://www.aci-bd.com/Brand/Acitrin.pdf","scope":"Manufacturer confirms Cetirizine preparation and 10 mg tablet presentation."},
  {"title":"ACI — Product list","url":"https://www.aci-bd.com/ACIProductList.pdf","scope":"Manufacturer product list identifies Acitrin Tablet as Cetirizine 10 mg."}
 ]',
 '2026-12-05','[]','[]','[]',
 '[{"name":"Cetirizine Hydrochloride","strength":"10 mg"}]','human','not_checked',
 3.01,'BDT','MedEx Bangladesh listing; recheck at pharmacy',
 '10 x 10 tablets',301.00,'2026-12-05',6,
 'The 10 mg tablet is listed for adults and children aged 6 years and older. Younger children require an age-appropriate syrup or paediatric drops and an appropriate dose.',
 'Not classified',
 'No formal letter pregnancy category was stated in the reviewed brand monograph. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional; do not interpret Not classified as proof of safety.',
 'Cetirizine is a selective peripheral H1-receptor antagonist. It inhibits the early histamine-mediated allergic response and reduces migration of inflammatory cells and release of mediators associated with the late phase.',
 'Relieves symptoms of allergic rhinitis and chronic idiopathic urticaria, including sneezing, runny nose, itching and watery eyes.',
 'Relief of symptoms associated with seasonal and perennial allergic rhinitis and uncomplicated skin manifestations of chronic idiopathic urticaria.',
 'Piperazine derivative; second-generation H1 antihistamine.',
 'Allergic rhinitis and chronic idiopathic urticaria. Use for other conditions only when supported by approved product information and clinician advice.',
 'Adults and children aged 6 years and older: 10 mg (one tablet) once daily, according to the reviewed prescribing information. Dose adjustment may be required in renal impairment; follow the product label and clinician advice.',
 'The 10 mg tablet is intended for children aged 6 years and older only when the prescribed dose is appropriate. Younger children require syrup or paediatric drops. Follow age-, weight- and renal-function-specific product instructions; do not give a full 10 mg tablet to a younger child without professional advice.',
 'Possible adverse effects include somnolence, fatigue, dizziness, headache and dry mouth. Individual responses vary.',
 'Use caution in renal impairment and in people who may become drowsy. Avoid driving or operating machinery until the individual effect is known.',
 'Do not exceed the recommended dose. Alcohol or other central nervous system depressants may increase drowsiness.',
 'Known hypersensitivity to cetirizine, hydroxyzine, other piperazine derivatives or any product ingredient.',
 'Concomitant alcohol or sedatives may increase central nervous system effects. Review other medicines with a pharmacist or clinician.'
)
ON CONFLICT(medicine_id,brand_name_en,strength,dosage_form) DO UPDATE SET
 manufacturer_name_en=excluded.manufacturer_name_en,
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 active_ingredients_json=excluded.active_ingredients_json,
 product_category=excluded.product_category,
 registry_match_status='not_checked',
 price_amount=excluded.price_amount,
 currency=excluded.currency,
 price_source=excluded.price_source,
 price_pack_size=excluded.price_pack_size,
 price_pack_amount=excluded.price_pack_amount,
 price_checked_at=excluded.price_checked_at,
 minimum_age_years=excluded.minimum_age_years,
 age_limit_note_en=excluded.age_limit_note_en,
 pregnancy_category=excluded.pregnancy_category,
 pregnancy_note_en=excluded.pregnancy_note_en,
 mechanism_of_action_en=excluded.mechanism_of_action_en,
 effectiveness_en=excluded.effectiveness_en,
 approved_uses_en=excluded.approved_uses_en,
 therapeutic_class_en=excluded.therapeutic_class_en,
 indications_en=excluded.indications_en,
 adult_dose_en=excluded.adult_dose_en,
 child_dose_en=excluded.child_dose_en,
 side_effects_en=excluded.side_effects_en,
 cautions_en=excluded.cautions_en,
 warnings_en=excluded.warnings_en,
 contraindications_en=excluded.contraindications_en,
 interactions_en=excluded.interactions_en,
 last_verified_at='2026-12-05',
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','publish_cetirizine_brands','medicine_brand','medicine-batch-2026-12-05-0087',
 '{"published":["Alatrol 10 mg Tablet","Alatin 10 mg Tablet","Acitrin 10 mg Tablet"],"pending":["Nipa 500 mg Tablet","Cetam 500 mg Tablet"],"cetirizine_identity_basis":"MIMS + MedEx product-level agreement for each brand; manufacturer corroboration for Alatrol and Acitrin","cetam_identity_basis":"MedEx + DIMS exact product-level agreement; MIMS generic monograph used only for generic-level clinical information","dgda_registry_match":"not_checked","date":"2026-12-05"}'
);
