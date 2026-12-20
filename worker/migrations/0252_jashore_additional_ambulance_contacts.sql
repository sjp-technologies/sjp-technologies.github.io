-- 0252: Five additional independently listed Jashore ambulance contacts.
-- Directory-listed contacts only; call to confirm provider identity, availability and fare.
-- District-level mapping only. Existing IDs/geography mappings are preserved.

INSERT OR IGNORE INTO emergency_services
(id,service_name_bn,service_name_en,phone_number,coverage_area,operating_notes_bn,operating_notes_en,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('jashore-ambulance-lagbe','অ্যাম্বুলেন্স লাগবে – যশোর সেবা','Ambulance Lagbe – Jashore Service','01720-106315','Jashore District','প্রকাশিত সার্ভিস তালিকায় যশোরে সেবা দেওয়ার যোগাযোগ নম্বর। আইসিইউ/ফ্রিজার বা অন্য বিশেষ সুবিধা বুকিংয়ের সময় নিশ্চিত করুন।','Published service listing gives this contact for Jashore coverage. Confirm ICU/freezer or other special equipment at booking.','verified','[{"type":"public_service_listing","url":"https://bn.jessoreinfo.com/emergency/jessore-ambulance-service/","claim":"Lists Ambulance Lagbe service hotline 01720-106315 for Jashore coverage."}]',NULL,'directory-import','directory-import'),
('jashore-ibrahim-ambulance','ইব্রাহিম অ্যাম্বুলেন্স সার্ভিস যশোর','Ibrahim Ambulance Service Jashore','01400-913903','Rail Gate, Jashore Sadar, Jashore','স্থানীয় অ্যাম্বুলেন্স ডিরেক্টরিতে রেলগেট এলাকার যোগাযোগ নম্বর প্রকাশিত। বুকিংয়ের আগে প্রতিষ্ঠানের পরিচয়, গাড়ির প্রাপ্যতা ও ভাড়া নিশ্চিত করুন।','A local ambulance directory publishes this Rail Gate contact. Confirm provider identity, vehicle availability and fare before booking.','verified','[{"type":"local_ambulance_directory","url":"https://hellomedico-bd.com/care/ambulance?page=26","claim":"Lists Ibrahim Ambulance Service, Jessore at Rail Gate with phone 01400-913903."}]',NULL,'directory-import','directory-import'),
('jashore-mujib-road-ambulance','মুজিব সড়ক অ্যাম্বুলেন্স সার্ভিস যশোর','Mujib Road Ambulance Service Jashore','01626-149644','Mujib Road, Jashore Sadar, Jashore','স্থানীয় অ্যাম্বুলেন্স তালিকায় মুজিব সড়ক এলাকার নম্বর প্রকাশিত। সেবাদাতার পরিচয় ও গাড়ির প্রাপ্যতা ফোনে নিশ্চিত করুন।','A local ambulance listing publishes this Mujib Road contact. Confirm provider identity and vehicle availability by phone.','verified','[{"type":"local_ambulance_directory","url":"https://hellomedico-bd.com/care/ambulance?page=27","claim":"Lists an ambulance service on Mujib Road, Jashore with phone 01626-149644."}]',NULL,'directory-import','directory-import'),
('jashore-ohi-ambulance','ওহি অ্যাম্বুলেন্স সার্ভিস যশোর','Ohi Ambulance Service Jashore','01612-763393','Jashore Sadar, Jashore','স্থানীয় অ্যাম্বুলেন্স ডিরেক্টরিতে যশোর সদরের যোগাযোগ নম্বর প্রকাশিত। বুকিংয়ের আগে সেবার পরিচয়, গাড়ির প্রাপ্যতা ও ভাড়া নিশ্চিত করুন।','A local ambulance directory publishes this Jashore Sadar contact. Confirm service identity, availability and fare before booking.','verified','[{"type":"local_ambulance_directory","url":"https://hellomedico-bd.com/care/ambulance?page=27","claim":"Lists Ohi Ambulance Service in Jashore Sadar with phone 01612-763393."}]',NULL,'directory-import','directory-import'),
('jashore-keshabpur-ambulance','কেশবপুর উপজেলা অ্যাম্বুলেন্স যোগাযোগ','Keshabpur Upazila Ambulance Contact','01733-174753','Keshabpur, Jashore District','কেশবপুর এলাকার প্রকাশিত অ্যাম্বুলেন্স যোগাযোগ নম্বর। এটি কোনো নির্দিষ্ট অপারেটরের সরাসরি বুকিং লাইন কি না ফোনে নিশ্চিত করুন।','Published ambulance contact for Keshabpur. Confirm by phone whether this is a direct booking line for a specific operator.','verified','[{"type":"public_ambulance_directory","url":"https://searchtoday.news/discovery/ambulance/","claim":"Lists Keshabpur Upazila Ambulance contact 01733-174753."}]',NULL,'directory-import','directory-import');

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at)
SELECT 'emergency_service',e.id,e.service_name_bn,e.service_name_en,
'["অ্যাম্বুলেন্স","অ্যাম্বুলেন্স সার্ভিস","জরুরি অ্যাম্বুলেন্স","যশোর"]',
'["ambulance","ambulance service","emergency ambulance","Jashore","Jessore"]',
'["ambulance","ambulance service","jashore","jessore"]',
lower(e.service_name_bn||' '||coalesce(e.service_name_en,'')||' '||e.phone_number||' '||coalesce(e.coverage_area,'')),
'Jashore',e.coverage_area,'অ্যাম্বুলেন্স',
e.service_name_bn||' '||coalesce(e.service_name_en,'')||' '||e.phone_number||' '||coalesce(e.coverage_area,''),
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM emergency_services e
WHERE e.id IN ('jashore-ambulance-lagbe','jashore-ibrahim-ambulance','jashore-mujib-road-ambulance','jashore-ohi-ambulance','jashore-keshabpur-ambulance')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
normalized_tokens=excluded.normalized_tokens,district=excluded.district,
area=excluded.area,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
