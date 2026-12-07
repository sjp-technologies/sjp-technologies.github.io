-- 0120: preserve exact DGDA DAR identifiers as structured regulatory codes
-- and retain the manufacturer's full Arcet tablet insert as public evidence.
-- This is additive metadata only; verification/publication status is unchanged.

UPDATE medicine_brands
SET regulatory_code=CASE
      WHEN NOT EXISTS (
        SELECT 1 FROM medicine_brands other
        WHERE other.regulatory_code='238-30-21' AND other.id<>medicine_brands.id
      ) THEN '238-30-21' ELSE NULL END,
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='cezin'
  AND lower(manufacturer_name_en)='medicon pharmaceuticals ltd.'
  AND strength='10 mg' AND dosage_form='Tablet'
  AND registration_number='238-30-21';

UPDATE medicine_brands
SET regulatory_code=CASE
      WHEN NOT EXISTS (
        SELECT 1 FROM medicine_brands other
        WHERE other.regulatory_code='352-20-21' AND other.id<>medicine_brands.id
      ) THEN '352-20-21' ELSE NULL END,
    source_refs_json='[
      {"title":"DGDA/ADR — Arcet Tablet, DAR 352-20-21","url":"https://adr.dgdagov.info/view-medicine/3948","scope":"Official product-level registry match: brand, generic, tablet form, manufacturer and DAR number."},
      {"title":"NIPRO JMI Pharma — Arcet product information","url":"https://www.niprojmipharma.com/product-details/24","scope":"Manufacturer confirms Arcet and Cetirizine Dihydrochloride tablet and syrup dosage forms."},
      {"title":"NIPRO JMI Pharma — Arcet manufacturer insert","url":"https://www.niprojmipharma.com/uploads/products/Arcet.pdf","scope":"Manufacturer confirms each film-coated Arcet tablet contains Cetirizine Hydrochloride BP 10 mg; also provides product-specific clinical and storage information."}
    ]',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='arcet'
  AND lower(manufacturer_name_en)='nipro jmi pharma limited'
  AND strength='10 mg' AND dosage_form='Tablet'
  AND registration_number='352-20-21';

UPDATE medicine_brands
SET regulatory_code=CASE
      WHEN NOT EXISTS (
        SELECT 1 FROM medicine_brands other
        WHERE other.regulatory_code='24-51-21' AND other.id<>medicine_brands.id
      ) THEN '24-51-21' ELSE NULL END,
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='rotazin'
  AND lower(manufacturer_name_en)='national drug company ltd.'
  AND strength='10 mg' AND dosage_form='Tablet'
  AND registration_number='24-51-21';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','complete_cetirizine_registry_provenance','medicine_brand',id,
       json_object('brand',brand_name_en,'DAR',registration_number,
                   'regulatory_code',regulatory_code,
                   'verification_status',verification_status,
                   'registry_match_status',registry_match_status,
                   'clinical_guideline_id',clinical_guideline_id,
                   'publication_gate','still pending full clinical profile')
FROM medicine_brands
WHERE medicine_id='gen-cetirizine'
  AND brand_name_en IN ('Cezin','Arcet','Rotazin')
  AND registration_number IN ('238-30-21','352-20-21','24-51-21')
  AND registry_match_status='matched';
