-- Initial generic medicine catalogue candidates.
-- These records are intentionally pending_review and are not publicly searchable.
-- Review each ingredient and match registered brand products against DGDA records
-- before changing any record to verified.

INSERT INTO medicines (
  id, generic_name_bn, generic_name_en, dosage_form, strength,
  verification_status, source_refs_json, created_by, updated_by
) VALUES
('gen-paracetamol','প্যারাসিটামল','Paracetamol',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-ibuprofen','আইবুপ্রোফেন','Ibuprofen',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-cetirizine','সিটিরিজিন','Cetirizine',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-loratadine','লোরাটাডিন','Loratadine',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-omeprazole','ওমিপ্রাজল','Omeprazole',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-pantoprazole','প্যান্টোপ্রাজল','Pantoprazole',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-famotidine','ফ্যামোটিডিন','Famotidine',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-metformin','মেটফরমিন','Metformin',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-amlodipine','অ্যামলোডিপিন','Amlodipine',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-losartan','লোসার্টান','Losartan',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-atorvastatin','অ্যাটোরভাস্টাটিন','Atorvastatin',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-salbutamol','সালবিউটামল','Salbutamol',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-montelukast','মন্টেলুকাস্ট','Montelukast',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-amoxicillin','অ্যামোক্সিসিলিন','Amoxicillin',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-azithromycin','অ্যাজিথ্রোমাইসিন','Azithromycin',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-doxycycline','ডক্সিসাইক্লিন','Doxycycline',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-ciprofloxacin','সিপ্রোফ্লক্সাসিন','Ciprofloxacin',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-metronidazole','মেট্রোনিডাজল','Metronidazole',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-albendazole','অ্যালবেন্ডাজল','Albendazole',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-mebendazole','মেবেন্ডাজল','Mebendazole',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-ors','খাবার স্যালাইন (ওআরএস)','Oral Rehydration Salts',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-ferrous-sulfate','ফেরাস সালফেট','Ferrous Sulfate',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-folic-acid','ফলিক অ্যাসিড','Folic Acid',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-calcium-carbonate','ক্যালসিয়াম কার্বোনেট','Calcium Carbonate',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import'),
('gen-vitamin-d3','ভিটামিন ডি৩','Cholecalciferol (Vitamin D3)',NULL,NULL,'pending_review','[{"title":"DGHS/DGDA registered drugs terminology","url":"https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs"}]','system-import','system-import')
ON CONFLICT(id) DO NOTHING;
