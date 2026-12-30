-- 0355: publish 10 owner-supplied Dhaka doctors (Mirpur and Uttara).
-- Preserve supplied chamber addresses, rooms, schedules and contact numbers.
-- Empty BMDC/workplace IDs remain empty; no additional chamber is inferred.
WITH supplied(id,bn,en,degrees,specialty,designation_bn,designation_en,institution,chamber,address,room_no,visiting_days,visiting_hours,phone,source,area) AS (
VALUES
('ibnsina-mirpur-ent-shahjahan-kabir','অধ্যাপক ডা. মোঃ শাহজাহান কবির','Prof. Dr. Md. Shahjahan Kabir','FCPS (ENT), MS (ENT)','ENT & Head-Neck Surgery','অধ্যাপক ও বিভাগীয় প্রধান (প্রাক্তন)','Former Professor & Head','স্যার সলিমুল্লাহ মেডিকেল কলেজ ও মিটফোর্ড হাসপাতাল','Ibn Sina Diagnostic & Consultation Centre, Mirpur','House 11, Haji Road, Avenue 3, Rupnagar, Mirpur, Dhaka','510 (4th Floor)','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','সন্ধ্যা ৭:০০টা – রাত ৯:০০টা','+8809610009621','https://www.ibnsinatrust.com/Fuad_AL_Khateeb.php','মিরপুর'),
('ibnsina-mirpur-med-idris-ali','অধ্যাপক ডা. মোঃ ইদ্রিস আলী','Prof. Dr. Md. Idris Ali','FCPS (Medicine)','Internal Medicine','অধ্যাপক','Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, মিরপুর','Ibn Sina Diagnostic & Consultation Centre, Mirpur','House 11, Haji Road, Avenue 3, Rupnagar, Mirpur, Dhaka','510 (4th Floor)','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','বিকাল ৫:০০টা – সন্ধ্যা ৭:০০টা','+8809610009621','https://www.ibnsinatrust.com/Fuad_AL_Khateeb.php','মিরপুর'),
('ibnsina-mirpur-neuro-rashedul-islam','ডা. মোঃ রাশেদুল ইসলাম','Dr. Md. Rashedul Islam','MD (Neurology)','Neuromedicine','সহযোগী অধ্যাপক','Associate Professor','ন্যাশনাল ইনস্টিটিউট অব নিউরোসায়েন্সেস ও হাসপাতাল','Ibn Sina Diagnostic & Consultation Centre, Mirpur','House 11, Haji Road, Avenue 3, Rupnagar, Mirpur, Dhaka','516 (3rd Floor)','শনি, সোম ও বুধবার','বিকাল ৫:৩০টা – রাত ৯:০০টা','+8809610009621','https://www.ibnsinatrust.com/Fuad_AL_Khateeb.php','মিরপুর'),
('ibnsina-mirpur-cardio-kamrul-hasan-mallick','ডা. কামরুল হাসান মল্লিক','Dr. Kamrul Hasan Mallick','D-Card, MD (Cardiology)','Cardiology','সহকারী অধ্যাপক','Assistant Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','Ibn Sina Diagnostic & Consultation Centre, Mirpur','House 11, Haji Road, Avenue 3, Rupnagar, Mirpur, Dhaka','617 (5th Floor)','শনি, রবি, মঙ্গল, বুধ ও বৃহস্পতিবার','সন্ধ্যা ৬:০০টা – রাত ৯:০০টা','+8809610009621','https://www.ibnsinatrust.com/Fuad_AL_Khateeb.php','মিরপুর'),
('ibnsina-mirpur-ortho-asadur-rahman','ডা. মোঃ আসাদুর রহমান','Dr. Md. Asadur Rahman','MS (Orthopaedic Surgery)','Orthopedics & Spine Surgery','সহকারী অধ্যাপক','Assistant Professor','জাতীয় অর্থোপেডিক হাসপাতাল ও পুনর্বাসন প্রতিষ্ঠান (নিটোর)','Ibn Sina Diagnostic & Consultation Centre, Mirpur','House 11, Haji Road, Avenue 3, Rupnagar, Mirpur, Dhaka','412 (3rd Floor)','শনিবার – বুধবার','বিকাল ৪:০০টা – রাত ১০:০০টা','+8809610009621','https://www.ibnsinatrust.com/Fuad_AL_Khateeb.php','মিরপুর'),
('popular-uttara-ped-muhammad-tanvir-islam','ডা. মুহাম্মদ তানভীর ইসলাম','Dr. Muhammad Tanvir Islam','FCPS (Pediatrics), MD (Neonatology)','Pediatrics & Neonatology','সহযোগী অধ্যাপক','Associate Professor','বাংলাদেশ মেডিকেল বিশ্ববিদ্যালয় (বিএসএমএমইউ)','Popular Diagnostic Centre Ltd., Uttara (Unit-2)','House 25, Road 7, Sector 4, Uttara, Dhaka','401 (Building 2)','শনি, সোম ও বুধবার','সন্ধ্যা ৬:৩০টা – রাত ৯:৩০টা','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-uttara-med-mohammad-hyder-ali','অধ্যাপক ডা. মোহাম্মদ হায়দার আলী','Prof. Dr. Mohammad Hyder Ali','FCPS (Medicine), FACP (USA)','Internal Medicine','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, উত্তরা','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','House 21, Road 7, Sector 4, Uttara, Dhaka','','শনি, সোম ও বুধবার','বিকাল ৫:০০টা – রাত ৯:০০টা','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-uttara-gastro-golam-kibria','অধ্যাপক ডা. মোঃ গোলাম কিবরিয়া','Prof. Dr. Md. Golam Kibria','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Hepatology','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, উত্তরা','Popular Diagnostic Centre Ltd., Uttara (Garib-E-Nawaz)','House 57, Garib-E-Nawaz Avenue, Sector 13, Uttara, Dhaka','','রবি, মঙ্গল ও বৃহস্পতিবার','সন্ধ্যা ৬:০০টা – রাত ৯:০০টা','+8809666787823','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-mirpur-gyn-salma-rokeya','অধ্যাপক ডা. সালমা রোকেয়া','Prof. Dr. Salma Rokeya','FCPS (Obs & Gynae), MS (Obs & Gynae)','Gynecology & Obstetrics','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, মিরপুর','Popular Diagnostic Centre Ltd., Mirpur (Unit-1)','Plot 14, Block A, Main Road 1, Section 6, Mirpur, Dhaka','','শনি, সোম ও বুধবার','সন্ধ্যা ৬:০০টা – রাত ৯:০০টা','+8809666787807','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','মিরপুর'),
('popular-mirpur-neuro-afm-al-masum-khan','ডা. এ. এফ. এম. আল মাসুম খান','Dr. A. F. M. Al Masum Khan','MD (Neurology)','Neuromedicine','সহকারী অধ্যাপক','Assistant Professor','ন্যাশনাল ইনস্টিটিউট অব নিউরোসায়েন্সেস ও হাসপাতাল','Popular Diagnostic Centre Ltd., Mirpur (Unit-1)','Plot 14, Block A, Main Road 1, Section 6, Mirpur, Dhaka','','রবি, মঙ্গল ও বৃহস্পতিবার','বিকাল ৫:০০টা – রাত ৮:০০টা','+8809666787807','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','মিরপুর')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,created_by,updated_by,updated_at,data_version
)
SELECT id,bn,en,degrees,json_array(specialty),'[]',
 json_array(json_object(
   'facility_name',chamber,'name',chamber,'address',address,
   'room_no',room_no,'visiting_days',visiting_days,
   'visiting_hours',visiting_hours,'appointment_phone',phone,'phone',phone
 )),
 phone,'verified',json_array(source),'2026-12-30T13:48:00.000Z',
 designation_bn,designation_en,designation_bn,institution,
 'owner-approved-publication','owner-approved-publication',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

WITH supplied(id,bn,en,degrees,specialty,chamber,phone,area) AS (
VALUES
('ibnsina-mirpur-ent-shahjahan-kabir','অধ্যাপক ডা. মোঃ শাহজাহান কবির','Prof. Dr. Md. Shahjahan Kabir','FCPS (ENT), MS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Mirpur','+8809610009621','undefined'),
('ibnsina-mirpur-med-idris-ali','অধ্যাপক ডা. মোঃ ইদ্রিস আলী','Prof. Dr. Md. Idris Ali','FCPS (Medicine)','Internal Medicine','Ibn Sina Diagnostic & Consultation Centre, Mirpur','+8809610009621','undefined'),
('ibnsina-mirpur-neuro-rashedul-islam','ডা. মোঃ রাশেদুল ইসলাম','Dr. Md. Rashedul Islam','MD (Neurology)','Neuromedicine','Ibn Sina Diagnostic & Consultation Centre, Mirpur','+8809610009621','undefined'),
('ibnsina-mirpur-cardio-kamrul-hasan-mallick','ডা. কামরুল হাসান মল্লিক','Dr. Kamrul Hasan Mallick','D-Card, MD (Cardiology)','Cardiology','Ibn Sina Diagnostic & Consultation Centre, Mirpur','+8809610009621','undefined'),
('ibnsina-mirpur-ortho-asadur-rahman','ডা. মোঃ আসাদুর রহমান','Dr. Md. Asadur Rahman','MS (Orthopaedic Surgery)','Orthopedics & Spine Surgery','Ibn Sina Diagnostic & Consultation Centre, Mirpur','+8809610009621','undefined'),
('popular-uttara-ped-muhammad-tanvir-islam','ডা. মুহাম্মদ তানভীর ইসলাম','Dr. Muhammad Tanvir Islam','FCPS (Pediatrics), MD (Neonatology)','Pediatrics & Neonatology','Popular Diagnostic Centre Ltd., Uttara (Unit-2)','+8809666787805','undefined'),
('popular-uttara-med-mohammad-hyder-ali','অধ্যাপক ডা. মোহাম্মদ হায়দার আলী','Prof. Dr. Mohammad Hyder Ali','FCPS (Medicine), FACP (USA)','Internal Medicine','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','undefined'),
('popular-uttara-gastro-golam-kibria','অধ্যাপক ডা. মোঃ গোলাম কিবরিয়া','Prof. Dr. Md. Golam Kibria','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Hepatology','Popular Diagnostic Centre Ltd., Uttara (Garib-E-Nawaz)','+8809666787823','undefined'),
('popular-mirpur-gyn-salma-rokeya','অধ্যাপক ডা. সালমা রোকেয়া','Prof. Dr. Salma Rokeya','FCPS (Obs & Gynae), MS (Obs & Gynae)','Gynecology & Obstetrics','Popular Diagnostic Centre Ltd., Mirpur (Unit-1)','+8809666787807','undefined'),
('popular-mirpur-neuro-afm-al-masum-khan','ডা. এ. এফ. এম. আল মাসুম খান','Dr. A. F. M. Al Masum Khan','MD (Neurology)','Neuromedicine','Popular Diagnostic Centre Ltd., Mirpur (Unit-1)','+8809666787807','undefined')
)
INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
 searchable_text,updated_at
)
SELECT 'doctor',d.id,d.name_bn,d.name_en,'[]',json_array(d.name_en),'[]',
 lower(replace(replace(d.name_en,'.',''),'  ',' ')),'ঢাকা',s.area,
 json_extract(d.specialties_json,'$[0]'),
 trim(d.name_bn||' '||d.name_en||' '||d.degrees_en||' '||
 json_extract(d.specialties_json,'$[0]')||' '||d.institution||' '||
 COALESCE(json_extract(d.chamber_locations_json,'$[0].address'),'')),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d JOIN supplied s ON s.id=d.id;

CREATE TEMP TABLE _doctor_0355_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0355_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-mirpur-ent-shahjahan-kabir','ibnsina-mirpur-med-idris-ali','ibnsina-mirpur-neuro-rashedul-islam','ibnsina-mirpur-cardio-kamrul-hasan-mallick','ibnsina-mirpur-ortho-asadur-rahman','popular-uttara-ped-muhammad-tanvir-islam','popular-uttara-med-mohammad-hyder-ali','popular-uttara-gastro-golam-kibria','popular-mirpur-gyn-salma-rokeya','popular-mirpur-neuro-afm-al-masum-khan'))=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('ibnsina-mirpur-ent-shahjahan-kabir','ibnsina-mirpur-med-idris-ali','ibnsina-mirpur-neuro-rashedul-islam','ibnsina-mirpur-cardio-kamrul-hasan-mallick','ibnsina-mirpur-ortho-asadur-rahman','popular-uttara-ped-muhammad-tanvir-islam','popular-uttara-med-mohammad-hyder-ali','popular-uttara-gastro-golam-kibria','popular-mirpur-gyn-salma-rokeya','popular-mirpur-neuro-afm-al-masum-khan'))=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-mirpur-ent-shahjahan-kabir','ibnsina-mirpur-med-idris-ali','ibnsina-mirpur-neuro-rashedul-islam','ibnsina-mirpur-cardio-kamrul-hasan-mallick','ibnsina-mirpur-ortho-asadur-rahman','popular-uttara-ped-muhammad-tanvir-islam','popular-uttara-med-mohammad-hyder-ali','popular-uttara-gastro-golam-kibria','popular-mirpur-gyn-salma-rokeya','popular-mirpur-neuro-afm-al-masum-khan') AND verification_status='verified' AND designation_en IS NOT NULL AND trim(designation_en)<>'')=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-mirpur-ent-shahjahan-kabir','ibnsina-mirpur-med-idris-ali','ibnsina-mirpur-neuro-rashedul-islam','ibnsina-mirpur-cardio-kamrul-hasan-mallick','ibnsina-mirpur-ortho-asadur-rahman','popular-uttara-ped-muhammad-tanvir-islam','popular-uttara-med-mohammad-hyder-ali','popular-uttara-gastro-golam-kibria','popular-mirpur-gyn-salma-rokeya','popular-mirpur-neuro-afm-al-masum-khan') AND json_array_length(chamber_locations_json)>0)=10
THEN 1 ELSE 0 END;
