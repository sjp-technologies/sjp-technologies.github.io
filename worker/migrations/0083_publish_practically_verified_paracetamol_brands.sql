-- Publish four Paracetamol 500 mg tablet brands after manufacturer + independent
-- product-catalogue corroboration. DGDA registration remains supplementary.
-- verification_status='verified' means product identity is corroborated, not DGDA approval.

UPDATE medicine_brands
SET verification_status='verified',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    dosage_form='Tablet',
    strength='500 mg',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx Bangladesh brand listing; product identity independently confirmed by manufacturer',
    source_refs_json='[
      {"title":"ACME Laboratories — FAST official product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/fast/","scope":"Manufacturer confirms FAST is Paracetamol and each tablet contains Paracetamol BP 500 mg."},
      {"title":"ACME Laboratories — FAST prescribing information","url":"https://www.acmeglobal.com/wp-content/uploads/2025/01/Fast-Final.pdf","scope":"Manufacturer confirms 500 mg tablet composition and blister pack presentation."},
      {"title":"MedEx — Paracetamol available brands","url":"https://medex.com.bd/generics/860/paracetamol/brand-names","scope":"Independent cross-check of Fast 500 mg Tablet, ACME Laboratories Ltd., and unit price BDT 1.20."}
    ]',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-fast-500' AND medicine_id='gen-paracetamol'
  AND brand_name_en='Fast';

UPDATE medicine_brands
SET verification_status='verified',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    dosage_form='Tablet',
    strength='500 mg',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx Bangladesh brand listing; product identity independently confirmed by manufacturer',
    source_refs_json='[
      {"title":"ACI Limited — Xcel official product information","url":"https://www.aci-bd.com/Generic/Paracetamol.pdf","scope":"Manufacturer confirms Xcel tablet contains Paracetamol BP 500 mg and blister presentation."},
      {"title":"ACI Limited — Product list","url":"https://www.aci-bd.com/ProductList.pdf","scope":"Manufacturer product list identifies Xcel Tablet as Paracetamol 500 mg."},
      {"title":"MedEx — Paracetamol available brands","url":"https://medex.com.bd/generics/860/paracetamol/brand-names","scope":"Independent cross-check of Xcel 500 mg Tablet, ACI Limited, and unit price BDT 1.20."}
    ]',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-xcel-500' AND medicine_id='gen-paracetamol'
  AND brand_name_en='Xcel';

UPDATE medicine_brands
SET verification_status='verified',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    dosage_form='Tablet',
    strength='500 mg',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx Bangladesh brand listing; product identity independently confirmed by manufacturer',
    source_refs_json='[
      {"title":"Incepta Pharmaceuticals — Reset official product information","url":"https://inceptapharma.com/product-details.php?pid=111","scope":"Manufacturer confirms Reset Tablet contains Paracetamol BP 500 mg."},
      {"title":"MedEx — Paracetamol available brands","url":"https://medex.com.bd/generics/860/paracetamol/brand-names","scope":"Independent cross-check of Reset 500 mg Tablet, Incepta Pharmaceuticals Ltd., and unit price BDT 1.20."}
    ]',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-reset-500' AND medicine_id='gen-paracetamol'
  AND brand_name_en='Reset';

UPDATE medicine_brands
SET verification_status='verified',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    dosage_form='Tablet',
    strength='500 mg',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx Bangladesh brand listing; product identity independently confirmed by manufacturer',
    source_refs_json='[
      {"title":"Opsonin Pharma — Renova official product information","url":"https://www.opsonin-pharma.com/product-details.php?pid=268","scope":"Manufacturer identifies Renova as Paracetamol brand."},
      {"title":"Opsonin Pharma — Renova product document","url":"https://www.opsonin-pharma.com/uploads/pdf/pdf_1761735438.pdf","scope":"Manufacturer product document identifies Renova 500 mg tablet containing Paracetamol BP."},
      {"title":"MedEx — Paracetamol available brands","url":"https://medex.com.bd/generics/860/paracetamol/brand-names","scope":"Independent cross-check of Renova 500 mg Tablet, Opsonin Pharma Ltd., and unit price BDT 1.20."}
    ]',
    last_verified_at='2026-12-05',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-renova-500' AND medicine_id='gen-paracetamol'
  AND brand_name_en='Renova';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','publish_practically_verified_paracetamol_brands','medicine_brand','paracetamol-batch-2026-12-05',
'{"brands":["Fast","Xcel","Reset","Renova"],"generic":"Paracetamol","strength":"500 mg","form":"Tablet","verification_basis":"manufacturer product information plus independent MedEx product listing","dgda_registration_claimed":false,"dgda_registry_status":"not_checked","date":"2026-12-05"}'
WHERE (SELECT COUNT(*) FROM medicine_brands WHERE id IN ('brand-paracetamol-fast-500','brand-paracetamol-xcel-500','brand-paracetamol-reset-500','brand-paracetamol-renova-500') AND verification_status='verified')=4;
