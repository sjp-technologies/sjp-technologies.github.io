-- 0354: publish 10 additional owner-supplied Dhaka doctors.
-- Keep empty BMDC/workplace IDs empty; preserve owner-provided designation, degrees, workplace, chamber and source.
WITH supplied(id,bn,en,qualification,degrees,specialty,designation_bn,designation_en,institution,chamber,phone,source,area) AS (
VALUES
('popular-uttara-surg-leea-amin','ডা. লিয়া আমিন','Dr. Leea Amin','MBBS, FCPS (Surgery)','FCPS (Surgery)','General, Laparoscopic & Colorectal Surgery','সহযোগী অধ্যাপক','Associate Professor','ইস্টার্ন মেডিকেল কলেজ ও হাসপাতাল','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-uttara-onco-mohammad-asaduzzaman','ডা. মোহাম্মদ আসাদুজ্জামান','Dr. Mohammad Asaduzzaman','MBBS, MD (Medical Oncology)','MD (Medical Oncology)','Medical Oncology','মেডিকেল অনকোলজিস্ট','Medical Oncologist','জাতীয় ক্যান্সার গবেষণা ইনস্টিটিউট ও হাসপাতাল','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-uttara-cardio-ashok-kumar-dutta','অধ্যাপক ডা. অশোক কুমার দত্ত','Prof. Dr. Ashok Kumar Dutta','MBBS, FCPS (Medicine), MD (Cardiology), FACC (USA)','FCPS (Medicine), MD (Cardiology), FACC (USA)','Cardiology & Medicine','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, উত্তরা','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('popular-uttara-cardio-afm-shamsul-haque','ব্রিগেডিয়ার জেনারেল অধ্যাপক ডা. এ. এফ. এম. শামসুল হক','Brig. Gen. Prof. Dr. A. F. M. Shamsul Haque','MBBS, FCPS (Medicine), FCPS (Cardiology), MCPS (Medicine), FESC, FACC (USA), FRCP','FCPS (Medicine), FCPS (Cardiology), FRCP','Cardiology & Medicine','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, উত্তরা','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','https://www.doctorbangladesh.com/popular-diagnostic-uttara-doctor-list-contact/','উত্তরা'),
('enam-savar-onco-md-yeaqub-ali','অধ্যাপক ডা. মোঃ ইয়াকুব আলী','Prof. Dr. Md. Yeaqub Ali','MBBS, FCPS (Radiotherapy)','FCPS (Radiotherapy)','Oncology','অধ্যাপক','Professor','এনাম মেডিকেল কলেজ ও হাসপাতাল, সাভার','Enam Medical College & Hospital, Savar','+8801716358146','https://www.doctorbangladesh.com/enam-medical-college-hospital-doctor-list-contact/','সাভার'),
('enam-savar-cardio-solaiman-hossain','অধ্যাপক ডা. সোলায়মান হোসেন','Prof. Dr. Solaiman Hossain','MBBS, MD (Cardiology)','MD (Cardiology)','Cardiology','অধ্যাপক ও বিভাগীয় প্রধান','Professor & Head','এনাম মেডিকেল কলেজ ও হাসপাতাল, সাভার','Enam Medical College & Hospital, Savar','+8801716358146','https://emcbd.info/faculty?allDepartment','সাভার'),
('enam-savar-cardio-debasish-debnath','ডা. দেবাশীষ দেবনাথ','Dr. Debasish Debnath','MBBS, D-Card (BSMMU), CCD (BIRDEM)','D-Card (BSMMU), CCD (BIRDEM)','Cardiology','সহকারী অধ্যাপক','Assistant Professor','এনাম মেডিকেল কলেজ ও হাসপাতাল, সাভার','Enam Medical College & Hospital, Savar','+8801716358146','https://www.findoutdoctor.com/2017/04/enam-medical-college-hospital-savar_15.html','সাভার'),
('enam-savar-gastro-irin-parveen','অধ্যাপক ডা. আইরিন পারভীন','Prof. Dr. Irin Parveen','MBBS, FCPS (Medicine), MD (Gastroenterology)','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Hepatology','অধ্যাপক','Professor','এনাম মেডিকেল কলেজ ও হাসপাতাল, সাভার','Enam Medical College & Hospital, Savar','+8801716358146','https://docbd.org/doctors/dhaka/enam-medical-college-hospital-doctor-list-contact/','সাভার'),
('ibnsina-badda-ent-md-asraful-islam','সহযোগী অধ্যাপক ডা. মোঃ আশরাফুল ইসলাম','Assoc. Prof. Dr. Md. Asraful Islam','MBBS, BCS (Health), FCPS (ENT), MS (ENT)','FCPS (ENT), MS (ENT)','ENT & Head-Neck Surgery','সহযোগী অধ্যাপক','Associate Professor','কুর্মিটোলা জেনারেল হাসপাতাল, ঢাকা','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-ped-am-talukdar','অধ্যাপক ডা. এ. এম. তালুকদার','Prof. Dr. A. M. Talukdar','MBBS, DCH, FCPS (Paed)','DCH, FCPS (Paed)','Pediatrics','অধ্যাপক','Professor','এম. এইচ. শমরিতা মেডিকেল কলেজ ও হাসপাতাল, ঢাকা','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','https://www.ibnsinatrust.com/view_departmentwiseDoctor.php?id=180','বাড্ডা')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,created_by,updated_by,updated_at,data_version
)
SELECT id,bn,en,degrees,json_array(specialty),'[]',
 json_array(json_object('facility_name',chamber,'appointment_phone',phone)),
 phone,'verified',json_array(source),'2026-12-30T12:56:00.000Z',
 designation_bn,designation_en,designation_bn,institution,
 'owner-approved-publication','owner-approved-publication',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

WITH supplied(id,bn,en,degrees,specialty,chamber,phone,area) AS (
VALUES
('popular-uttara-surg-leea-amin','ডা. লিয়া আমিন','Dr. Leea Amin','FCPS (Surgery)','General, Laparoscopic & Colorectal Surgery','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','উত্তরা'),
('popular-uttara-onco-mohammad-asaduzzaman','ডা. মোহাম্মদ আসাদুজ্জামান','Dr. Mohammad Asaduzzaman','MD (Medical Oncology)','Medical Oncology','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','উত্তরা'),
('popular-uttara-cardio-ashok-kumar-dutta','অধ্যাপক ডা. অশোক কুমার দত্ত','Prof. Dr. Ashok Kumar Dutta','FCPS (Medicine), MD (Cardiology), FACC (USA)','Cardiology & Medicine','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','উত্তরা'),
('popular-uttara-cardio-afm-shamsul-haque','ব্রিগেডিয়ার জেনারেল অধ্যাপক ডা. এ. এফ. এম. শামসুল হক','Brig. Gen. Prof. Dr. A. F. M. Shamsul Haque','FCPS (Medicine), FCPS (Cardiology), FRCP','Cardiology & Medicine','Popular Diagnostic Centre Ltd., Uttara (Jasimuddin)','+8809666787805','উত্তরা'),
('enam-savar-onco-md-yeaqub-ali','অধ্যাপক ডা. মোঃ ইয়াকুব আলী','Prof. Dr. Md. Yeaqub Ali','FCPS (Radiotherapy)','Oncology','Enam Medical College & Hospital, Savar','+8801716358146','সাভার'),
('enam-savar-cardio-solaiman-hossain','অধ্যাপক ডা. সোলায়মান হোসেন','Prof. Dr. Solaiman Hossain','MD (Cardiology)','Cardiology','Enam Medical College & Hospital, Savar','+8801716358146','সাভার'),
('enam-savar-cardio-debasish-debnath','ডা. দেবাশীষ দেবনাথ','Dr. Debasish Debnath','D-Card (BSMMU), CCD (BIRDEM)','Cardiology','Enam Medical College & Hospital, Savar','+8801716358146','সাভার'),
('enam-savar-gastro-irin-parveen','অধ্যাপক ডা. আইরিন পারভীন','Prof. Dr. Irin Parveen','FCPS (Medicine), MD (Gastroenterology)','Gastroenterology & Hepatology','Enam Medical College & Hospital, Savar','+8801716358146','সাভার'),
('ibnsina-badda-ent-md-asraful-islam','সহযোগী অধ্যাপক ডা. মোঃ আশরাফুল ইসলাম','Assoc. Prof. Dr. Md. Asraful Islam','FCPS (ENT), MS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','বাড্ডা'),
('ibnsina-badda-ped-am-talukdar','অধ্যাপক ডা. এ. এম. তালুকদার','Prof. Dr. A. M. Talukdar','DCH, FCPS (Paed)','Pediatrics','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','বাড্ডা')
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

CREATE TEMP TABLE _doctor_0354_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0354_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman','popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque','enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain','enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen','ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar'))=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman','popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque','enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain','enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen','ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar'))=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman','popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque','enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain','enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen','ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar') AND designation_en IS NOT NULL AND trim(designation_en)<>'')=10
THEN 1 ELSE 0 END;
