-- Map the five verified Chattogram diagnostic-centre records to Panchlaish.
UPDATE facilities
SET geography_node_id='geo-ctg-area-panchlaish',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id IN (
'ctg-diagnostic-epic-main-gate',
'ctg-diagnostic-chevron-panchlaish',
'ctg-diagnostic-ibnsina-katalganj',
'ctg-diagnostic-labaid-probortak',
'ctg-diagnostic-popular-panchlaish'
);

UPDATE search_index
SET geography_node_id='geo-ctg-area-panchlaish',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='facility' AND entity_id IN (
'ctg-diagnostic-epic-main-gate',
'ctg-diagnostic-chevron-panchlaish',
'ctg-diagnostic-ibnsina-katalganj',
'ctg-diagnostic-labaid-probortak',
'ctg-diagnostic-popular-panchlaish'
);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','map_chattogram_diagnostic_facilities_to_panchlaish','facility','ctg-diagnostic-batch-2026-11-30',
'{"records":5,"geography_node_id":"geo-ctg-area-panchlaish","status":"verified"}');
