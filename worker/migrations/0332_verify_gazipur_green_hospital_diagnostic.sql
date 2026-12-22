-- 0332: Promote the independently corroborated Green Hospital diagnostic listing for public discovery.
-- This update is limited to the single Gazipur diagnostic-centre facility record.
UPDATE facilities
SET verification_status='verified',
    source_refs_json='[{"publisher":"Healthcenterbd","source_url":"https://healthcenterbd.com/medical-centers-in-gazipur/","claim":"Lists Green Hospital and Diagnostic Lab at Markaz Road, Joydebpur Bazar, Gazipur; contact 01911-307585."},{"publisher":"BestinMeds","source_url":"https://bestinmeds.com/institute/green-hospital-and-diagnostic-lab/","claim":"Independently lists the same Markaz Road, Joydebpur Bazar address and phone 01911-307585."}]',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='source-backed-batch'
WHERE id='gazipur-green-hospital-diagnostic'
  AND facility_type='diagnostic_center'
  AND district='Gazipur';
