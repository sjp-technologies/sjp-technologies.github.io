-- 0123: hold the legacy duplicate Paracetamol generic and its unregistered
-- legacy brand rows for re-verification. No product data is deleted.
-- A read-only production audit found 177 legacy rows across 101 brand names;
-- all 177 had no DAR registration number, registry_match_status=not_checked,
-- and no shared clinical guideline link. They must not be publicly searchable
-- as verified under the current product-level verification contract.

UPDATE medicine_brands
SET verification_status='pending_review',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='med-paracetamol-generic'
  AND verification_status='verified'
  AND (registry_match_status IS NULL OR registry_match_status='not_checked')
  AND registration_number IS NULL
  AND clinical_guideline_id IS NULL;

UPDATE medicines
SET verification_status='pending_review',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='med-paracetamol-generic'
  AND verification_status='verified';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
 'system-curation',
 'hold_legacy_paracetamol_duplicate_until_product_level_reverification',
 'medicine',
 'med-paracetamol-generic',
 json_object(
   'public_status','pending_review',
   'brandRowsHeld',(
     SELECT COUNT(*) FROM medicine_brands
     WHERE medicine_id='med-paracetamol-generic'
       AND verification_status='pending_review'
       AND (registry_match_status IS NULL OR registry_match_status='not_checked')
       AND registration_number IS NULL
       AND clinical_guideline_id IS NULL
   ),
   'distinctBrandNamesHeld',(
     SELECT COUNT(DISTINCT lower(brand_name_en)) FROM medicine_brands
     WHERE medicine_id='med-paracetamol-generic'
       AND verification_status='pending_review'
       AND (registry_match_status IS NULL OR registry_match_status='not_checked')
       AND registration_number IS NULL
       AND clinical_guideline_id IS NULL
   ),
   'reason','Legacy duplicate generic row had 177 previously verified product rows but zero DAR matches, zero registry matches and zero shared clinical guideline links. All source fields and product rows are preserved for individual review.',
   'canonicalGenericId','gen-paracetamol',
   'canonicalPublicBrandsRemain',8,
   'deletionPerformed',false
 )
WHERE EXISTS(SELECT 1 FROM medicines WHERE id='med-paracetamol-generic');
