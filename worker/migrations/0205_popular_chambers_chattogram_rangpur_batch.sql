-- Popular Diagnostic Centre chamber enrichment: Chattogram + Rangpur.
-- Match existing doctor records by name first; insert only when no identity match exists.
-- Existing IDs and existing chamber entries are preserved. New doctor profiles stay pending_review.

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-romal-chowdhury','ডা. রোমাল চৌধুরী','Asst. Prof. Dr. Romal Chowdhury','["Chest Medicine"]','[]','pending_review',
'[{"title":"Asst. Prof Dr Romal Chowdhury — Popular Chattogram profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/chest-medicine/asst-prof-dr-romal-chowdhury/7335","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(replace(name_en,'.',''),'  ',' ')) LIKE '%romal chowdhury%' OR lower(name_bn) LIKE '%রোমাল চৌধুরী%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-sumon-das','ডা. সুমন দাস','Dr. Sumon Das','[]','[]','pending_review',
'[{"title":"Chamber schedule supplied for MediSondhan curation","publisher":"User-provided information","source_url":"","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%sumon das%' OR lower(name_bn) LIKE '%সুমন দাস%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-shiba-prasad-nandy','ডা. শিবা প্রসাদ নন্দী (ইমন)','Dr. Shiba Prasad Nandy (Emon)','["Urology"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%shiba prasad nandy%' OR lower(name_bn) LIKE '%শিবা প্রসাদ নন্দী%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-anupam-barua','প্রফেসর ডা. অনুপম বড়ুয়া','Prof. Dr. Anupam Barua','["Hematology","Internal Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%anupam barua%' OR lower(name_bn) LIKE '%অনুপম বড়ুয়া%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-waliur-rahman','ডা. মো. ওয়ালিউর রহমান','Dr. Md. Waliur Rahman','["Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%waliur rahman%' OR lower(name_bn) LIKE '%ওয়ালিউর রহমান%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-sanaullah-shamim','ডা. মো. সানাউল্লাহ শামীম','Dr. Md. Sanaullah Shamim','["Neurosurgery"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%sanaullah shamim%' OR lower(name_bn) LIKE '%সানাউল্লাহ শামীম%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-syed-selim-sarwar','ডা. সৈয়দ সেলিম সারওয়ার','Dr. Syed Selim Sarwar','["Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%syed selim sarwar%' OR lower(name_bn) LIKE '%সেলিম সারওয়ার%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-rokun-uddin','ডা. মো. রোকন উদ্দিন','Dr. Md. Rokun Uddin','["Cardiology"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%rokun uddin%' OR lower(name_bn) LIKE '%রোকন উদ্দিন%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-amaresh-chandra-saha','প্রফেসর ডা. অমরেশ চন্দ্র সাহা','Prof. Dr. Amaresh Chandra Saha','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Amaresh Chandra Saha — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/prof-dr-amaresh-chandra-saha-medicine/3626","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%amaresh chandra saha%' OR lower(name_bn) LIKE '%অমরেশ চন্দ্র সাহা%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-shah-sarwar-jahan','প্রফেসর ডা. শাহ মো. সারওয়ার জাহান','Prof. Dr. Shah Md. Sarwar Jahan','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Shah Md. Sarwar Jahan — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://old.populardiagnostic.com/our-doctor-profile/3627","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%shah md%sarwar jahan%' OR lower(name_en) LIKE '%sarwar jahan%' OR lower(name_bn) LIKE '%সারওয়ার জাহান%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-helal-mia','ডা. মো. হেলাল মিয়া','Asso. Prof. Dr. Helal Mia','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Asso. Prof. Dr. Helal Mia — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/asso-prof-dr-helal-mia-medicine/3653","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%helal mia%' OR lower(name_bn) LIKE '%হেলাল মিয়া%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-priyabrata-karmokar','ডা. প্রিয়ব্রত কর্মকার','Asst. Prof. Dr. Priyabrata Karmokar','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Popular Diagnostic Centre Rangpur Unit-1 doctor schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(name_en) LIKE '%priyabrata%' OR lower(name_bn) LIKE '%প্রিয়ব্রত%');

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-devendra-nath-sarkar','প্রফেসর ডা. দেবেন্দ্র নাথ সরকার','Prof. Dr. Devendra Nath Sarkar','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Devendra Nath Sarkar — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://old.populardiagnostic.com/our-doctor-profile/3652/Prof.-Dr.-Devendra-Nath-Sarkar","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(replace(name_en,'.','')) LIKE '%devendra nath sarkar%' OR lower(name_bn) LIKE '%দেবেন্দ্র নাথ সরকার%');

-- Add Popular chamber to matched or newly inserted Chattogram doctors. Existing chambers are retained.
UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday; Sunday, Tuesday","hours":"Official schedule: Sat/Mon/Wed 5:30 PM–9:00 PM; Sun/Tue 8:00 PM–10:00 PM","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%romal chowdhury%' OR lower(name_bn) LIKE '%রোমাল চৌধুরী%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"8:00 PM–10:00 PM (user-provided; independent schedule confirmation pending)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%sumon das%' OR lower(name_bn) LIKE '%সুমন দাস%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%shiba prasad nandy%' OR lower(name_bn) LIKE '%শিবা প্রসাদ নন্দী%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"7:30 PM–8:30 PM (Thursday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%anupam barua%' OR lower(name_bn) LIKE '%অনুপম বড়ুয়া%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"8:00 PM–10:00 PM","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%waliur rahman%' OR lower(name_bn) LIKE '%ওয়ালিউর রহমান%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"2:00 PM–3:00 PM (Sunday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%sanaullah shamim%' OR lower(name_bn) LIKE '%সানাউল্লাহ শামীম%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%syed selim sarwar%' OR lower(name_bn) LIKE '%সেলিম সারওয়ার%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%chattogram%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Wednesday, Thursday","hours":"6:00 PM–10:00 PM (Tuesday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%rokun uddin%' OR lower(name_bn) LIKE '%রোকন উদ্দিন%';

-- Rangpur Popular Unit-1 chambers.
UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%rangpur%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"4:00 PM–9:00 PM","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%amaresh chandra saha%' OR lower(name_bn) LIKE '%অমরেশ চন্দ্র সাহা%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%rangpur%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday","hours":"4:00 PM–10:00 PM (Sat–Wed); Thursday 2:00 PM–5:00 PM; Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%sarwar jahan%' OR lower(name_bn) LIKE '%সারওয়ার জাহান%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%rangpur%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday","hours":"Saturday–Tuesday 4:00 PM–8:00 PM; Wednesday 5:00 PM–8:00 PM; Thursday 2:00 PM–5:00 PM; Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%helal mia%' OR lower(name_bn) LIKE '%হেলাল মিয়া%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%rangpur%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"2:30 PM–7:00 PM","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%priyabrata%' OR lower(name_bn) LIKE '%প্রিয়ব্রত%';

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%popular%' AND lower(COALESCE(json_extract(value,'$.address'),'')) LIKE '%rangpur%')
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Monday, Tuesday, Wednesday, Thursday","hours":"11:30 AM–8:00 PM (Sunday); 11:30 AM–11:00 PM (Monday–Thursday); 11:30 AM–10:08 PM (Saturday); Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(name_en) LIKE '%devendra nath sarkar%' OR lower(name_bn) LIKE '%দেবেন্দ্র নাথ সরকার%';

-- Ensure every newly created doctor is searchable.
INSERT OR IGNORE INTO search_index (entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
SELECT 'doctor',d.id,d.name_bn,d.name_en,'[]','[]','[]',
 lower(COALESCE(d.name_bn,'') || ' ' || COALESCE(d.name_en,'') || ' Popular Diagnostic ' || COALESCE(d.specialties_json,'')),
 CASE WHEN d.id LIKE 'rangpur-%' THEN 'Rangpur' ELSE 'Chattogram' END,
 CASE WHEN d.id LIKE 'rangpur-%' THEN 'Dhap' ELSE 'Panchlaish' END,
 COALESCE(d.specialties_json,''),
 COALESCE(d.name_bn,'') || ' ' || COALESCE(d.name_en,'') || ' Popular Diagnostic ' || COALESCE(d.chamber_locations_json,'')
FROM doctors d
WHERE d.id LIKE 'chattogram-popular-%' OR d.id LIKE 'rangpur-popular-%';

-- Refresh search text for all 13 matched names, including existing IDs.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre ' || COALESCE((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id),'')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre ' || COALESCE((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id),'')),
 updated_at='2026-12-15T23:00:00.000Z'
WHERE entity_type='doctor' AND EXISTS (SELECT 1 FROM doctors d WHERE d.id=search_index.entity_id AND (lower(d.name_en) LIKE '%romal chowdhury%' OR lower(d.name_en) LIKE '%sumon das%' OR lower(d.name_en) LIKE '%shiba prasad nandy%' OR lower(d.name_en) LIKE '%anupam barua%' OR lower(d.name_en) LIKE '%waliur rahman%' OR lower(d.name_en) LIKE '%sanaullah shamim%' OR lower(d.name_en) LIKE '%syed selim sarwar%' OR lower(d.name_en) LIKE '%rokun uddin%' OR lower(d.name_en) LIKE '%amaresh chandra saha%' OR lower(d.name_en) LIKE '%sarwar jahan%' OR lower(d.name_en) LIKE '%helal mia%' OR lower(d.name_en) LIKE '%priyabrata%' OR lower(d.name_en) LIKE '%devendra nath sarkar%'));
