-- 0085: publish Fap 500 mg using the agreed MedEx + MIMS identity policy.
-- Product identity is verified; DGDA registration matching remains separate.
-- Prices differ across current catalogues, so MedEx is the displayed reference price
-- and the MIMS pack quote is preserved as a second source for transparency.

ALTER TABLE medicine_brands ADD COLUMN price_pack_size TEXT;
ALTER TABLE medicine_brands ADD COLUMN price_pack_amount REAL;
ALTER TABLE medicine_brands ADD COLUMN price_checked_at TEXT;
ALTER TABLE medicine_brands ADD COLUMN minimum_age_years REAL;
ALTER TABLE medicine_brands ADD COLUMN maximum_age_years REAL;
ALTER TABLE medicine_brands ADD COLUMN age_limit_note_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN pregnancy_category TEXT NOT NULL DEFAULT 'Not classified';
ALTER TABLE medicine_brands ADD COLUMN pregnancy_note_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN mechanism_of_action_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN effectiveness_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN approved_uses_bn TEXT;

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,verification_status,source_refs_json,last_verified_at,
 aliases_bn_json,aliases_en_json,aliases_banglish_json,active_ingredients_json,
 product_category,registry_match_status,price_amount,currency,price_source,
 price_pack_size,price_pack_amount,price_checked_at,minimum_age_years,maximum_age_years,
 age_limit_note_bn,pregnancy_category,pregnancy_note_bn,mechanism_of_action_bn,
 effectiveness_bn,approved_uses_bn,adult_dose_bn,adult_dose_en,child_dose_bn,child_dose_en,
 indications_bn,side_effects_bn,cautions_bn
)
SELECT
 'brand-paracetamol-fap-500','gen-paracetamol','ফ্যাপ','Fap',
 'বীকন ফার্মাসিউটিক্যালস পিএলসি','Beacon Pharmaceuticals PLC',
 'Tablet','500 mg','verified',
 '[
  {"title":"MedEx — Fap 500 mg Tablet","url":"https://medex.com.bd/brands/23396/fap-500-mg-tablet","scope":"Brand, Paracetamol 500 mg tablet, Beacon Pharmaceuticals PLC; unit price ৳0.70, strip price ৳7.00, pack 50x10 ৳350; indications, mechanism, dosage, precautions and pregnancy/lactation information."},
  {"title":"MIMS Bangladesh — FAP-500","url":"https://mimsbangladesh.com/brands/fap-500","scope":"Independent corroboration of Paracetamol 500 mg tablet by Beacon Pharmaceuticals PLC; pack 10x20 ৳160; prescribing information, dosage, indications and pregnancy/lactation text."}
 ]',
 '2026-12-05','[]','["FAP-500","Fap 500"]','["fap","ফ্যাপ"]',
 '[{"name":"Paracetamol","strength":"500 mg"}]','human','not_checked',
 0.70,'BDT','MedEx Bangladesh; MIMS pack quote differs and is preserved in source_refs_json; recheck before price refresh',
 '50 x 10 tablets',350.00,'2026-12-05',6,NULL,
 'MIMS lists 500 mg tablet dosing for children aged 6–12 years and adults. For younger children, use an age/weight-appropriate formulation only under reliable product guidance.',
 'Not classified',
 'MedEx and MIMS provide pregnancy/lactation advice but do not state a formal pregnancy-category letter. MIMS states Paracetamol is safe in all pregnancy stages; MedEx advises following a doctor’s advice.',
 'কেন্দ্রীয় স্নায়ুতন্ত্রে প্রোস্টাগ্ল্যান্ডিন/COX-সম্পর্কিত ব্যথা সংকেত কমিয়ে ব্যথা উপশম করে এবং হাইপোথ্যালামাসের তাপ-নিয়ন্ত্রণ কেন্দ্রে প্রভাব ফেলে জ্বর কমায়।',
 'জ্বর কমানো এবং হালকা থেকে মাঝারি ব্যথা উপশমে কার্যকর; প্রদাহনাশক প্রভাব তুলনামূলক দুর্বল।',
 'জ্বর, মাথাব্যথা, দাঁতের ব্যথা, কানের ব্যথা, শরীরব্যথা, মায়ালজিয়া, স্নায়বিক ব্যথা, মাসিকের ব্যথা, মচকানোজনিত ব্যথা ও টিকাদানের পর জ্বর/ব্যথা।',
 'প্রাপ্তবয়স্ক: ১–২টি ৫০০ মি.গ্রা. ট্যাবলেট ৪–৬ ঘণ্টা পরপর; সর্বোচ্চ ২৪ ঘণ্টায় ৮টি (৪ গ্রাম)—এটি MIMS/MedEx-এ থাকা লেবেল-তথ্য, ব্যক্তিগত ডোজ নির্দেশ নয়।',
 'Adults: 1–2 tablets every 4–6 hours; maximum 4 g (8 tablets) in 24 hours, as listed in MIMS/MedEx prescribing information.',
 'শিশু ৬–১২ বছর: MIMS-এ ½–১টি ট্যাবলেট দিনে ৩–৪ বার উল্লেখ আছে। শিশুর ওজন, অন্য প্যারাসিটামলযুক্ত ওষুধ ও চিকিৎসকের নির্দেশ বিবেচনা জরুরি।',
 'Children 6–12 years: MIMS lists ½–1 tablet 3–4 times daily. Check weight-based limits and avoid duplicate paracetamol-containing products.',
 'জ্বর ও বিভিন্ন ধরনের হালকা-মাঝারি ব্যথা।',
 'সাধারণত সহনীয়; বিরলভাবে রক্তের কোষসংক্রান্ত প্রতিক্রিয়া, অগ্ন্যাশয়ের প্রদাহ, ত্বকে র‍্যাশ ও অ্যালার্জি হতে পারে।',
 'লিভার/কিডনির গুরুতর সমস্যা, অতিরিক্ত অ্যালকোহল গ্রহণ বা অপুষ্টিতে সতর্কতা; একাধিক Paracetamol-যুক্ত ওষুধ একসঙ্গে নয়; অতিমাত্রায় গুরুতর লিভার ক্ষতি হতে পারে।'
FROM medicines WHERE id='gen-paracetamol'
ON CONFLICT(id) DO UPDATE SET
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 active_ingredients_json=excluded.active_ingredients_json,
 price_amount=excluded.price_amount,
 price_pack_size=excluded.price_pack_size,
 price_pack_amount=excluded.price_pack_amount,
 price_source=excluded.price_source,
 price_checked_at=excluded.price_checked_at,
 minimum_age_years=excluded.minimum_age_years,
 age_limit_note_bn=excluded.age_limit_note_bn,
 pregnancy_category=excluded.pregnancy_category,
 pregnancy_note_bn=excluded.pregnancy_note_bn,
 mechanism_of_action_bn=excluded.mechanism_of_action_bn,
 effectiveness_bn=excluded.effectiveness_bn,
 approved_uses_bn=excluded.approved_uses_bn,
 adult_dose_bn=excluded.adult_dose_bn,
 adult_dose_en=excluded.adult_dose_en,
 child_dose_bn=excluded.child_dose_bn,
 child_dose_en=excluded.child_dose_en,
 indications_bn=excluded.indications_bn,
 side_effects_bn=excluded.side_effects_bn,
 cautions_bn=excluded.cautions_bn,
 last_verified_at='2026-12-05',
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','publish_fap_paracetamol_500','medicine_brand','brand-paracetamol-fap-500',
'{"brand":"Fap","generic":"Paracetamol","strength":"500 mg","form":"Tablet","manufacturer":"Beacon Pharmaceuticals PLC","identity_sources":["MedEx","MIMS Bangladesh"],"verification_status":"verified","registry_match_status":"not_checked","pregnancy_category":"Not classified","price_reference":"MedEx ৳0.70/unit; MIMS pack quote differs; disclose source discrepancy","date":"2026-12-05"}');
