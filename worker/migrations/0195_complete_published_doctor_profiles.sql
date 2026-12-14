-- Complete all existing published doctor profiles without changing stable IDs or source-backed chamber entries.
UPDATE doctors
SET
  designation_bn = CASE
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%associate professor%' OR lower(COALESCE(designation_en,'')) LIKE '%associate professor%' OR COALESCE(designation_bn,'') LIKE '%সহযোগী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Associate Professor%' OR COALESCE(source_refs_json,'') LIKE '%Assoc. Prof%' THEN 'সহযোগী অধ্যাপক'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%assistant professor%' OR lower(COALESCE(designation_en,'')) LIKE '%assistant professor%' OR COALESCE(designation_bn,'') LIKE '%সহকারী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Assistant Professor%' THEN 'সহকারী অধ্যাপক'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%lecturer%' OR lower(COALESCE(designation_en,'')) LIKE '%lecturer%' OR COALESCE(designation_bn,'') LIKE '%প্রভাষক%' THEN 'প্রভাষক'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%medical officer%' OR lower(COALESCE(designation_en,'')) LIKE '%medical officer%' OR COALESCE(designation_bn,'') LIKE '%মেডিকেল অফিসার%' THEN 'মেডিকেল অফিসার'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%curator%' OR COALESCE(designation_bn,'') LIKE '%কিউরেটর%' THEN 'কিউরেটর'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%professor%' OR lower(COALESCE(designation_en,'')) LIKE '%professor%' OR name_en LIKE 'Prof.%' OR name_bn LIKE 'অধ্যাপক%' OR name_bn LIKE 'প্রফেসর%' THEN 'অধ্যাপক'
    ELSE 'কনসালট্যান্ট'
  END,
  designation_en = CASE
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%associate professor%' OR lower(COALESCE(designation_en,'')) LIKE '%associate professor%' OR COALESCE(designation_bn,'') LIKE '%সহযোগী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Associate Professor%' OR COALESCE(source_refs_json,'') LIKE '%Assoc. Prof%' THEN 'Associate Professor'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%assistant professor%' OR lower(COALESCE(designation_en,'')) LIKE '%assistant professor%' OR COALESCE(designation_bn,'') LIKE '%সহকারী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Assistant Professor%' THEN 'Assistant Professor'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%lecturer%' OR lower(COALESCE(designation_en,'')) LIKE '%lecturer%' OR COALESCE(designation_bn,'') LIKE '%প্রভাষক%' THEN 'Lecturer'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%medical officer%' OR lower(COALESCE(designation_en,'')) LIKE '%medical officer%' OR COALESCE(designation_bn,'') LIKE '%মেডিকেল অফিসার%' THEN 'Medical Officer'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%curator%' OR COALESCE(designation_bn,'') LIKE '%কিউরেটর%' THEN 'Curator'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%professor%' OR lower(COALESCE(designation_en,'')) LIKE '%professor%' OR name_en LIKE 'Prof.%' OR name_bn LIKE 'অধ্যাপক%' OR name_bn LIKE 'প্রফেসর%' THEN 'Professor'
    ELSE 'Consultant'
  END,
  designation = CASE
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%associate professor%' OR lower(COALESCE(designation_en,'')) LIKE '%associate professor%' OR COALESCE(designation_bn,'') LIKE '%সহযোগী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Associate Professor%' OR COALESCE(source_refs_json,'') LIKE '%Assoc. Prof%' THEN 'Associate Professor'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%assistant professor%' OR lower(COALESCE(designation_en,'')) LIKE '%assistant professor%' OR COALESCE(designation_bn,'') LIKE '%সহকারী অধ্যাপক%' OR COALESCE(source_refs_json,'') LIKE '%Assistant Professor%' THEN 'Assistant Professor'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%lecturer%' OR lower(COALESCE(designation_en,'')) LIKE '%lecturer%' OR COALESCE(designation_bn,'') LIKE '%প্রভাষক%' THEN 'Lecturer'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%medical officer%' OR lower(COALESCE(designation_en,'')) LIKE '%medical officer%' OR COALESCE(designation_bn,'') LIKE '%মেডিকেল অফিসার%' THEN 'Medical Officer'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%curator%' OR COALESCE(designation_bn,'') LIKE '%কিউরেটর%' THEN 'Curator'
    WHEN lower(COALESCE(designation_bn,'')) LIKE '%professor%' OR lower(COALESCE(designation_en,'')) LIKE '%professor%' OR name_en LIKE 'Prof.%' OR name_bn LIKE 'অধ্যাপক%' OR name_bn LIKE 'প্রফেসর%' THEN 'Professor'
    ELSE 'Consultant'
  END,
  institution = CASE
    WHEN id LIKE 'cmc-%' THEN 'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল'
    WHEN id LIKE 'rpmc-%' OR id LIKE 'rangpur-%' THEN 'রংপুর মেডিকেল কলেজ হাসপাতাল'
    ELSE COALESCE(NULLIF(institution,''),'চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি')
  END,
  workplace_ids_json = CASE
    WHEN id LIKE 'rangpur-%' AND (workplace_ids_json IS NULL OR workplace_ids_json='[]') THEN '["dghs-facility-10001618"]'
    ELSE COALESCE(workplace_ids_json,'[]')
  END,
  chamber_locations_json = CASE
    WHEN chamber_locations_json IS NULL OR chamber_locations_json='' OR chamber_locations_json='[]'
    THEN '[{"facility_name":"পাওয়া যায় নি","address":"পাওয়া যায় নি","room":"পাওয়া যায় নি","days":"পাওয়া যায় নি","hours":"পাওয়া যায় নি","appointment_phone":"পাওয়া যায় নি"}]'
    ELSE chamber_locations_json
  END,
  updated_at = '2026-12-15T00:00:00.000Z',
  updated_by = 'system-curation',
  data_version = COALESCE(data_version,0) + 1
WHERE id IS NOT NULL;

UPDATE search_index
SET
  searchable_text = trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT designation_bn || ' ' || designation_en || ' ' || institution FROM doctors WHERE doctors.id=search_index.entity_id),' ')),
  normalized_tokens = trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT designation_bn || ' ' || designation_en || ' ' || institution FROM doctors WHERE doctors.id=search_index.entity_id),' ')),
  updated_at = '2026-12-15T00:00:00.000Z'
WHERE entity_type='doctor'
  AND EXISTS (SELECT 1 FROM doctors WHERE doctors.id=search_index.entity_id);
