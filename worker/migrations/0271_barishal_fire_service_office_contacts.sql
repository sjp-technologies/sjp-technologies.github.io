-- 0271: Complete Barishal's requested 20-contact batch.
-- Adds the two official Barishal Fire Service divisional office contacts omitted from 0264.
-- These are institutional emergency contacts, not dedicated ambulance booking lines.
INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('bar26-fire-deputy-director','বরিশাল ফায়ার সার্ভিস বিভাগীয় উপপরিচালকের জরুরি যোগাযোগ','Barishal Fire Service Deputy Director Office Contact','01901-020160','Barishal district','ফায়ার সার্ভিস ও সিভিল ডিফেন্সের সরকারি প্রকাশিত বিভাগীয় অফিস যোগাযোগ নম্বর; এটি অ্যাম্বুলেন্স বুকিং নম্বর নয়। অগ্নি, উদ্ধার বা জরুরি সহায়তার জন্য প্রযোজ্য অফিসে যোগাযোগ করুন।','Officially published divisional office contact for Fire Service and Civil Defence; not an ambulance booking number. Contact the relevant office for fire, rescue or emergency assistance.','verified','[{"type":"government_fire_service_pdf","url":"https://objectstorage.ap-dcc-gazipur-1.oraclecloud15.com/n/axvjbnqprylg/b/V2Ministry/o/office-fireservice/2026/7/7a0d6be2-c891-44ed-bfdd-7637e218273f.pdf","claim":"Official Barishal divisional Deputy Director mobile contact."}]',NULL,'directory-import','directory-import'),
('bar26-fire-assistant-director','বরিশাল ফায়ার সার্ভিস বিভাগীয় সহকারী পরিচালকের জরুরি যোগাযোগ','Barishal Fire Service Assistant Director Office Contact','01901-020162','Barishal district','ফায়ার সার্ভিস ও সিভিল ডিফেন্সের সরকারি প্রকাশিত বিভাগীয় অফিস যোগাযোগ নম্বর; এটি অ্যাম্বুলেন্স বুকিং নম্বর নয়। অগ্নি, উদ্ধার বা জরুরি সহায়তার জন্য প্রযোজ্য অফিসে যোগাযোগ করুন।','Officially published divisional office contact for Fire Service and Civil Defence; not an ambulance booking number. Contact the relevant office for fire, rescue or emergency assistance.','verified','[{"type":"government_fire_service_pdf","url":"https://objectstorage.ap-dcc-gazipur-1.oraclecloud15.com/n/axvjbnqprylg/b/V2Ministry/o/office-fireservice/2026/7/7a0d6be2-c891-44ed-bfdd-7637e218273f.pdf","claim":"Official Barishal divisional Assistant Director mobile contact."}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT 'emergency_service',e.id,e.service_name_bn,e.service_name_en,
'["ফায়ার সার্ভিস","জরুরি যোগাযোগ","বরিশাল ফায়ার সার্ভিস"]',
'["fire service","emergency contact","Barishal Fire Service"]',
'["fire service","barishal fire service","emergency contact"]',
lower(e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area),
'Barishal',e.coverage_area,'ফায়ার সার্ভিস ও জরুরি যোগাযোগ',
e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area,
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services e WHERE e.id IN ('bar26-fire-deputy-director','bar26-fire-assistant-director')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
