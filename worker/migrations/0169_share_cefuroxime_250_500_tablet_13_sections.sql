-- 0169: share the same Cefuroxime oral-tablet monograph across 250 mg and 500 mg brands.
-- Root cause: the catalogue importer stored only route + storage in product_details_json;
-- the detail UI reads these per-product fields, so the remaining 11 sections were blank.
-- Content below is limited to oral cefuroxime axetil tablets and based on the
-- Beximco Turbocef therapeutic guide plus current official cefuroxime axetil labelling.
-- Clinical content is shared by the Cefuroxime generic; no DGDA claim is made.

UPDATE medicine_brands
SET product_details_json = json_object(
  'route_of_administration', json_object('value',
    'Oral. Take cefuroxime axetil tablets after food for optimum absorption. Swallow with water; use the exact brand leaflet and prescriber instructions.'),
  'indications', json_object('value',
    'Treatment of infections caused by cefuroxime-susceptible bacteria. Depending on the product label and clinical assessment: upper respiratory infections (otitis media, sinusitis, tonsillitis and pharyngitis); lower respiratory infections (acute bronchitis, acute exacerbation of chronic bronchitis and pneumonia); skin and soft-tissue infections; urinary tract infections; selected uncomplicated gonococcal urethritis/cervicitis; and early Lyme disease. Not for viral infections.'),
  'mechanism_of_action', json_object('value',
    'Cefuroxime is a bactericidal second-generation cephalosporin. It binds to bacterial penicillin-binding proteins and inhibits peptidoglycan cross-linking in the cell wall, causing loss of cell-wall integrity and bacterial death.'),
  'therapeutic_class', json_object('value',
    'Second-generation cephalosporin antibacterial.'),
  'adult_dosage', json_object('value',
    'Dose depends on infection, severity, susceptibility and renal function. Beximco’s Turbocef guide lists: mild–moderate lower respiratory infection 250 mg every 12 hours; severe lower respiratory infection 500 mg every 12 hours; uncomplicated UTI 125 mg every 12 hours; pyelonephritis 250 mg every 12 hours; uncomplicated gonorrhoea 1,000 mg as a single dose; early Lyme disease 500 mg every 12 hours for 20 days. Usual course for many infections is 5–10 days (average 7 days), but follow the exact indication-specific prescription. Current cefuroxime axetil tablet labelling also lists pharyngitis/tonsillitis 250 mg every 12 hours for 10 days; acute bacterial maxillary sinusitis 250 mg every 12 hours for 10 days; selected bronchitis/skin infections 250–500 mg every 12 hours for 10 days; uncomplicated UTI 250 mg every 12 hours for 7–10 days. Renal interval adjustment is required when creatinine clearance is below 30 mL/min; the prescriber must calculate the regimen. Do not self-select a dose.'),
  'paediatric_dosage', json_object('value',
    'Use only on a registered paediatric prescriber’s direction. Beximco’s Turbocef guide lists for children: usual dose 125 mg every 12 hours or 10 mg/kg every 12 hours (maximum 250 mg/day); for otitis media in children under 2 years, 125 mg every 12 hours or 10 mg/kg every 12 hours (maximum 250 mg/day); over 2 years, 250 mg every 12 hours or 15 mg/kg every 12 hours (maximum 500 mg/day). The guide states there is no experience below 3 months and a usual course is 7 days. For children who cannot safely swallow a tablet, use an appropriate oral suspension and calculate the dose from the exact concentration and body weight; do not crush or substitute tablet and suspension mg-for-mg without clinical direction.'),
  'side_effects', json_object('value',
    'Possible effects include nausea, vomiting, diarrhoea, abdominal discomfort, headache and skin rash. Other reported effects include itching, urticaria, candidiasis or other overgrowth of non-susceptible organisms, transient liver-enzyme changes and, rarely, severe allergic reactions or Clostridioides difficile-associated diarrhoea/colitis. Seek medical advice for severe, persistent or bloody diarrhoea, widespread rash or signs of allergy.'),
  'contraindications', json_object('value',
    'Do not use in a patient with known serious hypersensitivity to cefuroxime, cephalosporins or any ingredient in the product. A history of immediate or severe allergy to penicillins or other beta-lactam antibiotics requires careful prescriber assessment because cross-hypersensitivity can occur.'),
  'warnings_precautions', json_object('value',
    'Use only for bacterial infections likely to be susceptible. Assess renal function and adjust dose/interval in renal impairment, particularly in older adults. Use with caution in patients with a history of colitis or gastrointestinal disease and monitor for antibiotic-associated diarrhoea, including C. difficile infection. Prolonged use may cause overgrowth of Candida, Enterococci or other non-susceptible organisms. Stop and seek urgent care for anaphylaxis, facial/throat swelling or breathing difficulty.'),
  'drug_interactions', json_object('value',
    'Probenecid increases cefuroxime exposure and is generally not recommended with cefuroxime axetil. Medicines that reduce gastric acidity (including antacids, H2 blockers and proton-pump inhibitors) may reduce oral cefuroxime axetil bioavailability. Review anticoagulants and all concomitant medicines with a clinician/pharmacist; monitor when clinically indicated.'),
  'pregnancy_breastfeeding', json_object('value',
    'Beximco’s therapeutic guide states cefuroxime has been used in pregnancy and advises caution during breastfeeding. Current official labelling notes that human pregnancy data are limited and does not assign a formal FDA letter category. Use during pregnancy only when the prescriber considers it clinically necessary after benefit–risk assessment. Cefuroxime is excreted in human milk; discuss breastfeeding with the prescriber and monitor the infant for diarrhoea, thrush or hypersensitivity.'),
  'storage_shelf_life', json_object('value',
    'Store in a cool, dry place below 30°C, protected from light and moisture. Keep in the original pack and out of reach of children. Do not use after the expiry date. These instructions apply to tablets; dry powder, reconstituted suspension and injection have different storage/stability requirements.'),
  'overdose_management', json_object('value',
    'Excessive cephalosporin doses may cause cerebral irritation, confusion or convulsions; risk is greater with renal impairment. Seek urgent medical assessment. Management is supportive and symptom-directed, with renal-function assessment and seizure management when needed. Cefuroxime can be removed by haemodialysis or peritoneal dialysis. Do not attempt home treatment.')
),
updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cefuroxime'
  AND lower(dosage_form) LIKE '%tablet%'
  AND (lower(strength) LIKE '%250%' OR lower(strength) LIKE '%500%');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
  'system-curation',
  'repair_cefuroxime_250_tablet_13_public_sections',
  'medicine',
  'gen-cefuroxime',
  '{"sections":13,"scope":"all Cefuroxime 250 mg and 500 mg tablet brand products","source_basis":"Beximco Turbocef therapeutic guide and official cefuroxime axetil tablet labelling","dgda_registration_claim":false,"purpose":"Populate all product detail fields consumed by public medicine detail UI"}'
);
