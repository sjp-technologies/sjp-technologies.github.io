-- Popular Diagnostic Centre chamber enrichment: Chattogram + Rangpur.
-- Match existing doctor records by name first; insert only when no identity match exists.
-- Existing IDs and existing chamber entries are preserved. New doctor profiles stay pending_review.

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-romal-chowdhury','ডা. রোমাল চৌধুরী','Asst. Prof. Dr. Romal Chowdhury','["Chest Medicine"]','[]','pending_review',
'[{"title":"Asst. Prof Dr Romal Chowdhury — Popular Chattogram profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/chest-medicine/asst-prof-dr-romal-chowdhury/7335","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(replace(name_en,'.',''),'  ',' ')),'romal chowdhury')>0 OR instr(lower(name_bn),'রোমাল চৌধুরী')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-sumon-das','ডা. সুমন দাস','Dr. Sumon Das','[]','[]','pending_review',
'[{"title":"Chamber schedule supplied for MediSondhan curation","publisher":"User-provided information","source_url":"","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'sumon das')>0 OR instr(lower(name_bn),'সুমন দাস')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-shiba-prasad-nandy','ডা. শিবা প্রসাদ নন্দী (ইমন)','Dr. Shiba Prasad Nandy (Emon)','["Urology"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'shiba prasad nandy')>0 OR instr(lower(name_bn),'শিবা প্রসাদ নন্দী')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-anupam-barua','প্রফেসর ডা. অনুপম বড়ুয়া','Prof. Dr. Anupam Barua','["Hematology","Internal Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'anupam barua')>0 OR instr(lower(name_bn),'অনুপম বড়ুয়া')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-waliur-rahman','ডা. মো. ওয়ালিউর রহমান','Dr. Md. Waliur Rahman','["Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'waliur rahman')>0 OR instr(lower(name_bn),'ওয়ালিউর রহমান')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-sanaullah-shamim','ডা. মো. সানাউল্লাহ শামীম','Dr. Md. Sanaullah Shamim','["Neurosurgery"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'sanaullah shamim')>0 OR instr(lower(name_bn),'সানাউল্লাহ শামীম')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-syed-selim-sarwar','ডা. সৈয়দ সেলিম সারওয়ার','Dr. Syed Selim Sarwar','["Medicine"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'syed selim sarwar')>0 OR instr(lower(name_bn),'সেলিম সারওয়ার')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'chattogram-popular-rokun-uddin','ডা. মো. রোকন উদ্দিন','Dr. Md. Rokun Uddin','["Cardiology"]','[]','pending_review',
'[{"title":"Popular Diagnostic Center Chattogram doctor roster","publisher":"DoctorBD24","source_url":"https://doctorbd24.com/hospital/popular-diagnostic-center-chattogram/doctors","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'rokun uddin')>0 OR instr(lower(name_bn),'রোকন উদ্দিন')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-amaresh-chandra-saha','প্রফেসর ডা. অমরেশ চন্দ্র সাহা','Prof. Dr. Amaresh Chandra Saha','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Amaresh Chandra Saha — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/prof-dr-amaresh-chandra-saha-medicine/3626","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'amaresh chandra saha')>0 OR instr(lower(name_bn),'অমরেশ চন্দ্র সাহা')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-shah-sarwar-jahan','প্রফেসর ডা. শাহ মো. সারওয়ার জাহান','Prof. Dr. Shah Md. Sarwar Jahan','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Shah Md. Sarwar Jahan — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://old.populardiagnostic.com/our-doctor-profile/3627","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE (instr(lower(name_en),'shah md')>0 AND instr(lower(name_en),'sarwar jahan')>0) OR instr(lower(name_en),'sarwar jahan')>0 OR instr(lower(name_bn),'সারওয়ার জাহান')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-helal-mia','ডা. মো. হেলাল মিয়া','Asso. Prof. Dr. Helal Mia','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Asso. Prof. Dr. Helal Mia — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/asso-prof-dr-helal-mia-medicine/3653","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'helal mia')>0 OR instr(lower(name_bn),'হেলাল মিয়া')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-priyabrata-karmokar','ডা. প্রিয়ব্রত কর্মকার','Asst. Prof. Dr. Priyabrata Karmokar','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Popular Diagnostic Centre Rangpur Unit-1 doctor schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(name_en),'priyabrata')>0 OR instr(lower(name_bn),'প্রিয়ব্রত')>0);

INSERT INTO doctors (id,name_bn,name_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
SELECT 'rangpur-popular-devendra-nath-sarkar','প্রফেসর ডা. দেবেন্দ্র নাথ সরকার','Prof. Dr. Devendra Nath Sarkar','["Medicine"]','["dghs-facility-10001618"]','pending_review',
'[{"title":"Prof. Dr. Devendra Nath Sarkar — Rangpur chamber profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://old.populardiagnostic.com/our-doctor-profile/3652/Prof.-Dr.-Devendra-Nath-Sarkar","accessed_at":"2026-12-15"}]','system-curation','system-curation'
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE instr(lower(replace(name_en,'.','')),'devendra nath sarkar')>0 OR instr(lower(name_bn),'দেবেন্দ্র নাথ সরকার')>0);

-- Add Popular chamber to matched or newly inserted Chattogram doctors. Existing chambers are retained.
UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday; Sunday, Tuesday","hours":"Official schedule: Sat/Mon/Wed 5:30 PM–9:00 PM; Sun/Tue 8:00 PM–10:00 PM","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'romal chowdhury')>0 OR instr(lower(name_bn),'রোমাল চৌধুরী')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"8:00 PM–10:00 PM (user-provided; independent schedule confirmation pending)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'sumon das')>0 OR instr(lower(name_bn),'সুমন দাস')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'shiba prasad nandy')>0 OR instr(lower(name_bn),'শিবা প্রসাদ নন্দী')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"7:30 PM–8:30 PM (Thursday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'anupam barua')>0 OR instr(lower(name_bn),'অনুপম বড়ুয়া')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"8:00 PM–10:00 PM","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'waliur rahman')>0 OR instr(lower(name_bn),'ওয়ালিউর রহমান')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"2:00 PM–3:00 PM (Sunday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'sanaullah shamim')>0 OR instr(lower(name_bn),'সানাউল্লাহ শামীম')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'syed selim sarwar')>0 OR instr(lower(name_bn),'সেলিম সারওয়ার')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'chattogram')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Chattogram Branch","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Wednesday, Thursday","hours":"6:00 PM–10:00 PM (Tuesday ও Friday বন্ধ)","appointment_phone":"09666-787810"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787810'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'rokun uddin')>0 OR instr(lower(name_bn),'রোকন উদ্দিন')>0;

-- Rangpur Popular Unit-1 chambers.
UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'rangpur')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"প্রতিদিন","hours":"4:00 PM–9:00 PM","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'amaresh chandra saha')>0 OR instr(lower(name_bn),'অমরেশ চন্দ্র সাহা')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'rangpur')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday","hours":"4:00 PM–10:00 PM (Sat–Wed); Thursday 2:00 PM–5:00 PM; Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'sarwar jahan')>0 OR instr(lower(name_bn),'সারওয়ার জাহান')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'rangpur')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday","hours":"Saturday–Tuesday 4:00 PM–8:00 PM; Wednesday 5:00 PM–8:00 PM; Thursday 2:00 PM–5:00 PM; Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'helal mia')>0 OR instr(lower(name_bn),'হেলাল মিয়া')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'rangpur')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"2:30 PM–7:00 PM","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'priyabrata')>0 OR instr(lower(name_bn),'প্রিয়ব্রত')>0;

UPDATE doctors SET chamber_locations_json =
 CASE WHEN EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]')) WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'popular')>0 AND instr(lower(COALESCE(json_extract(value,'$.address'),'')),'rangpur')>0)
 THEN chamber_locations_json
 ELSE json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',json('{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch Unit-1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Monday, Tuesday, Wednesday, Thursday","hours":"11:30 AM–8:00 PM (Sunday); 11:30 AM–11:00 PM (Monday–Thursday); 11:30 AM–10:08 PM (Saturday); Friday বন্ধ","appointment_phone":"09666-787813"}')) END,
 appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'09666-787813'),
 updated_at='2026-12-15T23:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE instr(lower(name_en),'devendra nath sarkar')>0 OR instr(lower(name_bn),'দেবেন্দ্র নাথ সরকার')>0;

-- Ensure every newly created doctor is searchable.
INSERT OR IGNORE INTO search_index (entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
SELECT 'doctor',d.id,d.name_bn,d.name_en,'[]','[]','[]',
 lower(COALESCE(d.name_bn,'') || ' ' || COALESCE(d.name_en,'') || ' Popular Diagnostic ' || COALESCE(d.specialties_json,'')),
 CASE WHEN instr(d.id,'rangpur-')=1 THEN 'Rangpur' ELSE 'Chattogram' END,
 CASE WHEN instr(d.id,'rangpur-')=1 THEN 'Dhap' ELSE 'Panchlaish' END,
 COALESCE(d.specialties_json,''),
 COALESCE(d.name_bn,'') || ' ' || COALESCE(d.name_en,'') || ' Popular Diagnostic ' || COALESCE(d.chamber_locations_json,'')
FROM doctors d
WHERE instr(d.id,'chattogram-popular-')=1 OR instr(d.id,'rangpur-popular-')=1;

-- Refresh search text for all 13 matched names, including existing IDs.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre ' || COALESCE((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id),'')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre ' || COALESCE((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id),'')),
 updated_at='2026-12-15T23:00:00.000Z'
WHERE entity_type='doctor' AND EXISTS (SELECT 1 FROM doctors d WHERE d.id=search_index.entity_id AND (instr(lower(d.name_en),'romal chowdhury')>0 OR instr(lower(d.name_en),'sumon das')>0 OR instr(lower(d.name_en),'shiba prasad nandy')>0 OR instr(lower(d.name_en),'anupam barua')>0 OR instr(lower(d.name_en),'waliur rahman')>0 OR instr(lower(d.name_en),'sanaullah shamim')>0 OR instr(lower(d.name_en),'syed selim sarwar')>0 OR instr(lower(d.name_en),'rokun uddin')>0 OR instr(lower(d.name_en),'amaresh chandra saha')>0 OR instr(lower(d.name_en),'sarwar jahan')>0 OR instr(lower(d.name_en),'helal mia')>0 OR instr(lower(d.name_en),'priyabrata')>0 OR instr(lower(d.name_en),'devendra nath sarkar')>0));
