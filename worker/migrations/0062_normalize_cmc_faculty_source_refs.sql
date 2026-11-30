-- Normalize source_refs_json to a JSON array after the initial batch encoded it as a JSON string.
UPDATE doctors
SET source_refs_json=json(json_extract(source_refs_json,'$')),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id IN ('cmc-ortho-milon-krishna-sarker','cmc-ortho-mahmudur-rahman','cmc-ortho-muhammad-mozaherul-islam','cmc-ortho-mohammed-abdul-hye','cmc-ortho-md-myen-uddin-mozumder','cmc-ortho-jabed-jahangir','cmc-ortho-md-jamal-uddin','cmc-ortho-md-imrose-uddin','cmc-pathology-shahe-systa-mosarrat','cmc-pathology-syeda-asfiya-ara','cmc-pathology-ummeh-habiba','cmc-pathology-mohammad-ismail-hossain','cmc-pathology-rehana-jahan','cmc-pathology-rowshan-akter-mukta','cmc-pathology-anika-sadaf','cmc-pathology-sharmin-ashraf-rima','cmc-pathology-mohammed-fazla-alahi','cmc-pathology-mohammad-saddam-hosen','cmc-pathology-khan-md-abdullah-al-mamun','cmc-pathology-chowdhury-farhana','cmc-pathology-abul-kashem-fazlul-haque','cmc-pathology-md-hasnain-mahbub','cmc-ent-md-mukhlesur-rahman','cmc-ent-mohammad-jamal-hussain','cmc-ent-hs-mubarak-hossain','cmc-ent-pankaj-kumar-chowdhury','cmc-ent-sanjoy-das','cmc-ent-mitan-chakma')
  AND json_type(source_refs_json,'$')='text';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','normalize_cmc_faculty_source_references','doctor','cmc-faculty-batch-2026-11-30-b',
'{"records":28,"source_refs_json":"normalized to JSON array"}');
