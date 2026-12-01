-- Add Esomeprazole generic identity and searchable Bengali/English/Banglish terms.
INSERT INTO medicines (id,generic_name_bn,generic_name_en,verification_status,source_refs_json,created_by,updated_by)
VALUES ('gen-esomeprazole','এসোমেপ্রাজল','Esomeprazole','pending_review','[{"title":"Curex Informatics Esomeprazole catalogue","url":"https://curex.bd/generics/9925/esomeprazole/brand-names","scope":"generic ingredient and product catalogue source; registry match remains product-level not_checked"}]','system-import','system-import')
ON CONFLICT(id) DO NOTHING;
UPDATE medicines SET verification_status='verified',
 source_refs_json='[{"title":"Curex Informatics Esomeprazole catalogue","url":"https://curex.bd/generics/9925/esomeprazole/brand-names","scope":"generic identity and catalogue; product-level DGHS/DGDA matching not asserted"}]',
 general_information_bn='এটি এসোমেপ্রাজল জেনেরিক উপাদানের পরিচিতি। নির্দিষ্ট ব্র্যান্ডের নিবন্ধন-অবস্থা আলাদাভাবে যাচাইযোগ্য।',
 general_information_en='Esomeprazole generic identity and catalogue. Product-level regulatory registration is not asserted.',
 last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),updated_by='system-curation',data_version=data_version+1
WHERE id='gen-esomeprazole';
INSERT INTO search_index(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at)
VALUES('medicine','gen-esomeprazole','এসোমেপ্রাজল','Esomeprazole','["এসোমেপ্রাজল","এসোমেপ্রাজল"]','["Esomeprazole"]','["esomeprazole","esomiprazole","esomprazole","এসোমেপ্রাজল"]','এসোমেপ্রাজল esomeprazole esomiprazole esomprazole','generic medicine','এসোমেপ্রাজল Esomeprazole esomiprazole esomprazole',strftime('%Y-%m-%dT%H:%M:%fZ','now'))
ON CONFLICT(entity_type,entity_id) DO UPDATE SET display_bn=excluded.display_bn,display_en=excluded.display_en,aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,aliases_banglish_json=excluded.aliases_banglish_json,normalized_tokens=excluded.normalized_tokens,specialty_or_category=excluded.specialty_or_category,searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','add_and_publish_generic_identity','medicine','gen-esomeprazole','{"generic":"Esomeprazole","source":"Curex Informatics","product_registry_status":"not_checked"}');
