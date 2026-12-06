-- Add common Bengali short-form aliases for the T3 thyroid test.
UPDATE search_index
SET aliases_bn_json='["টি৩","থাইরয়েড হরমোন","ট্রাইআয়োডোথাইরোনিন"]',
    normalized_tokens=LOWER(normalized_tokens||' টি৩ থাইরয়েড হরমোন t3 thyroid test'),
    searchable_text=LOWER(searchable_text||' টি৩ থাইরয়েড হরমোন t3 thyroid test'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='diagnostic_test' AND entity_id='test-extra-t3';
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','add_bengali_t3_search_alias','diagnostic_test','test-extra-t3',
'{"aliases_bn":["টি৩","থাইরয়েড হরমোন","ট্রাইআয়োডোথাইরোনিন"]}');
