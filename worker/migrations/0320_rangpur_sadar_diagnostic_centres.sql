-- 0320: Publish the next ten source-backed diagnostic centres in Rangpur Sadar only.
-- This batch adds facilities and corresponding public-search index rows; no unrelated entity tables are touched.

INSERT INTO facilities (
  id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
  phone_public_json,website,services_json,verification_status,source_refs_json,
  last_verified_at,created_by,updated_by
) VALUES
('rng26-update-diagnostic','diagnostic_center','আপডেট ডায়াগনস্টিক, রংপুর','Update Diagnostic, Rangpur',
'ধাপ, পুলিশ ফাঁড়ির বিপরীতে, জেল রোড, রংপুর','Dhap, opposite Police Fari, Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801971555555"]',NULL,
'["Diagnostic testing","Specialist consultation"]','verified',
'[{"publisher":"MediReviewz","source_url":"https://medireviewz.com/diagnostics?city=rangpur","claim":"Lists U Update Diagnostic at Dhap, opposite Police Fari, Jail Road, Rangpur Sadar, phone +8801971555555."},{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Update Diagnostic among Rangpur diagnostic centres."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-labtech-diagnostic','diagnostic_center','ল্যাবটেক ডায়াগনস্টিক লিমিটেড','Labtech Diagnostic Ltd.',
'শেখ ভবন, বাড়ি ১০, রোড ০১, মিঠু হোটেল লেন, পায়রা চত্বর, রংপুর','Sheikh Bhaban, House 10, Road 01, Mithu Hotel Lane, Payra Chattar, Rangpur 5400',
'Rangpur Sadar','Rangpur','Rangpur','["+8801329645001"]',NULL,
'["Diagnostic testing","Laboratory services"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Labtech Diagnostic Ltd. at Sheikh Bhaban, House 10, Road 01, Mithu Hotel Lane, Payra Chattar, Rangpur; phone 01329-645001."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-nucleus-diagnostic','diagnostic_center','নিউক্লিয়াস ডায়াগনস্টিক এন্ড ইমেজিং সেন্টার','Nucleus Diagnostic & Imaging Center',
'বাড়ি ২৩, রোড ০১, ধাপ, জেল রোড, রংপুর','House 23, Road 01, Dhap, Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801776919001","+8801886341078"]',NULL,
'["Diagnostic testing","Medical imaging","Specialist consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Nucleus Diagnostic & Imaging Center at House 23, Road 01, Dhap, Jail Road, Rangpur; phone 01776-919001."},{"publisher":"MediReviewz","source_url":"https://medireviewz.com/diagnostics?city=rangpur","claim":"Lists Nucleus Diagnostic & Imaging Center in Rangpur Sadar with contact +8801886341078 and a separate listing at House 23, Road 01, Dhap."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-sun-diagnostic-2','diagnostic_center','সান ডায়াগনস্টিক সেন্টার-২','Sun Diagnostic Center-2',
'মরিয়ম এলাহী ভবন, মেডিকেল মোড়, ধাপ, রংপুর','Moriom Elahi Bhaban, Medical Mor, Dhap, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801997171917"]',NULL,
'["Diagnostic testing","Specialist consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Sun Diagnostic Center-2 at Moriom Elahi Bhaban, Medical Mor, Dhap, Rangpur; phone 01997-171917."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-medilab-diagnostic','diagnostic_center','মেডিল্যাব ডায়াগনস্টিক সেন্টার','Medilab Diagnostic Center',
'সড়ক ভবনের বিপরীতে, ভেটলা মসজিদের পাশে, ধাপ জেল রোড, রংপুর','Opposite Sarak Bhaban, next to Vetla Mosque, Dhap Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801750256596"]',NULL,
'["Diagnostic testing","Specialist consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Medilab Diagnostic Center opposite Sarak Bhaban, next to Vetla Mosque, Dhap Jail Road, Rangpur; phone 01750-256596."},{"publisher":"MediReviewz","source_url":"https://medireviewz.com/diagnostics?city=rangpur","claim":"Lists Mediland/Medilab diagnostic centre near Road Building, adjacent to 5-Storey Mosque, Dhap Jail Road, Rangpur; phone 01750-256596. Name/address variation needs branch confirmation."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-hypertension-research-diagnostic','diagnostic_center','হাইপারটেনশন রিসার্চ সেন্টার এন্ড ডায়াগনস্টিক','Hypertension Research Center and Diagnostic',
'ল্যাবএইড ডায়াগনস্টিক রংপুর-২ এর পাশে, রংপুর','Next to LABAID Diagnostic Rangpur-2, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801832314477"]',NULL,
'["Diagnostic testing","Hypertension-related consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Hypertension Research Center and Diagnostic next to LABAID Rangpur-2; phone 01832-314477."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-kochiruddin-hospital-diagnostic','diagnostic_center','কছির উদ্দিন হাসপাতাল ও ডায়াগনস্টিক সেন্টার','Kochiruddin Hospital and Diagnostic Center',
'জেল রোড, ধাপ, রংপুর সদর, রংপুর','Jail Road, Dhap, Rangpur Sadar, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801310548896"]',NULL,
'["Diagnostic testing","Hospital services","Specialist consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Kochiruddin Hospital and Diagnostic Center at Jail Road, Dhap, Rangpur Sadar; phone 01310-548896."},{"publisher":"MediReviewz","source_url":"https://medireviewz.com/diagnostics?city=rangpur","claim":"Lists Kasir Uddin Hospital & Diagnostic Center in Rangpur Sadar, Dhap, Jail Road; phone +8801768887799. Different contact numbers are reported across directories."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-pulsu-care-diagnostic','diagnostic_center','পালসু কেয়ার ডায়াগনস্টিক সেন্টার','Pulsu Care Diagnostic Center',
'কাকলী লেন, রংপুর','Kakoli Lane, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801630168421"]',NULL,
'["Diagnostic testing","Specialist consultation"]','verified',
'[{"publisher":"DoctorList.info.bd","source_url":"https://www.doctorlist.info.bd/blogs/rangpur-diagnostic-centre-list","claim":"Lists Pulsu Care Diagnostic Center at Kakoli Lane, Rangpur; phone 01630-168421."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-advanced-diagnostic','diagnostic_center','অ্যাডভান্সড ডায়াগনস্টিক সেন্টার','Advanced Diagnostic Center',
'২য় তলা, ধাপ রোড, রংপুর ৫৪০০','2nd Floor, Dhap Road, Rangpur 5400',
'Rangpur Sadar','Rangpur','Rangpur','["+8801717393571"]',NULL,
'["Diagnostic testing","Laboratory services"]','verified',
'[{"publisher":"Where in Doctor","source_url":"https://www.whereindoctor.com/2024/07/hospital-and-clinic-list-of-rangpur.html","claim":"Lists Advanced Diagnostic Center at 2nd Floor, Dhaap Road, Rangpur 5400; phone +8801717-393571."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'),
('rng26-asia-diagnostic','diagnostic_center','এশিয়া ডায়াগনস্টিক এন্ড কনসালটেশন সেন্টার','Asia Diagnostic & Consultation Center',
'রংপুর কমপ্লেক্স, শহীদ মুক্তার এলাহী চত্বর, ধাপ মোড়, রংপুর','Rangpur Complex, Shahid Mukhtar Elahi Chottor, Dhap Mor, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur','["+8801714973650","+8801322872023","+8801716586062"]',NULL,
'["Diagnostic testing","Consultation"]','verified',
'[{"publisher":"Where in Doctor","source_url":"https://www.whereindoctor.com/2024/07/hospital-and-clinic-list-of-rangpur.html","claim":"Lists Asia Diagnostic Center at Rangpur Complex, Shahid Mukhtar Elahi Chottor, Dhap Mor; phones 01714-973650 and 01322-872023 and 01716-586062."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import');

INSERT INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at
)
SELECT 'facility',f.id,f.name_bn,f.name_en,
 CASE f.id
  WHEN 'rng26-update-diagnostic' THEN '["আপডেট ডায়াগনস্টিক","update diagnostic"]'
  WHEN 'rng26-labtech-diagnostic' THEN '["ল্যাবটেক","labtech diagnostic"]'
  WHEN 'rng26-nucleus-diagnostic' THEN '["নিউক্লিয়াস","nucleus diagnostic","nucleus imaging"]'
  WHEN 'rng26-sun-diagnostic-2' THEN '["সান ডায়াগনস্টিক","sun diagnostic"]'
  WHEN 'rng26-medilab-diagnostic' THEN '["মেডিল্যাব","medilab diagnostic"]'
  WHEN 'rng26-hypertension-research-diagnostic' THEN '["হাইপারটেনশন রিসার্চ","hypertension diagnostic"]'
  WHEN 'rng26-kochiruddin-hospital-diagnostic' THEN '["কছির উদ্দিন","কাসির উদ্দিন","kochирuddin hospital"]'
  WHEN 'rng26-pulsu-care-diagnostic' THEN '["পালসু কেয়ার","pulsu care diagnostic"]'
  WHEN 'rng26-advanced-diagnostic' THEN '["অ্যাডভান্সড ডায়াগনস্টিক","advanced diagnostic"]'
  ELSE '["এশিয়া ডায়াগনস্টিক","asia diagnostic","asia consultation"]'
 END,
 '[]','[]',
 lower(f.name_bn||' '||coalesce(f.name_en,'')||' '||coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||f.city||' '||f.district||' '||f.area||' '||f.phone_public_json),
 f.district,f.area,'diagnostic_center',
 f.name_bn||' '||coalesce(f.name_en,'')||' '||coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||f.city||' '||f.district||' '||f.area||' '||f.phone_public_json,
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM facilities f
WHERE f.id IN (
'rng26-update-diagnostic','rng26-labtech-diagnostic','rng26-nucleus-diagnostic',
'rng26-sun-diagnostic-2','rng26-medilab-diagnostic','rng26-hypertension-research-diagnostic',
'rng26-kochiruddin-hospital-diagnostic','rng26-pulsu-care-diagnostic',
'rng26-advanced-diagnostic','rng26-asia-diagnostic'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,
 aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
 aliases_banglish_json=excluded.aliases_banglish_json,
 normalized_tokens=excluded.normalized_tokens,district=excluded.district,
 area=excluded.area,specialty_or_category=excluded.specialty_or_category,
 searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
