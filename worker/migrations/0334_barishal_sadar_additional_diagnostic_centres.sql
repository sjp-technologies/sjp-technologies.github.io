-- 0334: Add ten additional DGHS-listed diagnostic facilities in Barishal Sadar.
-- Diagnostic-centres-only batch: facilities + matching search_index rows only.
-- No doctor, medicine, test, or ambulance tables are modified.
-- Public search is validated by the isolated diagnostic-centres workflow.
INSERT INTO facilities (
 id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
 phone_public_json,website,services_json,verification_status,source_refs_json,
 last_verified_at,created_by,updated_by
) VALUES
('dghs-facility-28519','diagnostic_center','মেডিনোভা মেডিকেল সার্ভিসেস লিমিটেড','Medinova Medical Services Ltd.','কে. বি. হেমায়েত উদ্দিন রোড, গির্জা মহল্লা, বরিশাল-৮২০০','K.B. Hemayet Uddin Road, Girza Moholla, Barishal 8200','Girza Moholla','Barishal','Barishal','["+8801711071602"]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/28519/profile?tab=detailed-information","claim":"Facility 28519; code 10028931; registered Consultancy & Diagnostic Center in Barishal Sadar; address K.B. Hemayet Uddin Road, Girza Moholla; phone 01711071602; email barisaltrading@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-25739','diagnostic_center','গ্লোব ডায়াগনস্টিক ল্যাব','Globe Diagnostic Lab','ব্যাটার গলি, ১১৬/এ সদর রোড, বরিশাল','Batter Gali, 116/A Sadar Road, Barishal','Batter Gali, Sadar Road','Barishal','Barishal','["+8801716717351"]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/25739/profile?tab=detailed-information","claim":"Facility 25739; code 10026151; registered Consultancy & Diagnostic Center in Barishal Sadar; address Batter Gali, 116/A Sadar Road; phone 01716717351; email shahidulalam1120@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-28041','diagnostic_center','বেলভিউ মেডিকেল সার্ভিসেস প্রাইভেট লিমিটেড','Bell View Medical Services (Pvt.) Ltd.','১১৪, সদর রোড, বিবির পুকুরের পশ্চিম পাশে, বরিশাল','114 Sadar Road, west side of Bibirpukur, Barishal','Sadar Road','Barishal','Barishal','["+8801711890170"]','','["Diagnostic testing","Pathology and laboratory services","Medical imaging","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/28041/profile?tab=detailed-information","claim":"Facility 28041; code 10028453; registered Consultancy & Diagnostic Center in Barishal Sadar; address 114 Sadar Road, west side of Bibirpukur; phone 01711890170; email bellviewbd@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-25415','diagnostic_center','পপুলার ডায়াগনস্টিক সেন্টার লিমিটেড (বরিশাল শাখা)','Popular Diagnostic Centre Ltd. (Barishal Branch)','দক্ষিণ আলেকান্দা, বাংলা বাজার, শহীদ নজরুল ইসলাম সড়ক, বরিশাল','South Alekanda, Bangla Bazar, Shahid Nazrul Islam Road, Barishal','Bangla Bazar, South Alekanda','Barishal','Barishal','["+8801313032690"]','','["Diagnostic testing","Pathology and laboratory services","Diagnostic imaging","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/25415/profile?tab=detailed-information","claim":"Facility 25415; code 10025827; registered Consultancy & Diagnostic Center in Barishal Sadar; phone 01313032690; email mosharrof@populardiagnostic.com."},{"publisher":"Popular Diagnostic Centre public branch listing","source_url":"https://www.populardiagnostic.com/","claim":"Public branch listing identifies the Barishal branch in South Alekanda/Bangla Bazar, Barishal."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-28027','diagnostic_center','যমুনা ডায়াগনস্টিক ল্যাব','Jamuna Diagnostic Lab','১২১, হাসপাতাল রোড, বরিশাল','121 Hospital Road, Barishal','Hospital Road','Barishal','Barishal','["+8801712647984"]','','["Diagnostic testing","Pathology and laboratory services"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/28027/profile?tab=detailed-information","claim":"Facility 28027; code 10028439; registered Consultancy & Diagnostic Center in Barishal Sadar; address 121 Hospital Road; phone 01712647984; email poritoshmandol@yahoo.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-35140','diagnostic_center','মডার্ন মেডিকেল সার্ভিসেস','Modern Medical Services','পাড়াড়া রোড, বরিশাল সদর, বরিশাল','Parara Road, Barishal Sadar, Barishal','Parara Road','Barishal','Barishal','["+8801711103320"]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/35140/profile?tab=detailed-information","claim":"Facility 35140; code 10035552; registered Consultancy & Diagnostic Center in Barishal Sadar; address Parara Road; phone 01711103320; email srmasud79@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-34811','diagnostic_center','ল্যাবএইড লিমিটেড (ডায়াগনস্টিকস), বরিশাল-২','Labaid Limited (Diagnostics), Barishal-II','১২৩-১২৫, জেলা পরিষদ ৭ নম্বর মার্কেট, বরিশাল বাঁধ রোড, ওয়াপদা গেট, বরিশাল সদর','123-125, Zilla Parishad 7 No. Market, Barishal Band Road, WAPDA Gate, Barishal Sadar','Band Road, WAPDA Gate','Barishal','Barishal','["+8801766663005"]','','["Pathology and laboratory testing","Radiology and imaging","Diagnostic testing","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/34811/profile?tab=detailed-information","claim":"Facility 34811; code 10035223; registered Consultancy & Diagnostic Center in Barishal Sadar; address 123-125 Zilla Parishad 7 No. Market, Band Road, WAPDA Gate; phone 01766663005; email jalailshikder@labaidgroup.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-32511','diagnostic_center','কনিকা ডায়াগনস্টিক সেন্টার','Konica Diagnostic Centre','১১৬/বি, সদর রোড, বরিশাল','116/B Sadar Road, Barishal','Sadar Road','Barishal','Barishal','["+8801706354940"]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/32511/profile?tab=detailed-information","claim":"Facility 32511; code 10032923; registered Consultancy & Diagnostic Center in Barishal Sadar; address 116/B Sadar Road; phone 01706354940; email kdc@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-25623','diagnostic_center','বরিশাল সেন্ট্রাল হাসপাতাল অ্যান্ড ডায়াগনস্টিক সেন্টার','Barishal Central Hospital & Diagnostic Centre','৭৮৩, শান্তি প্লাজা, সি অ্যান্ড বি রোড, বরিশাল','783, Shanti Plaza, C&B Road, Barishal','Shanti Plaza, C&B Road','Barishal','Barishal','["+8801714968453"]','','["Diagnostic testing","Pathology and laboratory services","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/25623/profile?tab=detailed-information","claim":"Facility 25623; code 10026035; registered Consultancy & Diagnostic Center in Barishal Sadar; address 783 Shanti Plaza, C&B Road; phone 01714968453; email bch&dc2019@gmail.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch'),
('dghs-facility-32909','diagnostic_center','ইসলামী ব্যাংক হাসপাতাল বরিশাল','Islami Bank Hospital Barishal','চানমারি, বাঁধ রোড, বরিশাল','Chandmary, Band Road, Barishal','Chandmary, Band Road','Barishal','Barishal','["+8801795688531"]','','["Diagnostic testing","Pathology and laboratory services","Medical imaging","Medical consultation"]','verified','[{"publisher":"DGHS Facility Registry","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/32909/profile?tab=detailed-information","claim":"Facility 32909; code 10033321; registered Consultancy & Diagnostic Center in Barishal Sadar; address Chandmary, Band Road; phone 01795688531; email ibhbarisal2003@yahoo.com."}]',strftime('%Y-%m-%dT%H:%M:%fZ','now'),'source-backed-batch','source-backed-batch')
ON CONFLICT(id) DO UPDATE SET
 facility_type=excluded.facility_type,name_bn=excluded.name_bn,name_en=excluded.name_en,
 address_bn=CASE WHEN excluded.address_bn<>'' THEN excluded.address_bn ELSE facilities.address_bn END,
 address_en=CASE WHEN excluded.address_en<>'' THEN excluded.address_en ELSE facilities.address_en END,
 area=excluded.area,city=excluded.city,district=excluded.district,
 phone_public_json=CASE WHEN excluded.phone_public_json<>'[]' THEN excluded.phone_public_json ELSE facilities.phone_public_json END,
 website=CASE WHEN excluded.website<>'' THEN excluded.website ELSE facilities.website END,
 services_json=excluded.services_json,verification_status=excluded.verification_status,
 source_refs_json=excluded.source_refs_json,last_verified_at=excluded.last_verified_at,
 updated_by='source-backed-batch';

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
FROM facilities f
WHERE f.id IN (
 'dghs-facility-28519','dghs-facility-25739','dghs-facility-28041',
 'dghs-facility-25415','dghs-facility-28027','dghs-facility-35140',
 'dghs-facility-34811','dghs-facility-32511','dghs-facility-25623',
 'dghs-facility-32909'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,
 normalized_tokens=excluded.normalized_tokens,district=excluded.district,
 area=excluded.area,specialty_or_category=excluded.specialty_or_category,
 searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
