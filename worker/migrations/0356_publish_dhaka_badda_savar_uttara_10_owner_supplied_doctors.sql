-- 0356: publish 10 owner-supplied Dhaka doctors (Badda, Savar and Uttara).
-- Preserve supplied credentials, affiliations, chamber schedules and contact details.
-- BMDC and workplace IDs remain empty; no unsupported IDs or chamber details are inferred.
WITH supplied(id,bn,en,degrees,specialty,designation_bn,designation_en,institution,chamber,address,room_no,visiting_days,visiting_hours,phone,source,area) AS (
VALUES
('ibnsina-badda-ent-rokan-uddin-bhuiyan','ডা. মোহাম্মদ রোকন উদ্দিন ভূঁইয়া','Dr. Mohammad Rokan Uddin Bhuiyan','FCPS (ENT)','ENT & Head-Neck Surgery','কনসালটেন্ট','Consultant','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, বাড্ডা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','707 (Level-6)','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','সন্ধ্যা ৭:০০টা – রাত ৯:০০টা','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-ent-ahmed-tariq','সহযোগী অধ্যাপক ডা. আহমেদ তারিক','Assoc. Prof. Dr. Ahmed Tariq','FCPS (ENT)','ENT & Head-Neck Surgery','সহযোগী অধ্যাপক','Associate Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, বাড্ডা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','404 (Bhaban-2)','রবি, মঙ্গল ও বৃহস্পতিবার','সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-ent-kazi-shah-alam','অধ্যাপক ডা. কাজী শাহ আলম','Prof. Dr. Kazi Shah Alam','FCPS (ENT)','ENT & Head-Neck Surgery','অধ্যাপক','Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, বাড্ডা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','806 (8th Floor)','শনিবার – বুধবার','সন্ধ্যা ৭:০০টা – রাত ৯:০০টা','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-ent-golam-sarawar','অধ্যাপক ডা. মোঃ গোলাম সারওয়ার','Prof. Dr. Md. Golam Sarawar','FCPS (ENT)','ENT & Head-Neck Surgery','অধ্যাপক','Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, বাড্ডা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','410 (3rd Floor)','শনি, সোম ও বুধবার','সকাল ১০:৩০টা – দুপুর ২:০০টা','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-ent-nabila-mannan','সহযোগী অধ্যাপক ডা. নাবিলা মান্নান','Assoc. Prof. Dr. Nabila Mannan','FCPS (ENT)','ENT & Head-Neck Surgery','সহযোগী অধ্যাপক','Associate Professor','ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, বাড্ডা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','407 (Bhaban-2)','শনি, রবি, সোম, বুধ ও শুক্রবার','বিকাল ৫:০০টা – রাত ৮:৩০টা','+8809610009614','https://ibnsinatrust.com/view_departmentwiseDoctor.php?id=189','বাড্ডা'),
('ibnsina-badda-endo-akm-aminul-islam','অধ্যাপক ডা. এ. কে. এম. আমিনুল ইসলাম','Prof. Dr. AKM Aminul Islam','MD (Endocrinology & Metabolism)','Endocrinology, Diabetes & Thyroid','অধ্যাপক','Professor','স্যার সলিমুল্লাহ মেডিকেল কলেজ, ঢাকা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','','প্রতিদিন','সন্ধ্যা ৭:৩০টা – রাত ১১:০০টা','+8809610009614','https://www.findoutdoctor.com/2017/08/ibn-sina-diagnostic-badda-doctor-list.html','বাড্ডা'),
('ibnsina-badda-chest-muhammad-humayoun-kabir','সহযোগী অধ্যাপক ডা. মুহাম্মদ হুমায়ুন কবির','Assoc. Prof. Dr. Muhammad Humayoun Kabir','MD (Chest Medicine), CCD (BIRDEM)','Chest Diseases & Asthma','সহযোগী অধ্যাপক','Associate Professor','শহীদ মনসুর আলী মেডিকেল কলেজ ও হাসপাতাল, ঢাকা','Ibn Sina Diagnostic & Consultation Centre, Badda','Cha-72/1, Progoti Soroni, Uttar Badda, Dhaka-1212','','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','বিকাল ৩:০০টা – সন্ধ্যা ৭:০০টা','+8809610009614','https://www.findoutdoctor.com/2017/08/ibn-sina-diagnostic-badda-doctor-list.html','বাড্ডা'),
('popular-savar-ped-md-tofazzel-hossain-khan','অধ্যাপক ডা. মোঃ তোফাজ্জল হোসেন খান','Prof. Dr. Md. Tofazzel Hossain Khan','FCPS (Child), MD (Neonatal)','Pediatrics & Neonatology','অধ্যাপক','Professor','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, সাভার','Popular Diagnostic Centre Ltd., Savar','Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340','','শনি, সোম, বুধ ও শুক্রবার','শনি, সোম ও বুধ: বিকাল ৪:০০টা – সন্ধ্যা ৭:০০টা; শুক্র: বিকাল ৩:৩০টা – সন্ধ্যা ৭:০০টা','+8809666787808','https://sasthyaseba.com/hospitals/popular-diagnostic-centre-ltd-savar/doctors','সাভার'),
('popular-savar-neuro-md-towhidul-islam-chowdhury','সহযোগী অধ্যাপক ডা. মোঃ তৌহিদুল ইসলাম চৌধুরী','Assoc. Prof. Dr. Md. Towhidul Islam Chowdhury','DTCD, MD (Neurology)','Neuromedicine & Chest Diseases','সহযোগী অধ্যাপক','Associate Professor','ন্যাশনাল ইনস্টিটিউট অব নিউরোসায়েন্সেস ও হাসপাতাল','Popular Diagnostic Centre Ltd., Savar','Nargis Tower, House E/22, Talbagh, Savar, Dhaka-1340','','শনি, সোম, বুধ ও বৃহস্পতিবার','দুপুর ২:৩০টা – বিকাল ৫:০০টা','+8809666787808','https://www.medi-wing.com/doctor-chamber-details/popular-diagnostic-center-ltd-savar/dr-md-tauhidul-islam-chowdhury','সাভার'),
('uttara-ent-firoz-ahmed-khan','অধ্যাপক ডা. ফিরোজ আহমেদ খান','Prof. Dr. Firoz Ahmed Khan','FCPS (ENT)','ENT & Head-Neck Surgery','অধ্যাপক ও বিভাগীয় প্রধান','Professor & Head','উত্তরা আধুনিক মেডিকেল কলেজ ও হাসপাতাল','Uttara Crescent Diagnostic & Consultation Center','House 16, Rabindra Sarani, Sector 7, Uttara, Dhaka-1230','','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','বিকাল ৪:০০টা – সন্ধ্যা ৬:০০টা','+8809666710665','https://inhealthylife.com/uttara-adhunik-medical-college-doctor-list/','উত্তরা')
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
 phone,'verified',json_array(source),'2026-12-30T13:51:00.000Z',
 designation_bn,designation_en,designation_bn,institution,
 'owner-approved-publication','owner-approved-publication',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied;

-- Dr. Firoz Ahmed Khan has two independently supplied chamber listings.
UPDATE doctors
SET chamber_locations_json=json_array(
 json_object('facility_name','Uttara Crescent Diagnostic & Consultation Center','name','Uttara Crescent Diagnostic & Consultation Center','address','House 16, Rabindra Sarani, Sector 7, Uttara, Dhaka-1230','room_no','','visiting_days','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','visiting_hours','বিকাল ৪:০০টা – সন্ধ্যা ৬:০০টা','appointment_phone','+8809666710665','phone','+8809666710665'),
 json_object('facility_name','Labaid Diagnostic, Uttara (Unit-01)','name','Labaid Diagnostic, Uttara (Unit-01)','address','House 15, Road 12, Sector 6, Uttara, Dhaka-1230','room_no','','visiting_days','শনিবার – বৃহস্পতিবার (শুক্রবার বন্ধ)','visiting_hours','বিকাল ৫:০০টা – সন্ধ্যা ৬:৩০টা','appointment_phone','+8801766662606','phone','+8801766662606')
),
 appointment_phone_public='+8809666710665',
 source_refs_json=json_array('https://inhealthylife.com/uttara-adhunik-medical-college-doctor-list/'),
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='uttara-ent-firoz-ahmed-khan';

WITH supplied(id,bn,en,degrees,specialty,chamber,phone,area) AS (
VALUES
('ibnsina-badda-ent-rokan-uddin-bhuiyan','ডা. মোহাম্মদ রোকন উদ্দিন ভূঁইয়া','Dr. Mohammad Rokan Uddin Bhuiyan','FCPS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-ent-ahmed-tariq','সহযোগী অধ্যাপক ডা. আহমেদ তারিক','Assoc. Prof. Dr. Ahmed Tariq','FCPS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-ent-kazi-shah-alam','অধ্যাপক ডা. কাজী শাহ আলম','Prof. Dr. Kazi Shah Alam','FCPS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-ent-golam-sarawar','অধ্যাপক ডা. মোঃ গোলাম সারওয়ার','Prof. Dr. Md. Golam Sarawar','FCPS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-ent-nabila-mannan','সহযোগী অধ্যাপক ডা. নাবিলা মান্নান','Assoc. Prof. Dr. Nabila Mannan','FCPS (ENT)','ENT & Head-Neck Surgery','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-endo-akm-aminul-islam','অধ্যাপক ডা. এ. কে. এম. আমিনুল ইসলাম','Prof. Dr. AKM Aminul Islam','MD (Endocrinology & Metabolism)','Endocrinology, Diabetes & Thyroid','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('ibnsina-badda-chest-muhammad-humayoun-kabir','সহযোগী অধ্যাপক ডা. মুহাম্মদ হুমায়ুন কবির','Assoc. Prof. Dr. Muhammad Humayoun Kabir','MD (Chest Medicine), CCD (BIRDEM)','Chest Diseases & Asthma','Ibn Sina Diagnostic & Consultation Centre, Badda','+8809610009614','undefined'),
('popular-savar-ped-md-tofazzel-hossain-khan','অধ্যাপক ডা. মোঃ তোফাজ্জল হোসেন খান','Prof. Dr. Md. Tofazzel Hossain Khan','FCPS (Child), MD (Neonatal)','Pediatrics & Neonatology','Popular Diagnostic Centre Ltd., Savar','+8809666787808','undefined'),
('popular-savar-neuro-md-towhidul-islam-chowdhury','সহযোগী অধ্যাপক ডা. মোঃ তৌহিদুল ইসলাম চৌধুরী','Assoc. Prof. Dr. Md. Towhidul Islam Chowdhury','DTCD, MD (Neurology)','Neuromedicine & Chest Diseases','Popular Diagnostic Centre Ltd., Savar','+8809666787808','undefined'),
('uttara-ent-firoz-ahmed-khan','অধ্যাপক ডা. ফিরোজ আহমেদ খান','Prof. Dr. Firoz Ahmed Khan','FCPS (ENT)','ENT & Head-Neck Surgery','Uttara Crescent Diagnostic & Consultation Center','+8809666710665','undefined')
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

CREATE TEMP TABLE _doctor_0356_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0356_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-ent-rokan-uddin-bhuiyan','ibnsina-badda-ent-ahmed-tariq','ibnsina-badda-ent-kazi-shah-alam','ibnsina-badda-ent-golam-sarawar','ibnsina-badda-ent-nabila-mannan','ibnsina-badda-endo-akm-aminul-islam','ibnsina-badda-chest-muhammad-humayoun-kabir','popular-savar-ped-md-tofazzel-hossain-khan','popular-savar-neuro-md-towhidul-islam-chowdhury','uttara-ent-firoz-ahmed-khan'))=10
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN ('ibnsina-badda-ent-rokan-uddin-bhuiyan','ibnsina-badda-ent-ahmed-tariq','ibnsina-badda-ent-kazi-shah-alam','ibnsina-badda-ent-golam-sarawar','ibnsina-badda-ent-nabila-mannan','ibnsina-badda-endo-akm-aminul-islam','ibnsina-badda-chest-muhammad-humayoun-kabir','popular-savar-ped-md-tofazzel-hossain-khan','popular-savar-neuro-md-towhidul-islam-chowdhury','uttara-ent-firoz-ahmed-khan'))=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-ent-rokan-uddin-bhuiyan','ibnsina-badda-ent-ahmed-tariq','ibnsina-badda-ent-kazi-shah-alam','ibnsina-badda-ent-golam-sarawar','ibnsina-badda-ent-nabila-mannan','ibnsina-badda-endo-akm-aminul-islam','ibnsina-badda-chest-muhammad-humayoun-kabir','popular-savar-ped-md-tofazzel-hossain-khan','popular-savar-neuro-md-towhidul-islam-chowdhury','uttara-ent-firoz-ahmed-khan') AND verification_status='verified' AND designation_en IS NOT NULL AND trim(designation_en)<>'')=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-ent-rokan-uddin-bhuiyan','ibnsina-badda-ent-ahmed-tariq','ibnsina-badda-ent-kazi-shah-alam','ibnsina-badda-ent-golam-sarawar','ibnsina-badda-ent-nabila-mannan','ibnsina-badda-endo-akm-aminul-islam','ibnsina-badda-chest-muhammad-humayoun-kabir','popular-savar-ped-md-tofazzel-hossain-khan','popular-savar-neuro-md-towhidul-islam-chowdhury','uttara-ent-firoz-ahmed-khan') AND json_array_length(chamber_locations_json)>0)=10
 AND (SELECT json_array_length(chamber_locations_json) FROM doctors WHERE id='uttara-ent-firoz-ahmed-khan')=2
THEN 1 ELSE 0 END;
