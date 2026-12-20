-- 0263: Ten source-backed ambulance and emergency contacts for Dinajpur.
-- Hospital/UHC/fire-station contacts are not all dedicated ambulance booking lines.
INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('din26-surokkha','সুরক্ষা অ্যাম্বুলেন্স সার্ভিস — দিনাজপুর','Surokkha Ambulance Service - Dinajpur','01993-700900','All Dinajpur district','প্রতিষ্ঠানের ওয়েবসাইটে দিনাজপুরের ১৩ উপজেলায় ২৪ ঘণ্টা সেবা প্রকাশিত। গাড়ি ও ভাড়া নিশ্চিত করুন।','Provider website advertises 24-hour service across all 13 Dinajpur upazilas. Confirm vehicle and fare.','verified','[{"type":"provider_official_website","url":"https://surokkhaambulance.com/ambulance-service-in-dinajpur","claim":"Dinajpur coverage and booking hotline."}]',NULL,'directory-import','directory-import'),
('din26-shohag','সোহাগ অ্যাম্বুলেন্স সার্ভিস — দিনাজপুর','Shohag Ambulance Service - Dinajpur','01782-001414','Dinajpur Sadar, Dinajpur','প্রকাশ্য অ্যাম্বুলেন্স ডিরেক্টরিতে তালিকাভুক্ত; বুকিং ও গাড়ি নিশ্চিত করুন।','Listed in a public ambulance directory; confirm booking and vehicle.','verified','[{"type":"public_ambulance_directory","url":"https://www.hellomedico-bd.com/facilities/42142","claim":"Shohag Ambulance Service contact."}]',NULL,'directory-import','directory-import'),
('din26-islami-bank','ইসলামী ব্যাংক কমিউনিটি হাসপাতাল অ্যাম্বুলেন্স — দিনাজপুর','Islami Bank Community Hospital Ambulance - Dinajpur','01708-518712','Dinajpur Sadar, Dinajpur','প্রকাশ্য অ্যাম্বুলেন্স ডিরেক্টরিতে হাসপাতাল অ্যাম্বুলেন্স হিসেবে তালিকাভুক্ত।','Listed as a hospital ambulance in a public ambulance directory.','verified','[{"type":"public_ambulance_directory","url":"https://rogirbondhu.com/ambulances/district/dinajpur","claim":"Islami Bank Community Hospital ambulance listing."}]',NULL,'directory-import','directory-import'),
('din26-tajin','তাজিন অ্যাম্বুলেন্স সার্ভিস — বোচাগঞ্জ','Tajin Ambulance Service - Bochaganj','01915-922622','Bochaganj, Dinajpur','প্রকাশ্য অ্যাম্বুলেন্স ডিরেক্টরিতে তালিকাভুক্ত; বুকিং নিশ্চিত করুন।','Listed in a public ambulance directory; confirm booking.','verified','[{"type":"public_ambulance_directory","url":"https://rogirbondhu.com/ambulances/district/dinajpur","claim":"Tajin Ambulance Service contact."}]',NULL,'directory-import','directory-import'),
('din26-bb','দিনাজপুর বি.বি. অ্যাম্বুলেন্স সার্ভিস','Dinajpur B.B. Ambulance Service','01718-066696','Dinajpur Sadar, Dinajpur','প্রকাশ্য অ্যাম্বুলেন্স ডিরেক্টরিতে তালিকাভুক্ত; পরিচয় ও বুকিং নিশ্চিত করুন।','Listed in a public ambulance directory; confirm identity and booking.','verified','[{"type":"public_ambulance_directory","url":"https://rogirbondhu.com/ambulances/district/dinajpur","claim":"Dinajpur B.B. Ambulance Service contact."}]',NULL,'directory-import','directory-import'),
('din26-general-hospital','দিনাজপুর ২৫০ শয্যা জেনারেল হাসপাতাল জরুরি যোগাযোগ','Dinajpur 250 Bed General Hospital Emergency Contact','01730-324805, 01701-248239, 025899-24023','Dinajpur Sadar, Dinajpur','DGHS-এর সরকারি হাসপাতাল যোগাযোগ নম্বর; অ্যাম্বুলেন্স বুকিং আলাদাভাবে নিশ্চিত করুন।','Official hospital contacts in DGHS registry; confirm ambulance booking separately.','verified','[{"type":"government_registry","url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/1208/profile?tab=detailed-information","claim":"Official hospital contact numbers."}]',NULL,'directory-import','directory-import'),
('din26-medical-college','দিনাজপুর মেডিকেল কলেজ হাসপাতাল জরুরি যোগাযোগ','Dinajpur Medical College Hospital Emergency Contact','01550-704644, 01550-704647, 01701-248118','Dinajpur Sadar, Dinajpur','DGHS-এর সরকারি হাসপাতাল যোগাযোগ নম্বর; অ্যাম্বুলেন্স বুকিং নম্বর হিসেবে নিশ্চিত নয়।','Official hospital contacts in DGHS registry; not confirmed as dedicated ambulance booking numbers.','verified','[{"type":"government_registry","url":"https://hris.mohfw.gov.bd/public/facility-registry/facilities/2233/profile?tab=detailed-information","claim":"Official hospital contacts."}]',NULL,'directory-import','directory-import'),
('din26-fire-sadar','দিনাজপুর সদর ফায়ার স্টেশন জরুরি যোগাযোগ','Dinajpur Sadar Fire Station Emergency Contact','01901-023251','Dinajpur Sadar, Dinajpur','ফায়ার সার্ভিসের জরুরি যোগাযোগ; অ্যাম্বুলেন্স বুকিং লাইন নয়।','Fire Service emergency contact; not an ambulance booking line.','verified','[{"type":"government_emergency_directory","url":"https://ghurifiri.bd/en/districts/dinajpur","claim":"Fire station number attributed to Fire Service."}]',NULL,'directory-import','directory-import'),
('din26-uhc-birampur','বিরামপুর উপজেলা স্বাস্থ্য কমপ্লেক্স জরুরি যোগাযোগ','Birampur Upazila Health Complex Emergency Contact','05322-56445','Birampur, Dinajpur','DGHS-এ প্রকাশিত স্বাস্থ্য কমপ্লেক্স যোগাযোগ; অ্যাম্বুলেন্স বুকিং ও গাড়ি নিশ্চিত করুন।','DGHS-listed health complex contact; confirm ambulance booking and vehicle.','verified','[{"type":"government_registry","url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/1183/profile?tab=detailed-information","claim":"Official Birampur UHC contact."}]',NULL,'directory-import','directory-import'),
('din26-uhc-hakimpur','হাকিমপুর উপজেলা স্বাস্থ্য কমপ্লেক্স জরুরি যোগাযোগ','Hakimpur Upazila Health Complex Emergency Contact','01701-248705, 05329-75010','Hakimpur, Dinajpur','DGHS-এ প্রকাশিত স্বাস্থ্য কমপ্লেক্স যোগাযোগ; অ্যাম্বুলেন্স বুকিং ও গাড়ি নিশ্চিত করুন।','DGHS-listed health complex contacts; confirm ambulance booking and vehicle.','verified','[{"type":"government_registry","url":"https://hris.mohfw.gov.bd/public/facility-registry/facilities/1220/profile?tab=detailed-information","claim":"Official Hakimpur UHC contacts."}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT 'emergency_service',e.id,e.service_name_bn,e.service_name_en,
'["অ্যাম্বুলেন্স","অ্যাম্বুলেন্স যোগাযোগ","দিনাজপুর অ্যাম্বুলেন্স","জরুরি যোগাযোগ"]',
'["ambulance","ambulance contact","Dinajpur ambulance","emergency contact"]',
'["ambulance","dinajpur ambulance","emergency contact"]',
lower(e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area),
'Dinajpur',e.coverage_area,'অ্যাম্বুলেন্স ও জরুরি যোগাযোগ',
e.service_name_bn||' '||e.service_name_en||' '||e.phone_number||' '||e.coverage_area,
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services e WHERE e.id IN (
'din26-surokkha','din26-shohag','din26-islami-bank','din26-tajin','din26-bb',
'din26-general-hospital','din26-medical-college','din26-fire-sadar',
'din26-uhc-birampur','din26-uhc-hakimpur'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
