-- Additional Napa family combination products, separated by their active ingredients.
-- Product identity/composition is supported by Beximco's official portfolio/therapeutic guide.
-- Current retail availability of Napa Soft is not established by the cited historical guide.
PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO medicines
(id,generic_name_bn,generic_name_en,brand_names_bn_json,brand_names_en_json,verification_status,source_refs_json,last_verified_at,created_by,updated_by)
VALUES
('med-paracetamol-dl-methionine-generic','প্যারাসিটামল + ডিএল-মেথিওনিন','Paracetamol + DL-Methionine',
'["নাপা সফট"]','["Napa Soft"]','verified',
'[{"title":"Napa Soft composition and product identity","publisher":"Beximco Pharmaceuticals Ltd.","source_url":"https://beximco-pharma.com/cdn/bpl/publications/pdf/bexinfo_Therapeutic_Index.pdf","accessed_at":"2026-12-02"}]',
'2026-12-02','system-seed','system-seed'),
('med-paracetamol-tramadol-generic','প্যারাসিটামল + ট্রামাডল হাইড্রোক্লোরাইড','Paracetamol + Tramadol Hydrochloride',
'["নাপাডল"]','["NapaDol"]','verified',
'[{"title":"NapaDol composition and leading brand portfolio","publisher":"Beximco Pharmaceuticals PLC","source_url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf","accessed_at":"2026-12-02"},{"title":"NapaDol product composition cross-check","publisher":"MedEx Bangladesh","source_url":"https://medex.com.bd/brands/10768/napadol-325-mg-tablet","accessed_at":"2026-12-02"}]',
'2026-12-02','system-seed','system-seed');

INSERT OR IGNORE INTO medicine_brands
(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,dosage_form,strength,registration_number,verification_status,source_refs_json,last_verified_at,active_ingredients_json,product_category)
VALUES
('napa-soft-tablet-paracetamol-500-dl-methionine-100-mg','med-paracetamol-dl-methionine-generic','নাপা সফট','Napa Soft','বেক্সিমকো ফার্মাসিউটিক্যালস লিমিটেড','Beximco Pharmaceuticals Ltd.','Tablet','Paracetamol 500 mg + DL-Methionine 100 mg',NULL,'verified',
'[{"title":"Napa Soft composition and commercial pack","publisher":"Beximco Pharmaceuticals Ltd.","source_url":"https://beximco-pharma.com/cdn/bpl/publications/pdf/bexinfo_Therapeutic_Index.pdf","accessed_at":"2026-12-02"}]',
'2026-12-02','["Paracetamol","DL-Methionine"]','human'),
('napadol-tablet-paracetamol-325-tramadol-37-5-mg','med-paracetamol-tramadol-generic','নাপাডল','NapaDol','বেক্সিমকো ফার্মাসিউটিক্যালস লিমিটেড','Beximco Pharmaceuticals PLC','Tablet','Paracetamol 325 mg + Tramadol Hydrochloride 37.5 mg',NULL,'verified',
'[{"title":"NapaDol composition in Beximco leading brands portfolio","publisher":"Beximco Pharmaceuticals PLC","source_url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf","accessed_at":"2026-12-02"},{"title":"NapaDol composition cross-check","publisher":"MedEx Bangladesh","source_url":"https://medex.com.bd/brands/10768/napadol-325-mg-tablet","accessed_at":"2026-12-02"}]',
'2026-12-02','["Paracetamol","Tramadol Hydrochloride"]','human');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text)
VALUES
('medicine','med-paracetamol-dl-methionine-generic','প্যারাসিটামল + ডিএল-মেথিওনিন','Paracetamol + DL-Methionine',
'["প্যারাসিটামল ডিএল মেথিওনিন","নাপা সফট"]','["paracetamol dl-methionine","Napa Soft"]',
'["paracetamol dl methionine","napa soft","napasoft"]',
'প্যারাসিটামল paracetamol dl methionine নাপা সফট napa soft','Medicine',
'প্যারাসিটামল + ডিএল-মেথিওনিন Paracetamol + DL-Methionine Napa Soft'),
('medicine','med-paracetamol-tramadol-generic','প্যারাসিটামল + ট্রামাডল হাইড্রোক্লোরাইড','Paracetamol + Tramadol Hydrochloride',
'["প্যারাসিটামল ট্রামাডল","নাপাডল"]','["paracetamol tramadol","NapaDol"]',
'["paracetamol tramadol","napadol","napa dol"]',
'প্যারাসিটামল paracetamol tramadol নাপাডল napadol','Medicine',
'প্যারাসিটামল + ট্রামাডল হাইড্রোক্লোরাইড Paracetamol + Tramadol Hydrochloride NapaDol');

