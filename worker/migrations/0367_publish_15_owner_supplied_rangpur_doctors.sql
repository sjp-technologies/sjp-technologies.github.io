-- 0367: publish 15 owner-supplied Rangpur doctors and their chamber details.
-- The 27 existing Rangpur doctors were excluded from this batch by the owner.
-- BMDC registration is intentionally blank where not supplied; this does not block publication.
-- Public-directory information was supplied by the owner and is stored without invented source URLs.

WITH supplied(
 id,name_bn,name_en,degrees_en,specialty_bn,specialty_en,
 designation_bn,designation_en,institution,chambers_json,area,phone
) AS (VALUES
('rangpur-shakil-gafur','অধ্যাপক ডা. শাকিল গফুর','Prof. Dr. Shakil Gafur','MBBS, DTCD, MD (Cardiology)','হৃদরোগ, উচ্চ রক্তচাপ ও বক্ষব্যাধি বিশেষজ্ঞ','Cardiology, Hypertension & Chest Diseases','অধ্যাপক ও বিভাগীয় প্রধান (কার্ডিওলজি)','Professor & Head, Cardiology','অধ্যাপক ও বিভাগীয় প্রধান (কার্ডিওলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","address":"৭৭/১, জেল রোড, ধাপ, রংপুর-৫৪০০","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8809666787813","phone":"+8809666787813"}]','ধাপ, জেল রোড','+8809666787813'),
('rangpur-nawazes-farid','অধ্যাপক ডা. নওয়াজেস ফরিদ','Prof. Dr. Nawazes Farid','MBBS, D-CARD (NICVD), Fellow (WHO)','হৃদরোগ (কার্ডিওলজি) ও উচ্চ রক্তচাপ বিশেষজ্ঞ','Cardiology & Hypertension','প্রাক্তন অধ্যাপক (কার্ডিওলজি)','Former Professor, Cardiology','প্রাক্তন অধ্যাপক (কার্ডিওলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৯:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-naushad-ali','ডা. মো. নওশাদ আলী','Dr. Md. Naushad Ali','MBBS, FCPS (Medicine), MD (Gastroenterology)','পরিপাকতন্ত্র, লিভার ও মেডিসিন বিশেষজ্ঞ','Gastroenterology, Hepatology & Medicine','সহকারী অধ্যাপক (গ্যাস্ট্রোএন্টারোলজি)','Assistant Professor, Gastroenterology','সহকারী অধ্যাপক (গ্যাস্ট্রোএন্টারোলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, রোড # ১, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-noor-islam','অধ্যাপক ডা. নূর ইসলাম','Prof. Dr. Noor Islam','MBBS, FCPS (Medicine), MD (Gastroenterology), FACP','পরিপাকতন্ত্র ও লিভার রোগ (গ্যাস্ট্রোএন্টারোলজি) বিশেষজ্ঞ','Gastroenterology & Hepatology','অধ্যাপক (গ্যাস্ট্রোএন্টারোলজি ও লিভার বিভাগ)','Professor, Gastroenterology & Liver','অধ্যাপক (গ্যাস্ট্রোএন্টারোলজি ও লিভার বিভাগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","address":"৭৭/১, জেল রোড, ধাপ, রংপুর-৫৪০০","room_no":"","visiting_days":"প্রতিদিন","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০","appointment_phone":"+8809666787813","phone":"+8809666787813"}]','ধাপ, জেল রোড','+8809666787813'),
('rangpur-zia-hayder-bosunia','ডা. জিয়া হায়দার বসুনিয়া','Dr. Zia Hayder Bosunia','MBBS, FCPS (Medicine), MD (Hepatology), ERCP','লিভার রোগ (হেপাটোলজি) ও মেডিসিন বিশেষজ্ঞ','Hepatology & Medicine','বিশেষজ্ঞ চিকিৎসক (হেপাটোলজি)','Specialist, Hepatology','বিশেষজ্ঞ চিকিৎসক (হেপাটোলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","address":"৭৭/১, জেল রোড, ধাপ, রংপুর-৫৪০০","room_no":"","visiting_days":"শনিবার, রবিবার, সোমবার, বুধবার, বৃহস্পতিবার","visiting_hours":"সন্ধ্যা ৭:০০ - রাত ১০:০০ (মঙ্গলবার ও শুক্রবার বন্ধ)","appointment_phone":"+8809666787813","phone":"+8809666787813"}]','ধাপ, জেল রোড','+8809666787813'),
('rangpur-rezaul-karim-endo','ডা. মো. রেজাউল করিম','Dr. Md. Rezaul Karim','MBBS, MD (Endocrinology & Metabolism)','ডায়াবেটিস, থাইরয়েড ও হরমোন রোগ বিশেষজ্ঞ','Endocrinology & Metabolism','বিশেষজ্ঞ চিকিৎসক (এন্ডোক্রাইনোলজি বিভাগ)','Specialist, Endocrinology','বিশেষজ্ঞ চিকিৎসক (এন্ডোক্রাইনোলজি বিভাগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, রোড # ১, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-effat-zahan-abdullah-eva','ডা. এফাত জাহান আব্দুল্লাহ (ইভা)','Dr. Effat Zahan Abdullah (Eva)','MBBS, BCS (Health), MS (OBGYN), FICS (USA)','গাইনি, প্রসূতি ও বন্ধ্যাত্ব বিশেষজ্ঞ এবং সার্জন','Obstetrics, Gynaecology & Infertility Surgery','সহকারী অধ্যাপক (গাইনি ও অবস)','Assistant Professor, Obstetrics & Gynaecology','সহকারী অধ্যাপক (গাইনি ও অবস), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, রোড # ১, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-khodeza-khatun-toma','ডা. খোদেজা খাতুন তমা','Dr. Khodeza Khatun Toma','MBBS, DGO, FCPS (OBGYN)','গাইনি ও প্রসূতি রোগ বিশেষজ্ঞ','Obstetrics & Gynaecology','বিশেষজ্ঞ চিকিৎসক (গাইনি ও অবস)','Specialist, Obstetrics & Gynaecology','বিশেষজ্ঞ চিকিৎসক (গাইনি ও অবস), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, রোড # ১, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-sm-nurun-nabi','ডা. এস. এম. নুরুন্নবী','Dr. S. M. Nurun Nabi','MBBS, FCPS (Pediatrics), MD (Pediatrics)','শিশু ও নবজাতক রোগ বিশেষজ্ঞ','Paediatrics & Neonatology','কনসালটেন্ট (শিশু বিভাগ)','Consultant, Paediatrics','কনসালটেন্ট (শিশু বিভাগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৫:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-abdullahis-safi','মেজর ডা. মো. আব্দুল্লাহিস সাফি','Major Dr. Md. Abdullahis Safi','MBBS, MCPS, DLO, FCPS (ENT)','নাক-কান-গলা (ENT) বিশেষজ্ঞ ও হেড-নেক সার্জন','ENT & Head-Neck Surgery','সহকারী অধ্যাপক ও বিভাগীয় প্রধান (ইএনটি)','Assistant Professor & Head, ENT','সহকারী অধ্যাপক ও বিভাগীয় প্রধান (ইএনটি), আর্মি মেডিকেল কলেজ, রংপুর','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৫:০০ - সন্ধ্যা ৭:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-rezaul-alam-reza','সহযোগী অধ্যাপক ডা. মো. রেজাউল আলম (রেজা)','Assoc. Prof. Dr. Md. Rezaul Alam (Reza)','MBBS (DMC), BCS (Health), MD (Skin & VD)','চর্ম, এলার্জি ও যৌনরোগ বিশেষজ্ঞ','Dermatology, Allergy & Venereology','সহযোগী অধ্যাপক (চর্ম ও যৌনরোগ)','Associate Professor, Dermatology & Venereology','সহযোগী অধ্যাপক (চর্ম ও যৌনরোগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-syed-anisuzzaman-mithun','ডা. সৈয়দ আনিসুজ্জামান মিথুন','Dr. Syed Anisuzzaman Mithun','MBBS, MD (Nephrology)','কিডনি রোগ, ডায়ালাইসিস ও মেডিসিন বিশেষজ্ঞ','Nephrology, Dialysis & Medicine','বিশেষজ্ঞ চিকিৎসক (নেফ্রোলজি)','Specialist, Nephrology','বিশেষজ্ঞ চিকিৎসক (নেফ্রোলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099'),
('rangpur-narayan-chowdhury-nixon','ডা. নারায়ণ চৌধুরী (নিক্সন)','Dr. Narayan Chowdhury (Nixon)','MBBS, BCS (Health), MS (Urology)','ইউরোলজি (কিডনি, মূত্রনালী ও প্রোস্টেট) বিশেষজ্ঞ ও সার্জন','Urology & Urological Surgery','ইউরোলজিস্ট (ইউরোলজি বিভাগ)','Urologist, Urology Department','ইউরোলজিস্ট (ইউরোলজি বিভাগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"এশিয়া ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, রংপুর","name":"এশিয়া ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, রংপুর","address":"রংপুর কমপ্লেক্স, শহীদ মুখতার ইলাহী চত্বর, ধাপ, মেডিকেল মোড়, রংপুর","room_no":"","visiting_days":"রবিবার, সোমবার, বুধবার, বৃহস্পতিবার, শনিবার","visiting_hours":"বিকাল ৩:০০ - রাত ৯:০০ (মঙ্গলবার ও শুক্রবার বন্ধ)","appointment_phone":"সেন্টার হটলাইন","phone":"সেন্টার হটলাইন"}]','ধাপ, মেডিকেল মোড়','সেন্টার হটলাইন'),
('rangpur-jahan-afroza-khanam-lucky','ডা. জাহান আফরোজা খানম লাকি','Dr. Jahan Afroza Khanam Lucky','MBBS, M.Phil (Radiotherapy)','ক্যান্সার ও টিউমার বিশেষজ্ঞ (অনকোলজিস্ট)','Oncology & Tumour Diseases','সহকারী অধ্যাপক ও বিভাগীয় প্রধান (অনকোলজি)','Assistant Professor & Head, Oncology','সহকারী অধ্যাপক ও বিভাগীয় প্রধান (অনকোলজি), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","name":"পপুলার ডায়াগনস্টিক সেন্টার, রংপুর","address":"৭৭/১, জেল রোড, ধাপ, রংপুর-৫৪০০","room_no":"","visiting_days":"কল করে নিশ্চিত হতে হবে","visiting_hours":"বিকাল (কল করে নিশ্চিত হতে হবে)","appointment_phone":"+8809666787813","phone":"+8809666787813"}]','ধাপ, জেল রোড','+8809666787813'),
('rangpur-maria-akhtar-dalia','ডা. মারিয়া আক্তার ডালিয়া','Dr. Maria Akhtar Dalia','MBBS, FCPS (Eye)','চক্ষু রোগ বিশেষজ্ঞ ও ফ্যাকো সার্জন','Ophthalmology & Phaco Surgery','বিশেষজ্ঞ চিকিৎসক (চক্ষু বিভাগ)','Specialist, Ophthalmology','বিশেষজ্ঞ চিকিৎসক (চক্ষু বিভাগ), রংপুর মেডিকেল কলেজ ও হাসপাতাল','[{"facility_name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","name":"ল্যাবএইড ডায়াগনস্টিক, রংপুর","address":"হাউস # ৬৯, ধাপ, জেল রোড, রংপুর","room_no":"","visiting_days":"শনিবার–বৃহস্পতিবার","visiting_hours":"বিকাল ৪:০০ - রাত ৮:০০ (শুক্রবার বন্ধ)","appointment_phone":"+8801766663099","phone":"+8801766663099"}]','ধাপ, জেল রোড','+8801766663099')
)
INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialty,specialties_json,workplace_ids_json,
 chamber_locations_json,appointment_phone_public,verification_status,
 source_refs_json,last_verified_at,designation_bn,designation_en,designation,
 institution,geography_node_id,created_by,updated_by,updated_at,data_version
)
SELECT
 s.id,s.name_bn,s.name_en,s.degrees_en,s.specialty_bn,json_array(s.specialty_en),'[]',
 json(s.chambers_json),s.phone,'verified',
 json_array('Public Medical Directories (owner-supplied batch; 2027)'),
 '2027-01-01T00:00:00.000Z',
 s.designation_bn,s.designation_en,s.designation_bn,s.institution,
 (SELECT id FROM geography_nodes WHERE node_type='district' AND lower(name_en)='rangpur' LIMIT 1),
 'owner-approved-direct-publication','owner-approved-direct-publication',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied s;

WITH supplied(id,area) AS (VALUES
('rangpur-shakil-gafur','ধাপ, জেল রোড'),
('rangpur-nawazes-farid','ধাপ, জেল রোড'),
('rangpur-naushad-ali','ধাপ, জেল রোড'),
('rangpur-noor-islam','ধাপ, জেল রোড'),
('rangpur-zia-hayder-bosunia','ধাপ, জেল রোড'),
('rangpur-rezaul-karim-endo','ধাপ, জেল রোড'),
('rangpur-effat-zahan-abdullah-eva','ধাপ, জেল রোড'),
('rangpur-khodeza-khatun-toma','ধাপ, জেল রোড'),
('rangpur-sm-nurun-nabi','ধাপ, জেল রোড'),
('rangpur-abdullahis-safi','ধাপ, জেল রোড'),
('rangpur-rezaul-alam-reza','ধাপ, জেল রোড'),
('rangpur-syed-anisuzzaman-mithun','ধাপ, জেল রোড'),
('rangpur-narayan-chowdhury-nixon','ধাপ, মেডিকেল মোড়'),
('rangpur-jahan-afroza-khanam-lucky','ধাপ, জেল রোড'),
('rangpur-maria-akhtar-dalia','ধাপ, জেল রোড')
)
INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
 searchable_text,updated_at
)
SELECT
 'doctor',d.id,d.name_bn,d.name_en,'[]',json_array(d.name_en),'[]',
 lower(replace(replace(replace(d.name_en,'.',''),',',''),'  ',' ')),
 'Rangpur',s.area,json_extract(d.specialties_json,'$[0]'),
 trim(d.name_bn||' '||d.name_en||' '||COALESCE(d.degrees_en,'')||' '||
      COALESCE(d.specialty,'')||' '||COALESCE(json_extract(d.specialties_json,'$[0]'),'')||' '||
      COALESCE(d.designation_bn,'')||' '||COALESCE(d.designation_en,'')||' '||
      COALESCE(d.institution,'')||' '||
      COALESCE((SELECT group_concat(
        COALESCE(json_extract(j.value,'$.facility_name'),'')||' '||
        COALESCE(json_extract(j.value,'$.address'),'')||' '||
        COALESCE(json_extract(j.value,'$.visiting_days'),'')||' '||
        COALESCE(json_extract(j.value,'$.visiting_hours'),'')||' '||
        COALESCE(json_extract(j.value,'$.appointment_phone'),''),
        ' '
      ) FROM json_each(d.chamber_locations_json) j),'')
 ),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d JOIN supplied s ON s.id=d.id;

CREATE TEMP TABLE _doctor_0367_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0367_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN (
 'rangpur-shakil-gafur','rangpur-nawazes-farid','rangpur-naushad-ali',
 'rangpur-noor-islam','rangpur-zia-hayder-bosunia','rangpur-rezaul-karim-endo',
 'rangpur-effat-zahan-abdullah-eva','rangpur-khodeza-khatun-toma',
 'rangpur-sm-nurun-nabi','rangpur-abdullahis-safi','rangpur-rezaul-alam-reza',
 'rangpur-syed-anisuzzaman-mithun','rangpur-narayan-chowdhury-nixon',
 'rangpur-jahan-afroza-khanam-lucky','rangpur-maria-akhtar-dalia'
 ) AND verification_status='verified' AND json_array_length(chamber_locations_json)=1)=15
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN (
 'rangpur-shakil-gafur','rangpur-nawazes-farid','rangpur-naushad-ali',
 'rangpur-noor-islam','rangpur-zia-hayder-bosunia','rangpur-rezaul-karim-endo',
 'rangpur-effat-zahan-abdullah-eva','rangpur-khodeza-khatun-toma',
 'rangpur-sm-nurun-nabi','rangpur-abdullahis-safi','rangpur-rezaul-alam-reza',
 'rangpur-syed-anisuzzaman-mithun','rangpur-narayan-chowdhury-nixon',
 'rangpur-jahan-afroza-khanam-lucky','rangpur-maria-akhtar-dalia'
 ))=15
THEN 1 ELSE 0 END;
