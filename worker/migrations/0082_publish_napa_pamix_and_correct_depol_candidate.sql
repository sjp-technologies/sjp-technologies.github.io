-- Publish Napa and Pamix Paracetamol 500 mg tablets.
-- Manufacturer product information + independent medicine catalogue corroboration.
-- DGDA registration is not asserted; registry_match_status remains not_checked.

UPDATE medicine_brands
SET verification_status='verified',
    source_refs_json='[
      {"title":"Beximco Pharmaceuticals — Annual Report 2023-24, leading brands","url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf#page=16","scope":"Manufacturer identifies NAPA tablet as Paracetamol 500 mg."},
      {"title":"MedEx — Napa 500 mg Tablet","url":"https://medex.com.bd/brands/10452/napa-500-mg-tablet/en","scope":"Independent confirmation of Paracetamol 500 mg tablet, Beximco Pharmaceuticals Ltd.; unit price BDT 1.20."}
    ]',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    product_category='human',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx Bangladesh listing; checked 2026-12-05',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-napa-500-tablet'
  AND medicine_id='gen-paracetamol'
  AND brand_name_en='Napa'
  AND dosage_form='Tablet'
  AND strength='500 mg';

UPDATE medicine_brands
SET verification_status='verified',
    source_refs_json='[
      {"title":"Ziska Pharmaceuticals — Pamix 500 official product information","url":"https://www.ziskapharma.com/product/pamix-500","scope":"Manufacturer identifies Pamix 500 as Paracetamol; product page lists pack size 20x10 tablets."},
      {"title":"MedEx — Paracetamol available brand names","url":"https://medex.com.bd/generics/860/paracetamol/brand-names","scope":"Independent confirmation of Pamix 500 mg Tablet, Ziska Pharmaceuticals Ltd.; unit price BDT 0.80."}
    ]',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    product_category='human',
    price_amount=0.80,
    currency='BDT',
    price_source='MedEx Bangladesh listing; checked 2026-12-05',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-pamix-500'
  AND medicine_id='gen-paracetamol'
  AND brand_name_en='Pamix'
  AND dosage_form='Tablet'
  AND strength='500 mg';

-- Depol 500 mg plain Paracetamol candidate is not corroborated by the manufacturer.
-- Desh's official catalogue instead identifies Depol Extended (Paracetamol 665 mg ER)
-- and Depol Extra (Paracetamol 500 mg + Caffeine 65 mg). Do not misclassify either.
UPDATE medicine_brands
SET verification_status='rejected',
    source_refs_json='[
      {"title":"Desh Pharmaceuticals — official product catalogue","url":"https://www.deshpharma.com/category/medicine","scope":"Manufacturer lists Depol Extended Paracetamol BP 665 mg and Depol Extra; no plain Depol 500 mg product was confirmed."},
      {"title":"Desh Pharmaceuticals — Depol Extended","url":"https://www.deshpharma.com/product/depol-extended","scope":"Manufacturer confirms Depol Extended is Paracetamol 665 mg extended-release tablet, not 500 mg immediate-release."},
      {"title":"Desh Pharmaceuticals — Depol Extra","url":"https://www.deshpharma.com/product/depol-extra","scope":"Manufacturer confirms Depol Extra contains Paracetamol BP 500 mg plus Caffeine BP 65 mg; combination generic, not plain Paracetamol."}
    ]',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-depol-500'
  AND medicine_id='gen-paracetamol'
  AND brand_name_en='Depol';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','publish_napa_pamix_and_reject_depol_mismatch','medicine_brand','paracetamol-batch-2026-12-05-02',
'{"published":["Napa 500 mg Tablet","Pamix 500 mg Tablet"],"held_pending":["Fap 500 mg Tablet","Nipa 500 mg Tablet","Cetam 500 mg Tablet"],"rejected_candidate":["Depol 500 mg plain Paracetamol"],"rejection_reason":"Manufacturer confirms Depol Extended 665 mg ER and Depol Extra Paracetamol 500 mg plus Caffeine 65 mg; no plain 500 mg product corroborated.","dgda_registration_claimed":false,"dgda_registry_status":"not_checked"}');
