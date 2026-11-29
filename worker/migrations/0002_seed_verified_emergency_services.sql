-- Seed only government-published national emergency contacts.
-- Pending records are intentionally not exposed by the verified-only search API.

INSERT OR IGNORE INTO emergency_services (
  id, service_name_bn, service_name_en, phone_number, coverage_area,
  operating_notes_bn, operating_notes_en, verification_status,
  source_refs_json, last_verified_at
) VALUES
(
  'bd-national-emergency-999',
  'জাতীয় জরুরি সেবা',
  'National Emergency Service',
  '999',
  'বাংলাদেশ',
  'পুলিশ, ফায়ার সার্ভিস ও অ্যাম্বুলেন্স-সংক্রান্ত জরুরি সহায়তা। সরকারি তথ্য অনুযায়ী ২৪ ঘণ্টা চালু এবং যেকোনো ফোন থেকে বিনামূল্যে কল করা যায়।',
  'Police, fire service and ambulance-related emergency assistance. The government portal states it is available 24/7 and calls are free from any phone.',
  'verified',
  '[{"url":"https://bangladesh.gov.bd/pages/static-pages/69a55ba386514399668e4e89","publisher":"বাংলাদেশ জাতীয় তথ্য বাতায়ন","claim":"999 is the national emergency number for police, fire service and ambulance; 24/7 and free."}]',
  '2026-11-29T00:00:00Z'
),
(
  'bd-fire-service-102',
  'ফায়ার সার্ভিস হটলাইন',
  'Fire Service Hotline',
  '102',
  'বাংলাদেশ',
  'ফায়ার সার্ভিস ও সিভিল ডিফেন্সের জরুরি সহায়তার হটলাইন। সরকারি জাতীয় তথ্য বাতায়নে সকল অপারেটর থেকে কল করার তথ্য দেওয়া আছে।',
  'Emergency hotline for Fire Service and Civil Defence. The government portal says it can be called from all mobile operators.',
  'verified',
  '[{"url":"https://bangladesh.gov.bd/pages/static-pages/69a55ba386514399668e4e89","publisher":"বাংলাদেশ জাতীয় তথ্য বাতায়ন","claim":"102 is the Fire Service and Civil Defence emergency hotline."},{"url":"https://fireservice.gov.bd/","publisher":"ফায়ার সার্ভিস ও সিভিল ডিফেন্স অধিদপ্তর","claim":"Official Fire Service website linked by the national portal."}]',
  '2026-11-29T00:00:00Z'
),
(
  'bd-health-call-centre-16263',
  'স্বাস্থ্য বাতায়ন',
  'Shastho Batayon Health Call Centre',
  '16263',
  'বাংলাদেশ',
  'স্বাস্থ্য অধিদপ্তরের ওয়েবসাইটে স্বাস্থ্য কল সেন্টার হিসেবে তালিকাভুক্ত। সাম্প্রতিক সময়ে সেবা সাময়িক বন্ধ থাকার সংবাদ পাওয়া গেছে; কার্যক্রমের বর্তমান অবস্থা পুনরায় নিশ্চিত না হওয়া পর্যন্ত জনসাধারণের সার্চে দেখানো হবে না।',
  'Listed by DGHS as the national health call centre. Recent reporting indicated a temporary interruption; current operational status must be reconfirmed before public display.',
  'pending_review',
  '[{"url":"https://dghs.gov.bd/","publisher":"স্বাস্থ্য অধিদপ্তর (DGHS)","claim":"DGHS currently lists the 16263 health call centre and links its telemedicine service."},{"url":"https://www.thedailystar.net/news/bangladesh/news/national-health-hotline-be-back-service-within-days-4325906","publisher":"The Daily Star","claim":"Reported a temporary service interruption in November 2026 and a planned resumption."}]',
  NULL
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en,
  aliases_bn_json, aliases_en_json, aliases_banglish_json,
  normalized_tokens, district, area, specialty_or_category,
  searchable_text, updated_at
) VALUES
(
  'emergency_service', 'bd-national-emergency-999',
  'জাতীয় জরুরি সেবা ৯৯৯', 'National Emergency Service 999',
  '["জরুরি নম্বর","জাতীয় জরুরি নম্বর","পুলিশ","অ্যাম্বুলেন্স","ফায়ার সার্ভিস"]',
  '["emergency number","national emergency","police","ambulance","fire service"]',
  '["joruri number","jatiyo joruri sheba","999"]',
  'জাতীয় জরুরি সেবা ৯৯৯ emergency national police ambulance fire',
  NULL, NULL, 'জাতীয় জরুরি সেবা',
  'জাতীয় জরুরি সেবা ৯৯৯ National Emergency Service 999 জরুরি নম্বর পুলিশ অ্যাম্বুলেন্স ফায়ার সার্ভিস emergency number police ambulance fire service',
  '2026-11-29T00:00:00Z'
),
(
  'emergency_service', 'bd-fire-service-102',
  'ফায়ার সার্ভিস হটলাইন ১০২', 'Fire Service Hotline 102',
  '["আগুন","অগ্নিকাণ্ড","ফায়ার সার্ভিস","উদ্ধার"]',
  '["fire","fire service","fire emergency","rescue"]',
  '["fire service","agun","ogni kand","uddhar"]',
  'ফায়ার সার্ভিস ১০২ fire service hotline rescue',
  NULL, NULL, 'ফায়ার সার্ভিস',
  'ফায়ার সার্ভিস হটলাইন ১০২ Fire Service Hotline 102 আগুন অগ্নিকাণ্ড উদ্ধার fire emergency rescue',
  '2026-11-29T00:00:00Z'
);
