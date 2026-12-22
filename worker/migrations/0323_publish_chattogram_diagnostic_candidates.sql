-- 0323: Publish the 17 imported Chattogram diagnostic-centre registry records.
-- Publication is limited to the exact candidate IDs from migration 0082.
-- Preserve registry identity and locality; do not invent phone numbers, websites or service menus.
UPDATE facilities
SET verification_status='verified',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='source-backed-publication'
WHERE facility_type='diagnostic_center'
  AND id IN (
    'dghs-facility-30445','dghs-facility-30446','dghs-facility-35599',
    'dghs-facility-30621','dghs-facility-35601','dghs-facility-26641',
    'dghs-facility-39010','dghs-facility-33494','dghs-facility-25519',
    'dghs-facility-34548','dghs-facility-38945','dghs-facility-38948',
    'dghs-facility-26729','dghs-facility-21026','dghs-facility-21030',
    'dghs-facility-21054','dghs-facility-40010'
  );

INSERT INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,
 searchable_text,updated_at
)
SELECT 'facility',f.id,f.name_bn,f.name_en,'[]','[]','[]',
 lower(coalesce(f.name_bn,'')||' '||coalesce(f.name_en,'')||' '||
       coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||
       coalesce(f.city,'')||' '||coalesce(f.district,'')||' '||
       coalesce(f.area,'')||' '||coalesce(f.phone_public_json,'') ),
 f.district,f.area,'diagnostic_center',
 coalesce(f.name_bn,'')||' '||coalesce(f.name_en,'')||' '||
 coalesce(f.address_bn,'')||' '||coalesce(f.address_en,'')||' '||
 coalesce(f.city,'')||' '||coalesce(f.district,'')||' '||
 coalesce(f.area,'')||' '||coalesce(f.phone_public_json,''),
 strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM facilities f
WHERE f.id IN (
 'dghs-facility-30445','dghs-facility-30446','dghs-facility-35599',
 'dghs-facility-30621','dghs-facility-35601','dghs-facility-26641',
 'dghs-facility-39010','dghs-facility-33494','dghs-facility-25519',
 'dghs-facility-34548','dghs-facility-38945','dghs-facility-38948',
 'dghs-facility-26729','dghs-facility-21026','dghs-facility-21030',
 'dghs-facility-21054','dghs-facility-40010'
)
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
 display_bn=excluded.display_bn,display_en=excluded.display_en,
 normalized_tokens=excluded.normalized_tokens,district=excluded.district,
 area=excluded.area,specialty_or_category=excluded.specialty_or_category,
 searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('source-backed-publication','publish_chattogram_diagnostic_candidates','facility',
 'ctg-diagnostic-registry-batch-17',
 '{"count":17,"facility_type":"diagnostic_center","source_basis":"DGHS facility registry records imported in migration 0082; no unverified contact details added."}');
