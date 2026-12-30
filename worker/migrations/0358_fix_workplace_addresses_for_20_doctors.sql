-- 0358: attach verified workplace facilities and full addresses to the 20 doctors
-- published by migrations 0353 and 0354. Chamber addresses remain separate.
-- All addresses are facility-level addresses from official facility sources or
-- the DGHS registry; no chamber address is substituted for a workplace address.

WITH supplied(id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,source) AS (
VALUES
('wp-nglih-mohakhali','hospital','শেখ রাসেল জাতীয় গ্যাস্ট্রোলিভার ইনস্টিটিউট ও হাসপাতাল','National Gastroliver Institute & Hospital','মহাখালী টিবি গেট, ঢাকা-১২১২','Mohakhali TB Gate, Dhaka-1212','মহাখালী টিবি গেট','ঢাকা','ঢাকা','https://nglih.gov.bd/contact-us'),
('wp-bangladesh-medical-university','hospital','বাংলাদেশ মেডিক্যাল বিশ্ববিদ্যালয়','Bangladesh Medical University','শাহবাগ, ঢাকা-১০০০','Shahbag, Dhaka-1000','শাহবাগ','ঢাকা','ঢাকা','https://www.bmu.ac.bd/index.php/contact'),
('wp-nicvd-dhaka','hospital','জাতীয় হৃদরোগ ইনস্টিটিউট ও হাসপাতাল','National Institute of Cardiovascular Diseases','শেরেবাংলা নগর, ঢাকা-১২০৭','Sher-e-Bangla Nagar, Dhaka-1207','শেরেবাংলা নগর','ঢাকা','ঢাকা','https://www.nicvd.gov.bd/contactus.php'),
('wp-asha-clinic-nawabganj','diagnostic_center','আশা ক্লিনিক অ্যান্ড ডায়াগনস্টিক সেন্টার','Asha Clinic & Diagnostic Center','ইসমতী প্লাজা, বাগমারা, নবাবগঞ্জ, ঢাকা-১৩২০','Isamoti Plaza, Bagmara, Nawabganj, Dhaka-1320','বাগমারা','নবাবগঞ্জ','ঢাকা','https://shasthya.com/health-facilities/asha-clinic-diagnostic-center-dhaka'),
('wp-eastern-medical-college-hospital','hospital','ইস্টার্ন মেডিকেল কলেজ ও হাসপাতাল','Eastern Medical College & Hospital','কবিলা (ঢাকা-চট্টগ্রাম মহাসড়ক), বুড়িচং, কুমিল্লা-৩৫২০','Kabila (Dhaka-Chattogram Highway), Burichang, Cumilla-3520','কবিলা','বুড়িচং','কুমিল্লা','https://www.emccomilla.com/contactus.html'),
('wp-nicrh-dhaka','hospital','জাতীয় ক্যান্সার গবেষণা ইনস্টিটিউট ও হাসপাতাল','National Institute of Cancer Research & Hospital','টিবি গেট রোড, মহাখালী, ঢাকা-১২১২','TB Gate Road, Mohakhali, Dhaka-1212','টিবি গেট, মহাখালী','ঢাকা','ঢাকা','https://hrm.dghs.gov.bd/index.php/public/facility-registry/facilities/6/profile?tab=detailed-information'),
('wp-popular-diagnostic-uttara','diagnostic_center','পপুলার ডায়াগনস্টিক সেন্টার লিঃ, উত্তরা','Popular Diagnostic Centre Ltd., Uttara Sector 4','বাড়ি ২৩, রোড ৭, সেক্টর ৪, জসিমউদ্দিন মোড়, উত্তরা, ঢাকা-১২৩০','House 23, Road 7, Sector 4, Jashim Uddin More, Uttara, Dhaka-1230','জসিমউদ্দিন মোড়, উত্তরা সেক্টর ৪','ঢাকা','ঢাকা','https://old.populardiagnostic.com/our-branches/7'),
('wp-enam-medical-college-savar','hospital','এনাম মেডিকেল কলেজ ও হাসপাতাল','Enam Medical College & Hospital','৯/৩, পার্বতী নগর, থানা রোড, সাভার, ঢাকা-১৩৪০','9/3, Parboti Nagar, Thana Road, Savar, Dhaka-1340','পার্বতী নগর, থানা রোড','সাভার','ঢাকা','https://www.emch.com.bd/'),
('wp-kurmitola-general-hospital-dhaka','hospital','কুর্মিটোলা জেনারেল হাসপাতাল','Kurmitola General Hospital (Kurmitola Multicare Specialized Hospital)','নিউ এয়ারপোর্ট রোড, ঢাকা ক্যান্টনমেন্ট, ঢাকা-১২০৬','New Airport Road, Dhaka Cantonment, Dhaka-1206','নিউ এয়ারপোর্ট রোড, ঢাকা ক্যান্টনমেন্ট','ঢাকা','ঢাকা','https://hris.mohfw.gov.bd/public/facility-registry/facilities/16774/profile'),
('wp-mh-samorita-medical-college-dhaka','hospital','এম. এইচ. শমরিতা মেডিকেল কলেজ ও হাসপাতাল','M. H. Samorita Medical College & Hospital','১১৭ লাভ রোড, তেজগাঁও, ঢাকা-১২০৮','117 Love Road, Tejgaon, Dhaka-1208','লাভ রোড, তেজগাঁও','ঢাকা','ঢাকা','https://mhsamorita.edu.bd/contact-us')
)
INSERT INTO facilities (
 id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
 phone_public_json,services_json,verification_status,source_refs_json,last_verified_at,
 created_by,updated_by,updated_at,data_version
)
SELECT id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
 '[]','[]','verified',json_array(source),'2026-12-30T20:00:00.000Z',
 'owner-approved-workplace-address-correction','owner-approved-workplace-address-correction',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
FROM supplied
WHERE 1=1
ON CONFLICT(id) DO UPDATE SET
 facility_type=excluded.facility_type,name_bn=excluded.name_bn,name_en=excluded.name_en,
 address_bn=excluded.address_bn,address_en=excluded.address_en,area=excluded.area,
 city=excluded.city,district=excluded.district,verification_status='verified',
 source_refs_json=excluded.source_refs_json,last_verified_at=excluded.last_verified_at,
 updated_by=excluded.updated_by,updated_at=excluded.updated_at,data_version=facilities.data_version+1;

-- Link each doctor only to the supplied/current workplace, not to their chamber.
UPDATE doctors SET workplace_ids_json='["wp-nglih-mohakhali"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id='ibnsina-badda-gastro-ashfaque-ahmed-siddique';
UPDATE doctors SET workplace_ids_json='["wp-bangladesh-medical-university"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id IN ('ibnsina-badda-gastro-syedul-islam','ibnsina-badda-cardio-manzoor-mahmood');
UPDATE doctors SET workplace_ids_json='["wp-nicvd-dhaka"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id IN ('popular-badda-cardio-ashraf-ur-rahman-tomal','popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami','popular-mirpur-cardio-nur-alam');
UPDATE doctors SET workplace_ids_json='["wp-asha-clinic-nawabganj"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id IN ('asha-nawabganj-surg-asm-hasanuzzaman','asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan');
UPDATE doctors SET workplace_ids_json='["wp-eastern-medical-college-hospital"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id='popular-uttara-surg-leea-amin';
UPDATE doctors SET workplace_ids_json='["wp-nicrh-dhaka"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id='popular-uttara-onco-mohammad-asaduzzaman';
UPDATE doctors SET workplace_ids_json='["wp-popular-diagnostic-uttara"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id IN ('popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque');
UPDATE doctors SET workplace_ids_json='["wp-enam-medical-college-savar"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id IN ('enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain','enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen');
UPDATE doctors SET workplace_ids_json='["wp-kurmitola-general-hospital-dhaka"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id='ibnsina-badda-ent-md-asraful-islam';
UPDATE doctors SET workplace_ids_json='["wp-mh-samorita-medical-college-dhaka"]',updated_by='owner-approved-workplace-address-correction',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),data_version=data_version+1 WHERE id='ibnsina-badda-ped-am-talukdar';

-- Publish workplace facilities in the facility search index.
INSERT INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
 searchable_text,updated_at
)
SELECT 'facility',f.id,f.name_bn,f.name_en,'[]','[]','[]',
 lower(f.name_en||' '||f.address_en),f.district,f.area,f.facility_type,
 trim(f.name_bn||' '||f.name_en||' '||f.address_bn||' '||f.address_en),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM facilities f
WHERE f.id IN ('wp-nglih-mohakhali','wp-bangladesh-medical-university','wp-nicvd-dhaka','wp-asha-clinic-nawabganj','wp-eastern-medical-college-hospital','wp-nicrh-dhaka','wp-popular-diagnostic-uttara','wp-enam-medical-college-savar','wp-kurmitola-general-hospital-dhaka','wp-mh-samorita-medical-college-dhaka')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,district=excluded.district,
 area=excluded.area,specialty_or_category=excluded.specialty_or_category,
 normalized_tokens=excluded.normalized_tokens,searchable_text=excluded.searchable_text,
 updated_at=excluded.updated_at;

-- Make doctor search match the newly linked workplace names and full addresses.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,' ')||' '||
 COALESCE((SELECT f.name_bn||' '||f.name_en||' '||f.address_bn||' '||f.address_en
  FROM doctors d JOIN json_each(d.workplace_ids_json) w
  JOIN facilities f ON f.id=w.value WHERE d.id=search_index.entity_id LIMIT 1),''))
WHERE entity_type='doctor' AND entity_id IN (
 'ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam',
 'ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal',
 'popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami',
 'popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman',
 'asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan',
 'popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman',
 'popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque',
 'enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain',
 'enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen',
 'ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar'
);
UPDATE search_index SET normalized_tokens=lower(searchable_text)
WHERE entity_type='doctor' AND entity_id IN (
 'ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam',
 'ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal',
 'popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami',
 'popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman',
 'asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan',
 'popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman',
 'popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque',
 'enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain',
 'enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen',
 'ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar'
);

CREATE TEMP TABLE _workplace_0358_verify(ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _workplace_0358_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM facilities WHERE id IN ('wp-nglih-mohakhali','wp-bangladesh-medical-university','wp-nicvd-dhaka','wp-asha-clinic-nawabganj','wp-eastern-medical-college-hospital','wp-nicrh-dhaka','wp-popular-diagnostic-uttara','wp-enam-medical-college-savar','wp-kurmitola-general-hospital-dhaka','wp-mh-samorita-medical-college-dhaka') AND verification_status='verified' AND trim(COALESCE(address_en,''))<>'')=10
 AND (SELECT COUNT(*) FROM doctors WHERE id IN ('ibnsina-badda-gastro-ashfaque-ahmed-siddique','ibnsina-badda-gastro-syedul-islam','ibnsina-badda-cardio-manzoor-mahmood','popular-badda-cardio-ashraf-ur-rahman-tomal','popular-mirpur-cardio-mohammad-salahuddin','popular-mirpur-cardio-lima-asrin-sayami','popular-mirpur-cardio-nur-alam','asha-nawabganj-surg-asm-hasanuzzaman','asha-nawabganj-gyn-ashfeka-gini','asha-nawabganj-med-mohammad-kamrul-hasan','popular-uttara-surg-leea-amin','popular-uttara-onco-mohammad-asaduzzaman','popular-uttara-cardio-ashok-kumar-dutta','popular-uttara-cardio-afm-shamsul-haque','enam-savar-onco-md-yeaqub-ali','enam-savar-cardio-solaiman-hossain','enam-savar-cardio-debasish-debnath','enam-savar-gastro-irin-parveen','ibnsina-badda-ent-md-asraful-islam','ibnsina-badda-ped-am-talukdar') AND json_array_length(workplace_ids_json)=1)=20
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='facility' AND entity_id IN ('wp-nglih-mohakhali','wp-bangladesh-medical-university','wp-nicvd-dhaka','wp-asha-clinic-nawabganj','wp-eastern-medical-college-hospital','wp-nicrh-dhaka','wp-popular-diagnostic-uttara','wp-enam-medical-college-savar','wp-kurmitola-general-hospital-dhaka','wp-mh-samorita-medical-college-dhaka'))=10
THEN 1 ELSE 0 END;
