-- 0360: publish 10 owner-supplied Dhaka doctors directly as verified.
-- User explicitly approved direct publication; no additional verification gate.
WITH supplied(id,bn,en,degrees,specialty,designation_bn,designation_en,institution,source,chambers_json,area) AS (
VALUES
('dhk-malibagh-ent-ariful-islam','ডা. আরিফুল ইসলাম (আরিফ)','Dr. Ariful Islam (Arif)','FCPS (ENT)','ENT & Head-Neck Surgery','বিশেষজ্ঞ চিকিৎসক','Specialist','','https://www.doctorbangladesh.com/ibn-sina-diagnostic-malibagh-doctor-list-contact/','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","address":"House 479, DIT Road, Malibagh, Dhaka-1217","room_no":"614 (5th Floor, Building-1)","visiting_days":"শুক্রবার ও শনিবার","visiting_hours":"সন্ধ্যা ৭:৩০টা – রাত ৯:০০টা","appointment_phone":"+8809610009613","phone":"+8809610009613"}]','মালিবাগ'),
('dhk-malibagh-ent-khalid-mahmud','অধ্যাপক ডা. খালিদ মাহমুদ','Prof. Dr. Khalid Mahmud','FCPS (ENT)','ENT & Head-Neck Surgery','সহযোগী অধ্যাপক','Associate Professor','','https://www.doctorbangladesh.com/ibn-sina-diagnostic-malibagh-doctor-list-contact/','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","address":"House 479, DIT Road, Malibagh, Dhaka-1217","room_no":"202 (1st Floor, Building-2)","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"বিকাল ৪:০০টা – সন্ধ্যা ৬:০০টা","appointment_phone":"+8809610009613","phone":"+8809610009613"}]','মালিবাগ'),
('dhk-malibagh-gyn-dipi-barua','অধ্যাপক ডা. দিপী বড়ুয়া','Prof. Dr. Dipi Barua','FCPS (Obs & Gynae), MS (Obs & Gynae)','Gynecology & Obstetrics','অধ্যাপক','Professor','','https://www.doctorbangladesh.com/ibn-sina-diagnostic-malibagh-doctor-list-contact/','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","name":"Ibn Sina Diagnostic & Consultation Centre, Malibagh","address":"House 479, DIT Road, Malibagh, Dhaka-1217","room_no":"404 (Building-1)","visiting_days":"রবি – বৃহস্পতিবার (সকাল) ও শনি – বুধবার (বিকাল)","visiting_hours":"সকাল ১১:০০টা – দুপুর ১:০০টা এবং বিকাল ৫:০০টা – রাত ৯:০০টা","appointment_phone":"+8809610009613","phone":"+8809610009613"}]','মালিবাগ'),
('dhk-malibagh-med-fm-mofakkharul-islam','অধ্যাপক ডা. এফ. এম. মোফাখখারুল ইসলাম','Prof. Dr. F. M. Mofakkharul Islam','FCPS (Medicine)','Internal Medicine','অধ্যাপক ও বিভাগীয় প্রধান','Professor & Head','','https://www.doctorbangladesh.com/medinova-malibagh-doctor-list-contact/','[{"facility_name":"Medinova Medical Services Ltd., Malibagh","name":"Medinova Medical Services Ltd., Malibagh","address":"Gemcon Business Tower, 255 New Circular Road, Malibagh, Dhaka-1217","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"সকাল ৯:০০টা – দুপুর ২:০০টা","appointment_phone":"+8801790118855","phone":"+8801790118855"}]','মালিবাগ'),
('dhk-malibagh-hema-sadia-binte-momen','ডা. সাদিয়া বিনতে মোমেন','Dr. Sadia Binte Momen','MD (Hematology)','Hematology','বিশেষজ্ঞ চিকিৎসক','Specialist','বাংলাদেশ মেডিকেল বিশ্ববিদ্যালয় (বিএসএমএমইউ)','https://www.doctorbangladesh.com/medinova-malibagh-doctor-list-contact/','[{"facility_name":"Medinova Medical Services Ltd., Malibagh","name":"Medinova Medical Services Ltd., Malibagh","address":"Gemcon Business Tower, 255 New Circular Road, Malibagh, Dhaka-1217","room_no":"","visiting_days":"","visiting_hours":"","appointment_phone":"+8801790118855","phone":"+8801790118855"}]','মালিবাগ'),
('dhk-pallabi-plastic-tanmoy-prokash-ghosh','ডা. তন্ময় প্রকাশ ঘোষ','Dr. Tanmoy Prokash Ghosh','MS (Plastic Surgery)','Plastic & Reconstructive Surgery','সহকারী অধ্যাপক','Assistant Professor','ময়মনসিংহ মেডিকেল কলেজ ও হাসপাতাল','https://www.doctorbangladesh.com/al-helal-mirpur-doctor-list/','[{"facility_name":"Al-Helal Specialized Hospital Ltd., Mirpur","name":"Al-Helal Specialized Hospital Ltd., Mirpur","address":"150 Rokeya Sarani, Senpara Parbata, Mirpur-10, Dhaka-1216","room_no":"","visiting_days":"","visiting_hours":"","appointment_phone":"+8801678090800","phone":"+8801678090800"}]','পল্লবী'),
('dhk-pallabi-cts-samir-azam-sunny','ডা. সামির আজম (সানি)','Dr. Samir Azam (Sunny)','MS (Cardiovascular & Thoracic Surgery)','Cardiac Surgery','সহযোগী অধ্যাপক','Associate Professor','বাংলাদেশ মেডিকেল বিশ্ববিদ্যালয় (বিএসএমএমইউ)','https://www.doctorbangladesh.com/al-helal-mirpur-doctor-list/','[{"facility_name":"Al-Helal Specialized Hospital Ltd., Mirpur","name":"Al-Helal Specialized Hospital Ltd., Mirpur","address":"150 Rokeya Sarani, Senpara Parbata, Mirpur-10, Dhaka-1216","room_no":"","visiting_days":"","visiting_hours":"","appointment_phone":"+8801678090800","phone":"+8801678090800"}]','পল্লবী'),
('dhk-pallabi-endo-mahmudul-hossain','ডা. মাহমুদুল হোসেন','Dr. Mahmudul Hossain','DEM (BIRDEM)','Endocrinology & Diabetes','বিশেষজ্ঞ চিকিৎসক','Specialist','কুর্মিটোলা জেনারেল হাসপাতাল, ঢাকা','https://www.doctorbangladesh.com/islami-bank-hospital-mirpur-doctor-list-contact/','[{"facility_name":"Islami Bank Hospital & Cardiac Center, Mirpur","name":"Islami Bank Hospital & Cardiac Center, Mirpur","address":"Plot 31, Main Road 3, Block D, Section 11, Pallabi, Mirpur, Dhaka-1216","room_no":"","visiting_days":"শনিবার – বুধবার (বৃহস্পতি ও শুক্রবার বন্ধ)","visiting_hours":"সন্ধ্যা ৭:৩০টা – রাত ৯:৩০টা","appointment_phone":"+8801992346632","phone":"+8801992346632"}]','পল্লবী'),
('dhk-pallabi-med-kazi-sami-saleh-abdullah','ডা. কাজী সামি সালেহ আবদুল্লাহ','Dr. Kazi Sami Saleh Abdullah','FCPS (Medicine)','Internal Medicine','কনসালটেন্ট','Consultant','বাংলাদেশ স্পেশালাইজড হাসপাতাল','https://www.doctorbangladesh.com/islami-bank-hospital-mirpur-doctor-list-contact/','[{"facility_name":"Islami Bank Hospital & Cardiac Center, Mirpur","name":"Islami Bank Hospital & Cardiac Center, Mirpur","address":"Plot 31, Main Road 3, Block D, Section 11, Pallabi, Mirpur, Dhaka-1216","room_no":"","visiting_days":"শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)","visiting_hours":"সন্ধ্যা ৭:৩০টা – রাত ৯:০০টা","appointment_phone":"+8801992346632","phone":"+8801992346632"}]','পল্লবী'),
('dhk-pallabi-ped-nadia-nusrat','ডা. নাদিয়া নুসরাত','Dr. Nadia Nusrat','DCH, FCPS (Pediatrics)','Pediatrics','বিশেষজ্ঞ চিকিৎসক','Specialist','ডেল্টা মেডিকেল কলেজ ও হাসপাতাল','https://www.doctorbangladesh.com/islami-bank-hospital-mirpur-doctor-list-contact/','[{"facility_name":"Islami Bank Hospital & Cardiac Center, Mirpur","name":"Islami Bank Hospital & Cardiac Center, Mirpur","address":"Plot 31, Main Road 3, Block D, Section 11, Pallabi, Mirpur, Dhaka-1216","room_no":"","visiting_days":"শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)","visiting_hours":"বিকাল ৫:০০টা – সন্ধ্যা ৭:৩০টা","appointment_phone":"+8801992346632","phone":"+8801992346632"}]','পল্লবী')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,created_by,updated_by,updated_at,data_version
)
SELECT id,bn,en,degrees,json_array(specialty),'[]',json(chambers_json),
 json_extract(chambers_json,'$[0].appointment_phone'),'verified',json_array(source),
 '2026-12-31T02:22:00.000Z',designation_bn,designation_en,designation_bn,institution,
 'owner-approved-direct-publication','owner-approved-direct-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

WITH supplied(id,area) AS (VALUES
('dhk-malibagh-ent-ariful-islam','মালিবাগ'),
('dhk-malibagh-ent-khalid-mahmud','মালিবাগ'),
('dhk-malibagh-gyn-dipi-barua','মালিবাগ'),
('dhk-malibagh-med-fm-mofakkharul-islam','মালিবাগ'),
('dhk-malibagh-hema-sadia-binte-momen','মালিবাগ'),
('dhk-pallabi-plastic-tanmoy-prokash-ghosh','পল্লবী'),
('dhk-pallabi-cts-samir-azam-sunny','পল্লবী'),
('dhk-pallabi-endo-mahmudul-hossain','পল্লবী'),
('dhk-pallabi-med-kazi-sami-saleh-abdullah','পল্লবী'),
('dhk-pallabi-ped-nadia-nusrat','পল্লবী')
)
INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor',d.id,d.name_bn,d.name_en,'[]',json_array(d.name_en),'[]',
 lower(replace(replace(d.name_en,'.',''),'  ',' ')),'ঢাকা',s.area,
 json_extract(d.specialties_json,'$[0]'),
 trim(d.name_bn||' '||d.name_en||' '||d.degrees_en||' '||json_extract(d.specialties_json,'$[0]')||' '||d.institution||' '||COALESCE(json_extract(d.chamber_locations_json,'$[0].address'),'')),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d JOIN supplied s ON s.id=d.id;

CREATE TEMP TABLE _doctor_0360_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0360_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('dhk-malibagh-ent-ariful-islam','dhk-malibagh-ent-khalid-mahmud','dhk-malibagh-gyn-dipi-barua','dhk-malibagh-med-fm-mofakkharul-islam','dhk-malibagh-hema-sadia-binte-momen','dhk-pallabi-plastic-tanmoy-prokash-ghosh','dhk-pallabi-cts-samir-azam-sunny','dhk-pallabi-endo-mahmudul-hossain','dhk-pallabi-med-kazi-sami-saleh-abdullah','dhk-pallabi-ped-nadia-nusrat') AND verification_status='verified' AND json_array_length(chamber_locations_json)>0)=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('dhk-malibagh-ent-ariful-islam','dhk-malibagh-ent-khalid-mahmud','dhk-malibagh-gyn-dipi-barua','dhk-malibagh-med-fm-mofakkharul-islam','dhk-malibagh-hema-sadia-binte-momen','dhk-pallabi-plastic-tanmoy-prokash-ghosh','dhk-pallabi-cts-samir-azam-sunny','dhk-pallabi-endo-mahmudul-hossain','dhk-pallabi-med-kazi-sami-saleh-abdullah','dhk-pallabi-ped-nadia-nusrat'))=10
THEN 1 ELSE 0 END;
