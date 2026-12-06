-- Add four source-backed common laboratory tests to the verified catalogue.
-- Prices, reference intervals and turnaround times remain NULL; they vary by laboratory.
INSERT OR IGNORE INTO diagnostic_tests
(id,name_bn,name_en,description_bn,description_en,preparation_bn,preparation_en,price_amount,currency,price_source,available_facility_ids_json,verification_status,source_refs_json,last_verified_at,sample_type_bn,clinical_purpose_bn,result_context_bn,reference_range_bn,report_time_bn)
VALUES
('test-esr','ইরিথ্রোসাইট সেডিমেন্টেশন রেট (ইএসআর)','Erythrocyte Sedimentation Rate (ESR)',
'নির্দিষ্ট সময়ে লোহিত রক্তকণিকা কত দ্রুত নিচে বসে তা পরিমাপ করা হয়; এটি প্রদাহের একটি অনির্দিষ্ট সূচক।',
'Measures how quickly red blood cells settle in a tube over a specified period; it is a nonspecific marker that may indicate inflammation.',
'সাধারণত বিশেষ প্রস্তুতি লাগে না; পরীক্ষাগারের নির্দেশনা অনুসরণ করুন।',
'Usually no special preparation is needed; follow laboratory instructions.',
NULL,'BDT',NULL,'[]','verified',
'[{"title":"MedlinePlus — ESR Test","url":"https://medlineplus.gov/lab-tests/erythrocyte-sedimentation-rate-esr/","scope":"Explains ESR, its nonspecific nature and clinical use."}]',
'2026-12-06','শিরার রক্ত (সাধারণত EDTA বা নির্দিষ্ট ESR টিউব)',
'প্রদাহজনিত অবস্থা মূল্যায়নে অন্যান্য উপসর্গ ও পরীক্ষার সঙ্গে সহায়ক তথ্য দেয়।',
'ESR একা কোনো নির্দিষ্ট রোগ নির্ণয় করে না; বয়স, লিঙ্গ, গর্ভাবস্থা ও অন্যান্য অবস্থা ফলাফলে প্রভাব ফেলতে পারে।',NULL,NULL),
('test-alt-sgpt','অ্যালানিন অ্যামিনোট্রান্সফারেজ (ALT/SGPT)','Alanine Aminotransferase (ALT/SGPT)',
'রক্তে ALT এনজাইমের মাত্রা পরিমাপ করা হয়; লিভারের কোষে আঘাত হলে মাত্রা বাড়তে পারে।',
'Measures ALT enzyme in blood; levels may rise when liver cells are injured.',
'সাধারণত বিশেষ প্রস্তুতি লাগে না; কিছু ওষুধ বা উপবাস-সংক্রান্ত নির্দেশনা থাকতে পারে, ল্যাব/চিকিৎসকের পরামর্শ নিন।',
'Usually no special preparation is needed, but medicine or fasting instructions may apply; check with the laboratory or clinician.',
NULL,'BDT',NULL,'[]','verified',
'[{"title":"MedlinePlus — Liver Function Tests","url":"https://medlineplus.gov/lab-tests/liver-function-tests/","scope":"Explains ALT as a liver-related blood test and interpretation context."}]',
'2026-12-06','শিরার রক্ত (সেরাম)',
'লিভার-সম্পর্কিত মূল্যায়নে ALT এনজাইমের মাত্রা জানতে ব্যবহৃত হয়।',
'ALT একা লিভারের সামগ্রিক কার্যক্ষমতা নির্ধারণ করে না; অন্যান্য পরীক্ষা ও ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা করতে হয়।',NULL,NULL),
('test-ast-sgot','অ্যাসপার্টেট অ্যামিনোট্রান্সফারেজ (AST/SGOT)','Aspartate Aminotransferase (AST/SGOT)',
'রক্তে AST এনজাইমের মাত্রা পরিমাপ করা হয়; লিভার ছাড়াও পেশি ও অন্যান্য টিস্যুর সমস্যায় মাত্রা বাড়তে পারে।',
'Measures AST enzyme in blood; levels can rise with problems involving the liver, muscles and other tissues.',
'সাধারণত বিশেষ প্রস্তুতি লাগে না; পরীক্ষাগারের নির্দেশনা অনুসরণ করুন এবং ব্যবহৃত ওষুধ সম্পর্কে জানান।',
'Usually no special preparation is needed; follow laboratory instructions and report medicines being taken.',
NULL,'BDT',NULL,'[]','verified',
'[{"title":"MedlinePlus — Liver Function Tests","url":"https://medlineplus.gov/lab-tests/liver-function-tests/","scope":"Explains AST among liver-related blood tests and the need for contextual interpretation."}]',
'2026-12-06','শিরার রক্ত (সেরাম)',
'লিভার-সম্পর্কিত মূল্যায়নে AST এনজাইমের মাত্রা জানতে সহায়ক।',
'AST শুধু লিভারের জন্য নির্দিষ্ট নয়; পেশির আঘাতসহ অন্যান্য কারণেও বাড়তে পারে।',NULL,NULL),
('test-serum-electrolytes','সিরাম ইলেক্ট্রোলাইটস','Serum Electrolytes',
'রক্তে সোডিয়াম, পটাশিয়াম, ক্লোরাইড ও বাইকার্বোনেটের মতো ইলেক্ট্রোলাইটের মাত্রা পরিমাপ করা হয়; প্যানেলের উপাদান ল্যাবভেদে ভিন্ন হতে পারে।',
'Measures electrolytes such as sodium, potassium, chloride and bicarbonate in blood; panel components can vary by laboratory.',
'বিশেষ প্রস্তুতি লাগবে কি না চিকিৎসক বা ল্যাবের কাছে নিশ্চিত করুন; নির্দেশনা ছাড়া ওষুধ বন্ধ করবেন না।',
'Confirm with the clinician or laboratory whether preparation is needed; do not stop medicines unless instructed.',
NULL,'BDT',NULL,'[]','verified',
'[{"title":"MedlinePlus — Electrolyte Panel","url":"https://medlineplus.gov/lab-tests/electrolyte-panel/","scope":"Explains common electrolytes measured and their clinical role."}]',
'2026-12-06','শিরার রক্ত (সেরাম বা প্লাজমা)',
'শরীরের তরল, অ্যাসিড-বেস ও ইলেক্ট্রোলাইট ভারসাম্য মূল্যায়নে সহায়তা করে।',
'ফলাফল কিডনি, হৃদ্‌যন্ত্র, ওষুধ ও পানিশূন্যতাসহ বিভিন্ন বিষয়ের প্রভাবে বদলাতে পারে; চিকিৎসক ব্যাখ্যা করবেন।',NULL,NULL);

INSERT INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at)
SELECT 'diagnostic_test',t.id,t.name_bn,t.name_en,
CASE t.id
 WHEN 'test-esr' THEN '["ইএসআর","ইএসআর পরীক্ষা","রক্তের প্রদাহ পরীক্ষা"]'
 WHEN 'test-alt-sgpt' THEN '["এসজিপিটি","এএলটি","লিভার এনজাইম পরীক্ষা"]'
 WHEN 'test-ast-sgot' THEN '["এসজিওটি","এএসটি","লিভার এনজাইম পরীক্ষা"]'
 WHEN 'test-serum-electrolytes' THEN '["ইলেক্ট্রোলাইট পরীক্ষা","সোডিয়াম পটাশিয়াম পরীক্ষা","রক্তের লবণ পরীক্ষা"]'
 ELSE '[]' END,
CASE t.id
 WHEN 'test-esr' THEN '["ESR","Erythrocyte Sedimentation Rate","Sed Rate"]'
 WHEN 'test-alt-sgpt' THEN '["ALT","SGPT","Alanine Aminotransferase"]'
 WHEN 'test-ast-sgot' THEN '["AST","SGOT","Aspartate Aminotransferase"]'
 WHEN 'test-serum-electrolytes' THEN '["Serum Electrolytes","Electrolyte Panel","Sodium Potassium Chloride"]'
 ELSE '[]' END,
CASE t.id
 WHEN 'test-esr' THEN '["esr","erythrocyte sedimentation rate","sed rate","esr test","rokter prodah porikkha"]'
 WHEN 'test-alt-sgpt' THEN '["alt","sgpt","alanine aminotransferase","sgpt test","livar enzyme test"]'
 WHEN 'test-ast-sgot' THEN '["ast","sgot","aspartate aminotransferase","sgot test","livar enzyme test"]'
 WHEN 'test-serum-electrolytes' THEN '["serum electrolytes","electrolyte panel","sodium potassium","electrolyte test","sodium potassium test"]'
 ELSE '[]' END,
LOWER(COALESCE(t.name_bn,'')||' '||COALESCE(t.name_en,'')||' '||t.id),
'Laboratory test',
LOWER(COALESCE(t.name_bn,'')||' '||COALESCE(t.name_en,'')||' '||
COALESCE(t.description_bn,'')||' '||COALESCE(t.description_en,'')||' '||
COALESCE(t.preparation_bn,'')||' '||COALESCE(t.preparation_en,'')||' '||
CASE t.id
 WHEN 'test-esr' THEN 'ESR Erythrocyte Sedimentation Rate Sed Rate esr test rokter prodah porikkha'
 WHEN 'test-alt-sgpt' THEN 'ALT SGPT Alanine Aminotransferase SGPT test livar enzyme test'
 WHEN 'test-ast-sgot' THEN 'AST SGOT Aspartate Aminotransferase SGOT test livar enzyme test'
 WHEN 'test-serum-electrolytes' THEN 'Serum Electrolytes Electrolyte Panel Sodium Potassium Chloride electrolyte test sodium potassium test'
 ELSE '' END),
strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM diagnostic_tests t
WHERE t.verification_status='verified'
AND t.id IN ('test-esr','test-alt-sgpt','test-ast-sgot','test-serum-electrolytes')
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
display_bn=excluded.display_bn,display_en=excluded.display_en,
aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,
aliases_banglish_json=excluded.aliases_banglish_json,normalized_tokens=excluded.normalized_tokens,
specialty_or_category=excluded.specialty_or_category,searchable_text=excluded.searchable_text,
updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','add_four_verified_diagnostic_tests','diagnostic_test','diagnostic-tests-batch-2026-12-06',
'{"added":["ESR","ALT/SGPT","AST/SGOT","Serum Electrolytes"],"count":4,"prices":"NULL; not sourced","reference_ranges":"NULL; laboratory-specific","report_times":"NULL; laboratory-specific","search_languages":["Bengali","English","Banglish"],"date":"2026-12-06"}');
