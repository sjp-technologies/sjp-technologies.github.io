-- Enrich four Chattogram diagnostic-centre candidates with exact-name, locality-matched contact evidence.
-- Keep all candidates pending_review and hidden; this migration does not publish or verify providers.
UPDATE facilities
SET address_en='60, K.B. Fazlul Kader Road, opposite East Gate of Chattogram Medical College Hospital, Panchlaish, Chattogram',
    phone_public_json='["01823553200"]',
    source_refs_json='[{"title":"DGHS Facility Registry profile 21026","publisher":"Ministry of Health and Family Welfare, Bangladesh","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/facilities/21026/profile?tab=detailed-information","accessed_at":"2026-12-22"}]',
    updated_by='system-curation'
WHERE id='dghs-facility-21026' AND facility_type='diagnostic_center';

UPDATE facilities
SET address_en='Hossain Shopping Complex, Gomdandi Bengura Road, Boalkhali Pourashava, Chattogram',
    phone_public_json='["01886883700","01601886700"]',
    source_refs_json='[{"title":"Health Point Diagnostic & Consultation Center — contact and service information","publisher":"Provider-published website","source_url":"https://healthpointc.blogspot.com/","accessed_at":"2026-12-22"}]',
    updated_by='system-curation'
WHERE id='dghs-facility-35601' AND facility_type='diagnostic_center';

UPDATE facilities
SET address_en='7XXC+9PM, Patiya, Chattogram',
    phone_public_json='["01815624598"]',
    source_refs_json='[{"title":"Neuron Diagnostic Centre — contact listing","publisher":"Business directory","source_url":"https://www.samastabyabasa.com/neuron-diagnostic-centre-01815-624598","accessed_at":"2026-12-22"}]',
    updated_by='system-curation'
WHERE id='dghs-facility-25519' AND facility_type='diagnostic_center';

UPDATE facilities
SET address_en='BTI Landmark, Plot 549/646, Wireless Moor, Zakir Hussain Road, West Khulshi, Chattogram',
    phone_public_json='["031-2566134-35","01892792074"]',
    source_refs_json='[{"title":"List of enlisted medical centres — Ali Shah Diagnostic & Specialist Doctors Consultation Centre","publisher":"Ministry of Foreign Affairs, Bangladesh","source_url":"https://file.mofa.gov.bd/media/68055b7d-3f4f-4759-aa02-b861feb862a8/uploaded-files/List%20of%20enllisted%20Medical%20Centers.pdf","accessed_at":"2026-12-22"},{"title":"Wafid accredited medical centre listing","publisher":"Wafid","source_url":"https://wafid.com/en/medical-center/search/?page=27&sort=address_2","accessed_at":"2026-12-22"}]',
    updated_by='system-curation'
WHERE id='dghs-facility-30445' AND facility_type='diagnostic_center';

UPDATE search_index
SET searchable_text=LOWER(COALESCE(searchable_text,'')||' '||
  COALESCE((SELECT address_en FROM facilities WHERE id=search_index.entity_id),'')||' '||
  COALESCE((SELECT phone_public_json FROM facilities WHERE id=search_index.entity_id),''))
WHERE entity_type='facility'
AND entity_id IN ('dghs-facility-21026','dghs-facility-35601','dghs-facility-25519','dghs-facility-30445');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES
('system-curation','enrich_diagnostic_candidate_contact','facility','ctg-diagnostic-contact-enrichment-2026-12-22',
'{"updated_ids":["dghs-facility-21026","dghs-facility-35601","dghs-facility-25519","dghs-facility-30445"],"verification_status":"pending_review","public_visibility":false,"scope":"diagnostic_center only"}');
