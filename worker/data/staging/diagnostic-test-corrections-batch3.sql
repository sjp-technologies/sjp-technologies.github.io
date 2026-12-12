-- Staging-only diagnostic test content corrections: batch 3.
-- Test-specific descriptions, preparation, specimen, purpose and result context.
-- This file is intentionally outside worker/migrations and is not auto-applied.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='ক্রিয়েটিন কিনেজ (CK) পরীক্ষা রক্তে CK এনজাইমের মাত্রা মাপে। পেশি বা হৃদ্‌পেশির কোষ ক্ষতিগ্রস্ত হলে CK রক্তে বাড়তে পারে; মোট CK প্রধানত কঙ্কালপেশির ক্ষতির মূল্যায়নে সহায়ক।',
description_en='Measures total creatine kinase (CK), an enzyme that can enter the bloodstream when skeletal or cardiac muscle cells are injured. Total CK is commonly used to assess muscle injury.',
preparation_bn='সম্ভব হলে নমুনা দেওয়ার আগে ২৪ ঘণ্টা কঠোর ব্যায়াম এড়িয়ে চলুন। সাম্প্রতিক আঘাত, খিঁচুনি, ইনজেকশন, ব্যায়াম এবং ব্যবহৃত ওষুধ—বিশেষত statin—সম্পর্কে চিকিৎসককে জানান।',
preparation_en='Avoid strenuous exercise for about 24 hours before collection when feasible. Report recent injury, seizures, injections, exercise, and medicines, particularly statins.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
clinical_purpose_bn='পেশির প্রদাহ বা ক্ষতি, rhabdomyolysis এবং কিছু ওষুধজনিত পেশির পার্শ্বপ্রতিক্রিয়া মূল্যায়নে ব্যবহৃত হয়। প্রয়োজন অনুযায়ী ধারাবাহিক CK মাপা হতে পারে।',
result_context_bn='ব্যায়াম, আঘাত, খিঁচুনি, অস্ত্রোপচার ও কিছু ওষুধে CK বাড়তে পারে। ফলাফল উপসর্গ, শারীরিক পরীক্ষা, কিডনির অবস্থা ও অন্যান্য পরীক্ষার সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-ck';

UPDATE diagnostic_tests SET
description_bn='CK-MB পরীক্ষা রক্তে creatine kinase-MB isoenzyme-এর মাত্রা মাপে। এটি হৃদ্‌পেশিতে পাওয়া যায়, তবে কঙ্কালপেশিতেও অল্প পরিমাণে থাকে।',
description_en='Measures the CK-MB isoenzyme in blood. It is present in cardiac muscle but can also arise from skeletal muscle.',
preparation_bn='সাধারণত উপবাসের প্রয়োজন হয় না। সাম্প্রতিক বুকব্যথা শুরুর সময়, হৃদ্‌রোগের ইতিহাস, পেশির আঘাত এবং ব্যবহৃত ওষুধের তথ্য চিকিৎসককে জানান। জরুরি বুকব্যথায় পরীক্ষার জন্য চিকিৎসা নিতে দেরি করবেন না।',
preparation_en='Fasting is usually not required. Tell the clinician when chest pain began, and report cardiac history, muscle injury, and medicines. Do not delay urgent care for chest pain to obtain this test.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা (assay অনুযায়ী)',
clinical_purpose_bn='নির্বাচিত পরিস্থিতিতে হৃদ্‌পেশির ক্ষতি মূল্যায়নে ব্যবহৃত হতে পারে; তবে acute myocardial infarction শনাক্তে cardiac troponin সাধারণত অধিক নির্ভরযোগ্য ও অগ্রাধিকারপ্রাপ্ত।',
result_context_bn='কঙ্কালপেশির ক্ষতি ও অন্যান্য অবস্থাতেও CK-MB বাড়তে পারে। ফলাফল ECG, cardiac troponin, উপসর্গ ও পরীক্ষার সময়ের সঙ্গে মিলিয়ে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-ckmb';

UPDATE diagnostic_tests SET
description_bn='ল্যাকটেট ডিহাইড্রোজেনেজ (LDH) পরীক্ষা রক্তে LDH এনজাইমের মাত্রা মাপে। শরীরের বহু টিস্যুতে থাকা কোষ ক্ষতিগ্রস্ত হলে LDH রক্তে বেড়ে যেতে পারে।',
description_en='Measures lactate dehydrogenase (LDH), an enzyme found in many tissues that may rise in blood when cells are damaged.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি বা উপবাস লাগে না। রক্ত নেওয়ার আগে অতিরিক্ত পেশির চাপ এড়িয়ে চলুন এবং ব্যবহৃত ওষুধ ও সাম্প্রতিক অসুস্থতার তথ্য জানান। নমুনায় লোহিত রক্তকণিকা ভেঙে গেলে ফল মিথ্যা বেশি আসতে পারে।',
preparation_en='Usually no fasting or special preparation is required. Avoid unusual muscular exertion before collection and report medicines and recent illness. Haemolysis of the blood specimen can falsely increase the result.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা',
clinical_purpose_bn='নির্বাচিত ক্ষেত্রে টিস্যু ক্ষতি, haemolysis এবং কিছু রক্তরোগ বা ক্যানসারের মূল্যায়ন ও পর্যবেক্ষণে অন্যান্য পরীক্ষার সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='LDH অনেক অঙ্গের রোগ, সংক্রমণ, রক্তকণিকা ভাঙা ও নমুনার haemolysis-এ বাড়তে পারে। এটি নির্দিষ্ট রোগ শনাক্ত করে না; অন্যান্য ফল ও ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা প্রয়োজন।'
WHERE id='test-batch2-ldh';

UPDATE diagnostic_tests SET
description_bn='সিরাম অ্যামাইলেজ পরীক্ষা রক্তে amylase এনজাইমের মাত্রা মাপে। অ্যামাইলেজ প্রধানত অগ্ন্যাশয় ও লালাগ্রন্থিতে তৈরি হয় এবং শর্করা ভাঙতে সাহায্য করে।',
description_en='Measures amylase, an enzyme produced mainly by the pancreas and salivary glands that helps digest carbohydrates.',
preparation_bn='পরীক্ষাগারের নির্দেশ অনুযায়ী উপবাসের প্রয়োজন হতে পারে। অ্যালকোহল গ্রহণ, পেটব্যথা শুরুর সময়, অগ্ন্যাশয়ের রোগ, কিডনির সমস্যা এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting may be requested depending on the laboratory. Report alcohol use, onset of abdominal pain, pancreatic or kidney disease, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম; নির্দিষ্ট ক্ষেত্রে প্রস্রাব',
clinical_purpose_bn='তীব্র অগ্ন্যাশয়ের প্রদাহ (acute pancreatitis) সন্দেহে এবং নির্বাচিত লালাগ্রন্থির রোগ বা অন্যান্য সংশ্লিষ্ট অবস্থার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='অগ্ন্যাশয়ের প্রদাহ ছাড়াও লালাগ্রন্থির রোগ, কিডনির কার্যক্ষমতা কমে যাওয়া ও কিছু পেটের রোগে অ্যামাইলেজ বাড়তে পারে। pancreatitis মূল্যায়নে lipase সাধারণত বেশি নির্দিষ্ট।'
WHERE id='test-batch2-amylase';

UPDATE diagnostic_tests SET
description_bn='সিরাম লাইপেজ পরীক্ষা রক্তে lipase এনজাইমের মাত্রা মাপে। লাইপেজ প্রধানত অগ্ন্যাশয় থেকে নিঃসৃত হয়ে খাদ্যের চর্বি হজমে সাহায্য করে।',
description_en='Measures lipase, an enzyme released mainly by the pancreas to help digest dietary fat.',
preparation_bn='পরীক্ষাগারের নির্দেশ অনুযায়ী উপবাসের প্রয়োজন হতে পারে। পেটব্যথা শুরুর সময়, বমি, অ্যালকোহল গ্রহণ, পিত্তপাথর, অগ্ন্যাশয় বা কিডনির রোগ এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting may be requested by the laboratory. Report the onset of abdominal pain, vomiting, alcohol use, gallstones, pancreatic or kidney disease, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
clinical_purpose_bn='তীব্র অগ্ন্যাশয়ের প্রদাহ (acute pancreatitis) নির্ণয়ে সহায়তা এবং সন্দেহভাজন অগ্ন্যাশয়জনিত সমস্যার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='লাইপেজ বৃদ্ধি pancreatitis-এর পক্ষে যেতে পারে, তবে কিডনির সমস্যা, পিত্তথলি বা অন্ত্রের রোগেও বাড়তে পারে। উপসর্গ, শারীরিক পরীক্ষা ও প্রয়োজনীয় ইমেজিংয়ের সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-lipase';

UPDATE diagnostic_tests SET
description_bn='রক্তের অ্যামোনিয়া পরীক্ষা রক্তে ammonia-এর মাত্রা মাপে। অ্যামোনিয়া প্রোটিন বিপাকের ফলে তৈরি হয় এবং সাধারণত লিভার একে ইউরিয়ায় রূপান্তর করে শরীর থেকে বের করে দেয়।',
description_en='Measures ammonia in blood. Ammonia is produced during protein metabolism and is normally converted to urea by the liver for removal from the body.',
preparation_bn='নমুনা সংগ্রহের আগে উপবাস বা ওষুধসংক্রান্ত নির্দেশ চিকিৎসক ও পরীক্ষাগারের কাছ থেকে জেনে নিন। ধূমপান ও কঠোর ব্যায়াম এড়িয়ে চলার নির্দেশ থাকতে পারে। নমুনা সাধারণত দ্রুত ঠান্ডা করে পরীক্ষাগারে পাঠাতে হয়; সংগ্রহ ও পরিবহনের নিয়ম কঠোরভাবে মানা জরুরি।',
preparation_en='Confirm fasting and medication instructions with the clinician and laboratory. Smoking and strenuous exercise may need to be avoided. The specimen generally requires prompt chilling and rapid transport; strict collection and handling procedures are essential.',
sample_type_bn='বিশেষভাবে সংগৃহীত শিরার রক্তের EDTA বা heparin প্লাজমা; পরীক্ষাগারের নির্দিষ্ট পদ্ধতি অনুযায়ী',
clinical_purpose_bn='লিভারের গুরুতর অকার্যকারিতা বা hepatic encephalopathy-র মূল্যায়নে সহায়ক এবং নির্বাচিত ক্ষেত্রে urea-cycle disorder বা অন্যান্য বিপাকীয় সমস্যার অনুসন্ধানে ব্যবহৃত হয়।',
result_context_bn='নমুনা সংগ্রহ বা পরিবহনে বিলম্ব, haemolysis, ব্যায়াম ও কিছু ওষুধে ammonia মিথ্যা বেশি হতে পারে। মাত্রা একা hepatic encephalopathy নির্ণয় বা তীব্রতা নির্ধারণ করে না; রোগীর অবস্থা ও অন্যান্য পরীক্ষার সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-ammonia';

UPDATE diagnostic_tests SET
description_bn='সিরাম ম্যাগনেসিয়াম পরীক্ষা রক্তে magnesium-এর মাত্রা মাপে। ম্যাগনেসিয়াম স্নায়ু, পেশি, হৃদ্‌যন্ত্রের ছন্দ এবং বহু এনজাইমের স্বাভাবিক কাজে প্রয়োজনীয় খনিজ।',
description_en='Measures magnesium in blood. Magnesium is an essential mineral for nerve and muscle function, cardiac rhythm, and many enzyme processes.',
preparation_bn='সাধারণত উপবাস লাগে না, তবে একই সঙ্গে অন্য পরীক্ষা থাকলে উপবাসের নির্দেশ থাকতে পারে। magnesium-যুক্ত supplement, antacid, laxative ও ওষুধের তথ্য জানান; চিকিৎসকের পরামর্শ ছাড়া এগুলো বন্ধ করবেন না।',
preparation_en='Fasting is usually unnecessary unless other ordered tests require it. Report magnesium-containing supplements, antacids, laxatives, and medicines; do not stop them without medical advice.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা (পরীক্ষাগারের পদ্ধতি অনুযায়ী)',
clinical_purpose_bn='ম্যাগনেসিয়ামের ঘাটতি বা আধিক্য, অস্বাভাবিক হৃদ্‌ছন্দ, পেশির খিঁচুনি এবং কিডনি বা পরিপাকতন্ত্র-সম্পর্কিত সমস্যার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='রক্তের magnesium স্বাভাবিক থাকলেও শরীরের মোট মজুত কম থাকতে পারে। কিডনির কার্যক্ষমতা, potassium ও calcium-এর ফল এবং উপসর্গের সঙ্গে মিলিয়ে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-magnesium';

UPDATE diagnostic_tests SET
description_bn='সিরাম ফসফেট পরীক্ষা রক্তে phosphate-এর মাত্রা মাপে। ফসফেট হাড় ও দাঁত গঠন, শক্তি উৎপাদন এবং কোষের স্বাভাবিক কার্যক্রমে গুরুত্বপূর্ণ।',
description_en='Measures phosphate in blood. Phosphate is important for bone and tooth structure, energy production, and normal cellular function.',
preparation_bn='পরীক্ষাগারের নির্দেশ অনুযায়ী সকালে বা উপবাস অবস্থায় নমুনা দিতে বলা হতে পারে। phosphate-যুক্ত supplement, antacid, vitamin D ও অন্যান্য ওষুধের তথ্য জানান।',
preparation_en='The laboratory may request a morning or fasting specimen. Report phosphate-containing supplements, antacids, vitamin D, and other medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
clinical_purpose_bn='ক্যালসিয়াম ও হাড়ের বিপাক, কিডনির কার্যক্ষমতা, অপুষ্টি এবং phosphate-এর ঘাটতি বা আধিক্য মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='বয়স, খাবার, উপবাস, কিডনির কার্যক্ষমতা, parathyroid ও vitamin D-এর অবস্থা phosphate-কে প্রভাবিত করে। শিশুদের স্বাভাবিক মাত্রা প্রাপ্তবয়স্কদের তুলনায় বেশি হতে পারে; বয়সভিত্তিক রেফারেন্স রেঞ্জ প্রয়োজন।'
WHERE id='test-batch2-phosphate';

UPDATE diagnostic_tests SET
description_bn='সিরাম ক্লোরাইড পরীক্ষা রক্তে chloride electrolyte-এর মাত্রা মাপে। এটি শরীরের তরল ভারসাম্য, বৈদ্যুতিক চার্জ এবং acid-base ভারসাম্য বজায় রাখতে সাহায্য করে।',
description_en='Measures chloride, an electrolyte that helps maintain fluid balance, electrical neutrality, and acid–base balance.',
preparation_bn='সাধারণত উপবাস লাগে না। বমি, ডায়রিয়া, অতিরিক্ত ঘাম, পানিশূন্যতা, কিডনি বা ফুসফুসের রোগ এবং diuretic-সহ ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually not required. Report vomiting, diarrhoea, excessive sweating, dehydration, kidney or lung disease, and medicines such as diuretics.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা heparin প্লাজমা',
clinical_purpose_bn='পানিশূন্যতা, তরল ও electrolyte-এর ভারসাম্যহীনতা, কিডনির সমস্যা এবং acid-base disorder মূল্যায়নে সাধারণত sodium ও bicarbonate-এর সঙ্গে করা হয়।',
result_context_bn='Chloride-এর পরিবর্তন sodium, bicarbonate, hydration ও acid-base অবস্থার সঙ্গে সম্পর্কিত। একক ফল দিয়ে রোগ নির্ণয় করা যায় না; অন্যান্য electrolyte ও রোগীর অবস্থার সঙ্গে ব্যাখ্যা প্রয়োজন।'
WHERE id='test-batch2-chloride';

UPDATE diagnostic_tests SET
description_bn='রক্তের কার্বন ডাই-অক্সাইড বা bicarbonate পরীক্ষা সাধারণত রক্তে মোট CO2-এর মাত্রা মাপে, যার অধিকাংশ bicarbonate। এটি শরীরের acid-base ভারসাম্য মূল্যায়নে সহায়তা করে।',
description_en='Measures total carbon dioxide in blood, most of which is bicarbonate, and helps assess the body’s acid–base balance.',
preparation_bn='সাধারণত আলাদা উপবাসের প্রয়োজন হয় না। শ্বাসকষ্ট, দীর্ঘস্থায়ী ফুসফুস বা কিডনির রোগ, বমি বা ডায়রিয়া এবং ব্যবহৃত ওষুধের তথ্য জানান। এটি arterial blood gas-এর bicarbonate measurement থেকে আলাদা নমুনা-পদ্ধতি হতে পারে।',
preparation_en='Separate fasting is usually unnecessary. Report breathing problems, chronic lung or kidney disease, vomiting or diarrhoea, and medicines. This chemistry-panel measurement may use a different specimen method from bicarbonate calculated on an arterial blood gas.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা heparin প্লাজমা',
clinical_purpose_bn='Metabolic acidosis বা alkalosis এবং কিডনি, ফুসফুস বা বিপাকীয় সমস্যার কারণে acid-base ভারসাম্যের পরিবর্তন মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Bicarbonate কম বা বেশি হওয়ার কারণ একাধিক হতে পারে। sodium, chloride, anion gap, kidney function এবং প্রয়োজনে blood gas-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-bicarbonate';

UPDATE diagnostic_tests SET
description_bn='সিরাম ওসমোলালিটি পরীক্ষা রক্তের তরল অংশে দ্রবীভূত কণার মোট ঘনত্ব মাপে। এটি শরীরের পানি ও দ্রব পদার্থের ভারসাম্য সম্পর্কে ধারণা দেয়।',
description_en='Measures the concentration of dissolved particles in the liquid portion of blood and provides information about water and solute balance.',
preparation_bn='উপবাসের প্রয়োজন পরীক্ষার উদ্দেশ্য ও একই সঙ্গে করা অন্যান্য পরীক্ষার ওপর নির্ভর করে। পানি গ্রহণ, অতিরিক্ত তৃষ্ণা, বমি, ডায়রিয়া, অ্যালকোহল বা বিষাক্ত পদার্থ গ্রহণের সম্ভাবনা এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting depends on the clinical question and other tests ordered. Report fluid intake, excessive thirst, vomiting, diarrhoea, possible alcohol or toxic-substance exposure, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
clinical_purpose_bn='পানিশূন্যতা বা অতিরিক্ত পানি, sodium-এর অস্বাভাবিকতা এবং নির্বাচিত ক্ষেত্রে অজানা anion gap বা toxic alcohol exposure-এর মূল্যায়নে সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='ফল sodium, glucose, urea এবং calculated osmolality-এর সঙ্গে তুলনা করে ব্যাখ্যা করা হয়। Osmolal gap-এর পরিবর্তন কিছু অস্বাভাবিক দ্রবের উপস্থিতির ইঙ্গিত দিতে পারে, তবে এটি একা নির্দিষ্ট বিষাক্ত পদার্থ শনাক্ত করে না।'
WHERE id='test-batch2-osmolality';
COMMIT;
