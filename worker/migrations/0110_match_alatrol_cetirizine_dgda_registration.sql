-- 0110: exact product-level DGDA/ADR registry match for Alatrol 10 Tablet.
-- DGDA record matches brand, tablet form, Cetirizine Dihydrochloride,
-- Square Pharmaceuticals Ltd. Gazipur, and DAR number 321-2-21.
UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR-এর সরকারি রেকর্ডে Alatrol 10 Tablet পাওয়া গেছে। DAR নং 321-2-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Square Pharmaceuticals Ltd. Gazipur; dosage form Tablet।',
    source_refs_json='[
      {"title":"DGDA/ADR — Alatrol 10 Tablet, DAR 321-2-21","url":"https://adr.dgdagov.info/view-medicine/1931","scope":"Official product-level registry match: brand, dosage form, generic, manufacturer and DAR number."},
      {"title":"Square Pharmaceuticals — Alatrol product barcode record","url":"https://www.squarepharma.com.bd/pdts.php?bc=894001220033","scope":"Manufacturer confirms Cetirizine 10 mg tablet, tablet form and pack size."},
      {"title":"Square Pharmaceuticals — Alatrol prescribing information","url":"https://www.squarepharma.com.bd/downloads/1602347602_pdoc_Alatrol.pdf","scope":"Manufacturer composition and product information."},
      {"title":"MedEx — Alatrol 10 mg Tablet","url":"https://medex.com.bd/brands/11914/alatrol-10-mg-tablet","scope":"Independent cross-check of Cetirizine Hydrochloride 10 mg tablet and manufacturer."}
    ]',
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-cetirizine-alatrol-10'
  AND medicine_id='gen-cetirizine'
  AND brand_name_en='Alatrol'
  AND manufacturer_name_en='Square Pharmaceuticals PLC'
  AND dosage_form='Tablet'
  AND strength='10 mg'
  AND verification_status='verified';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','match_cetirizine_brand_dgda_registry','medicine_brand','brand-cetirizine-alatrol-10',
'{"brand":"Alatrol","generic":"Cetirizine Dihydrochloride","strength":"10 mg","dosage_form":"Tablet","manufacturer":"Square Pharmaceuticals Ltd. Gazipur","DAR":"321-2-21","registry_match_status":"matched","source":"DGDA/ADR official record","date":"2026-12-06"}'
WHERE EXISTS (
 SELECT 1 FROM medicine_brands
 WHERE id='brand-cetirizine-alatrol-10'
 AND registry_match_status='matched'
 AND registry_match_note_bn LIKE '%321-2-21%'
);
