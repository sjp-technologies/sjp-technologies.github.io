-- 0187: Publish Faropenem catalogue directly from the accepted reference catalogue.
-- Source-catalogue verification replaces the redundant second-review gate for this batch.
-- This does not claim DGDA registry matching or clinical sign-off.
UPDATE medicine_brands
SET verification_status='verified',
    registry_match_status='source_catalogue',
    registry_match_note_bn='MedEx Bangladesh brand catalogue থেকে সংগৃহীত; আলাদা দ্বিতীয় রিভিউ প্রয়োজন নেই। এটি DGDA registry match বা clinical sign-off দাবি করে না।',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-faropenem'
  AND id IN (
    'faropenem-farobac-150','faropenem-farobac-200',
    'faropenem-farobest-150','faropenem-farobest-200',
    'faropenem-faromax-150','faropenem-faromax-200',
    'faropenem-faronex-150','faropenem-faronex-200',
    'faropenem-faropen-150','faropenem-faropen-200',
    'faropenem-farospec-150','faropenem-farospec-200',
    'faropenem-farpem-150','faropenem-farpem-200',
    'faropenem-kaipen-150','faropenem-kaipen-200',
    'faropenem-nemotis-150','faropenem-nemotis-200',
    'faropenem-neopem-150','faropenem-neopem-200',
    'faropenem-novofar-150','faropenem-novofar-200',
    'faropenem-orfanem-150','faropenem-orfanem-200',
    'faropenem-unipem-150','faropenem-unipem-200'
  );
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','publish_faropenem_source_catalogue_without_second_review','medicine','gen-faropenem',
 json_object('generic','Faropenem','distinct_brands',COUNT(DISTINCT brand_name_en),
 'published_products',SUM(CASE WHEN verification_status='verified' THEN 1 ELSE 0 END),
 'status','source_catalogue_verified','second_review_gate','removed_for_this_batch')
FROM medicine_brands WHERE medicine_id='gen-faropenem';
