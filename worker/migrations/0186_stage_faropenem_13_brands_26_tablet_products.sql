-- 0186: Faropenem catalogue seed — 13 brands / 26 tablet strength presentations.
-- Brand/product candidates are staged privately until the product-identity gate is completed.
-- Prices are exact unit prices transcribed from the Bangladesh brand catalogue, checked 2026-12-13.
-- This migration does not alter search, frontend pages, or existing medicine records.
INSERT OR IGNORE INTO medicines
(id,generic_name_bn,generic_name_en,brand_names_bn_json,brand_names_en_json,dosage_form,strength,
 general_information_en,warnings_en,verification_status,source_refs_json,last_verified_at,updated_at)
VALUES
('gen-faropenem','ফ্যারোপেনেম','Faropenem',
 '[]','["Farobac","Farobest","Faromax","Faronex","Faropen","Farospec","Farpem","Kaipen","Nemotis","Neopem","Novofar","Orfanem","Unipem"]','Tablet','150 mg / 200 mg',
 'Faropenem is an oral penem beta-lactam antibacterial medicine. Brand catalogue includes 150 mg and 200 mg tablets.',
 'শুধুমাত্র রেজিস্টার্ড চিকিৎসকের পরামর্শ অনুযায়ী ওষুধ সেবন করুন।',
 'verified',
 '[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"},{"source":"RxAI Practice","url":"https://practice.rxai.bd/drugs/generics/3881-faropenem-sodium"}]',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'));

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farobac-150','gen-faropenem','Farobac','Farobac','Nuvista Pharma PLC','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '7 x 3 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farobac-200','gen-faropenem','Farobac','Farobac','Nuvista Pharma PLC','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '7 x 3 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farobest-150','gen-faropenem','Farobest','Farobest','Orion Pharma Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',70,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),70,70);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farobest-200','gen-faropenem','Farobest','Farobest','Orion Pharma Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',88,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),88,88);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faromax-150','gen-faropenem','Faromax','Faromax','Opsonin Pharma Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faromax-200','gen-faropenem','Faromax','Faromax','Opsonin Pharma Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faronex-150','gen-faropenem','Faronex','Faronex','NIPRO JMI Pharma Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 6 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faronex-200','gen-faropenem','Faronex','Faronex','NIPRO JMI Pharma Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 6 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faropen-150','gen-faropenem','Faropen','Faropen','Navana Pharmaceuticals Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-faropen-200','gen-faropenem','Faropen','Faropen','Navana Pharmaceuticals Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farospec-150','gen-faropenem','Farospec','Farospec','ACME Laboratories Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farospec-200','gen-faropenem','Farospec','Farospec','ACME Laboratories Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farpem-150','gen-faropenem','Farpem','Farpem','Synovia Pharma PLC','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-farpem-200','gen-faropenem','Farpem','Farpem','Synovia Pharma PLC','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-kaipen-150','gen-faropenem','Kaipen','Kaipen','Radiant Pharmaceuticals Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 6 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-kaipen-200','gen-faropenem','Kaipen','Kaipen','Radiant Pharmaceuticals Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 6 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-nemotis-150','gen-faropenem','Nemotis','Nemotis','Advanced Chemical Industries PLC','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-nemotis-200','gen-faropenem','Nemotis','Nemotis','Advanced Chemical Industries PLC','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-neopem-150','gen-faropenem','Neopem','Neopem','Beximco Pharmaceuticals PLC','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '5 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-neopem-200','gen-faropenem','Neopem','Neopem','Beximco Pharmaceuticals PLC','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '5 x 4 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-novofar-150','gen-faropenem','Novofar','Novofar','Aristopharma Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-novofar-200','gen-faropenem','Novofar','Novofar','Aristopharma Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-orfanem-150','gen-faropenem','Orfanem','Orfanem','Incepta Pharmaceuticals Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-orfanem-200','gen-faropenem','Orfanem','Orfanem','Incepta Pharmaceuticals Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '2 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-unipem-150','gen-faropenem','Unipem','Unipem','UniMed UniHealth Pharmaceuticals Ltd.','Tablet','150 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',75,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),75,75);

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,
 price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount)
VALUES
('faropenem-unipem-200','gen-faropenem','Unipem','Unipem','UniMed UniHealth Pharmaceuticals Ltd.','Tablet','200 mg',
 'pending_review','[{"source":"MedEx Bangladesh","url":"https://medex.com.bd/generics/2302/faropenem/brand-names"}]','["Faropenem sodium"]','human','https://medex.com.bd/generics/2302/faropenem/brand-names',
 'not_checked','Product listing corroborated in medicine catalogues; exact manufacturer product identity review remains pending.',
 '{}',95,'BDT','MedEx Bangladesh brand catalogue; checked 2026-12-13',
 '3 x 7 tablets',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),95,95);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','stage_faropenem_13_brands_26_products','medicine','gen-faropenem',
 json_object('generic','Faropenem','distinct_brands',COUNT(DISTINCT brand_name_en),
 'product_presentations',COUNT(*),'status','pending_review',
 'price_coverage',SUM(CASE WHEN price_amount>0 THEN 1 ELSE 0 END),
 'scope','13 brands x 150 mg and 200 mg tablet presentations')
FROM medicine_brands WHERE medicine_id='gen-faropenem';
