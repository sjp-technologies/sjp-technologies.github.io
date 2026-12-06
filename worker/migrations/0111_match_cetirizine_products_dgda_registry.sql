-- 0111: link exact Cetirizine brand/manufacturer/form records to official DGDA entries.
-- This confirms registry presence only; do not publish or claim strength verification
-- from these DGDA summaries because they do not expose the product strength.

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Alater Tablet পাওয়া গেছে; DAR 90-42-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Bengal Drugs & Chemical Works Pharm. Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Alater Tablet, DAR 90-42-21","url":"https://adr.dgdagov.info/view-medicine/2314","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer Bengal Drugs & Chemical Works Pharm. Ltd., DAR 90-42-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Alater')
  AND lower(manufacturer_name_en)=lower('Bengal Drugs & Chemical Works Pharm. Ltd.')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Terzin Tablet পাওয়া গেছে; DAR 101-8-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Oyster Pharmaceuticals Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Terzin Tablet, DAR 101-8-21","url":"https://adr.dgdagov.info/view-medicine/4047","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer Oyster Pharmaceuticals Ltd., DAR 101-8-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Terzin')
  AND lower(manufacturer_name_en)=lower('Oyster Pharmaceuticals Ltd.')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Cezin Tablet পাওয়া গেছে; DAR 238-30-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Medicon Pharmaceuticals Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Cezin Tablet, DAR 238-30-21","url":"https://adr.dgdagov.info/view-medicine/2025","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer Medicon Pharmaceuticals Ltd., DAR 238-30-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Cezin')
  AND lower(manufacturer_name_en)=lower('Medicon Pharmaceuticals Ltd.')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Allerzine Tablet পাওয়া গেছে; DAR 133-18-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Avert Pharma Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Allerzine Tablet, DAR 133-18-21","url":"https://adr.dgdagov.info/view-medicine/917","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer Avert Pharma Ltd., DAR 133-18-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Allerzine')
  AND lower(manufacturer_name_en)=lower('Avert Pharma Ltd.')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Vircet Syrup পাওয়া গেছে; DAR 357-5-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Virgo Pharmaceuticals Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Vircet Syrup, DAR 357-5-21","url":"https://adr.dgdagov.info/view-medicine/3924","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Syrup dosage form, manufacturer Virgo Pharmaceuticals Ltd., DAR 357-5-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Vircet')
  AND lower(manufacturer_name_en)=lower('Virgo Pharmaceuticals Ltd.')
  AND lower(dosage_form)=lower('Syrup');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Rinzin Tablet পাওয়া গেছে; DAR 180-40-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Globex Pharmaceuticals Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Rinzin Tablet, DAR 180-40-21","url":"https://adr.dgdagov.info/view-medicine/2263","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer Globex Pharmaceuticals Ltd., DAR 180-40-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Rinzin')
  AND lower(manufacturer_name_en)=lower('Globex Pharmaceuticals Ltd.')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Arcet Tablet পাওয়া গেছে; DAR 352-20-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক NIPRO JMI Pharma Limited। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Arcet Tablet, DAR 352-20-21","url":"https://adr.dgdagov.info/view-medicine/3948","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer NIPRO JMI Pharma Limited, DAR 352-20-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Arcet')
  AND lower(manufacturer_name_en)=lower('NIPRO JMI Pharma Limited')
  AND lower(dosage_form)=lower('Tablet');

UPDATE medicine_brands
SET registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Rotazin Tablet পাওয়া গেছে; DAR 24-51-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক National Drug Company Ltd.। DGDA তালিকার সারাংশে strength উল্লেখ নেই, তাই strength-ভিত্তিক যাচাই আলাদা।',
    source_refs_json=json_insert(CASE WHEN json_valid(source_refs_json) THEN source_refs_json ELSE '[]' END,'$[#]',json('{"title":"DGDA/ADR — Rotazin Tablet, DAR 24-51-21","url":"https://adr.dgdagov.info/view-medicine/1948","scope":"Official DGDA record confirms brand, Cetirizine Dihydrochloride generic, Tablet dosage form, manufacturer National Drug Company Ltd., DAR 24-51-21. Strength is not shown in the directory summary."}')),
    last_verified_at='2026-12-06',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)=lower('Rotazin')
  AND lower(manufacturer_name_en)=lower('National Drug Company Ltd.')
  AND lower(dosage_form)=lower('Tablet');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','match_cetirizine_dgda_registry_batch','medicine_brand','cetirizine-dgda-registry-batch-2026-12-06',
'{"candidate_matches":["Alater Tablet","Terzin Tablet","Cezin 10 Tablet","Allerzine Tablet","Vircet Syrup","Rinzin 10 Tablet","Arcet Tablet","Rotazin 10 Tablet"],"source":"DGDA/ADR official directory","strength_verified_from_dgda_summary":false,"verification_status_unchanged":true,"date":"2026-12-06"}');
