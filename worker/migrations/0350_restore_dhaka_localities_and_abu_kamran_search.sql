-- 0350: restore the exact locality values from the owner-provided Dhaka 20-doctor dataset.
-- 0349 incorrectly defaulted blank localities to Dhanmondi.
UPDATE search_index
SET area = CASE entity_id
 WHEN 'dhaka-doctor-batch-20261229-01' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-02' THEN 'গুলশান'
 WHEN 'dhaka-doctor-batch-20261229-03' THEN 'উত্তরা'
 WHEN 'dhaka-doctor-batch-20261229-04' THEN 'শান্তিনগর'
 WHEN 'dhaka-doctor-batch-20261229-05' THEN 'বনানী'
 WHEN 'dhaka-doctor-batch-20261229-06' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-07' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-08' THEN 'দয়াগঞ্জ'
 WHEN 'dhaka-doctor-batch-20261229-09' THEN 'বাড্ডা'
 WHEN 'dhaka-doctor-batch-20261229-10' THEN 'শান্তিনগর'
 WHEN 'dhaka-doctor-batch-20261229-11' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-12' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-13' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-14' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-15' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-16' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-17' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-18' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-19' THEN 'ধানমন্ডি'
 WHEN 'dhaka-doctor-batch-20261229-20' THEN 'ধানমন্ডি'
 ELSE area END,
 district='ঢাকা',
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
 AND entity_id BETWEEN 'dhaka-doctor-batch-20261229-01' AND 'dhaka-doctor-batch-20261229-20';

-- Correct the owner-confirmed Dayaganj chamber and appointment numbers.
UPDATE doctors SET
 name_en='Dr. Abu Kamran Rahul',
 chamber_locations_json='[{"facility_name":"ইবনে সিনা ডায়াগনস্টিক অ্যান্ড কনসালটেশন সেন্টার, দয়াগঞ্জ","address":"রুম ৫১৭ (৪র্থ তলা), ২৮ হাট লেন, দয়াগঞ্জ, গেন্ডারিয়া, ঢাকা-১২০৪","days":"রবি, মঙ্গল ও বৃহস্পতিবার: সন্ধ্যা ৭টা – রাত ১১টা","hours":"","appointment_phone":"০১৭০৯-৫১৮৫১৮, ০৯৬১০-০০৯৬১৫"}]',
 appointment_phone_public='০১৭০৯-৫১৮৫১৮, ০৯৬১০-০০৯৬১৫',
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
 data_version=data_version+1
WHERE id='dhaka-doctor-batch-20261229-08';

UPDATE search_index SET
 display_en='Dr. Abu Kamran Rahul',
 aliases_en_json=json_array('Abu Kamran Rahul','Dr Abu Kamran Rahul','Abu Kamran'),
 aliases_banglish_json=json_array('Abu Kamran Rahul','Abu Kamran'),
 area='দয়াগঞ্জ', district='ঢাকা',
 searchable_text=TRIM(COALESCE(searchable_text,'')||' ডাঃ আবু কামরান রাহুল আবু কামরান Rahul Abu Kamran Rahul Dr Abu Kamran Rahul দয়াগঞ্জ গেন্ডারিয়া'),
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='dhaka-doctor-batch-20261229-08';
