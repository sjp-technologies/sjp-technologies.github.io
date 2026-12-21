-- 0306: Ten ambulance service contacts listed for Feni district.
-- Listing verification does not guarantee live phone response or immediate vehicle availability.
-- Public search remains district-level; no upazila selector or Fire & Rescue numbers.

INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('fen26-icu24','২৪ আইসিইউ ও ভেন্টিলেটর অ্যাম্বুলেন্স','24 ICU & Ventilator Ambulance','01710060020','Feni district','ফেনী ও ঢাকা রুটে ICU সাপোর্ট হিসেবে তালিকাভুক্ত। ভেন্টিলেটর, অক্সিজেন ও প্রশিক্ষিত কর্মী নিশ্চিত করে বুক করুন।','Listed for ICU support on Feni–Dhaka routes. Confirm ventilator, oxygen and trained crew before booking.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni ambulance directory lists 24 ICU & Ventilator Ambulance at 01710060020."}]',NULL,'directory-import','directory-import'),
('fen26-freezer24','২৪ অ্যাম্বুলেন্স ফ্রিজিং ও মর্টুয়ারি ভ্যান','24 Ambulance Freezing & Mortuary Van','01911125156','Feni district','ফেনী-ঢাকা ও অন্যান্য জেলায় ফ্রিজিং/মর্টুয়ারি ভ্যান হিসেবে তালিকাভুক্ত। সেবার ধরন ও গাড়ির প্রাপ্যতা নিশ্চিত করুন।','Listed as a freezing/mortuary van for Feni–Dhaka and other districts. Confirm service type and availability.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances?page=2","claim":"Feni directory lists the freezing and mortuary van at 01911125156."}]',NULL,'directory-import','directory-import'),
('fen26-jahangir','ফেনী অ্যাম্বুলেন্স হেল্পলাইন (জাহাঙ্গীর)','Feni Ambulance Helpline (Jahangir)','01945020233','Feni district','ফেনী সদর ও জেলার বিভিন্ন এলাকার জন্য নন-এসি অ্যাম্বুলেন্স যোগাযোগ হিসেবে তালিকাভুক্ত।','Listed as a non-AC ambulance contact serving Feni Sadar and surrounding district areas.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Jahangir helpline at 01945020233."}]',NULL,'directory-import','directory-import'),
('fen26-anwar','ফেনী অ্যাম্বুলেন্স সার্ভিস (আনোয়ার)','Feni Ambulance Service (Anwar)','01626897802','Feni district','ফেনী সদরে এসি অ্যাম্বুলেন্স যোগাযোগ হিসেবে তালিকাভুক্ত। গাড়ির প্রাপ্যতা ও ভাড়া ফোনে নিশ্চিত করুন।','Listed as an AC ambulance contact in Feni Sadar. Confirm vehicle availability and fare by phone.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Anwar at 01626897802."}]',NULL,'directory-import','directory-import'),
('fen26-foysal','ফেনী অ্যাম্বুলেন্স সার্ভিস (ফয়সাল)','Feni Ambulance Service (Foysal)','01843977621','Feni district','ফেনী সদরে নন-এসি অ্যাম্বুলেন্স যোগাযোগ হিসেবে তালিকাভুক্ত।','Listed as a non-AC ambulance contact in Feni Sadar.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Foysal at 01843977621."}]',NULL,'directory-import','directory-import'),
('fen26-rayhan','রায়হান অ্যাম্বুলেন্স সার্ভিস','Rayhan Ambulance Service','01882134018','Feni district','মহিপাল, ফেনীতে এসি অ্যাম্বুলেন্স হিসেবে তালিকাভুক্ত।','Listed as an AC ambulance service at Mohipal, Feni.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Rayhan at 01882134018."}]',NULL,'directory-import','directory-import'),
('fen26-emergency','ফেনী ইমার্জেন্সি অ্যাম্বুলেন্স সার্ভিস','Feni Emergency Ambulance Service','01317480385','Feni district','ট্রাঙ্ক রোড, ফেনী সদরে এসি অ্যাম্বুলেন্স হিসেবে তালিকাভুক্ত।','Listed as an AC ambulance service on Trunk Road, Feni Sadar.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Emergency Ambulance at 01317480385."}]',NULL,'directory-import','directory-import'),
('fen26-robin','ফেনী অ্যাম্বুলেন্স সার্ভিস (রবিন)','Feni Ambulance Service (Robin)','01812615496','Feni district','ফেনী সদর ও আশপাশের এলাকায় এসি অ্যাম্বুলেন্স হিসেবে তালিকাভুক্ত।','Listed as an AC ambulance service for Feni Sadar and nearby areas.','verified','[{"type":"provider_directory","url":"https://www.healthclubfeni.com/en/emergency/ambulances","claim":"Feni directory lists Robin at 01812615496."}]',NULL,'directory-import','directory-import'),
('fen26-medinova','ফেনী মেডিনোভা অ্যাম্বুলেন্স','Feni Medinova Ambulance','01842101211','Feni district','শহীদ শহীদুল্লাহ কায়সার রোডে ২৪ ঘণ্টার অ্যাম্বুলেন্স সার্ভিস হিসেবে তালিকাভুক্ত। ফোনে গাড়ি ও জরুরি সাড়া নিশ্চিত করুন।','Listed as a 24-hour ambulance service on Shahid Shahidullah Kaisar Road. Confirm vehicle and response by phone.','verified','[{"type":"provider_directory","url":"https://www.samastabyabasa.com/feni-medinova-ambulance-01842-101211","claim":"Directory lists Medinova Ambulance at 01842-101211, Feni."}]',NULL,'directory-import','directory-import'),
('fen26-provati','প্রভাতী অ্যাম্বুলেন্স সার্ভিস','Provati Ambulance Service','01815648334','Feni district','ফেনী জেলায় অ্যাম্বুলেন্স সার্ভিস হিসেবে তালিকাভুক্ত; ডিরেক্টরিতে বর্তমানে গাড়ি উপলভ্য দেখানো হয়নি, আগে ফোনে নিশ্চিত করুন।','Listed as an ambulance service in Feni; the directory currently shows no vehicles available, so call to confirm first.','verified','[{"type":"provider_directory","url":"https://hellomedico-bd.com/facilities/41783","claim":"HelloMedico lists Provati Ambulance Service in Feni at 01815-648334."}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT 'emergency_service',e.id,e.service_name_bn,e.service_name_en,
'["অ্যাম্বুলেন্স","ফেনী অ্যাম্বুলেন্স","ফেনী জরুরি যোগাযোগ","রোগী পরিবহন"]',
'["ambulance","Feni ambulance","Feni emergency contact","patient transport"]',
'["ambulance","feni ambulance","feni emergency contact","rogi poribohon"]',
lower(e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area),
'Feni',e.coverage_area,'অ্যাম্বুলেন্স ও জরুরি যোগাযোগ',
e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area,
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services e WHERE e.id LIKE 'fen26-%'
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
