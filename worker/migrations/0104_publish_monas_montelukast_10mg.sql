-- 0104: publish Monas 10 mg film-coated tablet after exact manufacturer and
-- independent product-level corroboration. Includes FDA serious neuropsychiatric warning.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-montelukast-10-film-coated-tablet','gen-montelukast',
 '[{"name":"Montelukast","strength":"10 mg"}]','10 mg','Tablet (Film Coated)',
 'The ACME Monas product information lists 10 mg once daily in the evening for adults and patients aged 15 years and older. It may be taken with or without food. For exercise-induced bronchoconstriction prevention, MIMS lists 10 mg at least 2 hours before exercise; do not take an additional dose within 24 hours. Montelukast is not a rescue treatment for an acute asthma attack. Use only as prescribed and do not replace inhaled or oral corticosteroids without a clinician-directed plan.',
 'The ACME label lists 4 mg in the evening for children aged 6 months to 6 years and 5 mg in the evening for ages 6–15 years; these require age-appropriate 4 mg or 5 mg formulations. The 10 mg film-coated tablet is for patients aged 15 years and older under the reviewed manufacturer information. Follow the clinician-selected formulation and age-specific dose.',
 'Not classified',
 'The ACME prescribing information states that adequate, well-controlled studies in pregnant women are lacking and montelukast should be used during pregnancy only if clearly needed. Montelukast is excreted in milk; caution is advised during breastfeeding. Discuss pregnancy or lactation use with a clinician.',
 'Montelukast is a selective, orally active leukotriene receptor antagonist that blocks the cysteinyl leukotriene type 1 (CysLT1) receptor. It reduces leukotriene-mediated airway oedema, smooth-muscle contraction and inflammatory activity.',
 'Helps prevent and provide long-term control of asthma symptoms and can relieve symptoms of allergic rhinitis in appropriately selected patients. It does not reverse acute bronchospasm.',
 'Prophylaxis and chronic treatment of asthma; prevention of exercise-induced bronchoconstriction; and symptomatic relief of seasonal or perennial allergic rhinitis as described in manufacturer information. FDA advises reserving montelukast for allergic rhinitis only when alternative therapies are ineffective or not tolerated.',
 'Leukotriene receptor antagonist; antiasthmatic; anti-inflammatory agent.',
 'Chronic asthma control and prophylaxis, exercise-induced bronchoconstriction prevention, and allergic rhinitis in selected patients after considering safer/effective alternatives.',
 'Reported effects include headache, abdominal pain, fever, diarrhoea, nausea, vomiting, dizziness, cough, nasal congestion, rash and hypersensitivity. Serious post-marketing neuropsychiatric events have been reported, including agitation, aggression, anxiety, depression, sleep disturbance, hallucinations, memory or attention problems, suicidal thoughts or actions, and symptoms that may occur after discontinuation.',
 'Ask about psychiatric history and counsel patients/caregivers about possible mood, behaviour and sleep changes. Monitor for neuropsychiatric symptoms. Use caution in patients with aspirin/NSAID-sensitive asthma; they should continue to avoid aspirin and other NSAIDs. Be alert to signs of eosinophilic vasculitis/Churg–Strauss syndrome. Do not abruptly substitute montelukast for inhaled or oral corticosteroids.',
 'IMPORTANT SAFETY WARNING: Serious neuropsychiatric events, including suicidal thoughts or actions, have been reported with montelukast. Stop the medicine and contact a healthcare professional immediately if new behaviour or mood changes occur. For allergic rhinitis, reserve use for patients who do not respond to or cannot tolerate alternative treatments. Montelukast is not indicated for acute asthma attacks and must not be used as the sole treatment to prevent exercise-induced bronchospasm.',
 'Known hypersensitivity to montelukast or any component of the product. Use is not recommended in children below the age/formulation limits stated in the product information; the 10 mg tablet is not the paediatric presentation.',
 'Phenobarbital and rifampin may reduce montelukast exposure; monitor clinical response when potent enzyme inducers are co-administered. The ACME/MIMS information reports no clinically important interaction with several commonly used asthma medicines, theophylline, prednisone/prednisolone, oral contraceptives, terfenadine, digoxin or warfarin at recommended doses.',
 'verified',
 '[
  {"title":"The ACME Laboratories — Monas product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/monas/","scope":"Official manufacturer confirms Montas/Monas 10 mg composition, age-specific dose, indications and presentations."},
  {"title":"The ACME Laboratories — Monas prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2022/08/MONAS.pdf","scope":"Official manufacturer confirms Monas 10 film-coated tablet contains Montelukast Sodium USP equivalent to Montelukast 10 mg and provides indications, dosage, precautions, interactions, adverse effects and pack size."},
  {"title":"U.S. FDA — Montelukast serious neuropsychiatric events warning","url":"https://www.fda.gov/drugs/drug-safety-communications/fda-requires-boxed-warning-about-serious-mental-health-side-effects-asthma-and-allergy-drug","scope":"Official safety communication on serious neuropsychiatric events, including suicidal thoughts/actions, monitoring, discontinuation advice and restriction of use for allergic rhinitis."}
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
 'brand-montelukast-monas-10-tablet','gen-montelukast',
 'মোনাস','Monas','একমি ল্যাবরেটরিজ লিমিটেড','The ACME Laboratories Ltd.',
 'Tablet (Film Coated)','10 mg','verified',
 '[
  {"title":"The ACME Laboratories — Monas product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/monas/","scope":"Official manufacturer confirms Monas 10 contains Montelukast Sodium USP equivalent to Montelukast 10 mg."},
  {"title":"The ACME Laboratories — Monas prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2022/08/MONAS.pdf","scope":"Official manufacturer confirms each Monas 10 film-coated tablet contains Montelukast Sodium USP equivalent to Montelukast 10 mg."},
  {"title":"U.S. FDA — Montelukast serious neuropsychiatric events warning","url":"https://www.fda.gov/drugs/drug-safety-communications/fda-requires-boxed-warning-about-serious-mental-health-side-effects-asthma-and-allergy-drug","scope":"Official safety warning relevant to all montelukast products."}
 ]',
 '2026-12-06','["মোনাস"]','["Monas"]','["monas","monash"]',
 '[{"name":"Montelukast","strength":"10 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 17.50,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '30 tablets (2 x 15)',525.00,'2026-12-06',
 'guideline-montelukast-10-film-coated-tablet'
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
 'system-curation','publish_verified_montelukast_monas_10mg_tablet','medicine_brand',
 'montelukast-10mg-tablet-batch-0104',
 '{"published":["Monas 10 mg Film-Coated Tablet"],"product_identity_basis":"ACME official product page and prescribing leaflet + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-montelukast-10-film-coated-tablet","safety_warning":"FDA serious neuropsychiatric events warning included","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
