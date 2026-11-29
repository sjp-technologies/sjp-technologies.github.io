-- DGHS Facility Registry: Chattogram consultancy and diagnostic centres.
-- Kept separate from hospitals/clinics by facility_type='diagnostic_center'.
-- All records pending_review; do not expose publicly until manually verified.
-- Development database only.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
('dghs-facility-30445','diagnostic_center','আলী শাহ ডায়াগনস্টিক এন্ড স্পেশালিস্ট ডক্টরস কনসালটেশন সেন্টার লিঃ','Ali Shah Diagnostic And Specialist Doctors Consultation Centre Ltd','খুলশী, চট্টগ্রাম','Khulshi, Chattogram','Khulshi','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 30445 / code 10030857","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=587&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed'),
('dghs-facility-30446','diagnostic_center','এএফসি হেলথ - ফোর্টিস হার্ট ইনস্টিটিউট (চট্টগ্রাম ইউনিট)','AFC Health - Fortis Heart Institute (Chittagong Unit)','পাঁচলাইশ, চট্টগ্রাম','Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 30446 / code 10030858","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=587&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed'),
('dghs-facility-35599','diagnostic_center','গনি হসপিটাল লিমিটেড এন্ড ডায়াগনস্টিক সেন্টার','GANI HOSPITAL LIMITED & DIAGNOSTIC CENTER','হাটহাজারী, চট্টগ্রাম','Hathazari, Chattogram','Hathazari','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 35599 / code 10036011","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=690&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
('facility','dghs-facility-30445','আলী শাহ ডায়াগনস্টিক এন্ড স্পেশালিস্ট ডক্টরস কনসালটেশন সেন্টার লিঃ','Ali Shah Diagnostic And Specialist Doctors Consultation Centre Ltd','["আলী শাহ ডায়াগনস্টিক","আলী শাহ ডায়াগনস্টিক সেন্টার"]','["Ali Shah Diagnostic Centre"]','["ali shah diagnostic centre"]','আলী শাহ ডায়াগনস্টিক ali shah diagnostic specialist doctors consultation centre khulshi chattogram','Chattogram','Khulshi','diagnostic_center','আলী শাহ ডায়াগনস্টিক Ali Shah Diagnostic And Specialist Doctors Consultation Centre Khulshi Chattogram'),
('facility','dghs-facility-30446','এএফসি হেলথ - ফোর্টিস হার্ট ইনস্টিটিউট (চট্টগ্রাম ইউনিট)','AFC Health - Fortis Heart Institute (Chittagong Unit)','["এএফসি হেলথ ফোর্টিস","ফোর্টিস হার্ট ইনস্টিটিউট"]','["AFC Health Fortis Heart Institute"]','["afc health fortis heart institute ctg"]','এএফসি হেলথ ফোর্টিস হার্ট ইনস্টিটিউট afc health fortis heart institute panchlaish chattogram','Chattogram','Panchlaish','diagnostic_center','এএফসি হেলথ ফোর্টিস হার্ট ইনস্টিটিউট AFC Health Fortis Heart Institute Panchlaish Chattogram'),
('facility','dghs-facility-35599','গনি হসপিটাল লিমিটেড এন্ড ডায়াগনস্টিক সেন্টার','GANI HOSPITAL LIMITED & DIAGNOSTIC CENTER','["গনি হাসপাতাল","গনি ডায়াগনস্টিক"]','["Gani Hospital Diagnostic Center"]','["gani hospital diagnostic center"]','গনি হসপিটাল ডায়াগনস্টিক সেন্টার gani hospital diagnostic center hathazari chattogram','Chattogram','Hathazari','diagnostic_center','গনি হসপিটাল লিমিটেড এন্ড ডায়াগনস্টিক সেন্টার GANI HOSPITAL Hathazari Chattogram');
