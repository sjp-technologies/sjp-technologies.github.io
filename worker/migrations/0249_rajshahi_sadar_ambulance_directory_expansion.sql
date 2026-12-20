-- 0249: Additional source-backed ambulance contacts for Rajshahi Sadar.
-- Public listing verification does not mean live phone or vehicle availability.
-- Confirm availability and fare directly before dispatch. Existing IDs/geography are untouched.
-- Idempotent inserts; district-level search only (upazila remains inactive).

INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('rajshahi-sadar-rcc-free-ambulance','রাজশাহী সিটি কর্পোরেশন বিনামূল্যে অ্যাম্বুলেন্স সেবা','Rajshahi City Corporation Free Ambulance Service','01730-353660, 01730-353661','Rajshahi City Corporation, Rajshahi Sadar, Rajshahi','রাজশাহী সিটি কর্পোরেশনের সরকারি জরুরি যোগাযোগ পাতায় বিনামূল্যে অ্যাম্বুলেন্স সেবার জন্য নম্বর দুটি প্রকাশিত। সেবার শর্ত ও গাড়ির প্রাপ্যতা ফোনে নিশ্চিত করুন।','The Rajshahi City Corporation official emergency contacts page publishes these numbers for its free ambulance service. Confirm eligibility and vehicle availability by phone.','verified','[{"type":"official_government_page","url":"https://erajshahi.portal.gov.bd/pages/static-pages/6922dfb9933eb65569e23b04","claim":"Official Rajshahi City Corporation page lists free ambulance contacts 01730-353660 and 01730-353661."}]',NULL,'directory-import','directory-import'),
('rajshahi-sadar-quantum-freezing-ambulance','কোয়ান্টাম ফাউন্ডেশন ফ্রিজিং অ্যাম্বুলেন্স রাজশাহী','Quantum Foundation Freezing Ambulance Rajshahi','01914-999446','Rajshahi City, Rajshahi Sadar, Rajshahi','রাজশাহী সিটি কর্পোরেশনের জরুরি যোগাযোগ পাতায় লাশবাহী ফ্রিজিং অ্যাম্বুলেন্সের নম্বর হিসেবে প্রকাশিত। এটি রোগী পরিবহনের সাধারণ অ্যাম্বুলেন্স নয়; সেবার ধরন ও ভাড়া ফোনে নিশ্চিত করুন।','Published by Rajshahi City Corporation as a body-transport freezing ambulance contact. This is not a regular patient ambulance; confirm service type and fare by phone.','verified','[{"type":"official_government_page","url":"https://erajshahi.portal.gov.bd/pages/static-pages/6922dfb9933eb65569e23b04","claim":"Rajshahi City Corporation lists 01914-999446 for freezing ambulance service."},{"type":"news_report","url":"https://www.bssnews.net/district/79901","claim":"BSS reports Quantum Foundation launched freezing ambulance service in Rajshahi with hotline 01914-999446."}]',NULL,'directory-import','directory-import'),
('rajshahi-sadar-royal-hospital-ambulance','রাজশাহী রয়্যাল হাসপাতাল অ্যাম্বুলেন্স সার্ভিস','Rajshahi Royal Hospital Ambulance Service','01308-566094','623-624 Sher Shah Road, Laxmipur Mor, Rajshahi Sadar, Rajshahi','হাসপাতালের নিজস্ব ওয়েবসাইটে ২৪ ঘণ্টা অ্যাম্বুলেন্স সেবার জন্য নম্বরটি প্রকাশিত। গাড়ির প্রাপ্যতা ও ভাড়া ফোনে নিশ্চিত করুন।','The hospital website publishes this number for its 24-hour ambulance service. Confirm vehicle availability and fare by phone.','verified','[{"type":"official_provider_website","url":"https://www.rajshahiroyalhospital.com/public/services/Ambulance","claim":"Official ambulance service page lists 01308-566094 and the hospital address."}]',NULL,'directory-import','directory-import'),
('rajshahi-sadar-simul-siam-ambulance','সিমুল সিয়াম অ্যাম্বুলেন্স সার্ভিস','Simul Siam Ambulance Service','01712-678529','Rajshahi Sadar, Rajshahi','রাজশাহীর প্রকাশিত অ্যাম্বুলেন্স ডিরেক্টরিতে এই নাম ও যোগাযোগ নম্বর তালিকাভুক্ত। সেবা, সচলতা ও ভাড়া ফোনে নিশ্চিত করুন।','A public Rajshahi ambulance directory lists this provider name and contact number. Confirm service, availability and fare directly.','verified','[{"type":"public_local_directory","url":"https://www.rajdoc.com/ambulance/","claim":"RajDoc ambulance directory lists Simul Siam Ambulance Service with this phone number."}]',NULL,'directory-import','directory-import'),
('rajshahi-sadar-24-ambulance','২৪ অ্যাম্বুলেন্স রাজশাহী সার্ভিস','24 Ambulance Rajshahi Service','01911-125156','Rajshahi Sadar, Rajshahi; inter-district service','প্রতিষ্ঠানের প্রকাশিত রাজশাহী অ্যাম্বুলেন্স পাতায় রাজশাহী সদরের সেবা ও নম্বর উল্লেখ আছে। গাড়ির অবস্থান, প্রাপ্যতা ও ভাড়া ফোনে নিশ্চিত করুন।','The provider’s published Rajshahi ambulance page identifies Rajshahi Sadar coverage and this contact. Confirm vehicle location, availability and fare by phone.','verified','[{"type":"provider_website","url":"https://24ambulance.com/rajshahi-ambulance/","claim":"Provider page explicitly describes its ambulance service in Rajshahi Sadar and lists 01911-125156."}]',NULL,'directory-import','directory-import'),
('rajshahi-sadar-riad-ambulance','রিয়াদ অ্যাম্বুলেন্স সার্ভিস রাজশাহী','Riad Ambulance Service Rajshahi','01953-921890','Rajshahi Sadar, Rajshahi; nationwide inter-district service','প্রতিষ্ঠানের প্রকাশিত রাজশাহী সেবা পাতায় এই নম্বর দেওয়া আছে। গাড়ির অবস্থান, প্রাপ্যতা ও ভাড়া ফোনে নিশ্চিত করুন।','The provider’s published Rajshahi service page lists this contact. Confirm vehicle location, availability and fare by phone.','verified','[{"type":"provider_website","url":"https://www.riadambulance.com/rajshahi-ambulance-freezing-van-service-riad-ambulance/","claim":"Provider page advertises Rajshahi ambulance service and lists 01953 921890."}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT
  'emergency_service', e.id, e.service_name_bn, e.service_name_en,
  '["অ্যাম্বুলেন্স","অ্যাম্বুলেন্স সার্ভিস","জরুরি অ্যাম্বুলেন্স","রাজশাহী সদর"]',
  '["ambulance","ambulance service","emergency ambulance","Rajshahi Sadar"]',
  '["ambulance","ambulance service","rajshahi sadar"]',
  lower(e.service_name_bn||' '||coalesce(e.service_name_en,'')||' '||e.phone_number||' '||coalesce(e.coverage_area,'')),
  'Rajshahi',e.coverage_area,
  CASE WHEN e.id='rajshahi-sadar-quantum-freezing-ambulance' THEN 'ফ্রিজিং অ্যাম্বুলেন্স' ELSE 'অ্যাম্বুলেন্স' END,
  e.service_name_bn||' '||coalesce(e.service_name_en,'')||' '||e.phone_number||' '||coalesce(e.coverage_area,''),
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services e
WHERE e.id IN (
'rajshahi-sadar-rcc-free-ambulance',
'rajshahi-sadar-quantum-freezing-ambulance',
'rajshahi-sadar-royal-hospital-ambulance',
'rajshahi-sadar-simul-siam-ambulance',
'rajshahi-sadar-24-ambulance',
'rajshahi-sadar-riad-ambulance'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
