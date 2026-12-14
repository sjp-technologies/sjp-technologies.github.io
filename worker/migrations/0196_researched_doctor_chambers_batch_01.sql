-- Research-backed chamber details for matched CMC doctors. Preserve IDs and all non-chamber profile fields.
-- Public directory/hospital sources are retained internally in source_refs_json.
UPDATE doctors
SET
  chamber_locations_json = CASE id
    WHEN 'cmc-ent-hs-mubarak-hossain' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"329","days":"Saturday–Thursday","hours":"6:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"Parkview Hospital hotline"}]'
    WHEN 'cmc-ent-mohammad-jamal-hussain' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"324","days":"Saturday, Monday, Wednesday","hours":"4:30 PM–6:30 PM","appointment_phone":"09610-818888"},{"facility_name":"National Hospital & Sigma Lab Ltd","address":"14/15, Dampara Lane, Mehedibag, Chattogram","room":"4003","days":"Saturday–Thursday","hours":"6:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"01827402322 / 01822685066"}]'
    WHEN 'cmc-neurosurgery-md-saiful-alam' THEN '[{"facility_name":"National Hospital Chattogram","address":"14/15, Mehedibag, Chattogram","room":"তথ্য প্রকাশিত নয়","days":"Monday, Tuesday, Thursday, Saturday","hours":"5:00 PM–7:00 PM","appointment_phone":"01822685066 / 01819635143 / 01827402322"}]'
    WHEN 'cmc-surgery-mayin-uddin-mahmud' THEN '[{"facility_name":"Epic Health Care Ltd, Main Gate Branch","address":"19, K.B. Fazlul Quader Road, Panchlaish, Chattogram (CMCH Main Gate-এর বিপরীতে)","room":"925","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09610-800111"}]'
    WHEN 'cmc-medicine-tarek-shams' THEN '[{"facility_name":"CSCR Hospital","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Chattogram","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"01887656565"}]'
    WHEN 'cmc-surgery-mina-ahmed' THEN '[{"facility_name":"Epic Health Care Ltd, CMCH Main Gate Branch","address":"19, K.B. Fazlul Quader Road, Panchlaish, Chattogram","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM","appointment_phone":"09610-800111"}]'
    WHEN 'cmc-medicine-sheikh-khairul-kabir' THEN '[{"facility_name":"MAX Hospital & Diagnostic Ltd","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","room":"502","days":"Saturday, Monday, Wednesday","hours":"6:00 PM–9:00 PM","appointment_phone":"01751-897045"},{"facility_name":"Chattogram Metropolitan Hospital Ltd","address":"698/752, O.R. Nizam Road, Panchlaish, Chattogram","room":"তথ্য প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"6:00 PM–9:00 PM","appointment_phone":"01810030998 / 09643444999"}]'
    WHEN 'cmc-medicine-mohammad-abu-naser-siddique' THEN '[{"facility_name":"National Hospital & Sigma Lab Ltd","address":"14/15, Dampara Lane, Mehedibag, Chattogram","room":"4019","days":"Saturday–Thursday","hours":"5:00 PM–7:00 PM (Friday বন্ধ)","appointment_phone":"01870581126"},{"facility_name":"Chattogram Metropolitan Hospital Diagnostic Center","address":"487/B, O.R. Nizam Road, GEC Mor, Chattogram","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"01715266134"}]'
    WHEN 'cmc-radiotherapy-mohammed-astefchar-hussain' THEN '[{"facility_name":"Chattogram Metropolitan Hospital Ltd","address":"698/752, O.R. Nizam Road, GEC, Chattogram","room":"5005","days":"Saturday–Wednesday","hours":"6:00 PM–9:00 PM (Thursday ও Friday বন্ধ)","appointment_phone":"01896914444"}]'
    ELSE chamber_locations_json
  END,
  appointment_phone_public = CASE id
    WHEN 'cmc-ent-hs-mubarak-hossain' THEN 'Parkview Hospital hotline'
    WHEN 'cmc-ent-mohammad-jamal-hussain' THEN '01827402322 / 01822685066'
    WHEN 'cmc-neurosurgery-md-saiful-alam' THEN '01822685066 / 01819635143 / 01827402322'
    WHEN 'cmc-surgery-mayin-uddin-mahmud' THEN '09610-800111'
    WHEN 'cmc-medicine-tarek-shams' THEN '01887656565'
    WHEN 'cmc-surgery-mina-ahmed' THEN '09610-800111'
    WHEN 'cmc-medicine-sheikh-khairul-kabir' THEN '01751-897045 / 01810030998 / 09643444999'
    WHEN 'cmc-medicine-mohammad-abu-naser-siddique' THEN '01870581126 / 01715266134'
    WHEN 'cmc-radiotherapy-mohammed-astefchar-hussain' THEN '01896914444'
    ELSE appointment_phone_public
  END,
  source_refs_json = CASE id
    WHEN 'cmc-ent-hs-mubarak-hossain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Parkview Hospital consultant roster — Dr. H. S. Mubarak Hossain","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-ent-mohammad-jamal-hussain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"National Hospital profile — Dr. Mohammad Jamal Hussain","publisher":"National Hospital Chattogram","source_url":"https://nationalhospital.com.bd/dr-mohammad-jamal-hussain","accessed_at":"2026-12-15"}'), '$[#]',json('{"title":"Parkview Hospital consultant roster","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-neurosurgery-md-saiful-alam' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Md. Saiful Alam — Neuro Surgery chamber profile","publisher":"DoctorAidBD","source_url":"https://doctoraidbd.com/bn/doctor/dr-md-saiful-alam/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-surgery-mayin-uddin-mahmud' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Mayin Uddin Mahmud — official appointment schedule","publisher":"Epic Health Care Ltd","source_url":"https://www.epichcl.com/doctors/dr-mayin-uddin-mahmud","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-medicine-tarek-shams' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Tarek Shams — chamber and appointment details","publisher":"DoctorDirectory.bd","source_url":"https://doctordirectory.bd/doctor/dr-tarek-shams/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-surgery-mina-ahmed' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Mina Ahmed — chamber information","publisher":"DoctorAidBD","source_url":"https://doctoraidbd.com/vite.svg/doctor/dr-mina-ahmed/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-medicine-sheikh-khairul-kabir' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Sheikh Khairul Kabir Tipu — chamber details","publisher":"Health BD","source_url":"https://www.e-healthbd.com/dr-sheikh-khairul-kabir-tipu","accessed_at":"2026-12-15"}'), '$[#]',json('{"title":"Dr. Sheikh Khairul Kabir Tipu — chamber details","publisher":"DoctorAidBD","source_url":"https://doctoraidbd.com/bn/doctor/dr-sheikh-khairul-kabir-tipu/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-medicine-mohammad-abu-naser-siddique' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammed Abu Naser Siddique — chamber details","publisher":"drctg.com","source_url":"https://drctg.com/doctors/chittagong/hepatologist/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-radiotherapy-mohammed-astefchar-hussain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Mohammed Astefchar Hussain — chamber information","publisher":"Health BD","source_url":"https://www.e-healthbd.com/dr-mohammed-astefchar-hussain","accessed_at":"2026-12-15"}'))
    ELSE source_refs_json
  END,
  updated_at = '2026-12-15T01:30:00.000Z',
  updated_by = 'system-curation',
  data_version = COALESCE(data_version,0) + 1
WHERE id IN (
  'cmc-ent-hs-mubarak-hossain',
  'cmc-ent-mohammad-jamal-hussain',
  'cmc-neurosurgery-md-saiful-alam',
  'cmc-surgery-mayin-uddin-mahmud',
  'cmc-medicine-tarek-shams',
  'cmc-surgery-mina-ahmed',
  'cmc-medicine-sheikh-khairul-kabir',
  'cmc-medicine-mohammad-abu-naser-siddique',
  'cmc-radiotherapy-mohammed-astefchar-hussain'
);

UPDATE search_index
SET
  searchable_text = trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  normalized_tokens = trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  updated_at = '2026-12-15T01:30:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (
    'cmc-ent-hs-mubarak-hossain',
    'cmc-ent-mohammad-jamal-hussain',
    'cmc-neurosurgery-md-saiful-alam',
    'cmc-surgery-mayin-uddin-mahmud',
    'cmc-medicine-tarek-shams',
    'cmc-surgery-mina-ahmed',
    'cmc-medicine-sheikh-khairul-kabir',
    'cmc-medicine-mohammad-abu-naser-siddique',
    'cmc-radiotherapy-mohammed-astefchar-hussain'
  );
