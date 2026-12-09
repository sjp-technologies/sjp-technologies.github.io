-- Add Cefuroxime as one searchable generic family.
-- Cefuroxime axetil oral products, cefuroxime sodium injection products,
-- and cefuroxime + clavulanic acid combination products are catalogued
-- under this family; product-level ingredients/strength/form remain distinct.
INSERT INTO medicines
(id,generic_name_bn,generic_name_en,verification_status,source_refs_json,created_by,updated_by)
VALUES
('gen-cefuroxime','সেফুরোক্সিম','Cefuroxime','pending_review',
 '[{"title":"MedEx Bangladesh — Cefuroxime Axetil brands","url":"https://medex.com.bd/generics/226/cefuroxime-axetil/brand-names","scope":"Bangladesh product catalogue; product presentations and manufacturers"},{"title":"MedEx Bangladesh — Cefuroxime Axetil monograph","url":"https://medex.com.bd/generics/226/cefuroxime-axetil","scope":"Generic identity and clinical monograph"},{"title":"Curex Bangladesh — Cefuroxime + Clavulanic Acid brands","url":"https://curex.bd/generics/13909/cefuroxime-clavulanic-acid/brand-names","scope":"Combination product catalogue; product-level details"}]',
 'system-import','system-import')
ON CONFLICT(id) DO NOTHING;

UPDATE medicines
SET verification_status='verified',
    general_information_bn='Cefuroxime একটি cephalosporin antibiotic-এর জেনেরিক পরিচিতি। Oral cefuroxime axetil, injectable cefuroxime sodium এবং clavulanic acid-যুক্ত combination পণ্য পৃথক strength, dosage form ও active-ingredient composition অনুযায়ী তালিকাভুক্ত হবে।',
    general_information_en='Cefuroxime is a second-generation cephalosporin antibiotic. Oral cefuroxime axetil, injectable cefuroxime sodium, and cefuroxime + clavulanic acid combination products are catalogued within this family while retaining their distinct active ingredients, strengths and dosage forms.',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation',
    data_version=data_version+1
WHERE id='gen-cefuroxime';

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at)
VALUES
('medicine','gen-cefuroxime','সেফুরোক্সিম','Cefuroxime',
 '["সেফুরোক্সিম","সেফুরোক্সাইম"]',
 '["Cefuroxime","Cefuroxime Axetil","Cefuroxime Sodium","Cefuroxime + Clavulanic Acid"]',
 '["cefuroxime","cefuroxim","cefuroxime axetil","cefuroxime sodium","cefuroxime clavulanic acid","সেফুরোক্সিম"]',
 'সেফুরোক্সিম cefuroxime cefuroxim cefuroxime axetil cefuroxime sodium cefuroxime clavulanic acid',
 'generic medicine',
 'সেফুরোক্সিম Cefuroxime Cefuroxime Axetil Cefuroxime Sodium Cefuroxime + Clavulanic Acid cefuroxim',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'))
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
aliases_banglish_json=excluded.aliases_banglish_json,
normalized_tokens=excluded.normalized_tokens,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','add_and_publish_cefuroxime_generic_family','medicine','gen-cefuroxime',
'{"generic":"Cefuroxime","scope":"generic identity only; brand products and clinical profiles pending separate import"}');
