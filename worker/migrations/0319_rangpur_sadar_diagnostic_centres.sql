-- 0319: Publish ten source-backed diagnostic centres in Rangpur Sadar only.
-- Facility rows and their public-search index rows are inserted in one Turso transaction.
-- Contact numbers are directory-listed; reachability and same-day service availability are not guaranteed.

INSERT INTO facilities (
  id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
  phone_public_json,website,services_json,verification_status,source_refs_json,
  last_verified_at,created_by,updated_by
) VALUES
(
'rng26-popular-diagnostic','diagnostic_center','পপুলার ডায়াগনস্টিক সেন্টার লিমিটেড','Popular Diagnostic Centre Ltd.',
'বাড়ি ৭৭/১, রোড ১, ধাপ, জেল রোড, রংপুর','77/1, Road No-1, Dhap, Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur',
'["09666787813"]','https://www.populardiagnostic.com/rangpur',
'["Pathology and laboratory testing","Diagnostic imaging","Specialist consultation"]',
'verified',
'[{"publisher":"Popular Diagnostic Centre Ltd. (official)","source_url":"https://www.populardiagnostic.com/rangpur","claim":"Official Rangpur branch page confirms branch, Units 1 and 2, address and diagnostic services."},{"publisher":"MAWbiz","source_url":"https://www.mawbiz.com.bd/popular-diagnostic-centre-ltd-rangpur-u-1","claim":"Lists Rangpur branch hotline 09666 787813 and daily opening hours."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-labaid-diagnostic','diagnostic_center','ল্যাবএইড ডায়াগনস্টিক রংপুর','LABAID Diagnostic Rangpur',
'হাউস ৬৯, সেতু বন্ধন, রোড ১, ধাপ, জেল রোড, রংপুর','House 69, Setu Bandhan, Road 01, Dhap, Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur',
'["10606","+8801766663099","+8801766661480"]','https://www.labaiddiagnostics.com/branch/details/rangpur',
'["Pathology and laboratory testing","Radiology and imaging","X-ray","CT scan","MRI","ECG","ECHO","ETT","Ultrasonography"]',
'verified',
'[{"publisher":"LABAID Diagnostics (official)","source_url":"https://www.labaiddiagnostics.com/branch/details/rangpur","claim":"Official branch details confirm Rangpur branch, House 69, Road 1, Dhap Jail Road, branch email and phone 0176666-1480."},{"publisher":"LABAID official website","source_url":"https://labaid.com.bd/en/diagnostic/labaid-diagnostic-rangpur","claim":"Confirms address and contact 10606, 01766663099."},{"publisher":"Astha Life partner directory","source_url":"https://asthalife.com.bd/public/index.php/hospital-network?page=7&show=diagnostics","claim":"Lists Rangpur branch and pathology/radiology services."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-apollo-diagnostic','diagnostic_center','এ্যাপোলো ডায়াগনোস্টিক এন্ড ইমেজিং সেন্টার লিমিটেড','Apollo Diagnostic & Imaging Centre Ltd.',
'ধাপ, জেল রোড, রংপুর','Dhap, Jail Road, Rangpur City Corporation, Rangpur 5400',
'Rangpur Sadar','Rangpur','Rangpur',
'["01733008088","01733008087","052161909","052165842"]',NULL,
'["Pathology and blood tests","Radiology and imaging","CT scan","Ultrasonography","X-ray"]',
'verified',
'[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?alias_columns_csv=ID%2CName%2CName+%28Bangla%29%2CCode%2CEmail%2CAgency%2CType%2CDivision%2CDistrict%2CCity+Corporation%2CUpazila%2CPaurasava%2CUnion%2CPrivate&columns_csv=id%2Cname%2Cname_bn%2Ccode%2Cemail_1%2Cfacility_agency_name%2Cfacility_type_name%2Cdivision_name%2Cdistrict_name%2Ccity_corporation_name%2Cupazila_name%2Cpaurasava_name%2Cunion_name%2Cis_private&is_active=1&page=594&submit=Run","claim":"DGHS registry lists Apollo Diagnostic & Imaging Centre Ltd., Rangpur Sadar, facility code 10031215 and apollornp@yahoo.com."},{"publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/hospital/apollo-diagnostic-imaging-centre-ltd-rangpur","claim":"Lists Dhap Jail Road address and contact numbers 01733-008088, 01733-008087, 0521-61909 and 0521-65842; notes registry code 10031215."},{"publisher":"deho.ai","source_url":"https://deho.ai/facilities/apollo-diagnostic-imaging-centre-ltd-3ffded90a2","claim":"Describes pathology, blood tests, radiology, CT, ultrasound and X-ray services."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-prescription-point','diagnostic_center','প্রেসক্রিপশন পয়েন্ট ডায়াগনস্টিক সেন্টার','Prescription Point Diagnostic Center',
'বাড়ি ৯, ধাপ রোড/জেল রোড, রংপুর সদর','House 9, Dhap Road, Jail Road, Rangpur Sadar',
'Rangpur Sadar','Rangpur','Rangpur',
'["01711143291"]','https://www.facebook.com/PrescriptionPointDiagnosticCenter/',
'["Diagnostic testing","Digital X-ray","Ultrasonography","CT scan","Specialist consultation"]',
'verified',
'[{"publisher":"Department of Inspection for Factories and Establishments (DIFE)","source_url":"https://lima.dife.gov.bd/public-report/establishment/102417","claim":"Government establishment record identifies Prescription Point Diagnostic Center at Jail Road, Dhap, Rangpur Sadar and lists it in the diagnostic-centre sector."},{"publisher":"MAWbiz","source_url":"https://www.mawbiz.com.bd/prescription-point-diagnostic-center","claim":"Lists House 9, Dhap Road, phone 01711-143291, email rasselhaider@yahoo.com, daily hours and diagnostic/radiology services."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-quality-diagnostic','diagnostic_center','কোয়ালিটি ডায়াগনষ্টিক সেন্টার','Quality Diagnostic Centre',
'আর কে রোড, ধাপ, ক্যান্টনমেন্ট পাবলিক স্কুলের বিপরীতে, রংপুর','R.K. Road, Dhap, opposite Cantonment Public School, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur',
'["01309002298","01791850626"]',NULL,
'["Diagnostic testing","Pathology","Specialist consultation"]',
'verified',
'[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?alias_columns_csv=Id%2CName%2CName+%28Bangla%29%2CCode%2CEmail%2CAgency%2CType%2CDivision%2CDistrict%2CCity+Corporation%2CUpazila%2CPaurasava%2CUnion%2CPrivate&columns_csv=id%2Cname%2Cname_bn%2Ccode%2Cemail_1%2Cfacility_agency_name%2Cfacility_type_name%2Cdivision_name%2Cdistrict_name%2Ccity_corporation_name%2Cupazila_name%2Cpaurasava_name%2Cunion_name%2Cis_private&is_active=1&page=644&submit=Run","claim":"DGHS registry lists Quality Diagnostic Centre, Rangpur Sadar, code 10033749 and qualitydiagnosticcentre@gmail.com."},{"publisher":"RatingsBD","source_url":"https://ratings.com.bd/hospital/quality-diagnostic-center-rangpur/","claim":"Lists Dhap, R.K. Road address and contact 01309002298."},{"publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/hospital/quality-diagnostic-centre-rangpur","claim":"Lists R.K. Road, Dhap address and contact 01309-002298."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-metro-lab','diagnostic_center','মেট্রো ল্যাব ইমেজিং এ্যান্ড ডায়াগনোষ্টিক সেন্টার','Metro Lab Imaging & Diagnostic Center',
'ধাপ, জেল রোড, রংপুর সদর','Dhap Jail Road, Sadar, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur',
'["01715235023"]',NULL,
'["Diagnostic imaging","Laboratory testing"]',
'verified',
'[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/28067/profile?tab=detailed-information","claim":"Government facility profile confirms Metro Lab Imaging & Diagnostic Center, Rangpur Sadar, address Dhap Jail Road, mobile 01715235023 and registry code 10028479."},{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?alias_columns_csv=Id%2CName%2CName+%28Bangla%29%2CCode%2CEmail%2CAgency%2CType%2CDivision%2CDistrict%2CCity+Corporation%2CUpazila%2CPaurasava%2CUnion%2CPrivate&columns_csv=id%2Cname%2Cname_bn%2Ccode%2Cemail_1%2Cfacility_agency_name%2Cfacility_type_name%2Cdivision_name%2Cdistrict_name%2Ccity_corporation_name%2Cupazila_name%2Cpaurasava_name%2Cunion_name%2Cis_private&is_active=1&page=539&submit=Run","claim":"Lists official email shahid73labaid@gmail.com and facility code 10028479."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-lab-merin','diagnostic_center','ল্যাব মেরিন ডায়াগনস্টিক সেন্টার','Lab Merin Diagnostic Centre',
'৮ম তলা মসজিদ, ধাপ মেডিকেল মোড়, রংপুর','8th Floor Mosque, Dhap Medical More, Rangpur 5400',
'Rangpur Sadar','Rangpur','Rangpur',
'["01774163272"]','https://labzone-diagnostic-rangpure.jimdosite.com/',
'["Diagnostic imaging","Ultrasonography"]',
'verified',
'[{"publisher":"FindHealthClinics","source_url":"https://www.findhealthclinics.org/BD/Rangpur/110659808139633/Lab-Merin-Diagnostic--Centre-Rangpur","claim":"Lists Lab Merin Diagnostic Centre at 8th Floor Mosque, Dhap Medical More, phone +8801774163272 and website."},{"publisher":"DGHS registry listing as summarized by local directory","source_url":"https://deho.ai/","claim":"Lab Merin Diagnostic is listed as a Rangpur diagnostic facility, registry code 10039164."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-central-laboratory','diagnostic_center','সেন্ট্রাল ল্যাবরেটরী','Central Laboratory',
'০৯ ধাপ রোড, রংপুর','09 Dhaap Road, Rangpur 5400',
'Rangpur Sadar','Rangpur','Rangpur',
'["01759063634"]',NULL,
'["Medical diagnostic imaging","Laboratory testing","Pathology"]',
'verified',
'[{"publisher":"BizSouthAsia business listing","source_url":"https://www.bizsouthasia.com/BD/central-laboratory_3A-01759-063634","claim":"Lists Central Laboratory at 09 Dhaap Road, Rangpur 5400, phone 01759-063634 and diagnostic imaging category."},{"publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/hospital/central-laboratory-rangpur","claim":"Identifies Central Laboratory as a diagnostic centre in Rangpur Sadar and cites DGHS registry code 10027587."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-help-diagnostic','diagnostic_center','হেল্প ডায়াগনস্টিক','Help Diagnostic',
'বাড়ি ১৮, রোড ০১, স্বপ্ন সুপার শপের বিপরীতে, রংপুর','House 18, Road 01, opposite Swapno Super Shop, Rangpur 5402',
'Rangpur Sadar','Rangpur','Rangpur',
'["01773310333"]',NULL,
'["Diagnostic testing","Consultation"]',
'verified',
'[{"publisher":"DGHS Facility Registry","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/reports/organization-list?alias_columns_csv=Id%2CName%2CName+%28Bangla%29%2CCode%2CEmail%2CAgency%2CType%2CDivision%2CDistrict%2CCity+Corporation%2CUpazila%2CPaurasava%2CUnion%2CPrivate&columns_csv=id%2Cname%2Cname_bn%2Ccode%2Cemail_1%2Cfacility_agency_name%2Cfacility_type_name%2Cdivision_name%2Cdistrict_name%2Ccity_corporation_name%2Cupazila_name%2Cpaurasava_name%2Cunion_name%2Cis_private&is_active=1&page=672&submit=Run","claim":"DGHS registry lists HELP DIAGNOSTIC, Rangpur Sadar, code 10035151 and helpdiagnosticrng@gmail.com."},{"publisher":"Google business listing","source_url":"https://www.google.com/maps/search/?api=1&query=Help+Diagnostic+Rangpur","claim":"Lists House 18, Road 01, opposite Swapno Super Shop and phone 01773-310333."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
),
(
'rng26-ideal-health-city-diagnostic','diagnostic_center','আইডিয়াল হেলথ সিটি (ডায়াগনস্টিক)','Ideal Health City (Diagnostic)',
'৬/৭ ট্রিটমেন্ট টাওয়ার, ধাপ, জেল রোড, রংপুর','6/7 Treatment Tower, Dhap, Jail Road, Rangpur',
'Rangpur Sadar','Rangpur','Rangpur',
'["01988877800","02589964402","052156780","052156812"]','https://idmc.com.bd/',
'["Pathology","Diagnostic testing","Blood bank"]',
'verified',
'[{"publisher":"Ideal Diagnostic & Medical Center (official)","source_url":"https://idmc.com.bd/","claim":"Official website identifies Rangpur office as IDEAL HEALTH CITY (DIAGNOSTIC), 6/7 Treatment Tower, Dhap, Jail Road, phone 02589964402 and 01988877800, email idealhealthcity@gmail.com."},{"publisher":"Ideal Health City (official)","source_url":"https://ihcr.com.bd/index.php","claim":"Lists pathology and blood bank services and Rangpur branch address/contact."}]',
strftime('%Y-%m-%dT%H:%M:%fZ','now'),'directory-import','directory-import'
);

INSERT INTO search_index (
  entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
  aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
  searchable_text,updated_at
)
SELECT
  'facility',f.id,f.name_bn,f.name_en,
  CASE f.id
    WHEN 'rng26-popular-diagnostic' THEN '["পপুলার","পপুলার ডায়াগনস্টিক","popular diagnostic"]'
    WHEN 'rng26-labaid-diagnostic' THEN '["ল্যাবএইড","ল্যাব এইড","labaid diagnostic"]'
    WHEN 'rng26-apollo-diagnostic' THEN '["এ্যাপোলো","অ্যাপোলো ডায়াগনস্টিক","apollo diagnostic rangpur"]'
    WHEN 'rng26-prescription-point' THEN '["প্রেসক্রিপশন পয়েন্ট","prescription point"]'
    WHEN 'rng26-quality-diagnostic' THEN '["কোয়ালিটি ডায়াগনস্টিক","quality diagnostic"]'
    WHEN 'rng26-metro-lab' THEN '["মেট্রো ল্যাব","metro lab"]'
    WHEN 'rng26-lab-merin' THEN '["ল্যাব মেরিন","lab merin","lab marine"]'
    WHEN 'rng26-central-laboratory' THEN '["সেন্ট্রাল ল্যাব","central lab"]'
    WHEN 'rng26-help-diagnostic' THEN '["হেল্প ডায়াগনস্টিক","help diagnostic"]'
    ELSE '["আইডিয়াল হেলথ সিটি","ideal diagnostic","ideal health city"]'
  END,
  '[]',
  '[]',
  lower(f.name_bn||' '||coalesce(f.name_en,'')||' '||coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||f.city||' '||f.district||' '||f.area||' '||f.phone_public_json),
  f.district,f.area,'diagnostic_center',
  f.name_bn||' '||coalesce(f.name_en,'')||' '||coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||f.city||' '||f.district||' '||f.area||' '||f.phone_public_json,
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM facilities f
WHERE f.id IN (
'rng26-popular-diagnostic','rng26-labaid-diagnostic','rng26-apollo-diagnostic',
'rng26-prescription-point','rng26-quality-diagnostic','rng26-metro-lab',
'rng26-lab-merin','rng26-central-laboratory','rng26-help-diagnostic',
'rng26-ideal-health-city-diagnostic'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
aliases_banglish_json=excluded.aliases_banglish_json,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

-- Re-trigger isolated Rangpur Sadar diagnostic-centre publication after workflow syntax correction.
