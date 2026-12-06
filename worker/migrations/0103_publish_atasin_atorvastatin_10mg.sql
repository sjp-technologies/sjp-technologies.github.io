-- 0103: publish Atasin 10 mg coated tablet after exact manufacturer and
-- independent product-level corroboration. Public source links remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-atorvastatin-10-coated-tablet','gen-atorvastatin',
 '[{"name":"Atorvastatin","strength":"10 mg"}]','10 mg','Tablet (Coated)',
 'The ACI Atasin prescribing information lists a recommended starting dose of 10 mg or 20 mg once daily, with a usual dosage range of 10–80 mg once daily. Patients requiring a large LDL-C reduction may be started at 40 mg once daily. Dose should be individualized to the lipid goal and response; check lipid levels within 2–4 weeks after initiation or dose titration. It may be taken at any time of day, with or without food. This is label reference information, not an instruction to self-start treatment.',
 'For patients aged 10–17 years with heterozygous familial hypercholesterolaemia after an adequate diet trial, the ACI information describes use under specialist supervision; doses above 20 mg/day have not been studied in this group. Safety and effectiveness have not been established in children under 10 years or in pre-pubertal patients. The tablet dose and monitoring must be determined by a specialist.',
 'X',
 'Atorvastatin is contraindicated during pregnancy and in women who may become pregnant. If pregnancy occurs, stop the medicine and contact the treating clinician. The ACI prescribing information advises against breastfeeding during treatment because of potential serious adverse reactions in nursing infants. Do not use during pregnancy or lactation.',
 'Atorvastatin selectively and competitively inhibits HMG-CoA reductase, the rate-limiting enzyme in cholesterol synthesis. This reduces hepatic cholesterol production and increases hepatic LDL-receptor expression, enhancing LDL uptake and clearance.',
 'Reduces total cholesterol, LDL cholesterol, apolipoprotein B and triglycerides and may increase HDL cholesterol. In indicated high-risk patients it reduces cardiovascular events including myocardial infarction and stroke as described in the manufacturer information.',
 'Adjunct to diet for primary hypercholesterolaemia and mixed dyslipidaemia; selected familial hypercholesterolaemia; and reduction of cardiovascular risk in patients meeting the manufacturer-approved risk criteria.',
 'HMG-CoA reductase inhibitor; statin; lipid-lowering agent.',
 'Primary hypercholesterolaemia, mixed dyslipidaemia and familial hypercholesterolaemia; cardiovascular risk reduction in appropriately selected adults with coronary or other cardiovascular risk factors.',
 'Commonly reported adverse reactions include nasopharyngitis, arthralgia, diarrhoea, myalgia, pain in extremity and urinary tract infection. Other reported effects include headache, gastrointestinal symptoms, abnormal liver-function tests and rarely serious muscle injury.',
 'Use caution in patients with a history of liver disease, substantial alcohol consumption, renal impairment or factors predisposing to myopathy. Review muscle symptoms and liver risk. Older age may increase myopathy susceptibility. Renal dose adjustment is not generally required according to the ACI information.',
 'Seek urgent medical assessment for unexplained muscle pain, tenderness or weakness, especially with fever or dark urine, or for symptoms of liver injury. Monitor lipid response and liver/muscle safety as clinically indicated. Do not use in pregnancy or while breastfeeding.',
 'Hypersensitivity to atorvastatin or product components; active liver disease or unexplained persistent elevation of hepatic transaminases; pregnancy; and breastfeeding.',
 'Risk of myopathy/rhabdomyolysis increases with fibrates, lipid-modifying doses of niacin, cyclosporine and strong CYP3A4 inhibitors such as clarithromycin, itraconazole and HIV protease inhibitors. Rifampin and other interacting medicines may alter exposure. Digoxin concentrations may increase; monitor when co-administered. A prescriber or pharmacist should review the full medication list.',
 'verified',
 '[
  {"title":"ACI — Atasin prescribing information","url":"https://www.aci-bd.com/Brand/Atasin.pdf","scope":"Official manufacturer confirms Atasin 10 mg coated tablet contains Atorvastatin 10 mg as calcium USP; includes indications, adult/paediatric reference dosing, contraindications, pregnancy/lactation, adverse effects and interactions."},
  {"title":"ACI — Product list","url":"https://www.aci-bd.com/ACIProductList.pdf","scope":"Official manufacturer product list identifies Atasin 10 mg tablet as Atorvastatin, 10 mg, tablet form and 30-tablet pack."}
 ]',
 '2026-12-06'
);

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,verification_status,source_refs_json,last_verified_at,
 aliases_bn_json,aliases_en_json,aliases_banglish_json,active_ingredients_json,
 product_category,registry_match_status,registry_match_note_bn,
 price_amount,currency,price_source,price_pack_size,price_pack_amount,price_checked_at,
 clinical_guideline_id
) VALUES (
 'brand-atorvastatin-atasin-10-tablet','gen-atorvastatin',
 'এটাসিন','Atasin','এসিআই লিমিটেড','Advanced Chemical Industries PLC',
 'Tablet (Coated)','10 mg','verified',
 '[
  {"title":"ACI — Atasin prescribing information","url":"https://www.aci-bd.com/Brand/Atasin.pdf","scope":"Official manufacturer confirms Atasin 10 tablet contains Atorvastatin 10 mg as calcium USP."},
  {"title":"ACI — Product list","url":"https://www.aci-bd.com/ACIProductList.pdf","scope":"Official manufacturer identifies Atasin 10 mg as an Atorvastatin tablet, pack of 30."}
 ]',
 '2026-12-06','["এটাসিন"]','["Atasin"]','["atasin","atashin"]',
 '[{"name":"Atorvastatin","strength":"10 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 12.00,'BDT','MediSondhan editorial verification record; current catalogue prices differ, confirm the pharmacy price.',
 '30 tablets (carton)',360.00,'2026-12-06',
 'guideline-atorvastatin-10-coated-tablet'
)
ON CONFLICT(id) DO UPDATE SET
 brand_name_bn=excluded.brand_name_bn,
 brand_name_en=excluded.brand_name_en,
 manufacturer_name_bn=excluded.manufacturer_name_bn,
 manufacturer_name_en=excluded.manufacturer_name_en,
 dosage_form=excluded.dosage_form,
 strength=excluded.strength,
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 last_verified_at=excluded.last_verified_at,
 aliases_bn_json=excluded.aliases_bn_json,
 aliases_en_json=excluded.aliases_en_json,
 aliases_banglish_json=excluded.aliases_banglish_json,
 active_ingredients_json=excluded.active_ingredients_json,
 product_category=excluded.product_category,
 registry_match_status='not_checked',
 registry_match_note_bn=excluded.registry_match_note_bn,
 price_amount=excluded.price_amount,
 currency=excluded.currency,
 price_source=excluded.price_source,
 price_pack_size=excluded.price_pack_size,
 price_pack_amount=excluded.price_pack_amount,
 price_checked_at=excluded.price_checked_at,
 clinical_guideline_id=excluded.clinical_guideline_id,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','publish_verified_atorvastatin_atasin_10mg_tablet','medicine_brand',
 'atorvastatin-10mg-tablet-batch-0103',
 '{"published":["Atasin 10 mg Coated Tablet"],"product_identity_basis":"ACI official product insert and product list + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-atorvastatin-10-coated-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
