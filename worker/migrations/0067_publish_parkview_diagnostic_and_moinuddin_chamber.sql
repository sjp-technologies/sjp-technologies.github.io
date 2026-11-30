-- Publish a DGHS-listed diagnostic unit at Parkview and an independently sourced
-- chamber listing for a CMC Medicine faculty member.
-- Government source verifies facility registration/type and CMC faculty identity;
-- provider source verifies branch services/contact and chamber schedule separately.

INSERT OR IGNORE INTO facilities
(id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,phone_public_json,website,services_json,verification_status,source_refs_json,last_verified_at,created_by,updated_by,geography_node_id)
VALUES
('ctg-diagnostic-parkview-panchlaish','diagnostic_center','পার্কভিউ ডায়াগনস্টিক সেন্টার','Parkview Diagnostic Center','৯৪/১০৩, কাতালগঞ্জ রোড, পাঁচলাইশ, চট্টগ্রাম','94/103, Katalganj Road, Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','["10619","09610818888","01894713301","01894713302","01894713303"]','https://parkview.com.bd/','["Pathology laboratory","Radiology and imaging","CT scan","MRI","Ultrasonography","Digital X-ray","ECG","Endoscopy","Colonoscopy"]','verified',
'[{"title":"DGHS Facility Registry — PARKVIEW DIAGNOSTIC CENTER, facility code 10033529","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=640&submit=Run","accessed_at":"2026-12-01"},{"title":"Parkview Hospital — official contact and diagnostic services","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/contact/","accessed_at":"2026-12-01"},{"title":"Parkview Hospital — official medical services","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/services/","accessed_at":"2026-12-01"}]',
'2026-12-01T00:00:00Z','system-curation','system-curation','geo-ctg-area-panchlaish');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,geography_node_id)
VALUES
('facility','ctg-diagnostic-parkview-panchlaish','পার্কভিউ ডায়াগনস্টিক সেন্টার','Parkview Diagnostic Center','["পার্কভিউ","পার্কভিউ হাসপাতাল"]','["Parkview Hospital","Parkview Diagnostic"]','["parkview diagnostic","parkview hospital","parkview"]',
'পার্কভিউ ডায়াগনস্টিক সেন্টার parkview diagnostic center parkview hospital pathology radiology imaging panchlaish chattogram',
'Chattogram','Panchlaish','diagnostic_center','পার্কভিউ ডায়াগনস্টিক সেন্টার Parkview Diagnostic Center Parkview Hospital pathology laboratory radiology imaging CT MRI ultrasonography digital x-ray ECG endoscopy colonoscopy Panchlaish Chattogram','geo-ctg-area-panchlaish');

-- CMC's official Medicine roster lists Dr. Mohammed Moinuddin Chowdhury
-- as Associate Professor, FCPS. Parkview's own consultant page independently
-- lists Dr. Mohammad Moinuddin Chowdhury's chamber, room and visiting hours.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"303","days":"Saturday, Monday, Wednesday; Sunday, Tuesday, Thursday","hours":"Saturday, Monday, Wednesday 4:00 PM–8:00 PM; Sunday, Tuesday, Thursday 8:00 PM–10:00 PM; Friday off","appointment_phone":"10619 / +8809610818888","source_url":"https://parkview.com.bd/our-consultant-doctors/"}]',
appointment_phone_public='10619; +8809610818888',
source_refs_json=json_insert(
  COALESCE(source_refs_json,'[]'),
  '$[#]',
  json('{"title":"Parkview Hospital — official consultant doctor and chamber schedule","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-01"}')
),
last_verified_at='2026-12-01T00:00:00Z',
updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
updated_by='system-curation'
WHERE id='cmc-medicine-mohammed-moinuddin-chowdhury'
  AND verification_status='verified';

UPDATE search_index
SET searchable_text=COALESCE(searchable_text,'')||' Parkview Hospital Limited Katalganj Panchlaish room 303 10619 09610818888 Saturday Monday Wednesday Sunday Tuesday Thursday',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-medicine-mohammed-moinuddin-chowdhury';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES
('system-curation','publish_verified_parkview_diagnostic_centre','facility','ctg-diagnostic-parkview-panchlaish',
'{"facility_code":"10033529","sources":["DGHS Facility Registry","Parkview official website"],"geography_node_id":"geo-ctg-area-panchlaish","verification_status":"verified"}'),
('system-curation','publish_official_chamber_details','doctor','cmc-medicine-mohammed-moinuddin-chowdhury',
'{"chambers":1,"facility":"Parkview Hospital Limited","room":"303","source":"Parkview official consultant page","identity_source":"Official CMC Medicine faculty roster","bmdc_check_status":"not_checked"}');
