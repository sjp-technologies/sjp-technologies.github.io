-- Publish Dr. Mohammad Rezaul Karim after cross-checking the CMC roster and Parkview's individual chamber profile.
INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,appointment_phone_public,verification_status,source_refs_json,created_by,updated_by,designation_bn,designation_en,bmdc_check_status,last_verified_at,geography_node_id)
VALUES
('cmc-medicine-mohammad-rezaul-karim','ডা. মোহাম্মদ রেজাউল করিম','Dr. Mohammad Rezaul Karim','MBBS, BCS (Health), MD (Internal Medicine)','MBBS, BCS (Health), MD (Internal Medicine)','["Medicine"]','["dghs-facility-10000756"]',
'[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"227","days":"Saturday, Monday and Thursday","hours":"4:00 PM–6:00 PM","appointment_phone":"+8809610-818888 (Parkview hotline)","source_url":"https://parkview.com.bd/profile/dr-mohammad-rezaul-karim/"}]',
'+8809610-818888','verified',
'[{"title":"CMC Department of Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/11","accessed_at":"2026-12-01"},{"title":"Parkview Hospital — official doctor profile and chamber schedule","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/profile/dr-mohammad-rezaul-karim/","accessed_at":"2026-12-01"}]',
'system-curation','system-curation','সহযোগী অধ্যাপক','Associate Professor','not_checked','2026-12-01T00:00:00Z','geo-ctg-area-panchlaish');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,geography_node_id)
VALUES
('doctor','cmc-medicine-mohammad-rezaul-karim','ডা. মোহাম্মদ রেজাউল করিম','Dr. Mohammad Rezaul Karim','["মোহাম্মদ রেজাউল করিম"]','["Mohammad Rezaul Karim"]','["mohammad rezaul karim","dr rezaul karim"]','মোহাম্মদ রেজাউল করিম dr mohammad rezaul karim medicine parkview panchlaish chattogram',
'Chattogram','Panchlaish','Medicine','ডা. মোহাম্মদ রেজাউল করিম Dr. Mohammad Rezaul Karim MBBS BCS Health MD Internal Medicine Associate Professor Medicine Parkview Hospital room 227 94/103 Katalganj Road Panchlaish Chattogram Saturday Monday Thursday 4pm 6pm +8809610818888','geo-ctg-area-panchlaish');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','publish_verified_doctor_with_chamber','doctor','cmc-medicine-mohammad-rezaul-karim',
'{"designation":"Associate Professor","specialty":"Medicine","chamber":"Parkview Hospital Limited","room":"227","days":"Saturday, Monday, Thursday","hours":"4:00 PM–6:00 PM","appointment_phone":"+8809610-818888","sources":["CMC official Medicine roster","Parkview official doctor profile"]}');
