-- 0106: publish Salmolin 100 mcg/actuation metered-dose inhaler after exact
-- manufacturer and independent product-level corroboration. Includes 2026 GINA safety context.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-salbutamol-100mcg-mdi','gen-salbutamol',
 '[{"name":"Salbutamol","strength":"100 mcg/actuation"}]','100 mcg/actuation','Metered Dose Inhaler',
 'The ACME Salmolin MDI information lists 1–2 inhalations for acute bronchospasm/intermittent asthma episodes; for chronic maintenance/prophylactic use it lists 2 inhalations 3–4 times daily; for exercise-induced bronchospasm it lists 2 inhalations before exertion. The dose and frequency must be individualized by the prescriber. Repeated need for a reliever or poor response requires prompt clinical review.',
 'The ACME information lists 1 inhalation for acute bronchospasm/intermittent episodes and 1 inhalation 3–4 times daily for maintenance/prophylaxis; the child dose may be increased to 2 inhalations if necessary under clinician direction. For exercise-induced bronchospasm, 1 inhalation before exertion. A clinician must confirm the child’s age, diagnosis, technique and controller treatment.',
 'Not classified',
 'Use during pregnancy or breastfeeding only after clinician assessment of maternal benefit and potential risk. The product information advises an individualized decision about continuing nursing or treatment, considering the importance of the drug to the mother.',
 'Salbutamol is a selective short-acting beta-2 adrenergic receptor agonist. Stimulation of beta-2 receptors in bronchial smooth muscle causes relaxation and rapid bronchodilation, improving airflow in reversible airway obstruction.',
 'Provides rapid relief of reversible bronchospasm and can prevent exercise-induced bronchospasm. The bronchodilator effect is short acting and does not treat the underlying airway inflammation.',
 'Relief of acute bronchospasm and intermittent asthma episodes; chronic maintenance or prophylactic therapy as specified in the product information; prevention of exercise-induced bronchospasm.',
 'Short-acting selective beta-2 adrenergic agonist (SABA); bronchodilator.',
 'Reversible airway obstruction associated with bronchial asthma and other responsive obstructive airway conditions; exercise-induced bronchospasm prevention.',
 'Possible effects include tremor, headache, palpitations, tachycardia, muscle cramps, nervousness and transient changes in serum potassium. Excessive use may increase cardiovascular and metabolic adverse effects.',
 'Use caution in patients with cardiovascular disease, arrhythmia, hypertension, hyperthyroidism, diabetes, hypokalaemia or seizure disorders. Check inhaler technique and adherence. Increasing use or reduced response may indicate worsening asthma and requires urgent review.',
 'IMPORTANT ASTHMA-CONTROL WARNING: Salbutamol relieves bronchospasm but does not treat airway inflammation. The 2026 GINA strategy does not recommend SABA-only treatment for adults, adolescents or children aged 6–11 with asthma; patients should receive an inhaled-corticosteroid-containing treatment plan. Do not rely on Salmolin alone as long-term asthma control. Seek urgent care if symptoms worsen or relief is inadequate.',
 'Known hypersensitivity to salbutamol or any component of the formulation.',
 'Other short-acting sympathomimetic aerosol bronchodilators should not be used concomitantly. Use caution with other adrenergic medicines, beta-blockers, monoamine oxidase inhibitors, tricyclic antidepressants, diuretics and digoxin because of potential cardiovascular or electrolyte effects. Review the full medication list with a clinician.',
 'verified',
 '[
  {"title":"The ACME Laboratories — Salmolin-MDI product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/salmolin-mdi/","scope":"Official manufacturer confirms Salmolin MDI delivers Salbutamol 100 mcg per actuation and provides adult/child dose and indications."},
  {"title":"The ACME Laboratories — Salmolin prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2022/08/Salmolin.pdf","scope":"Official manufacturer leaflet confirms each actuation delivers Salbutamol (as sulphate) BP 100 mcg and provides dosage, interactions and supply information."},
  {"title":"Global Initiative for Asthma — 2026 Strategy Report","url":"https://ginasthma.org/2026-gina-strategy-report/","scope":"Current international asthma strategy: SABA-only treatment is not recommended; asthma treatment should include inhaled corticosteroid-containing therapy."}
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
 'brand-salbutamol-salmolin-mdi-100mcg','gen-salbutamol',
 'স্যালমোলিন','Salmolin','একমি ল্যাবরেটরিজ লিমিটেড','The ACME Laboratories Ltd.',
 'Metered Dose Inhaler','100 mcg/actuation','verified',
 '[
  {"title":"The ACME Laboratories — Salmolin-MDI product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/salmolin-mdi/","scope":"Official manufacturer confirms Salmolin MDI delivers Salbutamol (as sulphate) BP 100 mcg per actuation."},
  {"title":"The ACME Laboratories — Salmolin prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2022/08/Salmolin.pdf","scope":"Official manufacturer confirms Salbutamol 100 mcg per actuation and a 200-metered-dose canister."},
  {"title":"Global Initiative for Asthma — 2026 Strategy Report","url":"https://ginasthma.org/2026-gina-strategy-report/","scope":"Official clinical safety guidance relevant to SABA-only asthma treatment."}
 ]',
 '2026-12-06','["স্যালমোলিন"]','["Salmolin"]','["salmolin","salmonin"]',
 '[{"name":"Salbutamol","strength":"100 mcg/actuation"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 230.00,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '200 metered doses (1 inhaler)',230.00,'2026-12-06',
 'guideline-salbutamol-100mcg-mdi'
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
 'system-curation','publish_verified_salbutamol_salmolin_mdi_100mcg','medicine_brand',
 'salbutamol-100mcg-mdi-batch-0106',
 '{"published":["Salmolin 100 mcg/actuation MDI"],"product_identity_basis":"ACME official product page and prescribing leaflet + independent MedEx exact product and DIMS catalogue corroboration","clinical_guideline":"guideline-salbutamol-100mcg-mdi","safety_warning":"GINA 2026 SABA-only asthma treatment not recommended","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
