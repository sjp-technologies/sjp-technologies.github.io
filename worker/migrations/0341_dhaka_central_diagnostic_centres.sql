-- 0341: Add ten DGHS-registered diagnostic centres in central Dhaka (Dhaka District) only.
-- "Dhaka Sadar" is represented by the registered central-city localities below; no suburban upazilas are included.
-- Only facilities and their public search-index rows are changed.
INSERT INTO facilities (
 id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
 phone_public_json,website,services_json,verification_status,source_refs_json,
 last_verified_at,created_by,updated_by
) VALUES
('dghs-facility-32049','diagnostic_center','সেন্ট্রাল হাসপাতাল লিমিটেড','Central Hospital Limited','Dhanmondi, Dhaka','Dhanmondi, Dhaka','Dhanmondi','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/32049/profile?tab=detailed-information","claim":"DGHS facility 32049, code 10032461; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Dhanmondi. Registry name: Central Hospital Limited. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-32087','diagnostic_center','নিউ লাইফ হাসপাতাল প্রাইভেট লিমিটেড','New Life Hospital (pvt) Ltd','Dhanmondi, Dhaka','Dhanmondi, Dhaka','Dhanmondi','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/32087/profile?tab=detailed-information","claim":"DGHS facility 32087, code 10032499; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Dhanmondi. Registry name: New Life Hospital (pvt) Ltd. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-38810','diagnostic_center','ওয়ান প্লাস মেডিকেল সেন্টার','ONE PLUS MEDICAL CENTER.','Paltan, Dhaka','Paltan, Dhaka','Paltan','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/38810/profile?tab=detailed-information","claim":"DGHS facility 38810, code 10039222; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Paltan. Registry name: ONE PLUS MEDICAL CENTER.. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-38812','diagnostic_center','অন কেয়ার ডায়াগনস্টিক সেন্টার','On Care Diagnostic Centre','Paltan, Dhaka','Paltan, Dhaka','Paltan','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/38812/profile?tab=detailed-information","claim":"DGHS facility 38812, code 10039224; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Paltan. Registry name: On Care Diagnostic Centre. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-30739','diagnostic_center','লাইফ ডায়াগনস্টিক সেন্টার লিমিটেড','LIFE DIAGNOSTIC CENTRE LIMITED','Paltan, Dhaka','Paltan, Dhaka','Paltan','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/30739/profile?tab=detailed-information","claim":"DGHS facility 30739, code 10031151; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Paltan. Registry name: LIFE DIAGNOSTIC CENTRE LIMITED. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-29246','diagnostic_center','জেনেসিস ডায়াগনস্টিক সেন্টার','Genesis Diagnostic Centre','Banani, Dhaka','Banani, Dhaka','Banani','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/29246/profile?tab=detailed-information","claim":"DGHS facility 29246, code 10029658; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Banani. Registry name: Genesis Diagnostic Centre. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-38506','diagnostic_center','কার্বন মেডিকেল সেন্টার','Carbon Medical Center','Shahbag, Dhaka','Shahbag, Dhaka','Shahbag','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/38506/profile?tab=detailed-information","claim":"DGHS facility 38506; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Shahbag. Registry name: Carbon Medical Center. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-30438','diagnostic_center','ডা. এ জি খান ডায়াগনস্টিক সেন্টার','Dr A G Khan Diagnostic center','New Market, Dhaka','New Market, Dhaka','New Market','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/30438/profile?tab=detailed-information","claim":"DGHS facility 30438, code 10030850; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality New Market. Registry name: Dr A G Khan Diagnostic center. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-32062','diagnostic_center','প্যারাডাইস ডায়াগনস্টিক সেন্টার','PARADISE DIAGNOSTIC CENTRE','Chak Bazar, Dhaka','Chak Bazar, Dhaka','Chak Bazar','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/32062/profile?tab=detailed-information","claim":"DGHS facility 32062, code 10032474; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Chak Bazar. Registry name: PARADISE DIAGNOSTIC CENTRE. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1'),
('dghs-facility-37951','diagnostic_center','মডার্ন মেডিকেল সেন্টার','Modern Medical Center','Paltan, Dhaka','Paltan, Dhaka','Paltan','Dhaka','Dhaka','[]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/37951/profile?tab=detailed-information","claim":"DGHS facility 37951, code 10038363; registered Consultancy & Diagnostic Center, Dhaka Division, Dhaka District, locality Paltan. Registry name: Modern Medical Center. Street address and phone not independently confirmed; not invented."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'dhaka-central-diagnostic-batch-1','dhaka-central-diagnostic-batch-1')
ON CONFLICT(id) DO UPDATE SET
 facility_type=excluded.facility_type,name_bn=excluded.name_bn,name_en=excluded.name_en,
 address_bn=CASE WHEN excluded.address_bn<>'' THEN excluded.address_bn ELSE facilities.address_bn END,
 address_en=CASE WHEN excluded.address_en<>'' THEN excluded.address_en ELSE facilities.address_en END,
 area=excluded.area,city=excluded.city,district=excluded.district,
 phone_public_json=CASE WHEN excluded.phone_public_json<>'[]' THEN excluded.phone_public_json ELSE facilities.phone_public_json END,
 website=CASE WHEN excluded.website<>'' THEN excluded.website ELSE facilities.website END,
 services_json=excluded.services_json,verification_status=excluded.verification_status,
 source_refs_json=excluded.source_refs_json,last_verified_at=excluded.last_verified_at,
 updated_by='dhaka-central-diagnostic-batch-1';

INSERT INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
 searchable_text,updated_at
)
SELECT 'facility',f.id,f.name_bn,f.name_en,'[]','[]','[]',
 lower(coalesce(f.name_bn,'')||' '||coalesce(f.name_en,'')||' '||
       coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||
       coalesce(f.city,'')||' '||coalesce(f.district,'')||' '||
       coalesce(f.area,'')||' '||coalesce(f.phone_public_json,'')),
 f.district,f.area,'diagnostic_center',
 coalesce(f.name_bn,'')||' '||coalesce(f.name_en,'')||' '||
 coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||
 coalesce(f.city,'')||' '||coalesce(f.district,'')||' '||
 coalesce(f.area,'')||' '||coalesce(f.phone_public_json,''),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM facilities f WHERE f.id IN ('dghs-facility-32049','dghs-facility-32087','dghs-facility-38810','dghs-facility-38812','dghs-facility-30739','dghs-facility-29246','dghs-facility-38506','dghs-facility-30438','dghs-facility-32062','dghs-facility-37951')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,
 normalized_tokens=excluded.normalized_tokens,district=excluded.district,
 area=excluded.area,specialty_or_category=excluded.specialty_or_category,
 searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

-- Trigger dedicated Dhaka central diagnostic publication workflow.

-- Trigger isolated Dhaka diagnostic-centre production publication.

-- Workflow trigger: execute the already-reviewed idempotent 0341 migration after YAML repair.
