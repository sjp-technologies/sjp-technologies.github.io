-- Correctly catalogue Napa Extra under its own combination generic:
-- Paracetamol 500 mg + Caffeine 65 mg, not plain Paracetamol.
-- Product identity corroborated by manufacturer-published material, MedEx and MIMS.
-- User is a Beximco Pharma employee and directly confirmed the BDT 2.50 unit price.
INSERT INTO medicines (
 id,generic_name_bn,generic_name_en,brand_names_bn_json,brand_names_en_json,
 dosage_form,strength,general_information_bn,general_information_en,
 verification_status,source_refs_json,last_verified_at,created_by,updated_by
) VALUES (
 'gen-paracetamol-caffeine',
 'প্যারাসিটামল + ক্যাফেইন',
 'Paracetamol + Caffeine',
 '["নাপা এক্সট্রা"]',
 '["Napa Extra"]',
 'Tablet','500 mg + 65 mg',
 'প্যারাসিটামল ৫০০ মি.গ্রা. ও ক্যাফেইন ৬৫ মি.গ্রা.-এর সমন্বিত জেনেরিক।',
 'Combination generic containing Paracetamol 500 mg and Caffeine 65 mg.',
 'verified',
 '[{"title":"Beximco Pharma Annual Report 2023-24 — Leading Brands","url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf#page=16","scope":"Manufacturer-published product portfolio confirms Napa Extra and its Paracetamol 500 mg + Caffeine 65 mg composition."},{"title":"MedEx — Paracetamol + Caffeine brand list","url":"https://medex.com.bd/generics/861/paracetamol-caffeine/brand-names","scope":"Independent catalogue corroborates generic identity, Napa Extra brand, strength, dosage form, manufacturer and current listed price/pack."},{"title":"MIMS Bangladesh — Napa Extra","url":"https://www.mimsbangladesh.com/brands/napa-extra","scope":"Independent medicine reference corroborates Paracetamol + Caffeine 500 + 65 mg and Beximco manufacturer; its pack price differs, so MedEx listing and user confirmation are used for current pack/unit pricing."}]',
 '2026-12-03','system-curation','system-curation'
)
ON CONFLICT(id) DO UPDATE SET
 generic_name_bn=excluded.generic_name_bn,
 generic_name_en=excluded.generic_name_en,
 brand_names_bn_json=excluded.brand_names_bn_json,
 brand_names_en_json=excluded.brand_names_en_json,
 dosage_form=excluded.dosage_form,
 strength=excluded.strength,
 general_information_bn=excluded.general_information_bn,
 general_information_en=excluded.general_information_en,
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 last_verified_at=excluded.last_verified_at,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
 updated_by='system-curation',
 data_version=medicines.data_version+1;

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,
 manufacturer_name_bn,manufacturer_name_en,dosage_form,strength,
 verification_status,source_refs_json,active_ingredients_json,product_category,
 price_amount,currency,price_source,pack_size_label,pack_unit_count,
 strip_unit_count,strip_price_amount,pack_price_amount,last_verified_at
) VALUES (
 'brand-napa-extra-500-65-tablet',
 'gen-paracetamol-caffeine',
 'নাপা এক্সট্রা','Napa Extra',
 'বেক্সিমকো ফার্মাসিউটিক্যালস পিএলসি','Beximco Pharmaceuticals PLC.',
 'Tablet','500 mg + 65 mg',
 'verified',
 '[{"title":"Beximco Pharma Annual Report 2023-24 — Leading Brands","url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf#page=16","scope":"Manufacturer-published source confirms Napa Extra product identity and active ingredient combination."},{"title":"MedEx — Napa Extra 500 mg+65 mg Tablet","url":"https://medex.com.bd/brands/10592/napa-extra-500-mg-tablet/en","scope":"Confirms strength, form, Beximco manufacturer, BDT 2.50 unit price, 12-tablet strip BDT 30 and 11 x 12 pack BDT 330."},{"title":"MIMS Bangladesh — Napa Extra","url":"https://www.mimsbangladesh.com/brands/napa-extra","scope":"Independent cross-check of brand, generic and manufacturer; pack-price listing differs, not used for the current unit price."},{"title":"Beximco employee confirmation","url":"","scope":"User directly confirmed the unit price is BDT 2.50 per tablet."}]',
 '[{"name":"Paracetamol","strength":"500 mg"},{"name":"Caffeine","strength":"65 mg"}]',
 'human',2.50,'BDT',
 'User employee confirmation; corroborated with MedEx listing',
 '11 x 12 tablets (132 tablets)',132,12,30.00,330.00,'2026-12-03'
)
ON CONFLICT(id) DO UPDATE SET
 medicine_id=excluded.medicine_id,
 brand_name_bn=excluded.brand_name_bn,
 brand_name_en=excluded.brand_name_en,
 manufacturer_name_bn=excluded.manufacturer_name_bn,
 manufacturer_name_en=excluded.manufacturer_name_en,
 dosage_form=excluded.dosage_form,
 strength=excluded.strength,
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 active_ingredients_json=excluded.active_ingredients_json,
 price_amount=excluded.price_amount,
 currency=excluded.currency,
 price_source=excluded.price_source,
 pack_size_label=excluded.pack_size_label,
 pack_unit_count=excluded.pack_unit_count,
 strip_unit_count=excluded.strip_unit_count,
 strip_price_amount=excluded.strip_price_amount,
 pack_price_amount=excluded.pack_price_amount,
 last_verified_at=excluded.last_verified_at,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO search_index (
 entity_type,entity_id,display_bn,display_en,
 aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,specialty_or_category,searchable_text,updated_at
) VALUES (
 'medicine','gen-paracetamol-caffeine',
 'প্যারাসিটামল + ক্যাফেইন','Paracetamol + Caffeine',
 '["প্যারাসিটামল ক্যাফেইন","নাপা এক্সট্রা"]',
 '["Paracetamol + Caffeine","Napa Extra"]',
 '["paracetamol caffeine","paracetamol+caffeine","napa extra","napaextra","napa"]',
 'প্যারাসিটামল ক্যাফেইন paracetamol caffeine napa extra napaextra',
 'combination medicine',
 'প্যারাসিটামল ক্যাফেইন Paracetamol Caffeine Napa Extra Beximco 500 mg 65 mg Tablet',
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,
 aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
 aliases_banglish_json=excluded.aliases_banglish_json,
 normalized_tokens=excluded.normalized_tokens,
 specialty_or_category=excluded.specialty_or_category,
 searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','add_verified_napa_extra_combination_generic_and_brand','medicine','gen-paracetamol-caffeine',
'{"generic":"Paracetamol + Caffeine","brand":"Napa Extra","manufacturer":"Beximco Pharmaceuticals PLC.","strength":"500 mg + 65 mg","form":"Tablet","unit_price_bdt":2.50,"strip":{"count":12,"price_bdt":30.00},"pack":{"count":132,"price_bdt":330.00},"identity_sources":["Beximco annual report","MedEx","MIMS"],"price_confirmation":"user employee confirmation + MedEx","regulatory_registration_claim":false,"date":"2026-12-03"}');
