-- Publish official hospital-sourced chamber details for Dr. Mahmudur Rahman.
-- Doctor identity/credentials remain sourced from the official CMC faculty roster.
-- Chamber schedule and appointment contact are sourced from Chattagram Metropolitan Hospital.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chattagram Metropolitan Hashpatal Limited","address":"698/752, O.R. Nizam Road, Panchlaish, Chattogram","room":"212","days":"Saturday–Thursday (Friday off)","hours":"6:00 PM–10:00 PM","appointment_phone":"+8801810030998","source_url":"https://www.ctgmhpl.com/doctor/dr-mahmudur-rahman"}]',
    appointment_phone_public='+8801810030998',
    source_refs_json=json_insert(
      source_refs_json,
      '$[#]',
      json('{"title":"Dr. Mahmudur Rahman — Chamber & Visiting Hours","publisher":"Chattagram Metropolitan Hashpatal Limited (official hospital website)","source_url":"https://www.ctgmhpl.com/doctor/dr-mahmudur-rahman","accessed_at":"2026-11-30"}')
    ),
    last_verified_at='2026-11-30T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id='cmc-ortho-mahmudur-rahman'
  AND verification_status='verified';

UPDATE search_index
SET searchable_text=COALESCE(searchable_text,'')||' Chattagram Metropolitan Hashpatal Limited 698/752 OR Nizam Road Panchlaish 01810030998 Room 212 6 PM 10 PM',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-ortho-mahmudur-rahman';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','publish_official_chamber_details','doctor','cmc-ortho-mahmudur-rahman','{"chambers":1,"source":"doctor-specific official hospital profile","schedule":"Saturday-Thursday 6:00 PM-10:00 PM","room":"212","appointment_phone":"+8801810030998"}');
