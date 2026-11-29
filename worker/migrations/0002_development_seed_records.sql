-- Carefully sourced starter records for MediSondhan development.
-- These are informational directory entries, not prescribing instructions.
-- Apply only to the isolated medisondhan-dev database.

INSERT OR IGNORE INTO medicines (
  id, generic_name_bn, generic_name_en, brand_names_bn_json, brand_names_en_json,
  dosage_form, strength, general_information_bn, general_information_en,
  verification_status, source_refs_json, last_verified_at, created_by, updated_by
) VALUES (
  'med-paracetamol-generic',
  'প্যারাসিটামল',
  'Paracetamol',
  '[]',
  '[]',
  'একাধিক প্রস্তুত রূপ',
  NULL,
  'প্যারাসিটামল একটি ওষুধের জেনেরিক নাম। এখানে কোনো মাত্রা বা ব্যক্তিগত চিকিৎসা-পরামর্শ দেওয়া হচ্ছে না।',
  'Paracetamol is a medicine generic name. This entry does not provide dosing or individual medical advice.',
  'verified',
  '[{"title":"DGDA official website and Allopathic Drug Database","url":"https://dgda.gov.bd/"},{"title":"Bangladesh National Formulary (DGDA publication, hosted by WHO)","url":"https://cdn.who.int/media/docs/default-source/essential-medicines/national-essential-medicines-lists-%28neml%29/searo_neml/bangladesh_formulary_2019.pdf?download=true"}]',
  '2026-11-29T00:00:00Z',
  'system-seed',
  'system-seed'
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, searchable_text, specialty_or_category
) VALUES (
  'medicine',
  'med-paracetamol-generic',
  'প্যারাসিটামল',
  'Paracetamol',
  '["প্যারাসিটামল","প্যারাসিটামল ওষুধ"]',
  '["paracetamol","acetaminophen"]',
  '["paracetamol","parasitamol","paracitamol"]',
  'প্যারাসিটামল paracetamol acetaminophen parasitamol paracitamol',
  'প্যারাসিটামল paracetamol acetaminophen parasitamol paracitamol',
  'generic medicine'
);

INSERT OR IGNORE INTO emergency_services (
  id, service_name_bn, service_name_en, phone_number, coverage_area,
  operating_notes_bn, operating_notes_en, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES (
  'emergency-national-999',
  'জাতীয় জরুরি সেবা',
  'National Emergency Service',
  '999',
  'বাংলাদেশ',
  'পুলিশ, ফায়ার সার্ভিস ও অ্যাম্বুলেন্স সহায়তার জন্য জাতীয় জরুরি নম্বর।',
  'National emergency number for police, fire service and ambulance assistance.',
  'verified',
  '[{"title":"Bangladesh Police official hotline list","url":"https://www.police.gov.bd/en/hot_line_number"}]',
  '2026-11-29T00:00:00Z',
  'system-seed',
  'system-seed'
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, searchable_text, specialty_or_category
) VALUES (
  'emergency_service',
  'emergency-national-999',
  'জাতীয় জরুরি সেবা ৯৯৯',
  'National Emergency Service 999',
  '["জরুরি সেবা","জাতীয় জরুরি নম্বর","৯৯৯"]',
  '["national emergency","emergency service","999"]',
  '["joruri sheba","jatiyo joruri sheba","emergency 999"]',
  'জাতীয় জরুরি সেবা ৯৯৯ national emergency service joruri sheba',
  'জাতীয় জরুরি সেবা ৯৯৯ national emergency service joruri sheba',
  'emergency'
);
