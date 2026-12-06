-- Normalize three Banglish search aliases whose multi-token phrases failed exact smoke checks.
UPDATE search_index
SET aliases_banglish_json='["cpeptide","c peptide"]',
    normalized_tokens=LOWER(normalized_tokens||' cpeptide'),
    searchable_text=LOWER(searchable_text||' cpeptide'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='diagnostic_test' AND entity_id='test-batch2-cpeptide';
UPDATE search_index
SET aliases_banglish_json='["cdiff","c difficile toxin"]',
    normalized_tokens=LOWER(normalized_tokens||' cdiff'),
    searchable_text=LOWER(searchable_text||' cdiff'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='diagnostic_test' AND entity_id='test-batch2-cdiff';
UPDATE search_index
SET aliases_banglish_json='["antihbs","anti hbs"]',
    normalized_tokens=LOWER(normalized_tokens||' antihbs'),
    searchable_text=LOWER(searchable_text||' antihbs'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='diagnostic_test' AND entity_id='test-batch2-antihbs';
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','fix_three_banglish_diagnostic_aliases','diagnostic_test','diagnostic-tests-batch2-alias-fix',
'{"fixed":["test-batch2-cpeptide","test-batch2-cdiff","test-batch2-antihbs"],"language":"Banglish"}');