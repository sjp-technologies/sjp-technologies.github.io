-- 0348: owner-approved publication batch of 20 Dhaka doctor profiles.
-- Deployment routing updated to apply this migration to the configured Turso primary when D1 rejects writes.
-- Source dataset: medisondhan_dhaka_20_doctors.json (20 records).
-- Preserve existing doctor identities; do not overwrite an existing profile with the same Bengali name.
-- Publication status is owner-approved; no external source verification is asserted by this migration.

CREATE TEMP TABLE _dhaka_doctor_batch_guard (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _dhaka_doctor_batch_guard SELECT CASE WHEN 20=20 THEN 1 ELSE 0 END;

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-01','ডাঃ এম. এস. আলম (উৎস)',NULL,'MBBS (Dhaka), BCS (Health), FCPS (Medicine), FCPS (Gastroenterology), MACP (USA), CCD (BIRDEM)',json('["মেডিসিন, পরিপাকতন্ত্র, বাতব্যথা, হরমোন ও ডায়াবেটিস"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"ভবন-৭, রুম ৫০৫, বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি, সোম–বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; শুক্র: সকাল ১০টা – ১টা ও বিকাল ৪টা – রাত ১১টা (রবিবার বন্ধ)","hours":"","appointment_phone":"০১৮৭২-৭৭৭৭৭০, ০৯৬৬৬-৭৮৭৮০১"}]'),
 '০১৮৭২-৭৭৭৭৭০, ০৯৬৬৬-৭৮৭৮০১','verified','[]','মেডিসিন ও গ্যাস্ট্রোএন্টারোলজি বিভাগ, ঢাকা মেডিকেল কলেজ হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ এম. এস. আলম (উৎস)')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-02','অধ্যাপক ডাঃ এস. এম. জি. কিবরিয়া',NULL,'MBBS (DMC), MSc Surgery (UK), FRCS (England, Glasgow, Edinburgh, General)',json('["জেনারেল, ভাস্কুলার ও ল্যাপারোস্কপিক সার্জারি"]'),'[]',json('[{"facility_name":"লেক ভিউ পলিক্লিনিক","address":"বাড়ি ০৫, রোড ৭৯, গুলশান-২, ঢাকা-১২১২","days":"শনিবার – বৃহস্পতিবার: সকাল ৮টা – সন্ধ্যা ৬টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০১৭১১-৪০২৪৪৫"}]'),
 '০১৭১১-৪০২৪৪৫','verified','[]','কনসালটেন্ট সার্জন, ইউনাইটেড হাসপাতাল, গুলশান, ঢাকা',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ এস. এম. জি. কিবরিয়া')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-03','অধ্যাপক ডাঃ মুনিরা ফেরদৌসী',NULL,'MBBS, MPH, MS (Obs & Gynae), FACS (USA)',json('["প্রসূতি, স্ত্রীরোগ, ল্যাপারোস্কপিক সার্জারি ও বন্ধ্যাত্ব বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"উত্তরা ক্রিসেন্ট ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার","address":"বাড়ি ৪০, রবীন্দ্র সরণি, সেক্টর ৭, উত্তরা, ঢাকা-১২৩০","days":"শনি, সোম ও বুধবার: বিকাল ৪টা – রাত ১০টা","hours":"","appointment_phone":"০১৬৮৯-৬১৩৫১৮, ০৯৬৬৬-৭১০৬৬৫"}]'),
 '০১৬৮৯-৬১৩৫১৮, ০৯৬৬৬-৭১০৬৬৫','verified','[]','অধ্যাপক ও বিভাগীয় প্রধান, শহীদ সোহরাওয়ার্দী মেডিকেল কলেজ ও হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ মুনিরা ফেরদৌসী')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-04','ডাঃ তানজিমা পারভীন',NULL,'MBBS, D-CARD, FCPS (Cardiology)',json('["হৃদরোগ, উচ্চ রক্তচাপ ও বাতজ্বর বিশেষজ্ঞ (কার্ডিওলজি)"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার","address":"ইউনিট ০১, বাড়ি ১১, শান্তিনগর, মতিঝিল, ঢাকা-১২১৭","days":"শনি, সোম ও বুধবার: সন্ধ্যা ৬টা – রাত ৮টা","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০৩"}]'),
 '০৯৬৬৬-৭৮৭৮০৩','verified','[]','সহযোগী অধ্যাপক, কার্ডিওলজি বিভাগ, বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় (BSMMU)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ তানজিমা পারভীন')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-05','ডাঃ মো. জুবায়ের হোসেন',NULL,'MBBS (CMC), MD (BSMMU), FIPM (India)',json('["ব্যথা ব্যবস্থাপনা ও স্পাইন বিশেষজ্ঞ (Pain Medicine)"]'),'[]',json('[{"facility_name":"ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার","address":"বাড়ি ৩৫, ব্লক ই, রোড ১৭, বনানী, ঢাকা-১২১৩","days":"শনিবার – বৃহস্পতিবার: সকাল ১০টা – রাত ৯টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০১৮৩১-৪৯৪৯৪৯"}]'),
 '০১৮৩১-৪৯৪৯৪৯','verified','[]','কনসালটেন্ট ও প্রতিষ্ঠাতা, ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ মো. জুবায়ের হোসেন')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-06','ডাঃ জাহিদ হোসেন',NULL,'MBBS (Dhaka), FCPS (Physical Medicine)',json('["ব্যথা, বাতব্যথা, প্যারালাইসিস ও রিহ্যাবিলিটেশন মেডিসিন"]'),'[]',json('[{"facility_name":"ইবনে সিনা ডায়াগনস্টিক অ্যান্ড ইমেজিং সেন্টার","address":"বাড়ি ৪৮, রোড ৯/এ, ধানমন্ডি, ঢাকা-১২০৯","days":"শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০১৬৭১-০৮৬৬২০"}]'),
 '০১৬৭১-০৮৬৬২০','verified','[]','কনসালটেন্ট, ফিজিক্যাল মেডিসিন ও রিহ্যাবিলিটেশন, ইবনে সিনা, ধানমন্ডি',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ জাহিদ হোসেন')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-07','ডাঃ কাজী শাহনূর আলম',NULL,'MBBS, FCPS (Medicine), MD (Nephrology)',json('["মেডিসিন ও কিডনি রোগ বিশেষজ্ঞ (নেফ্রোলজি)"]'),'[]',json('[{"facility_name":"কমফোর্ট ডায়াগনস্টিক সেন্টার","address":"১৬৭/বি, গ্রিন রোড, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি, সোম, বুধ ও বৃহস্পতিবার: সন্ধ্যা ৭টা – রাত ১০টা","hours":"","appointment_phone":"০১৭৩১-৯৫৬০৩৩"}]'),
 '০১৭৩১-৯৫৬০৩৩','verified','[]','কনসালটেন্ট, মেডিসিন ও নেফ্রোলজি বিভাগ',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ কাজী শাহনূর আলম')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-08','ডাঃ আবু কামরান রাহুল',NULL,'MBBS, MCPS, MD (Internal Medicine)',json('["ইন্টারনাল মেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"ইবনে সিনা কনসালটেশন সেন্টার","address":"দয়াগঞ্জ নিউ রোড, ঢাকা","days":"রবি, মঙ্গল–বৃহস্পতি: সন্ধ্যা ৭টা – রাত ১১টা; শুক্র: সকাল ১০টা – রাত ৯টা","hours":"","appointment_phone":""}]'),
 NULL,'verified','[]','কনসালটেন্ট, মেডিসিন বিভাগ, বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় (BSMMU)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ আবু কামরান রাহুল')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-09','ডাঃ আবুল ফজল সোহাগ',NULL,'MBBS, MS (Orthopaedic Surgery)',json('["অর্থোপেডিক ও স্পাইন সার্জারি বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"প্রগতি সরণি চেম্বার","address":"বাড়ি চ-৭৩, ২ প্রগতি সরণি রোড, বাড্ডা, ঢাকা-১২১২","days":"","hours":"","appointment_phone":""}]'),
 NULL,'verified','[]','সহকারী অধ্যাপক (স্পাইন সার্জারি), জাতীয় অর্থোপেডিক হাসপাতাল ও পুনর্বাসন প্রতিষ্ঠান (নিটোর)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ আবুল ফজল সোহাগ')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-10','অধ্যাপক ডাঃ শাহীন রহমান চৌধুরী',NULL,'MBBS, MRCOG (UK), FCOG (UK)',json('["প্রসূতি ও স্ত্রীরোগ বিশেষজ্ঞ (গাইনি)"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"বাড়ি ১১, শান্তিনগর, মতিঝিল, ঢাকা-১২১৭","days":"শনি, সোম ও বুধবার: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০৩"}]'),
 '০৯৬৬৬-৭৮৭৮০৩','verified','[]','সিনিয়র কনসালটেন্ট, প্রসূতি ও স্ত্রীরোগ বিভাগ',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ শাহীন রহমান চৌধুরী')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-11','অধ্যাপক ডাঃ এম. নজরুল ইসলাম',NULL,'MBBS, FCPS (Medicine), MD (Internal Medicine), Rheumatology Fellowship (Australia)',json('["রিউমাটোলজি (বাতব্যথা) ও মেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"আনোয়ার খান মডার্ন মেডিকেল কলেজ হাসপাতাল","address":"বাড়ি ১৭, রোড ০৮, ধানমন্ডি, ঢাকা-১২০৫","days":"শনিবার – বৃহস্পতিবার: বিকাল ৫টা – রাত ৯টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০১৯১২-৪৭৫০০৯"}]'),
 '০১৯১২-৪৭৫০০৯','verified','[]','প্রাক্তন চেয়ারম্যান ও অধ্যাপক, রিউমাটোলজি বিভাগ, বিএসএমএমইউ (BSMMU)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ এম. নজরুল ইসলাম')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-12','অধ্যাপক ডাঃ এ. এ. শাফি মজুমদার',NULL,'MBBS, D-CARD, MD (Cardiology), FACC, FSGC, FRCP',json('["হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি)"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি–বৃহস্পতি: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা (রবিবার রাত ৮টা পর্যন্ত; শুক্রবার বন্ধ)","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০১"}]'),
 '০৯৬৬৬-৭৮৭৮০১','verified','[]','প্রাক্তন পরিচালক ও অধ্যাপক, জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল (NICVD)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ এ. এ. শাফি মজুমদার')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-13','অধ্যাপক ডাঃ কিউ. তারিকুল ইসলাম',NULL,'MBBS, FCPS (Medicine), FACP (USA), FRCP (Glasg, UK, Edin), MACP (USA)',json('["মেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি–বৃহস্পতি: বিকাল ৫টা – সন্ধ্যা ৭টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০১"}]'),
 '০৯৬৬৬-৭৮৭৮০১','verified','[]','প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান, মেডিসিন বিভাগ, ঢাকা মেডিকেল কলেজ ও হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ কিউ. তারিকুল ইসলাম')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-14','অধ্যাপক ডাঃ খান আবুল কালাম আজাদ',NULL,'MBBS (DMC), FCPS (Medicine), MD (Internal Medicine), FACP (USA)',json('["মেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫","days":"রবি, সোম, বুধ ও বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; মঙ্গল: সকাল ১১টা – সন্ধ্যা ৬টা; শনি: বিকাল ৪টা – রাত ১১টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০১"}]'),
 '০৯৬৬৬-৭৮৭৮০১','verified','[]','প্রাক্তন অধ্যক্ষ, অধ্যাপক ও বিভাগীয় প্রধান, মেডিসিন বিভাগ, ঢাকা মেডিকেল কলেজ ও হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ খান আবুল কালাম আজাদ')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-15','অধ্যাপক ডাঃ আনিসুল হক',NULL,'MBBS, PhD, FCPS (Medicine), FRCP (Edin)',json('["নিউরোলজি ও নিউরোমেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"পপুলার ডায়াগনস্টিক সেন্টার লিঃ","address":"বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫","days":"শনিবার – বৃহস্পতিবার: বিকাল ৩টা – রাত ৯টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"০৯৬৬৬-৭৮৭৮০১"}]'),
 '০৯৬৬৬-৭৮৭৮০১','verified','[]','প্রাক্তন চেয়ারম্যান ও অধ্যাপক, নিউরোলজি বিভাগ, বিএসএমএমইউ (BSMMU)',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ আনিসুল হক')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-16','ডাঃ লুৎফর রহমান',NULL,'MBBS (DMC), MS (CTS)',json('["কার্ডিয়াক সার্জন (হৃদরোগ সার্জারি বিশেষজ্ঞ)"]'),'[]',json('[{"facility_name":"ল্যাবএইড স্পেশালাইজড হাসপাতাল","address":"বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫","days":"শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"১০৬০৬, ০৯৬৬৬-৭১০৬০৬"}]'),
 '১০৬০৬, ০৯৬৬৬-৭১০৬০৬','verified','[]','চিফ কার্ডিয়াক সার্জন, ল্যাবএইড কার্ডিয়াক হাসপাতাল, ধানমন্ডি',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('ডাঃ লুৎফর রহমান')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-17','অধ্যাপক ডাঃ এ. পি. এম. সোহরাবুজ্জামান',NULL,'MBBS, MD (Cardiology), FCPS (Medicine)',json('["হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি)"]'),'[]',json('[{"facility_name":"ল্যাবএইড কার্ডিয়াক হাসপাতাল","address":"বাড়ি ০১ ও ০৩, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি–বুধ: সকাল ৯টা – দুপুর ১টা এবং বিকাল ৩টা – রাত ১০টা (বৃহস্পতি ও শুক্রবার বন্ধ)","hours":"","appointment_phone":"১০৬০৬, ০৯৬৬৬-৭১০৬০৬"}]'),
 '১০৬০৬, ০৯৬৬৬-৭১০৬০৬','verified','[]','সিনিয়র কনসালটেন্ট কার্ডিওলজিস্ট ও পরিচালক (ক্যাথ ল্যাব), ল্যাবএইড কার্ডিয়াক হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ এ. পি. এম. সোহরাবুজ্জামান')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-18','অধ্যাপক ডাঃ বরণ চক্রবর্তী',NULL,'MBBS (Dhaka), MCPS (Medicine), FCPS (Medicine), FACC (USA), FRCP (UK)',json('["হৃদরোগ ও মেডিসিন বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"ল্যাবএইড স্পেশালাইজড হাসপাতাল","address":"বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫","days":"শনিবার – বৃহস্পতিবার: সকাল ১১টা – দুপুর ১টা এবং বিকাল ৪টা – রাত ১১টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"১০৬০৬, ০৯৬৬৬-৭১০৬০৬"}]'),
 '১০৬০৬, ০৯৬৬৬-৭১০৬০৬','verified','[]','অধ্যাপক ও সিনিয়র কনসালটেন্ট, কার্ডিওলজি বিভাগ, ল্যাবএইড কার্ডিয়াক হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ বরণ চক্রবর্তী')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-19','অধ্যাপক ডাঃ এম. খাদেমুল ইসলাম',NULL,'MBBS, FCPS (Surgery), Dip.Med (UK), FRCS (Glasgow), FICS, FACS',json('["জেনারেল ও ল্যাপারোস্কপিক সার্জারি বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"ল্যাবএইড স্পেশালাইজড হাসপাতাল","address":"বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫","days":"শনিবার – বৃহস্পতিবার: সকাল ১০টা – সন্ধ্যা ৬টা (শুক্রবার বন্ধ)","hours":"","appointment_phone":"১০৬০৬, ০৯৬৬৬-৭১০৬০৬"}]'),
 '১০৬০৬, ০৯৬৬৬-৭১০৬০৬','verified','[]','প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান, সার্জারি বিভাগ, স্যার সলিমুল্লাহ মেডিকেল কলেজ',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ এম. খাদেমুল ইসলাম')));

INSERT OR IGNORE INTO doctors (
 id,name_bn,name_en,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 appointment_phone_public,verification_status,source_refs_json,designation_bn,institution,
 created_by,updated_by,updated_at,data_version
)
SELECT 'dhaka-doctor-batch-20261229-20','অধ্যাপক ডাঃ মো. জাহাঙ্গীর কবির',NULL,'MBBS, FCPS (Surgery), FRCS (Glasgow)',json('["ইউরোলজি, অ্যান্ড্রোলজি ও ইউরো-অনকোলজি বিশেষজ্ঞ"]'),'[]',json('[{"facility_name":"ল্যাবএইড স্পেশালাইজড হাসপাতাল","address":"বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫","days":"শনি, সোম ও বুধ: সকাল ১০:৩০টা – দুপুর ২টা; রবি ও মঙ্গল: বিকাল ৫টা – রাত ৮টা (বৃহস্পতি ও শুক্রবার বন্ধ)","hours":"","appointment_phone":"০১৮১৫-২০২৫০৩, ১০৬০৬"}]'),
 '০১৮১৫-২০২৫০৩, ১০৬০৬','verified','[]','চিফ কনসালটেন্ট ও বিভাগীয় প্রধান, ইউরোলজি বিভাগ, ল্যাবএইড স্পেশালাইজড হাসপাতাল',NULL,
 'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE lower(trim(name_bn))=lower(trim('অধ্যাপক ডাঃ মো. জাহাঙ্গীর কবির')));

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-01',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ এম এস আলম উৎস mbbs dhaka bcs health fcps medicine fcps gastroenterology macp usa ccd birdem মেডিসিন পরিপাকতন্ত্র বাতব্যথা হরমোন ও ডায়াবেটিস মেডিসিন ও গ্যাস্ট্রোএন্টারোলজি বিভাগ ঢাকা মেডিকেল কলেজ হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ ভবন-৭ রুম ৫০৫ বাড়ি ১৬ রোড ২ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি সোম–বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; শুক্র: সকাল ১০টা – ১টা ও বিকাল ৪টা – রাত ১১টা রবিবার বন্ধ ০১৮৭২-৭৭৭৭৭০ ০৯৬৬৬-৭৮৭৮০১','ঢাকা','ধানমন্ডি','মেডিসিন, পরিপাকতন্ত্র, বাতব্যথা, হরমোন ও ডায়াবেটিস','ডাঃ এম. এস. আলম (উৎস) MBBS (Dhaka), BCS (Health), FCPS (Medicine), FCPS (Gastroenterology), MACP (USA), CCD (BIRDEM) মেডিসিন, পরিপাকতন্ত্র, বাতব্যথা, হরমোন ও ডায়াবেটিস মেডিসিন ও গ্যাস্ট্রোএন্টারোলজি বিভাগ, ঢাকা মেডিকেল কলেজ হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ ভবন-৭, রুম ৫০৫, বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি, সোম–বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; শুক্র: সকাল ১০টা – ১টা ও বিকাল ৪টা – রাত ১১টা (রবিবার বন্ধ) ০১৮৭২-৭৭৭৭৭০, ০৯৬৬৬-৭৮৭৮০১',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-01';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-02',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ এস এম জি কিবরিয়া mbbs dmc msc surgery uk frcs england glasgow edinburgh general জেনারেল ভাস্কুলার ও ল্যাপারোস্কপিক সার্জারি কনসালটেন্ট সার্জন ইউনাইটেড হাসপাতাল গুলশান ঢাকা লেক ভিউ পলিক্লিনিক বাড়ি ০৫ রোড ৭৯ গুলশান-২ ঢাকা-১২১২ গুলশান শনিবার – বৃহস্পতিবার: সকাল ৮টা – সন্ধ্যা ৬টা শুক্রবার বন্ধ ০১৭১১-৪০২৪৪৫','ঢাকা','গুলশান','জেনারেল, ভাস্কুলার ও ল্যাপারোস্কপিক সার্জারি','অধ্যাপক ডাঃ এস. এম. জি. কিবরিয়া MBBS (DMC), MSc Surgery (UK), FRCS (England, Glasgow, Edinburgh, General) জেনারেল, ভাস্কুলার ও ল্যাপারোস্কপিক সার্জারি কনসালটেন্ট সার্জন, ইউনাইটেড হাসপাতাল, গুলশান, ঢাকা লেক ভিউ পলিক্লিনিক বাড়ি ০৫, রোড ৭৯, গুলশান-২, ঢাকা-১২১২ গুলশান শনিবার – বৃহস্পতিবার: সকাল ৮টা – সন্ধ্যা ৬টা (শুক্রবার বন্ধ) ০১৭১১-৪০২৪৪৫',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-02';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-03',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ মুনিরা ফেরদৌসী mbbs mph ms obs & gynae facs usa প্রসূতি স্ত্রীরোগ ল্যাপারোস্কপিক সার্জারি ও বন্ধ্যাত্ব বিশেষজ্ঞ অধ্যাপক ও বিভাগীয় প্রধান শহীদ সোহরাওয়ার্দী মেডিকেল কলেজ ও হাসপাতাল উত্তরা ক্রিসেন্ট ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার বাড়ি ৪০ রবীন্দ্র সরণি সেক্টর ৭ উত্তরা ঢাকা-১২৩০ উত্তরা শনি সোম ও বুধবার: বিকাল ৪টা – রাত ১০টা ০১৬৮৯-৬১৩৫১৮ ০৯৬৬৬-৭১০৬৬৫','ঢাকা','উত্তরা','প্রসূতি, স্ত্রীরোগ, ল্যাপারোস্কপিক সার্জারি ও বন্ধ্যাত্ব বিশেষজ্ঞ','অধ্যাপক ডাঃ মুনিরা ফেরদৌসী MBBS, MPH, MS (Obs & Gynae), FACS (USA) প্রসূতি, স্ত্রীরোগ, ল্যাপারোস্কপিক সার্জারি ও বন্ধ্যাত্ব বিশেষজ্ঞ অধ্যাপক ও বিভাগীয় প্রধান, শহীদ সোহরাওয়ার্দী মেডিকেল কলেজ ও হাসপাতাল উত্তরা ক্রিসেন্ট ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার বাড়ি ৪০, রবীন্দ্র সরণি, সেক্টর ৭, উত্তরা, ঢাকা-১২৩০ উত্তরা শনি, সোম ও বুধবার: বিকাল ৪টা – রাত ১০টা ০১৬৮৯-৬১৩৫১৮, ০৯৬৬৬-৭১০৬৬৫',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-03';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-04',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ তানজিমা পারভীন mbbs d-card fcps cardiology হৃদরোগ উচ্চ রক্তচাপ ও বাতজ্বর বিশেষজ্ঞ কার্ডিওলজি সহযোগী অধ্যাপক কার্ডিওলজি বিভাগ বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় bsmmu পপুলার ডায়াগনস্টিক সেন্টার ইউনিট ০১ বাড়ি ১১ শান্তিনগর মতিঝিল ঢাকা-১২১৭ শান্তিনগর শনি সোম ও বুধবার: সন্ধ্যা ৬টা – রাত ৮টা ০৯৬৬৬-৭৮৭৮০৩','ঢাকা','শান্তিনগর','হৃদরোগ, উচ্চ রক্তচাপ ও বাতজ্বর বিশেষজ্ঞ (কার্ডিওলজি)','ডাঃ তানজিমা পারভীন MBBS, D-CARD, FCPS (Cardiology) হৃদরোগ, উচ্চ রক্তচাপ ও বাতজ্বর বিশেষজ্ঞ (কার্ডিওলজি) সহযোগী অধ্যাপক, কার্ডিওলজি বিভাগ, বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় (BSMMU) পপুলার ডায়াগনস্টিক সেন্টার ইউনিট ০১, বাড়ি ১১, শান্তিনগর, মতিঝিল, ঢাকা-১২১৭ শান্তিনগর শনি, সোম ও বুধবার: সন্ধ্যা ৬টা – রাত ৮টা ০৯৬৬৬-৭৮৭৮০৩',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-04';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-05',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ মো জুবায়ের হোসেন mbbs cmc md bsmmu fipm india ব্যথা ব্যবস্থাপনা ও স্পাইন বিশেষজ্ঞ pain medicine কনসালটেন্ট ও প্রতিষ্ঠাতা ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার বাড়ি ৩৫ ব্লক ই রোড ১৭ বনানী ঢাকা-১২১৩ বনানী শনিবার – বৃহস্পতিবার: সকাল ১০টা – রাত ৯টা শুক্রবার বন্ধ ০১৮৩১-৪৯৪৯৪৯','ঢাকা','বনানী','ব্যথা ব্যবস্থাপনা ও স্পাইন বিশেষজ্ঞ (Pain Medicine)','ডাঃ মো. জুবায়ের হোসেন MBBS (CMC), MD (BSMMU), FIPM (India) ব্যথা ব্যবস্থাপনা ও স্পাইন বিশেষজ্ঞ (Pain Medicine) কনসালটেন্ট ও প্রতিষ্ঠাতা, ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার ঢাকা পেইন অ্যান্ড স্পাইন সেন্টার বাড়ি ৩৫, ব্লক ই, রোড ১৭, বনানী, ঢাকা-১২১৩ বনানী শনিবার – বৃহস্পতিবার: সকাল ১০টা – রাত ৯টা (শুক্রবার বন্ধ) ০১৮৩১-৪৯৪৯৪৯',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-05';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-06',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ জাহিদ হোসেন mbbs dhaka fcps physical medicine ব্যথা বাতব্যথা প্যারালাইসিস ও রিহ্যাবিলিটেশন মেডিসিন কনসালটেন্ট ফিজিক্যাল মেডিসিন ও রিহ্যাবিলিটেশন ইবনে সিনা ধানমন্ডি ইবনে সিনা ডায়াগনস্টিক অ্যান্ড ইমেজিং সেন্টার বাড়ি ৪৮ রোড ৯/এ ধানমন্ডি ঢাকা-১২০৯ ধানমন্ডি শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা শুক্রবার বন্ধ ০১৬৭১-০৮৬৬২০','ঢাকা','ধানমন্ডি','ব্যথা, বাতব্যথা, প্যারালাইসিস ও রিহ্যাবিলিটেশন মেডিসিন','ডাঃ জাহিদ হোসেন MBBS (Dhaka), FCPS (Physical Medicine) ব্যথা, বাতব্যথা, প্যারালাইসিস ও রিহ্যাবিলিটেশন মেডিসিন কনসালটেন্ট, ফিজিক্যাল মেডিসিন ও রিহ্যাবিলিটেশন, ইবনে সিনা, ধানমন্ডি ইবনে সিনা ডায়াগনস্টিক অ্যান্ড ইমেজিং সেন্টার বাড়ি ৪৮, রোড ৯/এ, ধানমন্ডি, ঢাকা-১২০৯ ধানমন্ডি শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা (শুক্রবার বন্ধ) ০১৬৭১-০৮৬৬২০',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-06';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-07',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ কাজী শাহনূর আলম mbbs fcps medicine md nephrology মেডিসিন ও কিডনি রোগ বিশেষজ্ঞ নেফ্রোলজি কনসালটেন্ট মেডিসিন ও নেফ্রোলজি বিভাগ কমফোর্ট ডায়াগনস্টিক সেন্টার ১৬৭/বি গ্রিন রোড ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি সোম বুধ ও বৃহস্পতিবার: সন্ধ্যা ৭টা – রাত ১০টা ০১৭৩১-৯৫৬০৩৩','ঢাকা','ধানমন্ডি','মেডিসিন ও কিডনি রোগ বিশেষজ্ঞ (নেফ্রোলজি)','ডাঃ কাজী শাহনূর আলম MBBS, FCPS (Medicine), MD (Nephrology) মেডিসিন ও কিডনি রোগ বিশেষজ্ঞ (নেফ্রোলজি) কনসালটেন্ট, মেডিসিন ও নেফ্রোলজি বিভাগ কমফোর্ট ডায়াগনস্টিক সেন্টার ১৬৭/বি, গ্রিন রোড, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি, সোম, বুধ ও বৃহস্পতিবার: সন্ধ্যা ৭টা – রাত ১০টা ০১৭৩১-৯৫৬০৩৩',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-07';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-08',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ আবু কামরান রাহুল mbbs mcps md internal medicine ইন্টারনাল মেডিসিন বিশেষজ্ঞ কনসালটেন্ট মেডিসিন বিভাগ বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় bsmmu ইবনে সিনা কনসালটেশন সেন্টার দয়াগঞ্জ নিউ রোড ঢাকা দয়াগঞ্জ রবি মঙ্গল–বৃহস্পতি: সন্ধ্যা ৭টা – রাত ১১টা; শুক্র: সকাল ১০টা – রাত ৯টা','ঢাকা','দয়াগঞ্জ','ইন্টারনাল মেডিসিন বিশেষজ্ঞ','ডাঃ আবু কামরান রাহুল MBBS, MCPS, MD (Internal Medicine) ইন্টারনাল মেডিসিন বিশেষজ্ঞ কনসালটেন্ট, মেডিসিন বিভাগ, বঙ্গবন্ধু শেখ মুজিব মেডিকেল বিশ্ববিদ্যালয় (BSMMU) ইবনে সিনা কনসালটেশন সেন্টার দয়াগঞ্জ নিউ রোড, ঢাকা দয়াগঞ্জ রবি, মঙ্গল–বৃহস্পতি: সন্ধ্যা ৭টা – রাত ১১টা; শুক্র: সকাল ১০টা – রাত ৯টা',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-08';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-09',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ আবুল ফজল সোহাগ mbbs ms orthopaedic surgery অর্থোপেডিক ও স্পাইন সার্জারি বিশেষজ্ঞ সহকারী অধ্যাপক স্পাইন সার্জারি জাতীয় অর্থোপেডিক হাসপাতাল ও পুনর্বাসন প্রতিষ্ঠান নিটোর প্রগতি সরণি চেম্বার বাড়ি চ-৭৩ ২ প্রগতি সরণি রোড বাড্ডা ঢাকা-১২১২ বাড্ডা','ঢাকা','বাড্ডা','অর্থোপেডিক ও স্পাইন সার্জারি বিশেষজ্ঞ','ডাঃ আবুল ফজল সোহাগ MBBS, MS (Orthopaedic Surgery) অর্থোপেডিক ও স্পাইন সার্জারি বিশেষজ্ঞ সহকারী অধ্যাপক (স্পাইন সার্জারি), জাতীয় অর্থোপেডিক হাসপাতাল ও পুনর্বাসন প্রতিষ্ঠান (নিটোর) প্রগতি সরণি চেম্বার বাড়ি চ-৭৩, ২ প্রগতি সরণি রোড, বাড্ডা, ঢাকা-১২১২ বাড্ডা',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-09';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-10',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ শাহীন রহমান চৌধুরী mbbs mrcog uk fcog uk প্রসূতি ও স্ত্রীরোগ বিশেষজ্ঞ গাইনি সিনিয়র কনসালটেন্ট প্রসূতি ও স্ত্রীরোগ বিভাগ পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১১ শান্তিনগর মতিঝিল ঢাকা-১২১৭ শান্তিনগর শনি সোম ও বুধবার: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা ০৯৬৬৬-৭৮৭৮০৩','ঢাকা','শান্তিনগর','প্রসূতি ও স্ত্রীরোগ বিশেষজ্ঞ (গাইনি)','অধ্যাপক ডাঃ শাহীন রহমান চৌধুরী MBBS, MRCOG (UK), FCOG (UK) প্রসূতি ও স্ত্রীরোগ বিশেষজ্ঞ (গাইনি) সিনিয়র কনসালটেন্ট, প্রসূতি ও স্ত্রীরোগ বিভাগ পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১১, শান্তিনগর, মতিঝিল, ঢাকা-১২১৭ শান্তিনগর শনি, সোম ও বুধবার: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা ০৯৬৬৬-৭৮৭৮০৩',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-10';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-11',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ এম নজরুল ইসলাম mbbs fcps medicine md internal medicine rheumatology fellowship australia রিউমাটোলজি বাতব্যথা ও মেডিসিন বিশেষজ্ঞ প্রাক্তন চেয়ারম্যান ও অধ্যাপক রিউমাটোলজি বিভাগ বিএসএমএমইউ bsmmu আনোয়ার খান মডার্ন মেডিকেল কলেজ হাসপাতাল বাড়ি ১৭ রোড ০৮ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: বিকাল ৫টা – রাত ৯টা শুক্রবার বন্ধ ০১৯১২-৪৭৫০০৯','ঢাকা','ধানমন্ডি','রিউমাটোলজি (বাতব্যথা) ও মেডিসিন বিশেষজ্ঞ','অধ্যাপক ডাঃ এম. নজরুল ইসলাম MBBS, FCPS (Medicine), MD (Internal Medicine), Rheumatology Fellowship (Australia) রিউমাটোলজি (বাতব্যথা) ও মেডিসিন বিশেষজ্ঞ প্রাক্তন চেয়ারম্যান ও অধ্যাপক, রিউমাটোলজি বিভাগ, বিএসএমএমইউ (BSMMU) আনোয়ার খান মডার্ন মেডিকেল কলেজ হাসপাতাল বাড়ি ১৭, রোড ০৮, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: বিকাল ৫টা – রাত ৯টা (শুক্রবার বন্ধ) ০১৯১২-৪৭৫০০৯',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-11';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-12',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ এ এ শাফি মজুমদার mbbs d-card md cardiology facc fsgc frcp হৃদরোগ বিশেষজ্ঞ কার্ডিওলজি প্রাক্তন পরিচালক ও অধ্যাপক জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল nicvd পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬ রোড ২ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি–বৃহস্পতি: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা রবিবার রাত ৮টা পর্যন্ত; শুক্রবার বন্ধ ০৯৬৬৬-৭৮৭৮০১','ঢাকা','ধানমন্ডি','হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি)','অধ্যাপক ডাঃ এ. এ. শাফি মজুমদার MBBS, D-CARD, MD (Cardiology), FACC, FSGC, FRCP হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি) প্রাক্তন পরিচালক ও অধ্যাপক, জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল (NICVD) পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি–বৃহস্পতি: সন্ধ্যা ৬:৩০টা – রাত ৮:৩০টা (রবিবার রাত ৮টা পর্যন্ত; শুক্রবার বন্ধ) ০৯৬৬৬-৭৮৭৮০১',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-12';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-13',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ কিউ তারিকুল ইসলাম mbbs fcps medicine facp usa frcp glasg uk edin macp usa মেডিসিন বিশেষজ্ঞ প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান মেডিসিন বিভাগ ঢাকা মেডিকেল কলেজ ও হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬ রোড ২ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি–বৃহস্পতি: বিকাল ৫টা – সন্ধ্যা ৭টা শুক্রবার বন্ধ ০৯৬৬৬-৭৮৭৮০১','ঢাকা','ধানমন্ডি','মেডিসিন বিশেষজ্ঞ','অধ্যাপক ডাঃ কিউ. তারিকুল ইসলাম MBBS, FCPS (Medicine), FACP (USA), FRCP (Glasg, UK, Edin), MACP (USA) মেডিসিন বিশেষজ্ঞ প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান, মেডিসিন বিভাগ, ঢাকা মেডিকেল কলেজ ও হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি–বৃহস্পতি: বিকাল ৫টা – সন্ধ্যা ৭টা (শুক্রবার বন্ধ) ০৯৬৬৬-৭৮৭৮০১',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-13';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-14',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ খান আবুল কালাম আজাদ mbbs dmc fcps medicine md internal medicine facp usa মেডিসিন বিশেষজ্ঞ প্রাক্তন অধ্যক্ষ অধ্যাপক ও বিভাগীয় প্রধান মেডিসিন বিভাগ ঢাকা মেডিকেল কলেজ ও হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬ রোড ২ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি রবি সোম বুধ ও বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; মঙ্গল: সকাল ১১টা – সন্ধ্যা ৬টা; শনি: বিকাল ৪টা – রাত ১১টা শুক্রবার বন্ধ ০৯৬৬৬-৭৮৭৮০১','ঢাকা','ধানমন্ডি','মেডিসিন বিশেষজ্ঞ','অধ্যাপক ডাঃ খান আবুল কালাম আজাদ MBBS (DMC), FCPS (Medicine), MD (Internal Medicine), FACP (USA) মেডিসিন বিশেষজ্ঞ প্রাক্তন অধ্যক্ষ, অধ্যাপক ও বিভাগীয় প্রধান, মেডিসিন বিভাগ, ঢাকা মেডিকেল কলেজ ও হাসপাতাল পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি রবি, সোম, বুধ ও বৃহস্পতি: বিকাল ৩টা – রাত ১১টা; মঙ্গল: সকাল ১১টা – সন্ধ্যা ৬টা; শনি: বিকাল ৪টা – রাত ১১টা (শুক্রবার বন্ধ) ০৯৬৬৬-৭৮৭৮০১',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-14';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-15',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ আনিসুল হক mbbs phd fcps medicine frcp edin নিউরোলজি ও নিউরোমেডিসিন বিশেষজ্ঞ প্রাক্তন চেয়ারম্যান ও অধ্যাপক নিউরোলজি বিভাগ বিএসএমএমইউ bsmmu পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬ রোড ২ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: বিকাল ৩টা – রাত ৯টা শুক্রবার বন্ধ ০৯৬৬৬-৭৮৭৮০১','ঢাকা','ধানমন্ডি','নিউরোলজি ও নিউরোমেডিসিন বিশেষজ্ঞ','অধ্যাপক ডাঃ আনিসুল হক MBBS, PhD, FCPS (Medicine), FRCP (Edin) নিউরোলজি ও নিউরোমেডিসিন বিশেষজ্ঞ প্রাক্তন চেয়ারম্যান ও অধ্যাপক, নিউরোলজি বিভাগ, বিএসএমএমইউ (BSMMU) পপুলার ডায়াগনস্টিক সেন্টার লিঃ বাড়ি ১৬, রোড ২, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: বিকাল ৩টা – রাত ৯টা (শুক্রবার বন্ধ) ০৯৬৬৬-৭৮৭৮০১',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-15';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-16',name_bn,NULL,json_array(name_bn),'[]','[]','ডাঃ লুৎফর রহমান mbbs dmc ms cts কার্ডিয়াক সার্জন হৃদরোগ সার্জারি বিশেষজ্ঞ চিফ কার্ডিয়াক সার্জন ল্যাবএইড কার্ডিয়াক হাসপাতাল ধানমন্ডি ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬ রোড ০৪ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা শুক্রবার বন্ধ ১০৬০৬ ০৯৬৬৬-৭১০৬০৬','ঢাকা','ধানমন্ডি','কার্ডিয়াক সার্জন (হৃদরোগ সার্জারি বিশেষজ্ঞ)','ডাঃ লুৎফর রহমান MBBS (DMC), MS (CTS) কার্ডিয়াক সার্জন (হৃদরোগ সার্জারি বিশেষজ্ঞ) চিফ কার্ডিয়াক সার্জন, ল্যাবএইড কার্ডিয়াক হাসপাতাল, ধানমন্ডি ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সন্ধ্যা ৬টা – রাত ১০টা (শুক্রবার বন্ধ) ১০৬০৬, ০৯৬৬৬-৭১০৬০৬',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-16';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-17',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ এ পি এম সোহরাবুজ্জামান mbbs md cardiology fcps medicine হৃদরোগ বিশেষজ্ঞ কার্ডিওলজি সিনিয়র কনসালটেন্ট কার্ডিওলজিস্ট ও পরিচালক ক্যাথ ল্যাব ল্যাবএইড কার্ডিয়াক হাসপাতাল ল্যাবএইড কার্ডিয়াক হাসপাতাল বাড়ি ০১ ও ০৩ রোড ০৪ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি–বুধ: সকাল ৯টা – দুপুর ১টা এবং বিকাল ৩টা – রাত ১০টা বৃহস্পতি ও শুক্রবার বন্ধ ১০৬০৬ ০৯৬৬৬-৭১০৬০৬','ঢাকা','ধানমন্ডি','হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি)','অধ্যাপক ডাঃ এ. পি. এম. সোহরাবুজ্জামান MBBS, MD (Cardiology), FCPS (Medicine) হৃদরোগ বিশেষজ্ঞ (কার্ডিওলজি) সিনিয়র কনসালটেন্ট কার্ডিওলজিস্ট ও পরিচালক (ক্যাথ ল্যাব), ল্যাবএইড কার্ডিয়াক হাসপাতাল ল্যাবএইড কার্ডিয়াক হাসপাতাল বাড়ি ০১ ও ০৩, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি–বুধ: সকাল ৯টা – দুপুর ১টা এবং বিকাল ৩টা – রাত ১০টা (বৃহস্পতি ও শুক্রবার বন্ধ) ১০৬০৬, ০৯৬৬৬-৭১০৬০৬',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-17';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-18',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ বরণ চক্রবর্তী mbbs dhaka mcps medicine fcps medicine facc usa frcp uk হৃদরোগ ও মেডিসিন বিশেষজ্ঞ অধ্যাপক ও সিনিয়র কনসালটেন্ট কার্ডিওলজি বিভাগ ল্যাবএইড কার্ডিয়াক হাসপাতাল ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬ রোড ০৪ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সকাল ১১টা – দুপুর ১টা এবং বিকাল ৪টা – রাত ১১টা শুক্রবার বন্ধ ১০৬০৬ ০৯৬৬৬-৭১০৬০৬','ঢাকা','ধানমন্ডি','হৃদরোগ ও মেডিসিন বিশেষজ্ঞ','অধ্যাপক ডাঃ বরণ চক্রবর্তী MBBS (Dhaka), MCPS (Medicine), FCPS (Medicine), FACC (USA), FRCP (UK) হৃদরোগ ও মেডিসিন বিশেষজ্ঞ অধ্যাপক ও সিনিয়র কনসালটেন্ট, কার্ডিওলজি বিভাগ, ল্যাবএইড কার্ডিয়াক হাসপাতাল ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সকাল ১১টা – দুপুর ১টা এবং বিকাল ৪টা – রাত ১১টা (শুক্রবার বন্ধ) ১০৬০৬, ০৯৬৬৬-৭১০৬০৬',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-18';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-19',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ এম খাদেমুল ইসলাম mbbs fcps surgery dip med uk frcs glasgow fics facs জেনারেল ও ল্যাপারোস্কপিক সার্জারি বিশেষজ্ঞ প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান সার্জারি বিভাগ স্যার সলিমুল্লাহ মেডিকেল কলেজ ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬ রোড ০৪ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সকাল ১০টা – সন্ধ্যা ৬টা শুক্রবার বন্ধ ১০৬০৬ ০৯৬৬৬-৭১০৬০৬','ঢাকা','ধানমন্ডি','জেনারেল ও ল্যাপারোস্কপিক সার্জারি বিশেষজ্ঞ','অধ্যাপক ডাঃ এম. খাদেমুল ইসলাম MBBS, FCPS (Surgery), Dip.Med (UK), FRCS (Glasgow), FICS, FACS জেনারেল ও ল্যাপারোস্কপিক সার্জারি বিশেষজ্ঞ প্রাক্তন অধ্যাপক ও বিভাগীয় প্রধান, সার্জারি বিভাগ, স্যার সলিমুল্লাহ মেডিকেল কলেজ ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনিবার – বৃহস্পতিবার: সকাল ১০টা – সন্ধ্যা ৬টা (শুক্রবার বন্ধ) ১০৬০৬, ০৯৬৬৬-৭১০৬০৬',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-19';

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'doctor','dhaka-doctor-batch-20261229-20',name_bn,NULL,json_array(name_bn),'[]','[]','অধ্যাপক ডাঃ মো জাহাঙ্গীর কবির mbbs fcps surgery frcs glasgow ইউরোলজি অ্যান্ড্রোলজি ও ইউরো-অনকোলজি বিশেষজ্ঞ চিফ কনসালটেন্ট ও বিভাগীয় প্রধান ইউরোলজি বিভাগ ল্যাবএইড স্পেশালাইজড হাসপাতাল ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬ রোড ০৪ ধানমন্ডি ঢাকা-১২০৫ ধানমন্ডি শনি সোম ও বুধ: সকাল ১০:৩০টা – দুপুর ২টা; রবি ও মঙ্গল: বিকাল ৫টা – রাত ৮টা বৃহস্পতি ও শুক্রবার বন্ধ ০১৮১৫-২০২৫০৩ ১০৬০৬','ঢাকা','ধানমন্ডি','ইউরোলজি, অ্যান্ড্রোলজি ও ইউরো-অনকোলজি বিশেষজ্ঞ','অধ্যাপক ডাঃ মো. জাহাঙ্গীর কবির MBBS, FCPS (Surgery), FRCS (Glasgow) ইউরোলজি, অ্যান্ড্রোলজি ও ইউরো-অনকোলজি বিশেষজ্ঞ চিফ কনসালটেন্ট ও বিভাগীয় প্রধান, ইউরোলজি বিভাগ, ল্যাবএইড স্পেশালাইজড হাসপাতাল ল্যাবএইড স্পেশালাইজড হাসপাতাল বাড়ি ০৬, রোড ০৪, ধানমন্ডি, ঢাকা-১২০৫ ধানমন্ডি শনি, সোম ও বুধ: সকাল ১০:৩০টা – দুপুর ২টা; রবি ও মঙ্গল: বিকাল ৫টা – রাত ৮টা (বৃহস্পতি ও শুক্রবার বন্ধ) ০১৮১৫-২০২৫০৩, ১০৬০৬',strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors WHERE id='dhaka-doctor-batch-20261229-20';

-- Owner approval audit trail for records inserted by this batch.
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot)
SELECT 'owner','OWNER_APPROVED_DOCTOR_BATCH_PUBLISH','doctors',d.id,NULL,
 json_object('name_bn',d.name_bn,'verification_status',d.verification_status,'batch','dhaka-20-20261229')
FROM doctors d WHERE d.id LIKE 'dhaka-doctor-batch-20261229-%';

-- Fail the migration if any batch profile is missing from either the doctor table or public search index.
CREATE TEMP TABLE _dhaka_doctor_batch_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _dhaka_doctor_batch_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id LIKE 'dhaka-doctor-batch-20261229-%')=20
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id LIKE 'dhaka-doctor-batch-20261229-%')=20
THEN 1 ELSE 0 END;
