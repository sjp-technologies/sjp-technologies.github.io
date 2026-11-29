-- DGHS Facility Registry: CSTC Hospital, Panchlaish, Chattogram.
-- Corrected after cross-checking migration 0012: Panchlaish Shishu & General Hospital (ID 37239)
-- was already present there, so it is not duplicated here.
-- This migration now seeds a distinct DGHS facility record: CSTC Hospital (ID 25206).
-- Only registry-confirmed name, Bengali name, facility type, code and upazila are stored.
-- No street address, phone, website or services inferred.
-- Record remains pending_review pending manual verification.
-- Development branch / isolated Dev D1 only.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
('dghs-facility-25206','hospital','সিএসটিসি হাসপাতাল','CSTC Hospital','পাঁচলাইশ, চট্টগ্রাম','Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 25206 / code 10025618","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?alias_columns_csv=Id%2CName%2CName+%28Bangla%29%2CCode%2CAgency%2CType%2CDivision%2CDistrict%2CCity+Corporation%2CUpazila%2CPaurasava%2CUnion%2CPrivate&columns_csv=id%2Cname%2Cname_bn%2Ccode%2Cfacility_agency_name%2Cfacility_type_name%2Cdivision_name%2Cdistrict_name%2Ccity_corporation_name%2Cupazila_name%2Cpaurasava_name%2Cunion_name%2Cis_private&is_active=1&page=482&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
('facility','dghs-facility-25206','সিএসটিসি হাসপাতাল','CSTC Hospital','["সিএসটিসি হাসপাতাল","সিএসটিসি"]','["CSTC Hospital","CSTC Hospital Panchlaish"]','["cstc hospital","cstc panchlaish","cstc chattogram"]','সিএসটিসি হাসপাতাল cstc hospital panchlaish chattogram','Chattogram','Panchlaish','hospital','সিএসটিসি হাসপাতাল CSTC Hospital Panchlaish Chattogram hospital clinic');
