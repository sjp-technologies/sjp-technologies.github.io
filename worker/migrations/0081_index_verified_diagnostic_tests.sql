-- Add the verified diagnostic-test catalogue to the public unified search index.
-- The tests existed in diagnostic_tests, but the search endpoint reads search_index.
-- Keep one indexed row per verified test and preserve Bengali/English/Banglish aliases.
INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at)
SELECT
  'diagnostic_test',
  t.id,
  t.name_bn,
  t.name_en,
  CASE t.id
    WHEN 'test-cbc' THEN '["সম্পূর্ণ রক্ত গণনা","সিবিসি","রক্ত পরীক্ষা"]'
    WHEN 'test-fbs' THEN '["খালি পেটে সুগার","ফাস্টিং ব্লাড সুগার","রক্তে শর্করা"]'
    WHEN 'test-rbs' THEN '["র‍্যান্ডম ব্লাড সুগার","র‍্যান্ডম সুগার","রক্তে শর্করা"]'
    WHEN 'test-hba1c' THEN '["এইচবিএ১সি","হিমোগ্লোবিন এ১সি","ডায়াবেটিসের গড় সুগার"]'
    WHEN 'test-lipid-profile' THEN '["কোলেস্টেরল পরীক্ষা","লিপিড পরীক্ষা","রক্তের চর্বি পরীক্ষা"]'
    WHEN 'test-serum-creatinine' THEN '["ক্রিয়েটিনিন পরীক্ষা","কিডনি পরীক্ষা","সিরাম ক্রিয়েটিনিন"]'
    WHEN 'test-lft' THEN '["লিভার পরীক্ষা","লিভার ফাংশন","যকৃতের পরীক্ষা"]'
    WHEN 'test-urine-re' THEN '["প্রস্রাব পরীক্ষা","ইউরিন পরীক্ষা","ইউরিন আর ই"]'
    ELSE '[]'
  END,
  CASE t.id
    WHEN 'test-cbc' THEN '["CBC","Complete Blood Count","Full Blood Count"]'
    WHEN 'test-fbs' THEN '["FBS","Fasting Blood Sugar","Fasting Glucose","Fasting Plasma Glucose"]'
    WHEN 'test-rbs' THEN '["RBS","Random Blood Sugar","Random Glucose"]'
    WHEN 'test-hba1c' THEN '["HbA1c","A1c","Glycated Hemoglobin","Glycosylated Haemoglobin"]'
    WHEN 'test-lipid-profile' THEN '["Lipid Profile","Cholesterol Test","Lipid Panel"]'
    WHEN 'test-serum-creatinine' THEN '["Creatinine","Serum Creatinine Test","Kidney Function Test"]'
    WHEN 'test-lft' THEN '["LFT","Liver Function","Liver Panel"]'
    WHEN 'test-urine-re' THEN '["Urine R/E","Urine Routine Examination","Urinalysis","Urine Test"]'
    ELSE '[]'
  END,
  CASE t.id
    WHEN 'test-cbc' THEN '["cbc","complete blood count","full blood count","rokto porikkha","rokto gonona"]'
    WHEN 'test-fbs' THEN '["fbs","fasting blood sugar","fasting glucose","khali pete sugar","sugar test"]'
    WHEN 'test-rbs' THEN '["rbs","random blood sugar","random glucose","random sugar","sugar test"]'
    WHEN 'test-hba1c' THEN '["hba1c","a1c","hemoglobin a1c","diabetes average sugar","diabetes test"]'
    WHEN 'test-lipid-profile' THEN '["lipid profile","cholesterol test","kolesterol test","cholesterol porikkha"]'
    WHEN 'test-serum-creatinine' THEN '["creatinine","serum creatinine","kidney test","kidni test","creatinine test"]'
    WHEN 'test-lft' THEN '["lft","liver function test","liver test","livar test","jokriter porikkha"]'
    WHEN 'test-urine-re' THEN '["urine re","urine test","urinalysis","prosab porikkha","prosrab test"]'
    ELSE '[]'
  END,
  LOWER(COALESCE(t.name_bn,'') || ' ' || COALESCE(t.name_en,'') || ' ' || t.id),
  'Laboratory test',
  LOWER(
    COALESCE(t.name_bn,'') || ' ' || COALESCE(t.name_en,'') || ' ' ||
    COALESCE(t.description_bn,'') || ' ' || COALESCE(t.description_en,'') || ' ' ||
    COALESCE(t.preparation_bn,'') || ' ' || COALESCE(t.preparation_en,'') || ' ' ||
    CASE t.id
      WHEN 'test-cbc' THEN 'CBC Complete Blood Count Full Blood Count cbc rokto porikkha'
      WHEN 'test-fbs' THEN 'FBS Fasting Blood Sugar Fasting Glucose fasting blood glucose khali pete sugar'
      WHEN 'test-rbs' THEN 'RBS Random Blood Sugar Random Glucose random sugar'
      WHEN 'test-hba1c' THEN 'HbA1c A1c Glycated Hemoglobin diabetes average sugar'
      WHEN 'test-lipid-profile' THEN 'Lipid Profile Cholesterol Test Lipid Panel kolesterol test'
      WHEN 'test-serum-creatinine' THEN 'Creatinine Serum Creatinine Kidney Function Test kidney test'
      WHEN 'test-lft' THEN 'LFT Liver Function Test Liver Panel liver test'
      WHEN 'test-urine-re' THEN 'Urine R/E Urinalysis Urine Routine Examination urine test prosab porikkha'
      ELSE ''
    END
  ),
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM diagnostic_tests t
WHERE t.verification_status='verified'
  AND t.id IN ('test-cbc','test-fbs','test-rbs','test-hba1c','test-lipid-profile','test-serum-creatinine','test-lft','test-urine-re')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
  display_bn=excluded.display_bn,
  display_en=excluded.display_en,
  aliases_bn_json=excluded.aliases_bn_json,
  aliases_en_json=excluded.aliases_en_json,
  aliases_banglish_json=excluded.aliases_banglish_json,
  normalized_tokens=excluded.normalized_tokens,
  specialty_or_category=excluded.specialty_or_category,
  searchable_text=excluded.searchable_text,
  updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','index_verified_diagnostic_tests','diagnostic_test','diagnostic-search-index-batch-01',
'{"indexed_test_ids":["test-cbc","test-fbs","test-rbs","test-hba1c","test-lipid-profile","test-serum-creatinine","test-lft","test-urine-re"],"count":8,"languages":["Bengali","English","Banglish"],"date":"2026-12-03"}'
WHERE (SELECT COUNT(*) FROM search_index WHERE entity_type='diagnostic_test' AND entity_id IN ('test-cbc','test-fbs','test-rbs','test-hba1c','test-lipid-profile','test-serum-creatinine','test-lft','test-urine-re'))=8;
