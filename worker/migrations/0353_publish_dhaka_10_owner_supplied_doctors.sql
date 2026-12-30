-- 0353: publish the 10 owner-supplied Dhaka doctors (Badda, Mirpur, Nawabganj).
-- Owner-supplied values are preserved; blank BMDC/workplace IDs remain blank.
-- Idempotent inserts; no unsupported workplace IDs or chamber hours are inferred.
WITH supplied(id,bn,en,qualification,degrees,specialty,designation_bn,designation_en,institution,chamber,phone,source,area) AS (
VALUES
('ibnsina-badda-gastro-ashfaque-ahmed-siddique','সহযোগী অধ্যাপক ডা. আশফাক আহমেদ সিদ্দিকী','Assoc. Prof. Dr. Ashfaque Ahmed Siddique','MBBS (DMC), BCS (Health), MCPS (Medicine), MD (Gastroenterology)','MCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Medicine','সহযোগী অধ্যাপক','Associate Professor','শেখ রাসেল জাতীয় গ্যাস্ট্রোলিভার ইনস্টিটিউট ও হাসপাতাল','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','https://www.ibnsinatrust.com/view_departmentwiseDoctor.php?id=111','বাড্ডা'),
('ibnsina-badda-gastro-syedul-islam','সহযোগী অধ্যাপক ডা. সৈয়দুল ইসলাম','Assoc. Prof. Dr. Syedul Islam','MBBS, FCPS (Medicine), CCD (BIRDEM), MD (Gastroenterology)','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Medicine','সহযোগী অধ্যাপক','Associate Professor','বাংলাদেশ মেডিকেল বিশ্ববিদ্যালয় (বিএসএমএমইউ)','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','https://www.ibnsinatrust.com/view_departmentwiseDoctor.php?id=111','বাড্ডা'),
('ibnsina-badda-cardio-manzoor-mahmood','অধ্যাপক ডা. মনজুর মাহমুদ','Prof. Dr. Manzoor Mahmood','MBBS (DMC), D-Card (DU), MRCP (UK), MD (Cardiology), MSc (London)','MRCP (UK), MD (Cardiology)','Cardiology & Internal Medicine','অধ্যাপক','Professor','বাংলাদেশ মেডিকেল বিশ্ববিদ্যালয় (বিএসএমএমইউ)','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=113','বাড্ডা'),
('popular-badda-cardio-ashraf-ur-rahman-tomal','সহকারী অধ্যাপক ডা. আশরাফ উর রহমান তমাল','Asst. Prof. Dr. Ashraf Ur Rahman Tomal','MBBS (DMC), BCS (Health), MCPS (Medicine), FCPS (Medicine), MD (Cardiology)','FCPS (Medicine), MD (Cardiology)','Cardiology & Medicine','সহকারী অধ্যাপক','Assistant Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','Popular Diagnostic Centre Ltd., Badda','+8809666787809','https://www.populardiagnostic.com/doctors/cardiology','বাড্ডা'),
('popular-mirpur-cardio-mohammad-salahuddin','অধ্যাপক ডা. মোহাম্মদ সালাহউদ্দিন','Prof. Dr. Mohammad Salahuddin','MBBS (Dhaka), MD (Cardiology)','MD (Cardiology)','Cardiology','অধ্যাপক','Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','মিরপুর'),
('popular-mirpur-cardio-lima-asrin-sayami','সহকারী অধ্যাপক ডা. লিমা আসরিন সায়ামী','Asst. Prof. Dr. Lima Asrin Sayami','MBBS, FCPS (Cardiology), MRCP (UK)','FCPS (Cardiology), MRCP (UK)','Cardiology & Medicine','সহকারী অধ্যাপক','Assistant Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','মিরপুর'),
('popular-mirpur-cardio-nur-alam','সহযোগী অধ্যাপক ডা. নূর আলম','Assoc. Prof. Dr. Nur Alam','MBBS, MD (Cardiology), MESC (Italy)','MD (Cardiology)','Cardiology','সহযোগী অধ্যাপক','Associate Professor','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','https://www.doctorbangladesh.com/popular-diagnostic-mirpur-doctor-list-contact/','মিরপুর'),
('asha-nawabganj-surg-asm-hasanuzzaman','ডা. এ. এস. এম. হাসানুজ্জামান (শাহীন)','Dr. A. S. M. Hasanuzzaman (Shahin)','MBBS, FCPS, MS','FCPS, MS','General Surgery & Pediatrics','কনসালটেন্ট','Consultant','আশা ক্লিনিক অ্যান্ড ডায়াগনস্টিক সেন্টার, নবাবগঞ্জ','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','https://www.medicare24bd.com/h/5191/doctors','নবাবগঞ্জ'),
('asha-nawabganj-gyn-ashfeka-gini','ডা. আশফেকা গিনি','Dr. Ashfeka Gini','MBBS, FCPS (Obs & Gynae)','FCPS (Obs & Gynae)','Gynecology & Obstetrics','কনসালটেন্ট','Consultant','আশা ক্লিনিক অ্যান্ড ডায়াগনস্টিক সেন্টার, নবাবগঞ্জ','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','https://www.medicare24bd.com/h/5191/doctors','নবাবগঞ্জ'),
('asha-nawabganj-med-mohammad-kamrul-hasan','ডা. মোহাম্মদ কামরুল হাসান','Dr. Mohammad Kamrul Hasan','MBBS, FCPS (Medicine), CCD (BIRDEM)','FCPS (Medicine), CCD (BIRDEM)','Medicine & Diabetology','কনসালটেন্ট','Consultant','আশা ক্লিনিক অ্যান্ড ডায়াগনস্টিক সেন্টার, নবাবগঞ্জ','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','https://www.medicare24bd.com/h/5191/doctors','নবাবগঞ্জ')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,created_by,updated_by,updated_at,data_version
)
SELECT id,bn,en,degrees,json_array(specialty),'[]',
 json_array(json_object('facility_name',chamber,'appointment_phone',phone)),
 phone,'verified',json_array(source),'2026-12-30T12:58:00.000Z',
 designation_bn,designation_en,designation_bn,institution,
 'owner-approved-publication','owner-approved-publication',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

WITH supplied(id,bn,en,degrees,specialty,chamber,phone,area) AS (
VALUES
('ibnsina-badda-gastro-ashfaque-ahmed-siddique','সহযোগী অধ্যাপক ডা. আশফাক আহমেদ সিদ্দিকী','Assoc. Prof. Dr. Ashfaque Ahmed Siddique','MCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Medicine','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','বাড্ডা'),
('ibnsina-badda-gastro-syedul-islam','সহযোগী অধ্যাপক ডা. সৈয়দুল ইসলাম','Assoc. Prof. Dr. Syedul Islam','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Medicine','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','বাড্ডা'),
('ibnsina-badda-cardio-manzoor-mahmood','অধ্যাপক ডা. মনজুর মাহমুদ','Prof. Dr. Manzoor Mahmood','MRCP (UK), MD (Cardiology)','Cardiology & Internal Medicine','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','বাড্ডা'),
('popular-badda-cardio-ashraf-ur-rahman-tomal','সহকারী অধ্যাপক ডা. আশরাফ উর রহমান তমাল','Asst. Prof. Dr. Ashraf Ur Rahman Tomal','FCPS (Medicine), MD (Cardiology)','Cardiology & Medicine','Popular Diagnostic Centre Ltd., Badda','+8809666787809','বাড্ডা'),
('popular-mirpur-cardio-mohammad-salahuddin','অধ্যাপক ডা. মোহাম্মদ সালাহউদ্দিন','Prof. Dr. Mohammad Salahuddin','MD (Cardiology)','Cardiology','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','মিরপুর'),
('popular-mirpur-cardio-lima-asrin-sayami','সহকারী অধ্যাপক ডা. লিমা আসরিন সায়ামী','Asst. Prof. Dr. Lima Asrin Sayami','FCPS (Cardiology), MRCP (UK)','Cardiology & Medicine','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','মিরপুর'),
('popular-mirpur-cardio-nur-alam','সহযোগী অধ্যাপক ডা. নূর আলম','Assoc. Prof. Dr. Nur Alam','MD (Cardiology)','Cardiology','Popular Diagnostic Centre Ltd., Mirpur','+8809666787807','মিরপুর'),
('asha-nawabganj-surg-asm-hasanuzzaman','ডা. এ. এস. এম. হাসানুজ্জামান (শাহীন)','Dr. A. S. M. Hasanuzzaman (Shahin)','FCPS, MS','General Surgery & Pediatrics','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','নবাবগঞ্জ'),
('asha-nawabganj-gyn-ashfeka-gini','ডা. আশফেকা গিনি','Dr. Ashfeka Gini','FCPS (Obs & Gynae)','Gynecology & Obstetrics','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','নবাবগঞ্জ'),
('asha-nawabganj-med-mohammad-kamrul-hasan','ডা. মোহাম্মদ কামরুল হাসান','Dr. Mohammad Kamrul Hasan','FCPS (Medicine), CCD (BIRDEM)','Medicine & Diabetology','Asha Clinic & Diagnostic Centre, Nawabganj','+8801711435184','নবাবগঞ্জ')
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
 json_extract(d.specialties_json,'$[0]')||' '||d.institution),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d JOIN supplied s ON s.id=d.id;

CREATE TEMP TABLE _doctor_0353_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0353_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam','ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal','popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami','popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman','asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan'))=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam','ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal','popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami','popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman','asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan'))=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam','ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal','popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami','popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman','asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan') AND designation_en IS NOT NULL AND trim(designation_en)<>'')=10
THEN 1 ELSE 0 END;
