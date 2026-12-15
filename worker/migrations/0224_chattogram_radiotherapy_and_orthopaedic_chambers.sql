-- Batch 0224: five exact CMC clinical faculty chamber profiles from current hospital and doctor listings.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital (Pvt.) Ltd.","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–10:30 PM (Friday বন্ধ)","appointment_phone":"+8801887-656565"},{"facility_name":"Evercare Hospital Chattogram","address":"Plot H1, Anannya CDA Residential Area, Oxygen–Kuwaish Road, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"3:00 PM–6:00 PM","appointment_phone":"+8809612-310663"}]',
    appointment_phone_public='+8801887-656565',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Sajjad Mohammad Yusuff two chamber schedules; CMC Radiotherapy department identity confirmed","publisher":"DoctorBangladesh; HealthIndex BD; Evercare Hospital","source_url":"https://www.doctorbangladesh.com/dr-sazzad-mohammad-yousuf/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-radiotherapy-sajjad-mohammad-yusuff'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Evercare Hospital Chattogram","address":"Plot H1, Anannya CDA Residential Area, Oxygen–Kuwaish Road, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"3:00 PM–6:00 PM","appointment_phone":"10633"},{"facility_name":"Asperia Health Care Ltd.","address":"Al-Noor Badrun Centre, 1486/1672, O.R. Nizam Road, Probartak Circle, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801810-004550"}]',
    appointment_phone_public='10633',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Rakibul Hasan Evercare schedule and Asperia consultant roster; CMC Radiotherapy faculty identity confirmed","publisher":"HealthIndex BD; Asperia Health Care; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/evercare-hospital-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-radiotherapy-md-rakibul-hasan'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Evercare Hospital Chattogram","address":"Plot H1, Anannya CDA Residential Area, Oxygen–Kuwaish Road, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"3:00 PM–6:00 PM","appointment_phone":"10633"},{"facility_name":"Asperia Health Care Ltd.","address":"Al-Noor Badrun Centre, 1486/1672, O.R. Nizam Road, Probartak Circle, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"3:30 PM–5:30 PM","appointment_phone":"+8801810-004550"},{"facility_name":"Chevron Clinical Laboratory, Chattogram","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"+8801755-666969; +8801756-203720"},{"facility_name":"Lancet Diagnostic Center, Chattogram","address":"106/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"8:30 PM–10:30 PM (Friday বন্ধ)","appointment_phone":"+8801552-674425; +8801690-131300"}]',
    appointment_phone_public='10633',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammad Ali Asgar Chowdhury four chamber schedules; CMC Radiotherapy faculty identity confirmed","publisher":"Evercare Hospital Chattogram; BestinMeds; DoctorsGallery; CMC","source_url":"https://www.evercarebd.com/en/chattogram/doctors/dr-mohammad-ali-asgar-chowdhury-","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-radiotherapy-mohammad-ali-asgar-chowdhury'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Delta Health Care, Chittagong Limited","address":"28, Katalganj, Mirzapul Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"8:30 PM–10:00 PM","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Imrose Uddin Delta Health Care chamber schedule; exact CMC Orthopaedics faculty identity confirmed","publisher":"HealthCareBD; Chittagong Medical College","source_url":"https://www.healthcarebd.com/orthopaedics-doctors-in-bangladesh/?area=&city=&dr_name=&gender=&pg=20&specialty=orthopaedics","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-md-imrose-uddin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Lancet Diagnostic Center, Chattogram","address":"106/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Mukhlesur Rahman Lancet chamber location; CMC ENT faculty identity confirmed","publisher":"Uposhorgo; Chittagong Medical College","source_url":"https://uposhorgo.com/en/chattogram/ent-specialist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ent-md-mukhlesur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' CSCR Hospital Evercare Hospital Asperia Health Care Chevron Clinical Laboratory Lancet Diagnostic Center Delta Health Care Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' cscr hospital evercare hospital asperia health care chevron clinical laboratory lancet diagnostic center delta health care chattogram'),
    updated_at='2026-12-16T03:55:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-radiotherapy-sajjad-mohammad-yusuff','cmc-radiotherapy-md-rakibul-hasan',
  'cmc-radiotherapy-mohammad-ali-asgar-chowdhury',
  'cmc-ortho-md-imrose-uddin','cmc-ent-md-mukhlesur-rahman'
);
