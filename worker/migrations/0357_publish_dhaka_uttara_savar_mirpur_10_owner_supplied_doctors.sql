-- 0357: publish 10 owner-supplied Dhaka doctors (Uttara, Savar and Mirpur).
-- Keep BMDC/workplace IDs empty as supplied; preserve all chamber schedules and contact numbers.
WITH supplied(id,bn,en,degrees,specialty,designation_bn,designation_en,institution,source,chambers_json,area) AS (
VALUES
('ibnsina-uttara-med-mn-alam','ডা. এম. এন. আলম','Dr. M. N. Alam','FCPS (Medicine)','Internal Medicine','কনসালটেন্ট','Consultant','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, উত্তরা','https://www.findoutdoctor.com/2017/08/ibn-sina-diagnostic-uttara-doctor-list.html','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","address":"House 52, Garib-E-Nawaz Avenue, Sector 13, Uttara, Dhaka-1230","room_no":"505 (4th Floor)","visiting_days":"শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)","visiting_hours":"সকাল ৮:৩০টা – দুপুর ১:০০টা","appointment_phone":"+8809610009612","phone":"+8809610009612"}]','উত্তরা'),
('ibnsina-uttara-med-nazmul-kabir','ডা. নাজমুল কবীর','Dr. Nazmul Kabir','MD (Internal Medicine)','Internal Medicine','কনসালটেন্ট','Consultant','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, উত্তরা','https://www.findoutdoctor.com/2017/08/ibn-sina-diagnostic-uttara-doctor-list.html','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","address":"House 52, Garib-E-Nawaz Avenue, Sector 13, Uttara, Dhaka-1230","room_no":"504 (4th Floor)","visiting_days":"শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)","visiting_hours":"বিকাল ৫:০০টা – রাত ৯:০০টা","appointment_phone":"+8809610009612","phone":"+8809610009612"}]','উত্তরা'),
('popular-savar-cardio-sanjib-chowdhury','ডা. সঞ্জীব চৌধুরী','Dr. Sanjib Chowdhury','MD (Cardiology)','Cardiology & Medicine','সহযোগী অধ্যাপক','Associate Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','https://www.doctorbangladesh.com/popular-diagnostic-savar-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Savar","name":"Popular Diagnostic Centre Ltd., Savar","address":"Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"বিকাল ৪:০০টা – সন্ধ্যা ৭:০০টা","appointment_phone":"+8809666787808","phone":"+8809666787808"}]','সাভার'),
('popular-savar-cardio-nupur-kar','ডা. নূপুর কর','Dr. Nupur Kar','D-Card, MD (Cardiology)','Cardiology & Medicine','সহকারী অধ্যাপক','Assistant Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','https://www.doctorbangladesh.com/popular-diagnostic-savar-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Savar","name":"Popular Diagnostic Centre Ltd., Savar","address":"Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340","room_no":"","visiting_days":"রবি, মঙ্গল ও বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০টা – সন্ধ্যা ৭:০০টা","appointment_phone":"+8809666787808","phone":"+8809666787808"}]','সাভার'),
('popular-savar-ped-mahmuda-begum','ডা. মাহমুদা বেগম','Dr. Mahmuda Begum','FCPS (Pediatrics)','Pediatrics','সহযোগী অধ্যাপক','Associate Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, সাভার','https://www.doctorbangladesh.com/popular-diagnostic-savar-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Savar","name":"Popular Diagnostic Centre Ltd., Savar","address":"Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"বিকাল ৫:০০টা – রাত ৮:০০টা","appointment_phone":"+8809666787808","phone":"+8809666787808"}]','সাভার'),
('popular-savar-gyn-farhana-yasmin','ডা. ফারহানা ইয়াসমিন','Dr. Farhana Yasmin','FCPS (Obs & Gynae)','Gynecology & Obstetrics','কনসালটেন্ট','Consultant','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, সাভার','https://www.doctorbangladesh.com/popular-diagnostic-savar-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Savar","name":"Popular Diagnostic Centre Ltd., Savar","address":"Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340","room_no":"","visiting_days":"রবি, মঙ্গল ও বৃহস্পতিবার","visiting_hours":"বিকাল ৪:৩০টা – সন্ধ্যা ৭:৩০টা","appointment_phone":"+8809666787808","phone":"+8809666787808"}]','সাভার'),
('popular-mirpur-med-zakir-hossain','অধ্যাপক ডা. মোঃ জাকির হোসেন','Prof. Dr. Md. Zakir Hossain','FCPS (Medicine), MD (Internal Medicine)','Internal Medicine','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, মিরপুর','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-1)","name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-1)","address":"Plot 14, Block A, Main Road 1, Section 6, Mirpur, Dhaka","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"সন্ধ্যা ৬:০০টা – রাত ৯:০০টা","appointment_phone":"+8809666787807","phone":"+8809666787807"}]','মিরপুর'),
('popular-mirpur-surg-shafiqul-islam','অধ্যাপক ডা. মোঃ শফিকুল ইসলাম','Prof. Dr. Md. Shafiqul Islam','FCPS (Surgery), MS (General Surgery)','General & Laparoscopic Surgery','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, মিরপুর','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-2)","name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-2)","address":"House 2, Block A, Section 10, Mirpur, Dhaka","room_no":"","visiting_days":"রবি, মঙ্গল ও বৃহস্পতিবার","visiting_hours":"বিকাল ৫:০০টা – রাত ৮:০০টা","appointment_phone":"+8809666787807","phone":"+8809666787807"}]','মিরপুর'),
('popular-mirpur-ortho-rezaul-karim','ডা. মোঃ রেজাউল করিম','Dr. Md. Rezaul Karim','MS (Orthopaedic Surgery)','Orthopedics & Trauma Surgery','সহযোগী অধ্যাপক','Associate Professor','জাতীয় অর্থোপেডিক হাসপাতাল ও পুনর্বাসন প্রতিষ্ঠান (নিটোর)','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','[{"facility_name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-1)","name":"Popular Diagnostic Centre Ltd., Mirpur (Unit-1)","address":"Plot 14, Block A, Main Road 1, Section 6, Mirpur, Dhaka","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"বিকাল ৫:৩০টা – রাত ৮:৩০টা","appointment_phone":"+8809666787807","phone":"+8809666787807"}]','মিরপুর'),
('ibnsina-uttara-gyn-tahmina-begum','অধ্যাপক ডা. তাহমিনা বেগম','Prof. Dr. Tahmina Begum','FCPS (Obs & Gynae), MS (Obs & Gynae)','Gynecology & Obstetrics','অধ্যাপক','Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, উত্তরা','https://www.findoutdoctor.com/2017/08/ibn-sina-diagnostic-uttara-doctor-list.html','[{"facility_name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","name":"Ibn Sina Diagnostic & Consultation Centre, Uttara","address":"House 52, Garib-E-Nawaz Avenue, Sector 13, Uttara, Dhaka-1230","room_no":"","visiting_days":"শনি, সোম ও বুধবার","visiting_hours":"সন্ধ্যা ৬:০০টা – রাত ৯:০০টা","appointment_phone":"+8809610009612","phone":"+8809610009612"},{"facility_name":"Popular Diagnostic Centre Ltd., Uttara (Garib-E-Nawaz)","name":"Popular Diagnostic Centre Ltd., Uttara (Garib-E-Nawaz)","address":"House 57, Garib-E-Nawaz Avenue, Sector 13, Uttara, Dhaka-1230","room_no":"","visiting_days":"রবি, মঙ্গল ও বৃহস্পতিবার","visiting_hours":"বিকাল ৫:০০টা – সন্ধ্যা ৭:৩০টা","appointment_phone":"+8809666787823","phone":"+8809666787823"}]','উত্তরা')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,created_by,updated_by,updated_at,data_version
)
SELECT id,bn,en,degrees,json_array(specialty),'[]',json(chambers_json),
 json_extract(chambers_json,'$[0].appointment_phone'),'verified',json_array(source),
 '2026-12-30T14:04:00.000Z',designation_bn,designation_en,designation_bn,institution,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

WITH supplied(id,area) AS (VALUES
('ibnsina-uttara-med-mn-alam','উত্তরা'),
('ibnsina-uttara-med-nazmul-kabir','উত্তরা'),
('popular-savar-cardio-sanjib-chowdhury','সাভার'),
('popular-savar-cardio-nupur-kar','সাভার'),
('popular-savar-ped-mahmuda-begum','সাভার'),
('popular-savar-gyn-farhana-yasmin','সাভার'),
('popular-mirpur-med-zakir-hossain','মিরপুর'),
('popular-mirpur-surg-shafiqul-islam','মিরপুর'),
('popular-mirpur-ortho-rezaul-karim','মিরপুর'),
('ibnsina-uttara-gyn-tahmina-begum','উত্তরা')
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

CREATE TEMP TABLE _doctor_0357_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0357_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-uttara-med-mn-alam','ibnsina-uttara-med-nazmul-kabir','popular-savar-cardio-sanjib-chowdhury','popular-savar-cardio-nupur-kar','popular-savar-ped-mahmuda-begum','popular-savar-gyn-farhana-yasmin','popular-mirpur-med-zakir-hossain','popular-mirpur-surg-shafiqul-islam','popular-mirpur-ortho-rezaul-karim','ibnsina-uttara-gyn-tahmina-begum'))=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('ibnsina-uttara-med-mn-alam','ibnsina-uttara-med-nazmul-kabir','popular-savar-cardio-sanjib-chowdhury','popular-savar-cardio-nupur-kar','popular-savar-ped-mahmuda-begum','popular-savar-gyn-farhana-yasmin','popular-mirpur-med-zakir-hossain','popular-mirpur-surg-shafiqul-islam','popular-mirpur-ortho-rezaul-karim','ibnsina-uttara-gyn-tahmina-begum'))=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-uttara-med-mn-alam','ibnsina-uttara-med-nazmul-kabir','popular-savar-cardio-sanjib-chowdhury','popular-savar-cardio-nupur-kar','popular-savar-ped-mahmuda-begum','popular-savar-gyn-farhana-yasmin','popular-mirpur-med-zakir-hossain','popular-mirpur-surg-shafiqul-islam','popular-mirpur-ortho-rezaul-karim','ibnsina-uttara-gyn-tahmina-begum') AND verification_status='verified' AND designation_en IS NOT NULL AND trim(designation_en)<>'')=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-uttara-med-mn-alam','ibnsina-uttara-med-nazmul-kabir','popular-savar-cardio-sanjib-chowdhury','popular-savar-cardio-nupur-kar','popular-savar-ped-mahmuda-begum','popular-savar-gyn-farhana-yasmin','popular-mirpur-med-zakir-hossain','popular-mirpur-surg-shafiqul-islam','popular-mirpur-ortho-rezaul-karim','ibnsina-uttara-gyn-tahmina-begum') AND json_array_length(chamber_locations_json)>0)=10
 AND (SELECT json_array_length(chamber_locations_json) FROM doctors WHERE id='ibnsina-uttara-gyn-tahmina-begum')=2
THEN 1 ELSE 0 END;
