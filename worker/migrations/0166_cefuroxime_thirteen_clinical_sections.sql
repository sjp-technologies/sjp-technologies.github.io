-- 0166: populate the locked 13 clinical-information sections for Cefuroxime.
-- Candidate products remain pending_review; this migration does not publish brands.
-- The single-ingredient oral monograph is based on the official cefuroxime axetil label.
-- Combination and injectable dosage remains product/indication-specific and is not guessed.

INSERT OR IGNORE INTO medicine_clinical_guidelines (
  id, medicine_id, active_ingredients_json, strength, dosage_form,
  adult_dose_en, child_dose_en, pregnancy_category, pregnancy_note_en,
  mechanism_of_action_en, effectiveness_en, approved_uses_en, therapeutic_class_en,
  indications_en, side_effects_en, cautions_en, warnings_en, contraindications_en,
  interactions_en, guideline_status, source_refs_json, last_verified_at,
  clinical_sections_json, pregnancy_guidelines_json, lactation_guidelines_json,
  section_review_json, evidence_quality, reviewer_id, reviewed_at, completion_checked_at
)
SELECT
  'guideline-cfx-' || lower(hex(randomblob(12))),
  medicine_id,
  COALESCE(active_ingredients_json,'[]'),
  strength,
  dosage_form,
  CASE
    WHEN medicine_id='gen-cefuroxime-clavulanic-acid'
      THEN 'There is no universal dose for all cefuroxime + clavulanic acid products. The dose must be determined from the exact component ratio, strength, dosage form, infection, renal function and the product insert by a registered physician.'
    WHEN lower(dosage_form) LIKE '%inject%'
      THEN 'For injection, the dose and interval depend on infection severity, organism, renal function and route (IV or IM). Administration must be prescribed and supervised by a qualified healthcare professional.'
    WHEN lower(dosage_form) LIKE '%tablet%' OR lower(dosage_form) LIKE '%suspension%' OR lower(dosage_form) LIKE '%syrup%'
      THEN 'For oral cefuroxime axetil, labelled adult regimens vary by infection and commonly use 250 mg or 500 mg every 12 hours. The exact regimen and duration must follow the approved product information and prescriber assessment.'
    ELSE 'Dose is formulation- and indication-specific. Follow the approved product insert and a registered physician’s prescription.'
  END,
  CASE
    WHEN medicine_id='gen-cefuroxime-clavulanic-acid'
      THEN 'Paediatric dosing cannot be transferred between different cefuroxime/clavulanic acid ratios or formulations. A paediatrician must calculate the dose from the exact product composition and the child’s body weight.'
    WHEN lower(dosage_form) LIKE '%inject%'
      THEN 'Paediatric injection dosing is weight-, age-, infection- and renal-function-dependent and must be calculated by a qualified clinician. Do not use oral suspension or tablet doses for injection.'
    WHEN lower(dosage_form) LIKE '%suspension%' OR lower(dosage_form) LIKE '%syrup%'
      THEN 'For cefuroxime axetil oral suspension, labelled paediatric regimens are weight-based and depend on the infection; commonly referenced regimens are 20–30 mg/kg/day in two divided doses, subject to indication-specific maximum doses. A clinician must calculate the dose using the exact concentration and the child’s weight.'
    ELSE 'Paediatric use depends on age, weight, infection and whether the child can safely use this dosage form. Do not extrapolate adult tablet doses; obtain a paediatric prescription.'
  END,
  'Not assigned a formal letter category in the cited label',
  'Available human pregnancy data are limited. Use during pregnancy only when the treating clinician determines that the expected benefit justifies potential risk. The exact combination product requires its own product information review.',
  'Cefuroxime is a second-generation cephalosporin antibacterial agent. It binds to penicillin-binding proteins and inhibits bacterial cell-wall synthesis, leading to bacterial cell death. In combination products, clavulanic acid inhibits certain beta-lactamases and may protect the partner antibiotic from enzymatic degradation.',
  'Used to treat susceptible bacterial infections when the organism is sensitive. It is not effective against viral infections such as the common cold or influenza. Clinical response depends on organism susceptibility, infection site and correct use.',
  'Cefuroxime axetil products may be used for selected susceptible bacterial infections, including pharyngitis/tonsillitis, acute otitis media, acute bacterial sinusitis, selected respiratory infections, uncomplicated urinary tract infections and skin/skin-structure infections. Product-specific approved indications must be confirmed.',
  CASE WHEN medicine_id='gen-cefuroxime-clavulanic-acid'
    THEN 'Second-generation cephalosporin antibacterial combined with a beta-lactamase inhibitor.'
    ELSE 'Second-generation cephalosporin antibacterial.'
  END,
  'Depending on the exact product and local approved label, cefuroxime axetil is used for susceptible bacterial infections such as pharyngitis/tonsillitis, acute otitis media, acute bacterial sinusitis, selected respiratory infections, uncomplicated urinary tract infections and skin/skin-structure infections. Do not assume every indication applies to every brand or formulation.',
  'Common adverse effects include diarrhoea, nausea, vomiting, abdominal discomfort and headache. Hypersensitivity reactions, rash, candidiasis and antibiotic-associated colitis may occur. Combination products may cause additional gastrointestinal intolerance.',
  'Check history of allergy to cephalosporins, penicillins or other beta-lactams. Adjust or select treatment carefully in renal impairment. Use antibiotics only for suspected or confirmed susceptible bacterial infection. Oral cefuroxime axetil tablets should be taken after food; suspension instructions may differ by product.',
  'Serious allergic reactions, including anaphylaxis, can occur. Clostridioides difficile-associated diarrhoea may occur during or after treatment. Prolonged or unnecessary use can promote resistant organisms and fungal/bacterial overgrowth. Complete only the prescribed course; do not self-medicate.',
  'Known serious hypersensitivity to cefuroxime, other cephalosporins, or product components. Consider potential cross-hypersensitivity in patients with a history of serious beta-lactam allergy.',
  'Medicines that reduce gastric acidity may reduce absorption of oral cefuroxime axetil. Probenecid may increase cefuroxime exposure. Oral anticoagulants may require monitoring. Review all concomitant medicines with a clinician or pharmacist.',
  'incomplete',
  CASE WHEN medicine_id='gen-cefuroxime'
    THEN '[{"title":"Official cefuroxime axetil prescribing information","url":"https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=d14d4184-3e29-43cd-8046-658699c70f03","source_class":"official regulator drug label","scope":"Cefuroxime axetil oral tablets: indications, dosage, contraindications, warnings, adverse reactions and interactions. Does not establish injectable or combination-product dosing."}]'
    ELSE '[{"title":"Official cefuroxime axetil prescribing information","url":"https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=d14d4184-3e29-43cd-8046-658699c70f03","source_class":"official regulator drug label","scope":"Cefuroxime component background only; not evidence for the fixed combination ratio, combination dosing or product-specific approval."}]'
  END,
  strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  json_object(
    'route_of_administration',json_object('status','needs_product_review','content',CASE WHEN lower(dosage_form) LIKE '%inject%' THEN 'Intravenous or intramuscular injection, according to the specific injectable product label.' ELSE 'Oral administration for tablets, capsules and oral suspensions; follow the exact product label.' END),
    'indications',json_object('status','needs_product_review','content','Treatment of susceptible bacterial infections only; the approved indication must be confirmed for the exact product and dosage form.'),
    'mechanism_of_action',json_object('status','content_reviewed','content','Cefuroxime binds penicillin-binding proteins and inhibits bacterial cell-wall synthesis. Clavulanic acid in combination products inhibits certain beta-lactamases.'),
    'therapeutic_class',json_object('status','content_reviewed','content',CASE WHEN medicine_id='gen-cefuroxime-clavulanic-acid' THEN 'Second-generation cephalosporin + beta-lactamase inhibitor.' ELSE 'Second-generation cephalosporin antibacterial.' END),
    'adult_dosage',json_object('status','needs_product_review','content',CASE WHEN medicine_id='gen-cefuroxime-clavulanic-acid' THEN 'No universal combination dose. Confirm the exact cefuroxime/clavulanic acid ratio, strength, form, infection and renal function from the product insert.' WHEN lower(dosage_form) LIKE '%inject%' THEN 'Injection dose depends on infection, severity, renal function and IV/IM route; must be prescribed by a clinician.' WHEN lower(dosage_form) LIKE '%tablet%' OR lower(dosage_form) LIKE '%suspension%' THEN 'Official oral cefuroxime axetil labels use indication-specific adult regimens, commonly 250 mg or 500 mg every 12 hours. Exact dose and duration require prescriber assessment.' ELSE 'Use the exact product insert and registered physician’s prescription.' END),
    'paediatric_dosage',json_object('status','needs_product_review','content',CASE WHEN medicine_id='gen-cefuroxime-clavulanic-acid' THEN 'Must be calculated by a paediatrician from exact component ratio, product concentration and body weight; do not substitute a cefuroxime-only dose.' WHEN lower(dosage_form) LIKE '%inject%' THEN 'Weight-, age-, infection- and renal-function-dependent. A clinician must calculate the injection dose; never transfer oral doses to injection.' WHEN lower(dosage_form) LIKE '%suspension%' OR lower(dosage_form) LIKE '%syrup%' THEN 'Labelled cefuroxime axetil suspension regimens are weight-based and indication-specific; commonly 20–30 mg/kg/day in two divided doses, subject to maximum doses. Calculate from exact concentration and body weight.' ELSE 'Do not extrapolate adult tablet dosing. Use only an age- and weight-appropriate formulation prescribed by a paediatric clinician.' END),
    'side_effects',json_object('status','content_reviewed','content','Diarrhoea, nausea, vomiting, abdominal discomfort, headache, rash, hypersensitivity reactions, candidiasis and, rarely, antibiotic-associated colitis. Combination products may cause additional gastrointestinal effects.'),
    'contraindications',json_object('status','needs_product_review','content','Known serious hypersensitivity to cefuroxime, cephalosporins, other beta-lactams or any product component. Check exact product labelling.'),
    'warnings_precautions',json_object('status','content_reviewed','content','Risk of anaphylaxis and Clostridioides difficile-associated diarrhoea. Consider renal function, beta-lactam allergy history, antimicrobial resistance and superinfection. Use only for susceptible bacterial infections.'),
    'drug_interactions',json_object('status','content_reviewed','content','Acid-reducing medicines may lower oral cefuroxime axetil absorption; probenecid may increase exposure. Review anticoagulants and all concomitant medicines with a clinician.'),
    'pregnancy_breastfeeding',json_object('status','needs_product_review','content','The cited label does not assign a formal letter category. Pregnancy and breastfeeding decisions require clinician assessment; combination-product and lactation-specific evidence must be checked against its own insert.'),
    'storage',json_object('status','needs_product_review','content','Store according to the exact manufacturer’s label. Do not assume storage conditions are identical for tablets, dry powder, reconstituted suspension and injection. Keep out of reach of children and do not use after expiry.'),
    'overdose_management',json_object('status','content_reviewed','content','Seek urgent medical assessment. Management is supportive and symptom-directed; monitor for gastrointestinal and neurological effects, including seizures in severe toxicity. Consider renal function and specialist/poison-centre advice. Do not attempt home treatment.')
  ),
  '{"trimester_1":{"status":"needs_clinician_review"},"trimester_2":{"status":"needs_clinician_review"},"trimester_3":{"status":"needs_clinician_review"}}',
  '{"status":"needs_product_specific_review","content":"Assess infant exposure and clinical need with a qualified clinician; combination-specific lactation data were not established from the cited cefuroxime-only label."}',
  '{"all_13_sections":"populated_for_review","dosage":"formulation_and_product_specific_review_required","publication":"blocked_until_product_identity_and_clinical_review"}',
  'moderate',
  'system-curation',
  strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM medicine_brands
WHERE medicine_id IN ('gen-cefuroxime','gen-cefuroxime-clavulanic-acid')
GROUP BY medicine_id, COALESCE(active_ingredients_json,'[]'), strength, dosage_form;

UPDATE medicine_brands
SET clinical_guideline_id=(
  SELECT g.id FROM medicine_clinical_guidelines g
  WHERE g.medicine_id=medicine_brands.medicine_id
    AND g.active_ingredients_json=COALESCE(medicine_brands.active_ingredients_json,'[]')
    AND g.strength=medicine_brands.strength
    AND g.dosage_form=medicine_brands.dosage_form
  LIMIT 1
),
product_details_json=json_object(
  'route_of_administration',json_object('value',CASE WHEN lower(dosage_form) LIKE '%inject%' THEN 'Intravenous or intramuscular injection; follow the exact product label.' ELSE 'Oral; follow the exact product label.' END),
  'storage_shelf_life',json_object('value','Store according to the exact manufacturer’s label. Storage differs between tablets, dry powder, reconstituted suspension and injection.'),
  'indications',json_object('value','For susceptible bacterial infections only; confirm the exact product-approved indication.'),
  'mechanism_of_action',json_object('value','Cefuroxime inhibits bacterial cell-wall synthesis by binding penicillin-binding proteins. Clavulanic acid inhibits certain beta-lactamases in combination products.'),
  'therapeutic_class',json_object('value',CASE WHEN medicine_id='gen-cefuroxime-clavulanic-acid' THEN 'Second-generation cephalosporin + beta-lactamase inhibitor.' ELSE 'Second-generation cephalosporin antibacterial.' END),
  'adult_dosage',json_object('value','Dose is indication-, formulation-, strength- and renal-function-specific. Follow the exact product insert and registered physician’s prescription.'),
  'paediatric_dosage',json_object('value','Must be determined by a paediatric clinician using the exact product concentration, dosage form, age and body weight.'),
  'side_effects',json_object('value','Diarrhoea, nausea, vomiting, abdominal discomfort, headache, rash and hypersensitivity reactions; seek medical advice for severe or persistent symptoms.'),
  'contraindications',json_object('value','Known serious hypersensitivity to cefuroxime, cephalosporins, other beta-lactams or any product component.'),
  'warnings_precautions',json_object('value','Serious allergy and antibiotic-associated colitis may occur. Consider renal function and antimicrobial resistance. Use only as prescribed.'),
  'drug_interactions',json_object('value','Acid-reducing medicines may lower oral cefuroxime axetil absorption; probenecid may increase cefuroxime exposure. Review concomitant medicines.'),
  'pregnancy_breastfeeding',json_object('value','Use during pregnancy or breastfeeding only after clinician assessment; combination-product evidence must be checked separately.'),
  'overdose_management',json_object('value','Seek urgent medical assessment. Treatment is supportive and symptom-directed; do not attempt home treatment.')
),
updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id IN ('gen-cefuroxime','gen-cefuroxime-clavulanic-acid');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','populate_cefuroxime_13_clinical_sections','medicine','cefuroxime-family',
'{"product_groups":"all distinct strengths and dosage forms","clinical_sections":13,"publication_status":"not published; candidates remain pending_review","note":"Combination and injectable doses intentionally require product-specific review."}');
