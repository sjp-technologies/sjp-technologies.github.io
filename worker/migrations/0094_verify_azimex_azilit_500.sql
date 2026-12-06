-- 0094: verify and publish Azimex and Azilit 500 mg tablets.
-- Product identity is corroborated by each manufacturer's official product information
-- plus an independent Bangladesh medicine catalogue. DGDA DAR matching remains explicit.
-- Shared azithromycin clinical guidance is linked only after migration 0093.

UPDATE medicine_brands
SET brand_name_bn='অ্যাজিমেক্স',
    brand_name_en='Azimex',
    manufacturer_name_en='Drug International Ltd.',
    dosage_form='Tablet',
    strength='500 mg',
    active_ingredients_json='[{"name":"Azithromycin","strength":"500 mg"}]',
    product_category='human',
    verification_status='verified',
    registry_match_status='not_checked',
    source_refs_json='[
      {"title":"Drug International — Azimex Product Insert","url":"https://www.admin.drug-international.com/uploads/product_pdf/1669802407Azimex%20Insert%20for%20Web.pdf","scope":"Manufacturer-issued insert confirms Azimex tablet containing azithromycin 250 mg and 500 mg; also identifies the 200 mg/5 ml suspension."},
      {"title":"MedEx — Azimex 500 mg Tablet","url":"https://medex.com.bd/brands/8586/azimex-500-mg-tablet/en","scope":"Independent exact product match: Azithromycin Dihydrate 500 mg tablet, Drug International Ltd.; listed unit price BDT 35.15 and 10-tablet pack BDT 351.50."},
      {"title":"Medicine.info.bd — Azimex 500 mg","url":"https://medicine.info.bd/medicine/8586","scope":"Independent cross-check of brand, generic, 500 mg tablet and manufacturer; historical price only."},
      {"title":"RxAI Practice — Azithromycin brand index","url":"https://practice.rxai.bd/drugs/generics/4235-azithromycin","scope":"Additional Bangladesh catalogue cross-check identifies Azimex 500 mg tablet by Drug International Ltd."}
    ]',
    price_amount=35.15,
    currency='BDT',
    price_source='MedEx Bangladesh product listing; verify current retail price with pharmacy.',
    price_pack_size='10 tablets (2 x 5)',
    price_pack_amount=351.50,
    price_checked_at='2026-12-06',
    clinical_guideline_id='guideline-azithromycin-500-tablet',
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-azithromycin-azimex-500'
  AND medicine_id='gen-azithromycin';

UPDATE medicine_brands
SET brand_name_bn='অ্যাজিলিট',
    brand_name_en='Azilit',
    manufacturer_name_en='Desh Pharmaceuticals Ltd.',
    dosage_form='Tablet',
    strength='500 mg',
    active_ingredients_json='[{"name":"Azithromycin","strength":"500 mg"}]',
    product_category='human',
    verification_status='verified',
    registry_match_status='not_checked',
    source_refs_json='[
      {"title":"Desh Pharmaceuticals — Azilit 500","url":"https://www.deshpharma.com/product/azilit-500","scope":"Manufacturer-issued product information confirms Azilit-500 tablet; each tablet contains Azithromycin USP equivalent to 500 mg anhydrous azithromycin."},
      {"title":"MedEx — Azithromycin brand list","url":"https://medex.com.bd/index.php/generics/100/azithromycin-dihydrate/brand-names","scope":"Independent exact product match: Azilit 500 mg tablet, Desh Pharmaceuticals Ltd.; listed unit price BDT 35.00 and 12-tablet pack BDT 420."},
      {"title":"RxAI Practice — Azithromycin brand index","url":"https://practice.rxai.bd/drugs/generics/4235-azithromycin","scope":"Additional Bangladesh catalogue cross-check identifies Azilit 500 mg tablet by Desh Pharmaceuticals Ltd."},
      {"title":"DIMS Plus — Azithromycin brand list","url":"https://dimsbd.com/generic-brands/azithromycin","scope":"Additional Bangladesh medicine catalogue cross-check for Azilit 500 mg and Desh Pharmaceuticals Ltd."}
    ]',
    price_amount=35.00,
    currency='BDT',
    price_source='MedEx Bangladesh product listing; verify current retail price with pharmacy.',
    price_pack_size='12 tablets (2 x 6)',
    price_pack_amount=420.00,
    price_checked_at='2026-12-06',
    clinical_guideline_id='guideline-azithromycin-500-tablet',
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-azithromycin-azilit-500'
  AND medicine_id='gen-azithromycin';

-- Guard against a changed or missing canonical row: fail acceptance if either update
-- did not resolve to exactly one verified product.
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
 'system-curation',
 'verify_and_publish_azithromycin_azimex_azilit_500',
 'medicine_brand',
 'azithromycin-500mg-tablets-batch-0094',
 '{"published":["Azimex 500 mg Tablet","Azilit 500 mg Tablet"],"identity_basis":"manufacturer official product information + MedEx exact product listing, independently cross-checked","clinical_guideline":"guideline-azithromycin-500-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
WHERE (
 SELECT COUNT(*) FROM medicine_brands
 WHERE id IN ('brand-azithromycin-azimex-500','brand-azithromycin-azilit-500')
   AND medicine_id='gen-azithromycin'
   AND verification_status='verified'
   AND clinical_guideline_id='guideline-azithromycin-500-tablet'
)=2;
