-- 0086: complete English-only clinical and price details for the eight
-- individually product-verified Paracetamol 500 mg tablet brands.
-- Clinical text is shared generic-level monograph information; prices and packs
-- remain brand-specific. DGDA registration matching remains not_checked.
-- The 500 mg tablet is not a universal paediatric formulation.

ALTER TABLE medicine_brands ADD COLUMN age_limit_note_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN pregnancy_note_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN mechanism_of_action_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN effectiveness_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN approved_uses_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN therapeutic_class_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN indications_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN side_effects_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN cautions_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN warnings_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN contraindications_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN interactions_en TEXT;

UPDATE medicine_brands
SET
  price_amount = CASE id
    WHEN 'brand-napa-500-tablet' THEN 1.20
    WHEN 'brand-paracetamol-pamix-500' THEN 0.80
    WHEN 'brand-paracetamol-ace-500' THEN 1.20
    WHEN 'brand-paracetamol-fast-500' THEN 1.20
    WHEN 'brand-paracetamol-xcel-500' THEN 1.20
    WHEN 'brand-paracetamol-reset-500' THEN 1.20
    WHEN 'brand-paracetamol-renova-500' THEN 1.20
    WHEN 'brand-paracetamol-fap-500' THEN 0.70
  END,
  currency = 'BDT',
  price_source = 'Bangladesh medicine catalogue price cross-check; checked 2026-12-05. Price may change; confirm with dispensing pharmacy.',
  price_pack_size = CASE id
    WHEN 'brand-napa-500-tablet' THEN '51 x 10 tablets'
    WHEN 'brand-paracetamol-pamix-500' THEN '20 x 10 tablets'
    WHEN 'brand-paracetamol-ace-500' THEN '50 x 10 tablets'
    WHEN 'brand-paracetamol-fast-500' THEN '50 x 10 tablets'
    WHEN 'brand-paracetamol-xcel-500' THEN '50 x 10 tablets'
    WHEN 'brand-paracetamol-reset-500' THEN '30 x 10 tablets'
    WHEN 'brand-paracetamol-renova-500' THEN '25 x 10 tablets'
    WHEN 'brand-paracetamol-fap-500' THEN '50 x 10 tablets'
  END,
  price_pack_amount = CASE id
    WHEN 'brand-napa-500-tablet' THEN 612.00
    WHEN 'brand-paracetamol-pamix-500' THEN 160.00
    WHEN 'brand-paracetamol-ace-500' THEN 600.00
    WHEN 'brand-paracetamol-fast-500' THEN 600.00
    WHEN 'brand-paracetamol-xcel-500' THEN 600.00
    WHEN 'brand-paracetamol-reset-500' THEN 360.00
    WHEN 'brand-paracetamol-renova-500' THEN 300.00
    WHEN 'brand-paracetamol-fap-500' THEN 350.00
  END,
  price_checked_at = '2026-12-05',
  minimum_age_years = 6,
  age_limit_note_en = 'The reviewed monographs list 500 mg tablet dosing for children aged 6–12 years. This tablet strength may not suit every child; paediatric paracetamol dosing must be based on body weight and an age-appropriate formulation. Seek professional advice.',
  pregnancy_category = 'Not classified',
  pregnancy_note_en = 'No formal letter pregnancy category was stated in the reviewed references. One prescribing reference describes paracetamol use in pregnancy and lactation; another advises clinician consultation. Use during pregnancy or breastfeeding should be discussed with a qualified healthcare professional.',
  mechanism_of_action_en = 'Paracetamol produces analgesia mainly through central effects on prostaglandin-related pain signalling and reduces fever by acting on the hypothalamic heat-regulating centre. Its exact mechanism is not fully established.',
  effectiveness_en = 'Effective for fever reduction and relief of mild-to-moderate pain. Its peripheral anti-inflammatory effect is weak.',
  approved_uses_en = 'Fever and pain associated with common cold and influenza, headache, toothache, earache, bodyache, myalgia, neuralgia, dysmenorrhoea, sprains, colic pain, back pain, post-operative pain, postpartum pain and post-vaccination symptoms. Use for a specific condition should follow the approved product information and clinical advice.',
  indications_en = 'Fever and mild-to-moderate pain, including headache, toothache, earache, bodyache, myalgia, neuralgia, dysmenorrhoea, sprains, colic pain, back pain and post-operative or post-vaccination pain.',
  therapeutic_class_en = 'Para-aminophenol derivative; analgesic and antipyretic.',
  adult_dose_en = 'The reviewed monograph lists 1–2 tablets (500–1,000 mg) every 4–6 hours, up to 4 g (8 tablets) in 24 hours. This is reference information, not an individual prescription. A lower maximum may be necessary depending on body weight, liver function, alcohol use, frailty or other medicines. Do not combine with other paracetamol-containing products.',
  child_dose_en = 'The reviewed monograph lists ½–1 tablet (250–500 mg) 3–4 times daily for children aged 6–12 years. A 500 mg tablet is not suitable for every child. Paediatric dosing should be weight-based; use an age- and weight-appropriate formulation and confirm the dose with a qualified healthcare professional.',
  side_effects_en = 'Usually well tolerated at recommended doses. Reported adverse effects include skin rash and other allergic reactions; rare reports include blood disorders and pancreatitis. Overdose can cause severe liver injury.',
  cautions_en = 'Use with caution in people with liver disease, chronic alcohol use, malnutrition or those taking medicines that induce liver enzymes. Seek medical advice before use in significant kidney or liver disease. Do not exceed the recommended total daily dose.',
  warnings_en = 'Taking more than the recommended amount can cause serious, sometimes delayed, liver damage. Check all medicines for paracetamol/acetaminophen content and do not take multiple paracetamol products together unless directed by a clinician.',
  contraindications_en = 'Known hypersensitivity to paracetamol or any product ingredient.',
  interactions_en = 'Alcohol may increase liver toxicity in overdose. Barbiturates, tricyclic antidepressants and enzyme-inducing medicines—including carbamazepine, phenobarbital, phenytoin, primidone, rifampicin and St John’s wort—may affect paracetamol metabolism or toxicity. Review regular medicines with a pharmacist or clinician.',
  updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN (
  'brand-napa-500-tablet',
  'brand-paracetamol-pamix-500',
  'brand-paracetamol-ace-500',
  'brand-paracetamol-fast-500',
  'brand-paracetamol-xcel-500',
  'brand-paracetamol-reset-500',
  'brand-paracetamol-renova-500',
  'brand-paracetamol-fap-500'
)
AND medicine_id = 'gen-paracetamol'
AND verification_status = 'verified'
AND dosage_form = 'Tablet'
AND strength = '500 mg';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'complete_english_details_paracetamol_verified_brands',
  'medicine_brand',
  'paracetamol-500mg-verified-brand-batch',
  '{"brands":["Napa","Pamix","Ace","Fast","Xcel","Reset","Renova","Fap"],"generic":"Paracetamol","strength":"500 mg","form":"Tablet","english_fields":["adult_dose_en","child_dose_en","pregnancy_note_en","mechanism_of_action_en","therapeutic_class_en","side_effects_en","cautions_en","warnings_en","contraindications_en","interactions_en","approved_uses_en"],"price_checked_at":"2026-12-05","registry_match_status":"not_checked"}'
WHERE (
  SELECT COUNT(*) FROM medicine_brands
  WHERE id IN (
    'brand-napa-500-tablet',
    'brand-paracetamol-pamix-500',
    'brand-paracetamol-ace-500',
    'brand-paracetamol-fast-500',
    'brand-paracetamol-xcel-500',
    'brand-paracetamol-reset-500',
    'brand-paracetamol-renova-500',
    'brand-paracetamol-fap-500'
  )
  AND medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND dosage_form='Tablet'
  AND strength='500 mg'
) = 8;
