-- 0366: add owner-supplied additional chamber and exact booking details for Prof. Dr. Mir Jamal Uddin.
-- Preserve the existing doctor identity and add the two supplied chamber entries.
UPDATE doctors
SET chamber_locations_json =
  json_insert(
    json_set(
      chamber_locations_json,
      '$[0].facility_name','পদ্মা ডায়াগনস্টিক সেন্টার, মালিবাগ',
      '$[0].name','পদ্মা ডায়াগনস্টিক সেন্টার, মালিবাগ',
      '$[0].address','২৪৫/২ নিউ সার্কুলার রোড, ওয়েস্ট মালিবাগ, ঢাকা',
      '$[0].visiting_days','সোমবার ও বৃহস্পতিবার',
      '$[0].visiting_hours','সন্ধ্যা ৭:০০–রাত ১০:০০ (ফোনে নিশ্চিত করুন)',
      '$[0].appointment_phone','+8809617444222',
      '$[0].phone','+8809617444222'
    ),
    '$[#]',
    json_object(
      'facility_name','বাংলাদেশ স্পেশালাইজড হাসপাতাল, শ্যামলী',
      'name','বাংলাদেশ স্পেশালাইজড হাসপাতাল, শ্যামলী',
      'address','২১ শ্যামলী, মিরপুর রোড, ঢাকা-১২০৭',
      'room_no','',
      'visiting_days','',
      'visiting_hours','হাসপাতালের সঙ্গে ফোনে নিশ্চিত করুন',
      'appointment_phone','+8809666700100 / 10633',
      'phone','+8809666700100 / 10633',
      'notes','হটলাইন/সিরিয়াল; বিস্তারিত ও আপডেটের জন্য হাসপাতালের Facebook পোস্ট দেখুন।'
    )
  ),
  appointment_phone_public='+8809617444222; +8809666700100; 10633',
  source_refs_json=json_insert(
    COALESCE(source_refs_json,'[]'),
    '$[#]',
    'Owner-supplied chamber update: Bangladesh Specialized Hospital and Padma Diagnostic Center, 2027-01-01'
  ),
  updated_by='owner-supplied-chamber-update',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  data_version=COALESCE(data_version,1)+1
WHERE id='dhk-malibagh-cardio-mir-jamal-uddin'
  AND json_array_length(chamber_locations_json)>0;

UPDATE search_index
SET searchable_text = (
  SELECT trim(
    d.name_bn||' '||d.name_en||' '||d.degrees_en||' '||
    json_extract(d.specialties_json,'$[0]')||' '||d.institution||' '||
    COALESCE((
      SELECT group_concat(
        COALESCE(json_extract(j.value,'$.facility_name'),'')||' '||
        COALESCE(json_extract(j.value,'$.address'),'')||' '||
        COALESCE(json_extract(j.value,'$.appointment_phone'),'')||' '||
        COALESCE(json_extract(j.value,'$.visiting_hours'),''),
        ' '
      )
      FROM json_each(d.chamber_locations_json) j
    ),'')
  )
  FROM doctors d
  WHERE d.id='dhk-malibagh-cardio-mir-jamal-uddin'
),
updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
  AND entity_id='dhk-malibagh-cardio-mir-jamal-uddin';

CREATE TEMP TABLE _doctor_0366_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_0366_verify
SELECT CASE WHEN
  (SELECT COUNT(*) FROM doctors
   WHERE id='dhk-malibagh-cardio-mir-jamal-uddin'
     AND json_array_length(chamber_locations_json)=2
     AND json_extract(chamber_locations_json,'$[0].address')='২৪৫/২ নিউ সার্কুলার রোড, ওয়েস্ট মালিবাগ, ঢাকা'
     AND json_extract(chamber_locations_json,'$[0].appointment_phone')='+8809617444222'
     AND json_extract(chamber_locations_json,'$[1].address')='২১ শ্যামলী, মিরপুর রোড, ঢাকা-১২০৭'
     AND json_extract(chamber_locations_json,'$[1].appointment_phone')='+8809666700100 / 10633')=1
  AND (SELECT COUNT(*) FROM search_index
       WHERE entity_type='doctor'
         AND entity_id='dhk-malibagh-cardio-mir-jamal-uddin'
         AND searchable_text LIKE '%+8809666700100%')=1
THEN 1 ELSE 0 END;
