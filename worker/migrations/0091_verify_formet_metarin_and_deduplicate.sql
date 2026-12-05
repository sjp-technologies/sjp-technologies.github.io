-- 0091: individually verify Formet and Metarin 500 mg immediate-release tablets.
-- Curex catalogue-only rows remain pending_review and duplicate copies are removed.

UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-metformin'
  AND id LIKE 'curex-met-%';

UPDATE medicine_brands
SET brand_name_bn='Formet',
    brand_name_en='Formet',
    manufacturer_name_en='Biopharma Limited',
    dosage_form='Tablet',
    strength='500 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Formet","url":"https://www.mimsbangladesh.com/brands/formet","scope":"Exact brand identity: Metformin 500 mg film-coated tablet, Bio Pharma Ltd.; pack and prescribing monograph."},
      {"title":"MedEx — Formet 500 mg Tablet","url":"https://medex.com.bd/brands/5379/formet-500-mg-tablet","scope":"Exact product identity: Metformin Hydrochloride 500 mg tablet, Biopharma Limited; unit price BDT 4.00, 100-tablet pack BDT 400."},
      {"title":"Biopharma — Formet 500 mg Tablet","url":"https://biopharmabd.com/public/product-details/124","scope":"Manufacturer confirms Metformin Hydrochloride BP 500 mg per film-coated tablet, tablet form, and approved product information."}
    ]',
    active_ingredients_json='[{"name":"Metformin Hydrochloride","strength":"500 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=4.00,
    currency='BDT',
    price_source='MedEx listing BDT 4.00/unit; MIMS listing differs (BDT 300/100 tablets). Confirm retail price with pharmacy.',
    price_pack_size='100 tablets (10 x 10)',
    price_pack_amount=400.00,
    price_checked_at='2026-12-05',
    minimum_age_years=10,
    age_limit_note_en='The reviewed product information supports use in children aged 10 years and older for confirmed type 2 diabetes, under specialist supervision. The 500 mg tablet is not a self-treatment option for children.',
    pregnancy_category='B',
    pregnancy_note_en='MIMS lists Pregnancy Category B and advises use only when clearly needed. MedEx product information recommends insulin to maintain glucose during pregnancy. Metformin crosses the placenta; pregnancy treatment must be decided by the diabetes/obstetric team. During breastfeeding, discuss potential infant exposure and the benefits/risks with a clinician. Category B does not mean risk-free.',
    mechanism_of_action_en='Metformin reduces hepatic glucose production, decreases intestinal glucose absorption and improves insulin sensitivity by increasing peripheral glucose uptake and utilization. It does not stimulate insulin secretion.',
    effectiveness_en='Improves glycaemic control in type 2 diabetes when used with diet and exercise, alone or with other glucose-lowering medicines or insulin. It usually does not cause hypoglycaemia when used alone.',
    approved_uses_en='Adjunct to diet and exercise to improve glycaemic control in adults and children aged 10 years and older with type 2 diabetes mellitus, according to the approved product information.',
    therapeutic_class_en='Biguanide; oral antidiabetic.',
    indications_en='Type 2 diabetes mellitus, particularly when diet and exercise alone do not provide adequate glycaemic control. May be used as monotherapy or in combination with other antidiabetic agents or insulin.',
    adult_dose_en='Immediate-release metformin is individualized. Common starting regimens are 500 mg twice daily or 850 mg once daily with meals. Increase gradually according to glucose response and tolerance. Reviewed references describe a usual target up to 2,000 mg/day; some product information permits up to 2,550 mg/day in selected patients. The prescriber must follow the exact product insert and renal-function-based limits.',
    child_dose_en='For children aged 10 years and older with confirmed type 2 diabetes: a common starting dose is 500 mg twice daily with meals; increase by 500 mg weekly as tolerated, up to 2,000 mg/day in divided doses according to the product monograph. Specialist supervision and renal-function monitoring are required.',
    side_effects_en='Very common gastrointestinal effects include nausea, vomiting, diarrhoea, abdominal pain and loss of appetite, especially when treatment starts or the dose increases. Other effects include taste disturbance. Long-term use may reduce vitamin B12 absorption. Lactic acidosis is very rare but potentially life-threatening.',
    cautions_en='Check renal function before starting and periodically during treatment. Use caution in older adults and in conditions that may impair kidney function or tissue oxygenation. Long-term users may need vitamin B12 monitoring. Take with meals and increase the dose gradually to improve gastrointestinal tolerance.',
    warnings_en='Metformin accumulation can cause lactic acidosis, especially with severe renal impairment, dehydration, severe infection, hypoxia, hepatic impairment or excessive alcohol use. Do not use if eGFR is below 30 mL/min/1.73 m²; reassess treatment if eGFR falls below 45. Temporarily withhold when a clinician advises during acute illness or iodinated contrast procedures, and restart only after renal function is reassessed.',
    contraindications_en='Hypersensitivity to metformin or any excipient; acute metabolic acidosis including lactic acidosis or diabetic ketoacidosis; severe renal impairment (eGFR below 30 mL/min/1.73 m²); acute conditions that may alter renal function such as dehydration, severe infection or shock; diseases causing tissue hypoxia such as acute or chronic cardiac/respiratory failure or recent myocardial infarction; hepatic insufficiency; acute alcohol intoxication or alcoholism.',
    interactions_en='Nifedipine may increase metformin absorption. Cationic medicines cleared by renal tubular secretion (including amiloride, digoxin, morphine, procainamide, quinidine, quinine, triamterene, trimethoprim and vancomycin) may interact. Cimetidine may reduce renal clearance. Diuretics, corticosteroids, phenothiazines, thyroid products, estrogens, oral contraceptives, phenytoin, nicotinic acid, sympathomimetics, calcium-channel blockers and isoniazid may worsen glycaemic control. Alcohol increases lactic-acidosis risk; anticoagulant effects may require review.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-metformin-formet-500'
  AND medicine_id='gen-metformin';

UPDATE medicine_brands
SET brand_name_bn='Metarin',
    brand_name_en='Metarin',
    manufacturer_name_en='Popular Pharmaceuticals PLC',
    dosage_form='Tablet',
    strength='500 mg',
    verification_status='verified',
    source_refs_json='[
      {"title":"MIMS Bangladesh — Metarin","url":"https://www.mimsbangladesh.com/brands/metarin","scope":"Exact brand identity: Metformin 500 mg tablet, Popular Pharmaceuticals PLC; pack and prescribing monograph."},
      {"title":"MedEx — Metarin 500 mg Tablet","url":"https://medex.com.bd/brands/5426/metarin-500-mg-tablet/en","scope":"Exact product identity: Metformin Hydrochloride 500 mg tablet, Popular Pharmaceuticals PLC; unit price BDT 4.00, 60-tablet pack BDT 240."}
    ]',
    active_ingredients_json='[{"name":"Metformin Hydrochloride","strength":"500 mg"}]',
    product_category='human',
    registry_match_status='not_checked',
    price_amount=4.00,
    currency='BDT',
    price_source='MedEx listing BDT 4.00/unit; MIMS listing differs (BDT 180/60 tablets). Confirm retail price with pharmacy.',
    price_pack_size='60 tablets (6 x 10)',
    price_pack_amount=240.00,
    price_checked_at='2026-12-05',
    minimum_age_years=10,
    age_limit_note_en='The reviewed product information supports use in children aged 10 years and older for confirmed type 2 diabetes, under specialist supervision. The 500 mg tablet is not a self-treatment option for children.',
    pregnancy_category='B',
    pregnancy_note_en='MIMS lists Pregnancy Category B and advises use only when clearly needed. MedEx product information recommends insulin to maintain glucose during pregnancy. Metformin crosses the placenta; pregnancy treatment must be decided by the diabetes/obstetric team. During breastfeeding, discuss potential infant exposure and the benefits/risks with a clinician. Category B does not mean risk-free.',
    mechanism_of_action_en='Metformin reduces hepatic glucose production, decreases intestinal glucose absorption and improves insulin sensitivity by increasing peripheral glucose uptake and utilization. It does not stimulate insulin secretion.',
    effectiveness_en='Improves glycaemic control in type 2 diabetes when used with diet and exercise, alone or with other glucose-lowering medicines or insulin. It usually does not cause hypoglycaemia when used alone.',
    approved_uses_en='Adjunct to diet and exercise to improve glycaemic control in adults and children aged 10 years and older with type 2 diabetes mellitus, according to the approved product information.',
    therapeutic_class_en='Biguanide; oral antidiabetic.',
    indications_en='Type 2 diabetes mellitus, particularly when diet and exercise alone do not provide adequate glycaemic control. May be used as monotherapy or in combination with other antidiabetic agents or insulin.',
    adult_dose_en='Immediate-release metformin is individualized. Common starting regimens are 500 mg twice daily or 850 mg once daily with meals. Increase gradually according to glucose response and tolerance. Reviewed references describe a usual target up to 2,000 mg/day; some product information permits up to 2,550 mg/day in selected patients. The prescriber must follow the exact product insert and renal-function-based limits.',
    child_dose_en='For children aged 10 years and older with confirmed type 2 diabetes: a common starting dose is 500 mg twice daily with meals; increase by 500 mg weekly as tolerated, up to 2,000 mg/day in divided doses according to the product monograph. Specialist supervision and renal-function monitoring are required.',
    side_effects_en='Very common gastrointestinal effects include nausea, vomiting, diarrhoea, abdominal pain and loss of appetite, especially when treatment starts or the dose increases. Other effects include taste disturbance. Long-term use may reduce vitamin B12 absorption. Lactic acidosis is very rare but potentially life-threatening.',
    cautions_en='Check renal function before starting and periodically during treatment. Use caution in older adults and in conditions that may impair kidney function or tissue oxygenation. Long-term users may need vitamin B12 monitoring. Take with meals and increase the dose gradually to improve gastrointestinal tolerance.',
    warnings_en='Metformin accumulation can cause lactic acidosis, especially with severe renal impairment, dehydration, severe infection, hypoxia, hepatic impairment or excessive alcohol use. Do not use if eGFR is below 30 mL/min/1.73 m²; reassess treatment if eGFR falls below 45. Temporarily withhold when a clinician advises during acute illness or iodinated contrast procedures, and restart only after renal function is reassessed.',
    contraindications_en='Hypersensitivity to metformin or any excipient; acute metabolic acidosis including lactic acidosis or diabetic ketoacidosis; severe renal impairment (eGFR below 30 mL/min/1.73 m²); acute conditions that may alter renal function such as dehydration, severe infection or shock; diseases causing tissue hypoxia such as acute or chronic cardiac/respiratory failure or recent myocardial infarction; hepatic insufficiency; acute alcohol intoxication or alcoholism.',
    interactions_en='Nifedipine may increase metformin absorption. Cationic medicines cleared by renal tubular secretion (including amiloride, digoxin, morphine, procainamide, quinidine, quinine, triamterene, trimethoprim and vancomycin) may interact. Cimetidine may reduce renal clearance. Diuretics, corticosteroids, phenothiazines, thyroid products, estrogens, oral contraceptives, phenytoin, nicotinic acid, sympathomimetics, calcium-channel blockers and isoniazid may worsen glycaemic control. Alcohol increases lactic-acidosis risk; anticoagulant effects may require review.',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-metformin-metarin-500'
  AND medicine_id='gen-metformin';

DELETE FROM medicine_brands
WHERE medicine_id='gen-metformin'
  AND brand_name_en IN ('Formet','Metarin')
  AND strength='500 mg'
  AND dosage_form='Tablet'
  AND id NOT IN ('brand-metformin-formet-500','brand-metformin-metarin-500');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','verify_metformin_formet_metarin_and_deduplicate','medicine_brand','metformin-500mg-tablet-batch-2026-12-05',
 '{"verified":["Formet 500 mg Tablet","Metarin 500 mg Tablet"],"source_basis":"MIMS + MedEx exact product identity; Biopharma manufacturer corroboration for Formet","price_note":"MedEx and MIMS pack prices differ; MedEx reference price stored with discrepancy note","pregnancy_category":"B per MIMS; clinical note records differing pregnancy guidance","dgda_registry_match":"not_checked","date":"2026-12-05"}'
);
