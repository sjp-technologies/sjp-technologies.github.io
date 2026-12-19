-- Chattogram ambulance directory: public contact listings, indexed for ambulance search.
-- "verified" here means the directory entry was reviewed against a published listing;
-- it does not certify licensing, live availability, fare, or service quality.
INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('ctg-ambulance-provati','প্রভাতী অ্যাম্বুলেন্স সার্ভিস','Provati Ambulance Service Chittagong','01627-880000','K.B. Fazlul Kader Road, Panchlaish, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Provati Ambulance Service Chittagong","address":"37 K.B. Fazlul Kader Rd, Chattogram 4000"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-service-chattogram','অ্যাম্বুলেন্স সার্ভিস চট্টগ্রাম','Ambulance Service Chattogram','01878-669684','Chawkbazar, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Ambulance Service Chattogram","address":"Chattogram 4203"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-sadia-agrabad','সাদিয়া অ্যাম্বুলেন্স সার্ভিস','Sadia Ambulance Service Chittagong Agrabad','01884-959116','Maa-O-Shishu Hospital, Agrabad, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Sadia Ambulance Service Chittagong Agrabad","address":"Maa-O-Shishu Hospital, Chattogram 4100"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-habib-agrabad','হাবিব অ্যাম্বুলেন্স সার্ভিস','Habib Ambulance Service Agrabad Chittagong','01757-949128','Maa-O-Shishu Hospital, Agrabad, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Habib Ambulance Service Agrabad Chittagong","address":"Ma O Shishu Hospital, Zambuti Field, Chattogram 4100"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-super','সুপার অ্যাম্বুলেন্স সার্ভিস','Super Ambulance Service','01601-565657','Agrabad Access Road, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Super Ambulance Service","address":"Agrabad Access Rd, Chattogram 4216"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-national','ন্যাশনাল অ্যাম্বুলেন্স চট্টগ্রাম','National Ambulance Chattogram','01605-777755','GEC Circle, CDA Avenue, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"National Ambulance Chattogram","address":"GEC Circle, CDA Ave, Chattogram 4000"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-chittagong-service','চট্টগ্রাম অ্যাম্বুলেন্স সার্ভিস','Chittagong Ambulance Service','01880-833564','K.B. Fazlul Kader Road, Panchlaish, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Chittagong Ambulance Service","address":"57 K.B. Fazlul Kader Rd, Panchlaish, Chattogram 4203"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-jubair','জুবায়ের অ্যাম্বুলেন্স সার্ভিস','Jubair Ambulance Service','01842-136709','O.R. Nizam Road, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"Jubair Ambulance Service","address":"Medical Centre Limited, 953 O.R. Nizam Rd, Chattogram 4000"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-safe','সেফ অ্যাম্বুলেন্স সার্ভিস','SAFE Ambulance Service','01812-080022','Chittagong Medical College East Gate, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"SAFE Ambulance Service","address":"Chittagong Medical College East Gate, Chattogram 4000"}]',NULL,'directory-import','directory-import'),
('ctg-ambulance-247','সিটিজি অ্যাম্বুলেন্স সার্ভিস ২৪/৭','CTG Ambulance Service 24/7','01831-959994','Panchlaish Housing Society, Chattogram','প্রকাশিত ব্যবসায়িক তালিকায় পাওয়া যোগাযোগ নম্বর। সেবা ও ভাড়া সরাসরি ফোন করে নিশ্চিত করুন।','Contact number from a public business listing. Confirm availability and fare directly.','verified','[{"type":"public_business_listing","name":"CTG Ambulance Service 24/7","address":"Panchlaish Housing Society, Chattogram"}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT 'emergency_service',id,service_name_bn,service_name_en,
'["অ্যাম্বুলেন্স","অ্যাম্বুলেন্স সার্ভিস","চট্টগ্রাম অ্যাম্বুলেন্স"]',
'["ambulance","ambulance service","Chattogram ambulance"]',
'["ambulance","ambulance service","ctg ambulance"]',
lower(service_name_bn||' '||coalesce(service_name_en,'')||' '||phone_number||' '||coalesce(coverage_area,'')),
'Chattogram',coverage_area,'অ্যাম্বুলেন্স',
service_name_bn||' '||coalesce(service_name_en,'')||' '||phone_number||' '||coalesce(coverage_area,''),
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services
WHERE id IN ('ctg-ambulance-provati','ctg-ambulance-service-chattogram','ctg-ambulance-sadia-agrabad','ctg-ambulance-habib-agrabad','ctg-ambulance-super','ctg-ambulance-national','ctg-ambulance-chittagong-service','ctg-ambulance-jubair','ctg-ambulance-safe','ctg-ambulance-247')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

-- Trigger production import after workflow registration.

-- Re-run after workflow SQL parsing fix.
