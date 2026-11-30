-- Add the common English/Banglish alias "oral saline" for ORS.
UPDATE search_index
SET aliases_en_json='["Oral Rehydration Salts (ORS)","Oral Saline"]',
    aliases_banglish_json='["ওরাল স্যালাইন","খাবার স্যালাইন","oral saline","oral rehydration salts ors"]',
    normalized_tokens='খাবার স্যালাইন ওআরএস oral rehydration salts ors oral saline',
    searchable_text='খাবার স্যালাইন ওআরএস Oral Rehydration Salts ORS Oral Saline oral saline oral rehydration salts ors',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='medicine' AND entity_id='gen-ors';
