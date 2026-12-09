-- Separate cefuroxime + clavulanic acid from single-ingredient cefuroxime.
-- Product rows retain their own active_ingredients_json, strength and form.
INSERT INTO medicines
(id,generic_name_bn,generic_name_en,verification_status,source_refs_json,created_by,updated_by)
VALUES
('gen-cefuroxime-clavulanic-acid','সেফুরোক্সিম + ক্ল্যাভুলানিক অ্যাসিড','Cefuroxime + Clavulanic Acid','pending_review',
 '[{"title":"Combination product catalogue","scope":"Combination identity; product-level details remain separately reviewed"}]',
 'system-import','system-import')
ON CONFLICT(id) DO NOTHING;

UPDATE medicine_brands
SET medicine_id='gen-cefuroxime-clavulanic-acid',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cefuroxime'
  AND active_ingredients_json LIKE '%Clavulanic Acid%';

UPDATE medicines
SET verification_status='verified',
    general_information_en='Combination antibacterial product containing cefuroxime axetil and clavulanic acid. Strengths and dosage forms must be interpreted as the stated component combination.',
    general_information_bn='সেফুরোক্সিম অ্যাক্সেটিল ও ক্ল্যাভুলানিক অ্যাসিডের সমন্বিত অ্যান্টিবায়োটিক। প্রতিটি পণ্যের উপাদান-অনুপাত, শক্তি ও ডোজ ফর্ম অনুযায়ী তথ্য পৃথকভাবে যাচাই করতে হবে।',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation',
    data_version=data_version+1
WHERE id='gen-cefuroxime-clavulanic-acid';

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at)
VALUES
('medicine','gen-cefuroxime-clavulanic-acid','সেফুরোক্সিম + ক্ল্যাভুলানিক অ্যাসিড','Cefuroxime + Clavulanic Acid',
 '["সেফুরোক্সিম ক্ল্যাভুলানিক অ্যাসিড"]',
 '["Cefuroxime + Clavulanic Acid","Cefuroxime Axetil + Clavulanic Acid","Cefuroxime Clavulanate"]',
 '["cefuroxime clavulanic acid","cefuroxime clavulanate","cefuroxime axetil clavulanic acid"]',
 'cefuroxime clavulanic acid cefuroxime clavulanate cefuroxime axetil clavulanic acid',
 'generic medicine',
 'Cefuroxime + Clavulanic Acid Cefuroxime Axetil + Clavulanic Acid সেফুরোক্সিম ক্ল্যাভুলানিক অ্যাসিড',
 strftime('%Y-%m-%dT%H:%M:%fZ','now'))
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
aliases_banglish_json=excluded.aliases_banglish_json,
normalized_tokens=excluded.normalized_tokens,specialty_or_category=excluded.specialty_or_category,
searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','separate_cefuroxime_clavulanic_acid_generic','medicine','gen-cefuroxime-clavulanic-acid',
'{"scope":"separate combination generic; combination brand records moved from single-ingredient cefuroxime"}');
