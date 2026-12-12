-- Complete 100-record diagnostic test content correction set.
-- Staging only. Do not run against production.
-- User-facing content contains no source attribution or citations.
BEGIN;
-- MediSondhan diagnostic test data correction batch 1.
-- Isolated working branch only. This file is not part of an automatic migration.
-- Public-facing content contains no source or reference attribution.
BEGIN;

UPDATE diagnostic_tests SET
  description_bn='ACTH পরীক্ষা রক্তে অ্যাড্রেনোকর্টিকোট্রপিক হরমোনের মাত্রা পরিমাপ করে। এই হরমোন পিটুইটারি গ্রন্থি থেকে নিঃসৃত হয়ে অ্যাড্রিনাল গ্রন্থিকে কর্টিসল তৈরি করতে উদ্দীপিত করে।',
  description_en='Measures adrenocorticotropic hormone (ACTH) in blood. ACTH is released by the pituitary gland and stimulates the adrenal glands to produce cortisol.',
  preparation_bn='ACTH-এর মাত্রা দিনের সময় অনুযায়ী বদলায়; সাধারণত সকালে নমুনা নেওয়া হয়। নমুনা সংগ্রহের সময় ও বিশেষ হ্যান্ডলিংয়ের নির্দেশনা পরীক্ষাগারের সঙ্গে নিশ্চিত করতে হবে। চিকিৎসকের পরামর্শ ছাড়া কোনো ওষুধ বন্ধ করবেন না।',
  preparation_en='ACTH levels vary throughout the day, so collection is commonly timed in the morning. The laboratory may require specific chilled-sample handling. Do not stop any medication unless the ordering clinician instructs you to.',
  sample_type_bn='EDTA অ্যান্টিকোয়াগুল্যান্টযুক্ত শিরার রক্ত থেকে প্রস্তুতকৃত প্লাজমা',
  clinical_purpose_bn='পিটুইটারি ও অ্যাড্রিনাল গ্রন্থির কার্যক্রম মূল্যায়ন, কর্টিসল অস্বাভাবিক হওয়ার কারণ অনুসন্ধান এবং Cushing syndrome বা adrenal insufficiency-এর মূল্যায়নে সহায়তা করে।',
  result_context_bn='ACTH ফলাফল সাধারণত একই সময়ের কর্টিসল ফলাফলের সঙ্গে ব্যাখ্যা করা হয়। বেশি বা কম মাত্রা পিটুইটারি, অ্যাড্রিনাল বা ওষুধজনিত সমস্যার ইঙ্গিত দিতে পারে; একক ফলাফল দিয়ে রোগ নির্ণয় করা যায় না।'
WHERE id='test-batch2-acth';

UPDATE diagnostic_tests SET
  description_bn='সিরাম কর্টিসল পরীক্ষা রক্তে কর্টিসল হরমোনের মাত্রা পরিমাপ করে। কর্টিসল অ্যাড্রিনাল গ্রন্থিতে তৈরি হয় এবং বিপাক, রক্তচাপ, প্রদাহ নিয়ন্ত্রণ ও শারীরিক চাপের প্রতিক্রিয়ায় ভূমিকা রাখে।',
  description_en='Measures cortisol in blood. Cortisol is produced by the adrenal glands and helps regulate metabolism, blood pressure, inflammation, and the body’s response to stress.',
  preparation_bn='কর্টিসলের মাত্রা সাধারণত সকালে বেশি এবং দিনের শেষে কম থাকে। তাই পরীক্ষার নির্ধারিত সময় গুরুত্বপূর্ণ। সাধারণত উপবাস প্রয়োজন হয় না, তবে পরীক্ষাগারের নির্দেশনা অনুসরণ করুন। স্টেরয়েডসহ কোনো ওষুধ নিজে থেকে বন্ধ করবেন না।',
  preparation_en='Cortisol is usually highest in the morning and lower later in the day, so the collection time is important. Fasting is generally not required unless the laboratory specifies otherwise. Do not stop steroid or other medication without medical advice.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='অ্যাড্রিনাল গ্রন্থির অতিরিক্ত বা অপর্যাপ্ত কর্টিসল উৎপাদন মূল্যায়ন এবং Cushing syndrome ও adrenal insufficiency অনুসন্ধানে ব্যবহৃত হয়।',
  result_context_bn='ফলাফল নমুনা সংগ্রহের সময়, শারীরিক চাপ, অসুস্থতা, গর্ভাবস্থা এবং ব্যবহৃত ওষুধের দ্বারা প্রভাবিত হতে পারে। প্রয়োজনে ACTH বা stimulation/suppression পরীক্ষার সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-cortisol';

UPDATE diagnostic_tests SET
  description_bn='অ্যালডোস্টেরন পরীক্ষা রক্তে অ্যালডোস্টেরন হরমোনের মাত্রা নির্ধারণ করে। এই হরমোন কিডনিতে সোডিয়াম ও পটাশিয়ামের ভারসাম্য এবং রক্তচাপ নিয়ন্ত্রণে ভূমিকা রাখে।',
  description_en='Measures aldosterone, a hormone that helps the kidneys regulate sodium and potassium balance and contributes to blood pressure control.',
  preparation_bn='শরীরের অবস্থান (শোয়া বা দাঁড়ানো), লবণ গ্রহণ এবং নমুনা সংগ্রহের সময় ফলাফলে প্রভাব ফেলতে পারে। চিকিৎসক বা পরীক্ষাগার নির্ধারিত প্রস্তুতি ও অবস্থান মেনে নমুনা দিন। রক্তচাপের ওষুধ নিজে থেকে বন্ধ করবেন না।',
  preparation_en='Posture (lying or upright), sodium intake, and collection timing can affect the result. Follow the clinician’s or laboratory’s specified preparation and posture protocol. Do not stop blood-pressure medicines on your own.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা (পরীক্ষাগারের পদ্ধতি অনুযায়ী)',
  clinical_purpose_bn='বিশেষত উচ্চ রক্তচাপের সঙ্গে কম পটাশিয়াম থাকলে primary aldosteronism অনুসন্ধান এবং অ্যাড্রিনাল গ্রন্থির হরমোনজনিত সমস্যা মূল্যায়নে ব্যবহৃত হয়।',
  result_context_bn='অ্যালডোস্টেরন সাধারণত রেনিন, পটাশিয়াম, রক্তচাপ, ওষুধ এবং নমুনা নেওয়ার অবস্থানের সঙ্গে মিলিয়ে ব্যাখ্যা করা হয়। একক মাত্রা দিয়ে রোগ নিশ্চিত করা যায় না।'
WHERE id='test-batch2-aldosterone';

UPDATE diagnostic_tests SET
  description_bn='DHEA-S পরীক্ষা রক্তে ডিহাইড্রোএপিয়ানড্রোস্টেরন সালফেটের মাত্রা মাপে। এটি প্রধানত অ্যাড্রিনাল গ্রন্থিতে তৈরি একটি অ্যান্ড্রোজেন হরমোন এবং বয়স ও লিঙ্গভেদে এর স্বাভাবিক মাত্রা পরিবর্তিত হয়।',
  description_en='Measures dehydroepiandrosterone sulfate (DHEA-S), an androgen produced mainly by the adrenal glands. Levels vary with age and sex.',
  preparation_bn='সাধারণত উপবাস প্রয়োজন হয় না। পরীক্ষাগারের নির্ধারিত সময় অনুযায়ী নমুনা দিন এবং হরমোন বা স্টেরয়েডজাতীয় ওষুধ ও সাপ্লিমেন্ট ব্যবহারের তথ্য চিকিৎসককে জানান। নিজে থেকে ওষুধ বন্ধ করবেন না।',
  preparation_en='Fasting is generally not required. Follow the laboratory’s collection instructions and tell the clinician about hormone medicines, steroids, and supplements. Do not stop prescribed medication on your own.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='নারী বা পুরুষের অতিরিক্ত অ্যান্ড্রোজেনের লক্ষণ, নারীদের অতিরিক্ত লোম বা অনিয়মিত মাসিক, এবং অ্যাড্রিনাল গ্রন্থির অ্যান্ড্রোজেন উৎপাদনজনিত সমস্যা মূল্যায়নে সহায়তা করে।',
  result_context_bn='বয়স ও লিঙ্গ অনুযায়ী রেফারেন্স সীমা ব্যবহার করতে হয়। বেশি মাত্রা অ্যাড্রিনাল অ্যান্ড্রোজেন উৎপাদন বৃদ্ধির ইঙ্গিত দিতে পারে; ফলাফল উপসর্গ ও অন্যান্য হরমোন পরীক্ষার সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-dheas';

UPDATE diagnostic_tests SET
  description_bn='FSH পরীক্ষা রক্তে ফলিকল-স্টিমুলেটিং হরমোনের মাত্রা মাপে। এই হরমোন নারীদের ডিম্বাশয়ের ফলিকল বিকাশে এবং পুরুষদের শুক্রাণু উৎপাদন নিয়ন্ত্রণে ভূমিকা রাখে।',
  description_en='Measures follicle-stimulating hormone (FSH). FSH supports ovarian follicle development in females and sperm production in males.',
  preparation_bn='নারীদের ক্ষেত্রে মাসিক চক্রের নির্দিষ্ট দিনে পরীক্ষা করার প্রয়োজন হতে পারে; কোন দিনে নমুনা দিতে হবে তা চিকিৎসক নির্ধারণ করবেন। সাধারণত উপবাস লাগে না। ব্যবহৃত হরমোনজাতীয় ওষুধের তথ্য জানান।',
  preparation_en='In females, testing may need to be performed on a specific day of the menstrual cycle; the ordering clinician should specify the day. Fasting is generally not required. Report any hormone medicines being used.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='বন্ধ্যত্ব, অনিয়মিত বা বন্ধ মাসিক, ডিম্বাশয়ের কার্যক্ষমতা, মেনোপজ এবং পুরুষের শুক্রাণু উৎপাদনসংক্রান্ত সমস্যা মূল্যায়নে ব্যবহৃত হয়।',
  result_context_bn='নারীদের ক্ষেত্রে মাসিক চক্রের পর্যায় ও বয়স এবং পুরুষদের ক্ষেত্রে বয়স অনুযায়ী ফলাফল ব্যাখ্যা করতে হয়। সাধারণত LH, estradiol, testosterone বা অন্যান্য পরীক্ষার সঙ্গে মূল্যায়ন করা হয়।'
WHERE id='test-batch2-fsh';

UPDATE diagnostic_tests SET
  description_bn='LH পরীক্ষা রক্তে লিউটিনাইজিং হরমোনের মাত্রা মাপে। নারীদের ক্ষেত্রে LH ডিম্বস্ফোটন ও ডিম্বাশয়ের হরমোন উৎপাদনে এবং পুরুষদের ক্ষেত্রে টেস্টোস্টেরন উৎপাদনে ভূমিকা রাখে।',
  description_en='Measures luteinizing hormone (LH). LH helps regulate ovulation and ovarian hormone production in females and testosterone production in males.',
  preparation_bn='নারীদের ক্ষেত্রে মাসিক চক্রের দিন অনুযায়ী নমুনা নেওয়ার প্রয়োজন হতে পারে; চিকিৎসকের নির্ধারিত দিন অনুসরণ করুন। সাধারণত উপবাস লাগে না। হরমোনজাতীয় ওষুধ ব্যবহারের তথ্য জানান।',
  preparation_en='For females, collection may be timed to a particular menstrual-cycle day; follow the day specified by the clinician. Fasting is generally not required. Report hormone medicines being used.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='ডিম্বস্ফোটন, বন্ধ্যত্ব, অনিয়মিত মাসিক, পিটুইটারি বা ডিম্বাশয়ের কার্যক্রম এবং পুরুষের টেস্টোস্টেরন উৎপাদনসংক্রান্ত সমস্যা মূল্যায়নে ব্যবহৃত হয়।',
  result_context_bn='LH-এর মাত্রা মাসিক চক্রের পর্যায়, বয়স ও লিঙ্গ অনুযায়ী পরিবর্তিত হয়। FSH ও estradiol বা testosterone-এর সঙ্গে মিলিয়ে ফলাফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-lh';

UPDATE diagnostic_tests SET
  description_bn='Estradiol (E2) পরীক্ষা রক্তে প্রধান সক্রিয় ইস্ট্রোজেন হরমোনের একটি পরিমাপ করে। এটি ডিম্বাশয়ের কার্যক্রম, মাসিক চক্র এবং প্রজননস্বাস্থ্যের মূল্যায়নে গুরুত্বপূর্ণ।',
  description_en='Measures estradiol (E2), a major biologically active estrogen. It is important in assessing ovarian function, the menstrual cycle, and reproductive health.',
  preparation_bn='নারীদের ক্ষেত্রে মাসিক চক্রের নির্দিষ্ট দিনে পরীক্ষা করার প্রয়োজন হতে পারে। চিকিৎসকের দেওয়া সময় অনুসরণ করুন। সাধারণত উপবাস লাগে না; হরমোনজাতীয় ওষুধ বা চিকিৎসার তথ্য জানান।',
  preparation_en='In females, testing may be timed to a specific menstrual-cycle day. Follow the timing provided by the clinician. Fasting is generally not required; report hormone medicines or treatments.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='বন্ধ্যত্ব, মাসিকের অনিয়ম, ডিম্বাশয়ের কার্যক্রম, মেনোপজ, হরমোন চিকিৎসার পর্যবেক্ষণ এবং কিছু ক্ষেত্রে অস্বাভাবিক বয়ঃসন্ধি মূল্যায়নে ব্যবহৃত হয়।',
  result_context_bn='Estradiol মাসিক চক্রের পর্যায়, বয়স, গর্ভাবস্থা ও হরমোন চিকিৎসার কারণে পরিবর্তিত হয়। FSH ও LH-সহ অন্যান্য তথ্যের সঙ্গে ব্যাখ্যা করা প্রয়োজন।'
WHERE id='test-batch2-estradiol';

UPDATE diagnostic_tests SET
  description_bn='প্রোজেস্টেরন পরীক্ষা রক্তে প্রোজেস্টেরন হরমোনের মাত্রা মাপে। ডিম্বস্ফোটনের পর কর্পাস লিউটিয়াম এই হরমোন তৈরি করে; গর্ভাবস্থার প্রাথমিক পর্যায়েও এটি গুরুত্বপূর্ণ।',
  description_en='Measures progesterone in blood. After ovulation, the corpus luteum produces progesterone, which also plays an important role in early pregnancy.',
  preparation_bn='ডিম্বস্ফোটন হয়েছে কি না মূল্যায়নের জন্য সাধারণত প্রত্যাশিত পরবর্তী মাসিকের প্রায় ৭ দিন আগে নমুনা নেওয়া হয়; সবার ক্ষেত্রে ২১তম দিন সঠিক নয়। চিকিৎসকের নির্ধারিত দিন অনুসরণ করুন।',
  preparation_en='To assess whether ovulation has occurred, sampling is commonly timed about 7 days before the expected next period; cycle day 21 is not correct for everyone. Follow the clinician’s timing instructions.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='ডিম্বস্ফোটন হয়েছে কি না, লুটিয়াল পর্যায়ের কার্যক্রম, বন্ধ্যত্ব মূল্যায়ন এবং গর্ভাবস্থার নির্দিষ্ট পরিস্থিতিতে প্রোজেস্টেরনের অবস্থা বুঝতে ব্যবহৃত হয়।',
  result_context_bn='মাসিক চক্রের কোন দিনে নমুনা নেওয়া হয়েছে তা ফলাফল ব্যাখ্যার জন্য অত্যন্ত গুরুত্বপূর্ণ। গর্ভাবস্থায় গর্ভকাল অনুযায়ী ফলাফল মূল্যায়ন করা হয়।'
WHERE id='test-batch2-progesterone';

UPDATE diagnostic_tests SET
  description_bn='AMH পরীক্ষা রক্তে অ্যান্টি-মুলেরিয়ান হরমোনের মাত্রা মাপে। নারীদের ক্ষেত্রে এটি ডিম্বাশয়ের ছোট ফলিকল থেকে তৈরি হয় এবং ডিম্বাশয়ের রিজার্ভ সম্পর্কে ধারণা দিতে ব্যবহৃত হয়।',
  description_en='Measures anti-Müllerian hormone (AMH). In females, AMH is produced by small ovarian follicles and is used as one marker of ovarian reserve.',
  preparation_bn='AMH পরীক্ষার জন্য সাধারণত মাসিক চক্রের নির্দিষ্ট দিন বা উপবাসের প্রয়োজন হয় না। তবে হরমোনজাতীয় ওষুধ বা fertility treatment চললে চিকিৎসককে জানান এবং পরীক্ষাগারের নির্দেশনা অনুসরণ করুন।',
  preparation_en='AMH testing generally does not require a specific menstrual-cycle day or fasting. Tell the clinician about hormone medicines or fertility treatment and follow laboratory instructions.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
  clinical_purpose_bn='ডিম্বাশয়ের রিজার্ভের একটি সূচক হিসেবে fertility assessment, IVF চিকিৎসার পরিকল্পনা এবং কিছু ক্ষেত্রে polycystic ovary syndrome (PCOS) মূল্যায়নে সহায়তা করে।',
  result_context_bn='AMH ডিম্বাণুর গুণমান বা স্বাভাবিকভাবে গর্ভধারণের নিশ্চয়তা নির্ধারণ করে না। বয়স, আল্ট্রাসনোগ্রাফি, চিকিৎসার ইতিহাস ও অন্যান্য পরীক্ষার সঙ্গে ফলাফল ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-amh';

UPDATE diagnostic_tests SET
  description_bn='PTH পরীক্ষা রক্তে প্যারাথাইরয়েড হরমোনের মাত্রা মাপে। এই হরমোন প্যারাথাইরয়েড গ্রন্থি থেকে নিঃসৃত হয়ে রক্তে ক্যালসিয়াম ও ফসফেটের ভারসাম্য নিয়ন্ত্রণে সাহায্য করে।',
  description_en='Measures parathyroid hormone (PTH), released by the parathyroid glands to help regulate calcium and phosphate balance in the blood.',
  preparation_bn='পরীক্ষার ধরন ও পরীক্ষাগারের নিয়ম অনুযায়ী উপবাসের প্রয়োজন হতে পারে। ক্যালসিয়াম, ভিটামিন D, কিডনির রোগ এবং ব্যবহৃত ওষুধের তথ্য চিকিৎসককে জানান। নিজে থেকে কোনো ওষুধ বা সাপ্লিমেন্ট বন্ধ করবেন না।',
  preparation_en='Fasting requirements depend on the test protocol and laboratory. Tell the clinician about calcium and vitamin D supplements, kidney disease, and current medicines. Do not stop medicines or supplements without advice.',
  sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা EDTA প্লাজমা (পরীক্ষাগারের পদ্ধতি অনুযায়ী)',
  clinical_purpose_bn='রক্তে ক্যালসিয়াম অস্বাভাবিক হওয়া, primary বা secondary hyperparathyroidism, ভিটামিন D ঘাটতি এবং দীর্ঘস্থায়ী কিডনি রোগে খনিজের ভারসাম্য মূল্যায়নে ব্যবহৃত হয়।',
  result_context_bn='PTH ফলাফল একই সময়ের calcium, phosphate, vitamin D এবং kidney function পরীক্ষার সঙ্গে ব্যাখ্যা করা হয়। নমুনা সংগ্রহ ও সংরক্ষণের পদ্ধতিও ফলাফলে প্রভাব ফেলতে পারে।'
WHERE id='test-batch2-pth';

-- MediSondhan diagnostic test correction batch 2.
-- Isolated working branch only; not an automatic migration.
BEGIN;
UPDATE diagnostic_tests SET description_bn='ইনসুলিন পরীক্ষা রক্তে ইনসুলিনের মাত্রা মাপে। ইনসুলিন অগ্ন্যাশয়ের বিটা কোষ থেকে নিঃসৃত হয়ে রক্তের গ্লুকোজ কোষে প্রবেশ ও রক্তে শর্করা নিয়ন্ত্রণে সাহায্য করে।',description_en='Measures insulin in blood. Insulin is produced by pancreatic beta cells and helps glucose enter cells, regulating blood glucose.',preparation_bn='পরীক্ষাটি উপবাস অবস্থায় বা গ্লুকোজ গ্রহণের পর করা হতে পারে। কোন পদ্ধতিতে পরীক্ষা হবে তা চিকিৎসক নির্ধারণ করবেন। উপবাসের নির্দেশ থাকলে নির্ধারিত সময় খাবার গ্রহণ করবেন না; ডায়াবেটিসের ওষুধ বা ইনসুলিনের বিষয়ে আগে নির্দেশনা নিন।',preparation_en='The test may be performed fasting or after a glucose challenge, depending on the clinical question. Follow the clinician’s specific instructions. If fasting is requested, clarify how to manage diabetes medicines or insulin beforehand.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা (পরীক্ষাগারের পদ্ধতি অনুযায়ী)',clinical_purpose_bn='হাইপোগ্লাইসেমিয়ার কারণ অনুসন্ধান, অতিরিক্ত ইনসুলিন উৎপাদন বা insulinoma মূল্যায়ন এবং নির্দিষ্ট ক্ষেত্রে ইনসুলিন রেজিস্ট্যান্স বা অগ্ন্যাশয়ের বিটা-কোষের কার্যক্রম বোঝার জন্য ব্যবহৃত হয়।',result_context_bn='ইনসুলিনের ফলাফল একই সময়ের রক্তের গ্লুকোজ, উপবাসের অবস্থা, ওষুধ ও ক্লিনিক্যাল লক্ষণের সঙ্গে ব্যাখ্যা করতে হয়। একক ইনসুলিন ফলাফল দিয়ে ডায়াবেটিস নির্ণয় করা যায় না।' WHERE id='test-batch2-insulin';
UPDATE diagnostic_tests SET description_bn='সি-পেপটাইড পরীক্ষা রক্ত বা প্রস্রাবে C-peptide-এর মাত্রা মাপে। অগ্ন্যাশয় যখন নিজস্ব ইনসুলিন তৈরি করে, তখন C-peptide-ও তৈরি হয়; তাই এটি শরীরের নিজস্ব ইনসুলিন উৎপাদনের ধারণা দেয়।',description_en='Measures C-peptide in blood or urine. C-peptide is released when the pancreas makes its own insulin and therefore reflects endogenous insulin production.',preparation_bn='রক্ত পরীক্ষার আগে সাধারণত ৮–১২ ঘণ্টা উপবাসের নির্দেশ দেওয়া হতে পারে; কখনো খাবারের পরও নমুনা নেওয়া হয়। প্রস্রাবের পরীক্ষা হলে নির্দিষ্ট সময়ের বা ২৪ ঘণ্টার নমুনা সংগ্রহের নিয়ম পরীক্ষাগার থেকে জেনে নিন।',preparation_en='A blood test may require 8–12 hours of fasting, or a timed post-meal sample may be requested. For urine testing, follow the laboratory’s instructions for a timed or 24-hour collection.',sample_type_bn='শিরার রক্ত থেকে সিরাম/প্লাজমা অথবা নির্ধারিত সময়ের প্রস্রাব',clinical_purpose_bn='শরীর নিজে কতটা ইনসুলিন তৈরি করছে তা মূল্যায়ন, হাইপোগ্লাইসেমিয়ার কারণ অনুসন্ধান এবং কিছু ক্ষেত্রে টাইপ ১ ও টাইপ ২ ডায়াবেটিসের পার্থক্য বুঝতে সহায়তা করে।',result_context_bn='C-peptide ফলাফল রক্তের গ্লুকোজ, কিডনির কার্যক্রম, খাবারের সময় এবং ডায়াবেটিসের চিকিৎসার সঙ্গে মিলিয়ে ব্যাখ্যা করা হয়। বাইরের ইনসুলিন সরাসরি C-peptide বাড়ায় না।' WHERE id='test-batch2-cpeptide';
UPDATE diagnostic_tests SET description_bn='AFP পরীক্ষা রক্তে আলফা-ফিটোপ্রোটিনের মাত্রা মাপে। ভ্রূণের বিকাশকালে এটি তৈরি হয়; প্রাপ্তবয়স্কদের ক্ষেত্রে নির্দিষ্ট লিভারের রোগ ও কিছু জীবাণুকোষজাত টিউমারে মাত্রা বাড়তে পারে।',description_en='Measures alpha-fetoprotein (AFP) in blood. AFP is produced during fetal development; elevated levels in adults can occur with certain liver diseases and some germ-cell tumors.',preparation_bn='সাধারণত বিশেষ প্রস্তুতি বা উপবাস প্রয়োজন হয় না। গর্ভাবস্থা, লিভারের রোগ এবং পূর্ববর্তী ক্যানসার বা চিকিৎসার তথ্য চিকিৎসককে জানান।',preparation_en='Usually no special preparation or fasting is needed. Tell the clinician about pregnancy, liver disease, prior cancer, and treatment history.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',clinical_purpose_bn='নির্দিষ্ট ঝুঁকিপূর্ণ রোগীর লিভার ক্যানসার পর্যবেক্ষণ, কিছু germ-cell tumor মূল্যায়ন এবং চিকিৎসার প্রতিক্রিয়া বা রোগ ফিরে আসার সম্ভাবনা পর্যবেক্ষণে সহায়তা করে।',result_context_bn='AFP বৃদ্ধি ক্যানসার ছাড়াও হেপাটাইটিস, সিরোসিস ও গর্ভাবস্থায় হতে পারে। এটি একা ক্যানসার স্ক্রিনিং বা নিশ্চিত রোগনির্ণয়ের পরীক্ষা নয়; ইমেজিং ও অন্যান্য তথ্যের সঙ্গে ব্যাখ্যা করা হয়।' WHERE id='test-batch2-afp';
UPDATE diagnostic_tests SET description_bn='CEA পরীক্ষা রক্তে carcinoembryonic antigen নামের একটি প্রোটিনের মাত্রা মাপে। কিছু ক্যানসারে এর মাত্রা বাড়তে পারে, তবে ধূমপান ও ক্যানসারবিহীন কিছু রোগেও বাড়তে পারে।',description_en='Measures carcinoembryonic antigen (CEA), a protein that may be elevated in some cancers but can also rise in smokers and in non-cancerous conditions.',preparation_bn='সাধারণত উপবাস লাগে না। ধূমপানের অভ্যাস এবং ব্যবহৃত ওষুধ বা চিকিৎসার তথ্য জানান; ধূমপান CEA-এর মাত্রা বাড়াতে পারে।',preparation_en='Fasting is usually not required. Tell the clinician whether you smoke and about relevant medicines or treatments, as smoking can raise CEA levels.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম; বিশেষ ক্ষেত্রে শরীরের নির্দিষ্ট তরল',clinical_purpose_bn='বিশেষত colorectal cancer-সহ কিছু ক্যানসারের চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণ এবং চিকিৎসার পর রোগ ফিরে এসেছে কি না তা মূল্যায়নে ব্যবহৃত হয়।',result_context_bn='CEA ক্যানসার নির্ণয়ের একক পরীক্ষা নয়। ধূমপান, লিভারের রোগ ও প্রদাহজনিত অবস্থাতেও মাত্রা বাড়তে পারে; ধারাবাহিক পরিবর্তন ও ক্লিনিক্যাল তথ্য বেশি গুরুত্বপূর্ণ।' WHERE id='test-batch2-cea';
UPDATE diagnostic_tests SET description_bn='CA-125 পরীক্ষা রক্তে Cancer Antigen 125 নামের প্রোটিনের মাত্রা মাপে। কিছু ডিম্বাশয় ও সংশ্লিষ্ট ক্যানসারে এটি বাড়তে পারে, তবে বিভিন্ন নিরীহ স্ত্রীরোগজনিত অবস্থাতেও বাড়তে পারে।',description_en='Measures cancer antigen 125 (CA-125), a protein that may be elevated in ovarian and related cancers but also in several benign gynecologic conditions.',preparation_bn='সাধারণত উপবাস বা বিশেষ প্রস্তুতি লাগে না। মাসিক, গর্ভাবস্থা, endometriosis বা অন্য স্ত্রীরোগজনিত অবস্থার তথ্য চিকিৎসককে জানান।',preparation_en='Usually no fasting or special preparation is needed. Tell the clinician about menstruation, pregnancy, endometriosis, or other gynecologic conditions.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',clinical_purpose_bn='ডিম্বাশয়ের ক্যানসার সন্দেহে অন্যান্য পরীক্ষার সঙ্গে মূল্যায়ন এবং পরিচিত ডিম্বাশয়ের ক্যানসারের চিকিৎসার প্রতিক্রিয়া ও পুনরাবৃত্তি পর্যবেক্ষণে ব্যবহৃত হয়।',result_context_bn='CA-125 একা ডিম্বাশয়ের ক্যানসার নির্ণয় বা সাধারণ জনগণের স্ক্রিনিংয়ের জন্য যথেষ্ট নয়। মাসিক, গর্ভাবস্থা, endometriosis ও প্রদাহেও মাত্রা বাড়তে পারে।' WHERE id='test-batch2-ca125';
UPDATE diagnostic_tests SET description_bn='CA 19-9 পরীক্ষা রক্তে carbohydrate antigen 19-9 নামের মার্কারের মাত্রা মাপে। এটি প্রধানত অগ্ন্যাশয় ও পিত্তনালির কিছু ক্যানসারে বাড়তে পারে, তবে পিত্তনালির বাধা ও প্রদাহেও বাড়ে।',description_en='Measures carbohydrate antigen 19-9 (CA 19-9), a marker that can be elevated in pancreatic and biliary cancers and also in benign biliary obstruction or inflammation.',preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। জন্ডিস, পিত্তনালির বাধা, লিভার বা অগ্ন্যাশয়ের রোগ এবং চলমান চিকিৎসার তথ্য চিকিৎসককে জানান।',preparation_en='Usually no special preparation is required. Tell the clinician about jaundice, bile-duct obstruction, liver or pancreatic disease, and current treatment.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',clinical_purpose_bn='নির্বাচিত রোগীর অগ্ন্যাশয় বা পিত্তনালির ক্যানসারের চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণ এবং অন্যান্য ক্লিনিক্যাল তথ্যের সঙ্গে রোগের অগ্রগতি মূল্যায়নে সহায়তা করে।',result_context_bn='CA 19-9 সাধারণ জনগণের ক্যানসার স্ক্রিনিং বা এককভাবে রোগ নির্ণয়ের পরীক্ষা নয়। পিত্তনালির বাধা বা সংক্রমণেও বাড়তে পারে; বাধা দূর হলে মাত্রা কমতে পারে।' WHERE id='test-batch2-ca199';
UPDATE diagnostic_tests SET description_bn='CA 15-3 পরীক্ষা রক্তে Cancer Antigen 15-3 নামের প্রোটিনের মাত্রা মাপে। এটি কিছু স্তন ক্যানসারে বাড়তে পারে এবং সাধারণত পরিচিত রোগের পর্যবেক্ষণে ব্যবহার করা হয়।',description_en='Measures cancer antigen 15-3 (CA 15-3), a protein that may be elevated in some breast cancers and is mainly used to monitor known disease.',preparation_bn='সাধারণত উপবাস বা বিশেষ প্রস্তুতি লাগে না। চলমান ক্যানসার চিকিৎসা, ওষুধ ও অন্যান্য রোগের তথ্য চিকিৎসককে জানান।',preparation_en='Usually no fasting or special preparation is needed. Inform the clinician about cancer treatment, medicines, and other relevant conditions.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',clinical_purpose_bn='নির্বাচিত স্তন ক্যানসার রোগীর চিকিৎসার প্রতিক্রিয়া এবং রোগের অগ্রগতি বা পুনরাবৃত্তি পর্যবেক্ষণে অন্যান্য মূল্যায়নের সঙ্গে ব্যবহৃত হয়।',result_context_bn='CA 15-3 স্তন ক্যানসার স্ক্রিনিং বা প্রাথমিক রোগ নির্ণয়ের উপযোগী একক পরীক্ষা নয়। ক্যানসারবিহীন কিছু অবস্থাতেও মাত্রা বাড়তে পারে।' WHERE id='test-batch2-ca153';
UPDATE diagnostic_tests SET description_bn='CA 72-4 পরীক্ষা রক্তে tumor-associated glycoprotein 72 নামের মার্কারের মাত্রা মাপে। কিছু পাকস্থলী ও ডিম্বাশয়ের মিউসিনাস টিউমারে এটি বাড়তে পারে।',description_en='Measures cancer-associated glycoprotein 72-4 (CA 72-4), which may be elevated in some gastric and mucinous ovarian tumors.',preparation_bn='প্রস্তুতির নিয়ম পরীক্ষাগারের assay অনুযায়ী ভিন্ন হতে পারে; নমুনা দেওয়ার আগে ল্যাবের নির্দেশনা জেনে নিন। চলমান চিকিৎসা ও সংশ্লিষ্ট রোগের তথ্য জানান।',preparation_en='Preparation requirements can vary by assay and laboratory; confirm instructions before collection. Report relevant diagnoses and current treatment.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',clinical_purpose_bn='নির্বাচিত ক্ষেত্রে পাকস্থলী বা মিউসিনাস ডিম্বাশয়ের টিউমার পর্যবেক্ষণে অন্যান্য পরীক্ষা ও ক্লিনিক্যাল তথ্যের সহায়ক মার্কার হিসেবে ব্যবহৃত হয়।',result_context_bn='CA 72-4 একা ক্যানসার নির্ণয় বা স্ক্রিনিংয়ের পরীক্ষা নয়। ফলাফল assay-নির্ভর এবং ইমেজিং, হিস্টোপ্যাথলজি ও অন্যান্য ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা করতে হয়।' WHERE id='test-batch2-ca724';
UPDATE diagnostic_tests SET description_bn='ক্যালসিটোনিন পরীক্ষা রক্তে calcitonin হরমোনের মাত্রা মাপে। এটি থাইরয়েড গ্রন্থির C-cell থেকে নিঃসৃত হয় এবং রক্তের ক্যালসিয়াম নিয়ন্ত্রণে ভূমিকা রাখে।',description_en='Measures calcitonin, a hormone produced by thyroid C cells that participates in calcium regulation.',preparation_bn='পরীক্ষাগার বা assay অনুযায়ী উপবাসের নির্দেশ থাকতে পারে। নির্ধারিত প্রস্তুতি অনুসরণ করুন এবং proton-pump inhibitor বা অন্য ওষুধ ব্যবহারের তথ্য চিকিৎসককে জানান; নিজে থেকে ওষুধ বন্ধ করবেন না।',preparation_en='Fasting instructions may depend on the laboratory assay. Follow the specified preparation and report proton-pump inhibitors and other medicines; do not stop medication without medical advice.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম বা প্লাজমা (assay অনুযায়ী)',clinical_purpose_bn='Medullary thyroid carcinoma সন্দেহে মূল্যায়ন, ঝুঁকিপূর্ণ বংশগত অবস্থায় পর্যবেক্ষণ এবং চিকিৎসার পর রোগের অবস্থা বা পুনরাবৃত্তি মূল্যায়নে ব্যবহৃত হয়।',result_context_bn='কিডনির সমস্যা, ধূমপান ও কিছু ওষুধে মাত্রা প্রভাবিত হতে পারে। ফলাফল assay-নির্ভর এবং থাইরয়েডের মূল্যায়ন ও ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা করা প্রয়োজন।' WHERE id='test-batch2-calcitonin';
UPDATE diagnostic_tests SET description_bn='Beta-2 microglobulin পরীক্ষা রক্ত, প্রস্রাব বা নির্দিষ্ট ক্ষেত্রে অন্যান্য নমুনায় beta-2 microglobulin প্রোটিনের মাত্রা মাপে। এটি কোষের পৃষ্ঠের MHC class I অণুর সঙ্গে সম্পর্কিত এবং কিডনি দিয়ে নিষ্কাশিত হয়।',description_en='Measures beta-2 microglobulin (B2M) in blood, urine, or selected other specimens. B2M is associated with MHC class I molecules and is cleared by the kidneys.',preparation_bn='প্রস্তুতি নমুনার ধরন ও পরীক্ষার উদ্দেশ্যের ওপর নির্ভর করে। রক্ত, প্রস্রাব বা অন্য নমুনার জন্য পরীক্ষাগারের পৃথক নির্দেশনা অনুসরণ করুন; কিডনি রোগ ও রক্তের ক্যানসারের ইতিহাস জানান।',preparation_en='Preparation depends on the specimen and clinical purpose. Follow the laboratory’s separate instructions for blood, urine, or other specimens, and report kidney disease or hematologic cancer history.',sample_type_bn='শিরার রক্ত থেকে সিরাম/প্লাজমা অথবা প্রস্রাব (নির্দেশিত পরীক্ষার ধরন অনুযায়ী)',clinical_purpose_bn='Multiple myeloma ও কিছু lymphoma-তে রোগের বোঝা ও prognosis মূল্যায়নে এবং নির্বাচিত ক্ষেত্রে কিডনির tubular function মূল্যায়নে সহায়তা করে।',result_context_bn='রক্তে B2M কিডনির কার্যক্ষমতা ও প্রদাহে বাড়তে পারে; তাই একে ক্যানসারের নির্দিষ্ট প্রমাণ হিসেবে ধরা যায় না। নমুনার ধরন অনুযায়ী ফলাফলের অর্থ আলাদা।' WHERE id='test-batch2-b2micro';
UPDATE diagnostic_tests SET description_bn='BNP পরীক্ষা রক্তে B-type natriuretic peptide হরমোনের মাত্রা মাপে। হৃদ্‌যন্ত্রের দেয়ালে চাপ বা প্রসারণ বাড়লে এই হরমোন নিঃসরণ বাড়ে।',description_en='Measures B-type natriuretic peptide (BNP), a hormone released by the heart when cardiac wall stress or stretching increases.',preparation_bn='সাধারণত উপবাস প্রয়োজন হয় না। হৃদ্‌যন্ত্র ও কিডনির রোগ, বয়স এবং ব্যবহৃত ওষুধের তথ্য চিকিৎসককে জানান। নমুনা সংগ্রহ ও দ্রুত প্রক্রিয়াকরণে পরীক্ষাগারের নির্দেশনা অনুসরণ করুন।',preparation_en='Fasting is generally not required. Tell the clinician about heart and kidney disease, age-related factors, and medicines. Follow laboratory instructions for collection and prompt specimen processing.',sample_type_bn='EDTA অ্যান্টিকোয়াগুল্যান্টযুক্ত শিরার রক্ত থেকে প্লাজমা (assay অনুযায়ী)',clinical_purpose_bn='শ্বাসকষ্টের রোগীর ক্ষেত্রে heart failure-এর সম্ভাবনা মূল্যায়ন এবং পরিচিত heart failure-এর অবস্থা বা চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে সহায়তা করে।',result_context_bn='বয়স, কিডনির কার্যক্ষমতা, স্থূলতা, pulmonary hypertension ও অন্যান্য অবস্থা BNP-কে প্রভাবিত করতে পারে। ফলাফল উপসর্গ, পরীক্ষা ও ইমেজিংয়ের সঙ্গে ব্যাখ্যা করা হয়।' WHERE id='test-batch2-bnp';
UPDATE diagnostic_tests SET description_bn='NT-proBNP পরীক্ষা রক্তে N-terminal pro-B-type natriuretic peptide-এর মাত্রা মাপে। হৃদ্‌যন্ত্রে চাপ বাড়লে proBNP ভেঙে BNP ও NT-proBNP তৈরি হয়; NT-proBNP heart failure মূল্যায়নে ব্যবহৃত হয়।',description_en='Measures N-terminal pro-B-type natriuretic peptide (NT-proBNP), a fragment released with BNP when cardiac wall stress increases and used in heart-failure assessment.',preparation_bn='সাধারণত উপবাস লাগে না। হৃদ্‌যন্ত্র ও কিডনির রোগ, বয়স এবং ব্যবহৃত ওষুধের তথ্য জানান। নমুনা সংগ্রহ ও সংরক্ষণের জন্য নির্দিষ্ট পরীক্ষাগারের নির্দেশনা অনুসরণ করুন।',preparation_en='Fasting is generally not required. Report heart and kidney disease, age, and medicines. Follow the laboratory’s instructions for specimen collection and handling.',sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA প্লাজমা বা সিরাম (assay অনুযায়ী)',clinical_purpose_bn='শ্বাসকষ্টের কারণ মূল্যায়নে heart failure-এর সম্ভাবনা নির্ণয়ে সহায়তা এবং পরিচিত heart failure-এর ঝুঁকি ও রোগের গতিপ্রকৃতি মূল্যায়নে ব্যবহৃত হয়।',result_context_bn='NT-proBNP বয়স ও কিডনির কার্যক্ষমতার সঙ্গে বাড়তে পারে এবং স্থূলতায় তুলনামূলক কম হতে পারে। নির্দিষ্ট cut-off বয়স ও ক্লিনিক্যাল পরিস্থিতি অনুযায়ী ব্যাখ্যা করতে হয়।' WHERE id='test-batch2-ntprobnp';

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
WHERE id='test-batch2-co2';

UPDATE diagnostic_tests SET
description_bn='সিরাম ওসমোলালিটি পরীক্ষা রক্তের তরল অংশে দ্রবীভূত কণার মোট ঘনত্ব মাপে। এটি শরীরের পানি ও দ্রব পদার্থের ভারসাম্য সম্পর্কে ধারণা দেয়।',
description_en='Measures the concentration of dissolved particles in the liquid portion of blood and provides information about water and solute balance.',
preparation_bn='উপবাসের প্রয়োজন পরীক্ষার উদ্দেশ্য ও একই সঙ্গে করা অন্যান্য পরীক্ষার ওপর নির্ভর করে। পানি গ্রহণ, অতিরিক্ত তৃষ্ণা, বমি, ডায়রিয়া, অ্যালকোহল বা বিষাক্ত পদার্থ গ্রহণের সম্ভাবনা এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting depends on the clinical question and other tests ordered. Report fluid intake, excessive thirst, vomiting, diarrhoea, possible alcohol or toxic-substance exposure, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত সিরাম',
clinical_purpose_bn='পানিশূন্যতা বা অতিরিক্ত পানি, sodium-এর অস্বাভাবিকতা এবং নির্বাচিত ক্ষেত্রে অজানা anion gap বা toxic alcohol exposure-এর মূল্যায়নে সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='ফল sodium, glucose, urea এবং calculated osmolality-এর সঙ্গে তুলনা করে ব্যাখ্যা করা হয়। Osmolal gap-এর পরিবর্তন কিছু অস্বাভাবিক দ্রবের উপস্থিতির ইঙ্গিত দিতে পারে, তবে এটি একা নির্দিষ্ট বিষাক্ত পদার্থ শনাক্ত করে না।'
WHERE id='test-batch2-osmolality';

-- Staging-only diagnostic test content corrections: batch 4.
-- Urine protein, chemistry and microscopy tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Urine albumin-to-creatinine ratio (UACR) পরীক্ষায় প্রস্রাবে albumin ও creatinine-এর অনুপাত মাপা হয়। এটি অল্প পরিমাণ albumin নিঃসরণ শনাক্ত করে কিডনির ক্ষতির প্রাথমিক ইঙ্গিত দিতে পারে।',
description_en='Measures the ratio of albumin to creatinine in urine. UACR detects moderately increased urinary albumin and can provide an early indicator of kidney damage.',
preparation_bn='সাধারণত সকালে প্রথম প্রস্রাবের নমুনা পছন্দ করা হয়; যেকোনো সময়ের spot sample-ও ব্যবহার হতে পারে। নমুনার আগে অতিরিক্ত ব্যায়াম এড়িয়ে চলুন। জ্বর, মূত্রনালির সংক্রমণ, মাসিক বা সাম্প্রতিক অসুস্থতার কথা জানান।',
preparation_en='A first-morning urine sample is often preferred, though a spot sample may be used. Avoid strenuous exercise before collection and report fever, urinary infection, menstruation, or recent illness.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine; সম্ভব হলে প্রথম সকালের মধ্যধারার প্রস্রাব',
clinical_purpose_bn='ডায়াবেটিস, উচ্চ রক্তচাপ ও দীর্ঘস্থায়ী কিডনি রোগে albuminuria শনাক্ত এবং কিডনির ঝুঁকি ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='UACR সাময়িকভাবে জ্বর, সংক্রমণ, ব্যায়াম, মাসিক বা অনিয়ন্ত্রিত রক্তচাপে বাড়তে পারে। অস্বাভাবিক ফল সাধারণত পুনরায় পরীক্ষা ও eGFR-এর সঙ্গে মূল্যায়ন করা হয়।'
WHERE id='test-batch2-uacr';

UPDATE diagnostic_tests SET
description_bn='Urine microalbumin পরীক্ষা প্রস্রাবে অল্প পরিমাণ albumin শনাক্ত বা পরিমাপ করে। Albumin হলো রক্তের একটি প্রোটিন, যা সুস্থ কিডনি সাধারণত প্রস্রাবে খুব কম যেতে দেয়।',
description_en='Detects or measures small amounts of albumin in urine. Albumin is a blood protein that healthy kidneys normally retain, allowing only very small amounts into urine.',
preparation_bn='প্রথম সকালের মধ্যধারার প্রস্রাব পছন্দনীয় হতে পারে। নমুনা সংগ্রহের আগে অতিরিক্ত ব্যায়াম এড়িয়ে চলুন এবং জ্বর, সংক্রমণ, মাসিক বা সাম্প্রতিক অসুস্থতার তথ্য জানান।',
preparation_en='A first-morning midstream urine sample may be preferred. Avoid strenuous exercise before collection and report fever, infection, menstruation, or recent illness.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine বা নির্ধারিত সময়ের প্রস্রাব',
clinical_purpose_bn='ডায়াবেটিস ও উচ্চ রক্তচাপসহ কিডনি ক্ষতির ঝুঁকি আছে এমন ব্যক্তির প্রাথমিক albuminuria শনাক্ত ও পর্যবেক্ষণে ব্যবহৃত হয়; সম্ভব হলে UACR পদ্ধতি অগ্রাধিকার পায়।',
result_context_bn='শুধু urine albumin concentration প্রস্রাবের ঘনত্বে প্রভাবিত হয়। তাই creatinine-সহ অনুপাত এবং পুনরাবৃত্ত ফল বিবেচনা করা অধিক উপযোগী।'
WHERE id='test-batch2-microalbumin';

UPDATE diagnostic_tests SET
description_bn='Urine protein-to-creatinine ratio (UPCR) পরীক্ষায় প্রস্রাবে মোট protein ও creatinine-এর অনুপাত মাপা হয়। এটি নির্দিষ্ট সময়ের প্রস্রাব সংগ্রহ ছাড়াই protein loss অনুমান করতে সাহায্য করে।',
description_en='Measures the ratio of total protein to creatinine in urine, helping estimate urinary protein loss without a timed collection.',
preparation_bn='সাধারণত spot urine, অনেক ক্ষেত্রে প্রথম সকালের নমুনা, সংগ্রহ করা হয়। পরিষ্কার পাত্রে মধ্যধারার প্রস্রাব দিন; জ্বর, সংক্রমণ, মাসিক ও কঠোর ব্যায়ামের তথ্য জানান।',
preparation_en='A spot urine sample, often the first morning specimen, is usually collected. Provide a clean-catch midstream sample and report fever, infection, menstruation, or strenuous exercise.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine; প্রথম সকালের নমুনা উপযোগী হতে পারে',
clinical_purpose_bn='কিডনি রোগে proteinuria শনাক্ত ও মাত্রা পর্যবেক্ষণ এবং নির্বাচিত ক্ষেত্রে nephrotic syndrome বা glomerular disease মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='UPCR প্রস্রাবের ঘনত্বের প্রভাব কিছুটা কমায়, তবে সংক্রমণ, জ্বর, ব্যায়াম ও অন্যান্য সাময়িক কারণে protein বাড়তে পারে। ফল eGFR, UACR ও ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-upcr';

UPDATE diagnostic_tests SET
description_bn='২৪ ঘণ্টার প্রস্রাবের মোট প্রোটিন পরীক্ষা এক পূর্ণ ২৪ ঘণ্টায় নির্গত প্রস্রাবে মোট protein-এর পরিমাণ মাপে। এটি কিডনি দিয়ে protein ক্ষরণের পরিমাণ নির্ণয়ে ব্যবহৃত হয়।',
description_en='Measures the total amount of protein excreted in urine collected over a complete 24-hour period and helps quantify urinary protein loss.',
preparation_bn='নির্ধারিত সময়ে প্রথম প্রস্রাব টয়লেটে ফেলে সময় লিখে রাখুন; এরপর পরবর্তী ২৪ ঘণ্টার সব প্রস্রাব নির্ধারিত পাত্রে সংগ্রহ করুন, শেষ সময়ে ওই সময়ের প্রস্রাবসহ। কোনো নমুনা বাদ গেলে ল্যাবকে জানান; সংরক্ষণবিধি অনুসরণ করুন।',
preparation_en='At the start time, discard the first urine and record the time. Collect all urine for the next 24 hours, including the final specimen at the end time. Tell the laboratory if any urine is missed and follow storage instructions.',
sample_type_bn='সম্পূর্ণ ২৪ ঘণ্টায় সংগৃহীত প্রস্রাব',
clinical_purpose_bn='Proteinuria-এর পরিমাণ নির্ণয়, nephrotic-range protein loss মূল্যায়ন এবং নির্বাচিত কিডনি রোগের পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='অসম্পূর্ণ সংগ্রহে ফল ভুলভাবে কম আসতে পারে। দৈনিক protein excretion শরীরের আকার, গর্ভাবস্থা ও ক্লিনিক্যাল পরিস্থিতির সঙ্গে বিবেচনা করা হয়; spot UPCR অনেক ক্ষেত্রে বিকল্প।'
WHERE id='test-batch2-24hprotein';

UPDATE diagnostic_tests SET
description_bn='Urine calcium পরীক্ষা প্রস্রাবে ক্যালসিয়ামের পরিমাণ মাপে। এটি কিডনি দিয়ে calcium নিঃসরণ এবং শরীরের calcium balance মূল্যায়নে সহায়তা করে।',
description_en='Measures calcium excreted in urine and helps assess renal calcium handling and overall calcium balance.',
preparation_bn='পরীক্ষাটি spot urine বা ২৪ ঘণ্টার সংগ্রহ হতে পারে। ২৪ ঘণ্টার পরীক্ষা হলে সব প্রস্রাব নির্ধারিত নিয়মে সংগ্রহ করুন। calcium supplement, vitamin D, diuretic ও খাদ্যাভ্যাসের তথ্য চিকিৎসককে জানান; নিজে থেকে পরিবর্তন করবেন না।',
preparation_en='Testing may use a spot sample or a 24-hour collection. For a timed collection, collect all urine as instructed. Report calcium supplements, vitamin D, diuretics, and dietary factors; do not change them without advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='কিডনিতে পাথর হওয়ার ঝুঁকি, hypercalcemia, hypercalciuria এবং calcium বা parathyroid-সম্পর্কিত সমস্যার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='খাদ্যে calcium ও sodium, পানি গ্রহণ, ওষুধ, বয়স এবং কিডনির কার্যক্ষমতা ফলকে প্রভাবিত করে। পরীক্ষার ধরন ও সংগ্রহের সময় অনুযায়ী রেফারেন্স রেঞ্জ আলাদা।'
WHERE id='test-batch2-urinecalcium';

UPDATE diagnostic_tests SET
description_bn='Urine sodium পরীক্ষা প্রস্রাবে sodium-এর ঘনত্ব বা নির্গমনের পরিমাণ মাপে। এটি কিডনি কীভাবে sodium ও পানি নিয়ন্ত্রণ করছে তা মূল্যায়নে সহায়তা করে।',
description_en='Measures sodium concentration or excretion in urine and helps assess how the kidneys regulate sodium and water.',
preparation_bn='পরীক্ষাটি spot urine বা ২৪ ঘণ্টার সংগ্রহ হতে পারে। লবণ গ্রহণ, বমি বা ডায়রিয়া, পানিশূন্যতা এবং diuretic-সহ সব ওষুধের তথ্য জানান। চিকিৎসকের নির্দেশ ছাড়া খাদ্য বা ওষুধ পরিবর্তন করবেন না।',
preparation_en='Testing may use a spot sample or a 24-hour collection. Report salt intake, vomiting or diarrhoea, dehydration, and all medicines including diuretics. Do not change diet or medication without advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='Hyponatremia বা sodium imbalance-এর কারণ অনুসন্ধান, volume status মূল্যায়ন এবং কিডনির sodium handling বোঝার জন্য ব্যবহৃত হয়।',
result_context_bn='Urine sodium একা শরীরের পানির অবস্থা নির্ধারণ করে না। সাম্প্রতিক saline বা diuretic, কিডনির রোগ, খাদ্যগ্রহণ ও রক্তের sodium-এর সঙ্গে মিলিয়ে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-urinesodium';

UPDATE diagnostic_tests SET
description_bn='Urine potassium পরীক্ষা প্রস্রাবে potassium-এর ঘনত্ব বা নির্গমনের পরিমাণ মাপে। এটি কিডনি potassium ধরে রাখছে নাকি বেশি বের করে দিচ্ছে তা বুঝতে সাহায্য করে।',
description_en='Measures urinary potassium concentration or excretion and helps determine whether the kidneys are conserving or losing potassium.',
preparation_bn='Spot urine বা ২৪ ঘণ্টার প্রস্রাব নেওয়া হতে পারে। potassium supplement, diuretic, বমি, ডায়রিয়া ও খাদ্যাভ্যাসের তথ্য জানান। চিকিৎসকের পরামর্শ ছাড়া potassium বা ওষুধের মাত্রা পরিবর্তন করবেন না।',
preparation_en='A spot or 24-hour urine sample may be used. Report potassium supplements, diuretics, vomiting, diarrhoea, and dietary factors. Do not change potassium intake or medicines without medical advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='রক্তে potassium কম বা বেশি হওয়ার কারণ অনুসন্ধান এবং renal potassium loss বা potassium conservation মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='ফল রক্তের potassium, acid-base balance, kidney function, urine flow ও ওষুধের সঙ্গে ব্যাখ্যা করা হয়। Spot ও ২৪ ঘণ্টার পরীক্ষার ব্যাখ্যা এক নয়।'
WHERE id='test-batch2-urinepotassium';

UPDATE diagnostic_tests SET
description_bn='Urine ketone পরীক্ষা প্রস্রাবে ketone body শনাক্ত বা পরিমাপ করে। শরীর পর্যাপ্ত glucose ব্যবহার করতে না পারলে বা carbohydrate কম পেলে চর্বি ভেঙে ketone তৈরি করে।',
description_en='Detects or measures ketone bodies in urine. The body produces ketones when it relies more heavily on fat for energy, such as during insufficient glucose availability or low carbohydrate intake.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। ডায়াবেটিস, রক্তের glucose, বমি, জ্বর, উপবাস, কম carbohydrate খাদ্যাভ্যাস এবং ব্যবহৃত ওষুধের তথ্য জানান। ডায়াবেটিসের সঙ্গে অসুস্থতা বা বমি থাকলে জরুরি চিকিৎসা নির্দেশনা অনুসরণ করুন।',
preparation_en='Usually no special preparation is required. Report diabetes, blood glucose, vomiting, fever, fasting, low-carbohydrate diet, and medicines. If diabetes is accompanied by illness or vomiting, follow urgent sick-day medical advice.',
sample_type_bn='তাজা spot urine, পরিষ্কার পাত্রে সংগৃহীত',
clinical_purpose_bn='ডায়াবেটিসে ketoacidosis-এর সম্ভাবনা মূল্যায়নে সহায়ক, এবং দীর্ঘ উপবাস, বমি বা carbohydrate ঘাটতিতে ketone উৎপাদন শনাক্তে ব্যবহৃত হয়।',
result_context_bn='Urine ketone রক্তের ketone-এর তুলনায় বিলম্বে পরিবর্তিত হতে পারে এবং dehydration-এ ঘনত্ব প্রভাবিত হয়। Diabetic ketoacidosis সন্দেহে blood beta-hydroxybutyrate ও acid-base পরীক্ষা অধিক গুরুত্বপূর্ণ; urine result একা যথেষ্ট নয়।'
WHERE id='test-batch2-urineketone';

UPDATE diagnostic_tests SET
description_bn='Urine bilirubin পরীক্ষা প্রস্রাবে conjugated bilirubin আছে কি না শনাক্ত করে। স্বাভাবিক অবস্থায় bilirubin প্রস্রাবে থাকে না; লিভার বা পিত্তনালির সমস্যায় এটি দেখা যেতে পারে।',
description_en='Detects conjugated bilirubin in urine. Bilirubin is normally absent from urine, but may appear with certain liver or bile-duct disorders.',
preparation_bn='সাধারণত উপবাস লাগে না। পরিষ্কার পাত্রে তাজা মধ্যধারার প্রস্রাব দিন এবং নমুনা দ্রুত পরীক্ষাগারে পাঠান; আলোতে দীর্ঘক্ষণ রাখলে ফল প্রভাবিত হতে পারে। জন্ডিস, গাঢ় প্রস্রাব ও ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Provide a fresh clean-catch midstream sample and deliver it promptly; prolonged light exposure can affect the result. Report jaundice, dark urine, and medicines.',
sample_type_bn='তাজা পরিষ্কার মধ্যধারার spot urine',
clinical_purpose_bn='জন্ডিস, লিভারের রোগ বা পিত্তনালির বাধার প্রাথমিক মূল্যায়নে urinalysis-এর অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='Positive urine bilirubin conjugated hyperbilirubinemia-এর ইঙ্গিত দিতে পারে, তবে serum bilirubin, liver enzymes ও clinical assessment প্রয়োজন। কিছু ওষুধ ও নমুনা-সংক্রান্ত কারণে ফল প্রভাবিত হতে পারে।'
WHERE id='test-batch2-urinebili';

UPDATE diagnostic_tests SET
description_bn='Urine urobilinogen পরীক্ষা প্রস্রাবে urobilinogen-এর পরিমাণ বা উপস্থিতি মূল্যায়ন করে। অন্ত্রে bilirubin থেকে urobilinogen তৈরি হয়; এর কিছু অংশ রক্তে শোষিত হয়ে প্রস্রাবে বের হয়।',
description_en='Assesses urobilinogen in urine. Urobilinogen is formed from bilirubin in the intestine; some is reabsorbed and excreted in urine.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। তাজা প্রস্রাব পরিষ্কার পাত্রে সংগ্রহ করে দ্রুত পরীক্ষা করানো উচিত; আলো ও দীর্ঘ সংরক্ষণে urobilinogen কমে যেতে পারে। লিভার বা রক্তের রোগ এবং ওষুধের তথ্য জানান।',
preparation_en='Usually no special preparation is required. Collect fresh urine in a clean container and test promptly; light exposure and prolonged storage can reduce urobilinogen. Report liver or blood disorders and medicines.',
sample_type_bn='তাজা spot urine',
clinical_purpose_bn='জন্ডিসের ধরন, লিভারের কার্যক্রম এবং লোহিত রক্তকণিকা অতিরিক্ত ভাঙার সম্ভাবনা মূল্যায়নে urinalysis-এর সহায়ক অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='Urobilinogen কম বা বেশি হওয়ার একাধিক কারণ রয়েছে এবং urine bilirubin-এর ফলের সঙ্গে একত্রে বিবেচনা করা হয়। নমুনা সংরক্ষণ, ওষুধ ও পরীক্ষাপদ্ধতি ফলকে প্রভাবিত করতে পারে।'
WHERE id='test-batch2-urobilinogen';

UPDATE diagnostic_tests SET
description_bn='Urine cytology পরীক্ষায় প্রস্রাবের মধ্যে থাকা কোষ মাইক্রোস্কোপে পরীক্ষা করা হয়। বিশেষভাবে মূত্রথলি ও মূত্রনালির আবরণী কোষে ক্যানসারজনিত বা অস্বাভাবিক পরিবর্তন খোঁজা হয়।',
description_en='Examines cells shed into urine under a microscope, looking particularly for malignant or abnormal cells from the lining of the bladder and urinary tract.',
preparation_bn='সাধারণত catheter দিয়ে নেওয়া নমুনার বদলে পরিষ্কার পাত্রে সদ্য সংগৃহীত প্রস্রাব দেওয়া হয়; অনেক সময় একাধিক দিনের নমুনা লাগে। নমুনা সংগ্রহ ও সংরক্ষণের নির্দিষ্ট নিয়ম পরীক্ষাগারের কাছ থেকে জেনে নিন।',
preparation_en='A freshly voided clean-catch specimen is commonly preferred over a catheter specimen; samples from more than one day may be requested. Obtain the laboratory’s specific collection and preservation instructions.',
sample_type_bn='সদ্য সংগৃহীত প্রস্রাব; পরীক্ষাগারের নির্দেশ অনুযায়ী এক বা একাধিক নমুনা',
clinical_purpose_bn='বিশেষত urothelial carcinoma সন্দেহে, পরিচিত bladder cancer-এর পর্যবেক্ষণে এবং দৃশ্যমান বা অদৃশ্য hematuria-এর মূল্যায়নে অন্যান্য পরীক্ষার সঙ্গে ব্যবহৃত হয়।',
result_context_bn='Negative cytology ক্যানসার সম্পূর্ণ বাদ দেয় না, বিশেষত low-grade tumor-এ কোষ শনাক্ত নাও হতে পারে। ফল cystoscopy, imaging ও clinical findings-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-cytologyurine';

-- Staging-only diagnostic test content corrections: batch 5.
-- Semen, body-fluid and stool investigations.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Semen analysis পরীক্ষায় বীর্যের পরিমাণ, ঘনত্ব, শুক্রাণুর সংখ্যা, চলন, আকৃতি এবং liquefaction-এর মতো বৈশিষ্ট্য পরীক্ষা করা হয়।',
description_en='Evaluates semen volume and characteristics including sperm concentration, total count, motility, morphology, and liquefaction.',
preparation_bn='সাধারণত ২–৭ দিন বীর্যপাত থেকে বিরত থাকার পর নমুনা দিতে বলা হয়; নির্দিষ্ট বিরতির সময় পরীক্ষাগারের নির্দেশ অনুযায়ী মানুন। নির্ধারিত পাত্রে সম্পূর্ণ নমুনা সংগ্রহ করুন, lubricant বা সাধারণ condom ব্যবহার করবেন না এবং সংগ্রহের সময় লিখে দিন।',
preparation_en='A period of abstinence, commonly 2–7 days, is usually requested; follow the laboratory’s specified interval. Collect the complete specimen in the supplied container, avoid lubricants or ordinary condoms, and record the collection time.',
sample_type_bn='হস্তমৈথুনের মাধ্যমে নির্ধারিত জীবাণুমুক্ত বা পরীক্ষাগারের সরবরাহকৃত পাত্রে সংগৃহীত সম্পূর্ণ বীর্য',
clinical_purpose_bn='পুরুষের প্রজননক্ষমতা মূল্যায়নের প্রাথমিক পরীক্ষা এবং vasectomy-পরবর্তী শুক্রাণু অবশিষ্ট আছে কি না তা যাচাইয়ে ব্যবহৃত হয়।',
result_context_bn='শুক্রাণুর মান নমুনা সংগ্রহ, বিরতির সময়, জ্বর ও সাম্প্রতিক অসুস্থতায় পরিবর্তিত হতে পারে। একটি অস্বাভাবিক ফলের পর পুনরায় পরীক্ষা লাগতে পারে; ফল একা গর্ভধারণের নিশ্চয়তা বা অসম্ভবতা নির্ধারণ করে না।'
WHERE id='test-batch2-semen';

UPDATE diagnostic_tests SET
description_bn='CSF analysis পরীক্ষায় মস্তিষ্ক ও মেরুদণ্ডের চারপাশের cerebrospinal fluid-এর চাপ, চেহারা, কোষ, protein, glucose এবং প্রয়োজন অনুযায়ী জীবাণু বা অন্যান্য উপাদান পরীক্ষা করা হয়।',
description_en='Analyses cerebrospinal fluid (CSF) surrounding the brain and spinal cord, including opening pressure, appearance, cell counts, protein, glucose, and selected microbiological or other studies.',
preparation_bn='সাধারণত চিকিৎসকের তত্ত্বাবধানে lumbar puncture-এর মাধ্যমে নমুনা নেওয়া হয়। রক্তপাতের সমস্যা, anticoagulant বা antiplatelet ওষুধ, অ্যালার্জি, সংক্রমণ ও পূর্বের মেরুদণ্ডের সমস্যার তথ্য আগে জানান। এটি নিজে থেকে সংগ্রহের পরীক্ষা নয়।',
preparation_en='CSF is generally collected by lumbar puncture under clinical supervision. Before the procedure, report bleeding disorders, anticoagulant or antiplatelet medicines, allergies, infection, and prior spinal problems. This is not a self-collection test.',
sample_type_bn='Lumbar puncture-এর মাধ্যমে সংগৃহীত cerebrospinal fluid (CSF)',
clinical_purpose_bn='Meningitis বা encephalitis, subarachnoid haemorrhage, inflammatory বা demyelinating disease এবং নির্বাচিত neurological অবস্থার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='কোষ, protein ও glucose-এর ফল সংক্রমণ, প্রদাহ, রক্তপাত এবং নমুনায় রক্ত মিশে যাওয়ার প্রভাব বিবেচনায় ব্যাখ্যা করতে হয়। Culture বা molecular test-এর ফল আসতে আলাদা সময় লাগতে পারে।'
WHERE id='test-batch2-csf';

UPDATE diagnostic_tests SET
description_bn='Pleural fluid analysis-এ ফুসফুসের আবরণী দুই স্তরের মাঝের তরল পরীক্ষা করা হয়। তরলের protein, LDH, glucose, pH, কোষ এবং প্রয়োজন অনুযায়ী জীবাণু বা malignant cell দেখা হয়।',
description_en='Examines fluid from the pleural space, assessing protein, LDH, glucose, pH, cells, and selected microbiological or cytological features.',
preparation_bn='Thoracentesis-এর মাধ্যমে প্রশিক্ষিত চিকিৎসক নমুনা সংগ্রহ করেন। রক্ত পাতলা করার ওষুধ, রক্তপাতের সমস্যা, অ্যালার্জি ও শ্বাসকষ্টের তথ্য আগে জানান। নমুনার বিভিন্ন পরীক্ষার জন্য আলাদা পাত্র লাগতে পারে।',
preparation_en='A trained clinician collects the specimen by thoracentesis. Report blood-thinning medicines, bleeding disorders, allergies, and breathing symptoms beforehand. Different tests may require separate collection tubes.',
sample_type_bn='Thoracentesis-এর মাধ্যমে সংগৃহীত pleural fluid',
clinical_purpose_bn='Pleural effusion-এর কারণ—যেমন সংক্রমণ, heart failure, malignancy বা প্রদাহ—নির্ণয়ে সহায়তা এবং transudate ও exudate পার্থক্য করতে ব্যবহৃত হয়।',
result_context_bn='ফল serum protein ও LDH, নমুনার pH, culture, cytology এবং imaging-এর সঙ্গে ব্যাখ্যা করা হয়। নমুনা সংগ্রহের পদ্ধতি ও দ্রুত প্রক্রিয়াকরণ বিশেষত pH ফলের জন্য গুরুত্বপূর্ণ।'
WHERE id='test-batch2-pleural';

UPDATE diagnostic_tests SET
description_bn='Ascitic বা peritoneal fluid analysis-এ পেটের গহ্বরে জমা তরল পরীক্ষা করা হয়। কোষ গণনা, albumin, protein এবং প্রয়োজন অনুযায়ী culture বা cytology করা হতে পারে।',
description_en='Analyses fluid accumulated in the peritoneal cavity, including cell count, albumin, protein, and selected culture or cytology studies.',
preparation_bn='Paracentesis-এর মাধ্যমে চিকিৎসক নমুনা সংগ্রহ করেন। রক্তপাতের সমস্যা, anticoagulant ওষুধ, অ্যালার্জি, জ্বর ও পেটব্যথার তথ্য জানান। Culture প্রয়োজন হলে নমুনা সংগ্রহের সময় নির্ধারিত blood-culture bottle-এ inoculation করা হতে পারে।',
preparation_en='A clinician collects the sample by paracentesis. Report bleeding disorders, anticoagulants, allergies, fever, and abdominal pain. When culture is required, bedside inoculation into designated blood-culture bottles may be performed.',
sample_type_bn='Paracentesis-এর মাধ্যমে সংগৃহীত ascitic/peritoneal fluid',
clinical_purpose_bn='নতুন বা অবনতিশীল ascites-এর কারণ অনুসন্ধান, spontaneous bacterial peritonitis শনাক্ত এবং portal hypertension-সম্পর্কিত ascites মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Ascitic fluid neutrophil count, serum-ascites albumin gradient (SAAG), protein ও culture একত্রে ব্যাখ্যা করা হয়। Culture negative হলেও সংক্রমণ পুরোপুরি বাদ যায় না; clinical condition গুরুত্বপূর্ণ।'
WHERE id='test-batch2-ascitic';

UPDATE diagnostic_tests SET
description_bn='Synovial fluid analysis-এ জয়েন্টের ভেতরের তরল পরীক্ষা করা হয়। তরলের চেহারা, কোষ গণনা, crystal এবং প্রয়োজন অনুযায়ী Gram stain ও culture করা হয়।',
description_en='Examines fluid from a joint, including its appearance, cell count, crystal analysis, and, when indicated, Gram stain and culture.',
preparation_bn='Arthrocentesis-এর মাধ্যমে চিকিৎসক নমুনা নেন। anticoagulant বা antiplatelet ওষুধ, রক্তপাতের সমস্যা, অ্যালার্জি, জ্বর এবং জয়েন্টে লালভাব বা ব্যথার তথ্য জানান। সংক্রমণের সন্দেহ থাকলে নমুনা দ্রুত পরীক্ষাগারে পাঠানো জরুরি।',
preparation_en='A clinician obtains the sample by arthrocentesis. Report anticoagulant or antiplatelet medicines, bleeding disorders, allergies, fever, and joint redness or pain. When infection is suspected, prompt specimen transport is important.',
sample_type_bn='Arthrocentesis-এর মাধ্যমে সংগৃহীত synovial fluid',
clinical_purpose_bn='Septic arthritis, gout বা calcium pyrophosphate crystal arthritis এবং অন্যান্য inflammatory বা non-inflammatory joint disease-এর পার্থক্য নির্ণয়ে ব্যবহৃত হয়।',
result_context_bn='Crystal পাওয়া গেলেও একই সঙ্গে joint infection থাকতে পারে। Cell count, differential, crystal microscopy, Gram stain ও culture একত্রে clinical findings-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-synovial';

UPDATE diagnostic_tests SET
description_bn='Stool ova and parasite পরীক্ষা মলে পরজীবীর ডিম, cyst, trophozoite বা অন্যান্য parasite শনাক্তের জন্য মাইক্রোস্কোপিক পরীক্ষা।',
description_en='Microscopic examination of stool for parasite eggs, cysts, trophozoites, or other intestinal parasite forms.',
preparation_bn='পরিষ্কার, শুকনো ও নির্ধারিত পাত্রে মল সংগ্রহ করুন; প্রস্রাব, পানি বা toilet cleaner যেন না মেশে। একাধিক দিনে একাধিক নমুনা দিতে বলা হতে পারে। laxative, barium বা সাম্প্রতিক antiparasitic ওষুধের তথ্য জানান।',
preparation_en='Collect stool in the supplied clean, dry container, avoiding contamination with urine, water, or toilet cleaner. Samples from multiple days may be requested. Report laxatives, barium, and recent antiparasitic medicines.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত তাজা মল; প্রয়োজন অনুযায়ী একাধিক নমুনা',
clinical_purpose_bn='দীর্ঘস্থায়ী বা সংক্রমণজনিত ডায়রিয়া, পেটের অস্বস্তি এবং intestinal parasitic infection সন্দেহে পরজীবী শনাক্তে ব্যবহৃত হয়।',
result_context_bn='একটি নমুনায় পরজীবী না পাওয়া গেলেও সংক্রমণ পুরোপুরি বাদ যায় না; পরজীবীর জীবনচক্র ও অনিয়মিত নিঃসরণের কারণে একাধিক নমুনা লাগতে পারে। প্রয়োজন অনুযায়ী antigen বা molecular test করা হয়।'
WHERE id='test-batch2-stoolop';

UPDATE diagnostic_tests SET
description_bn='Stool reducing substances পরীক্ষা মলে reducing sugar-এর উপস্থিতি শনাক্ত করে। এটি বিশেষত শিশুদের carbohydrate malabsorption-এর সম্ভাবনা মূল্যায়নে ব্যবহৃত একটি সহায়ক পরীক্ষা।',
description_en='Screens stool for reducing sugars and may support evaluation of carbohydrate malabsorption, particularly in infants and young children.',
preparation_bn='পরীক্ষাগারের সরবরাহকৃত পরিষ্কার পাত্রে তাজা মল সংগ্রহ করুন। প্রস্রাব বা পানি মেশাবেন না এবং নমুনা দ্রুত জমা দিন; সংরক্ষণের নিয়ম পরীক্ষাগার থেকে জেনে নিন। সাম্প্রতিক খাবার ও ওষুধের তথ্য জানান।',
preparation_en='Collect fresh stool in the laboratory-provided clean container. Avoid urine or water contamination and submit promptly; confirm storage requirements with the laboratory. Report recent diet and medicines.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত তাজা মল',
clinical_purpose_bn='বিশেষত শিশুদের lactose বা অন্যান্য carbohydrate malabsorption সন্দেহে প্রাথমিক সহায়ক পরীক্ষা হিসেবে ব্যবহৃত হয়।',
result_context_bn='Positive ফল carbohydrate malabsorption নিশ্চিত করে না; বয়স, খাদ্য, stool pH, উপসর্গ এবং প্রয়োজনে নির্দিষ্ট breath বা enzyme test-এর সঙ্গে মূল্যায়ন করতে হয়।'
WHERE id='test-batch2-stoolreducing';

UPDATE diagnostic_tests SET
description_bn='Fecal calprotectin পরীক্ষা মলে calprotectin নামের প্রদাহ-সম্পর্কিত প্রোটিনের মাত্রা মাপে। অন্ত্রের neutrophil-জনিত প্রদাহ হলে এর মাত্রা বাড়তে পারে।',
description_en='Measures calprotectin, an inflammation-associated protein in stool that can rise with neutrophil-driven intestinal inflammation.',
preparation_bn='পরিষ্কার পাত্রে মল সংগ্রহ করুন এবং প্রস্রাব বা toilet water মেশাবেন না। NSAID, proton-pump inhibitor, সাম্প্রতিক gastrointestinal infection ও ব্যবহৃত ওষুধের তথ্য চিকিৎসককে জানান; নিজে থেকে ওষুধ বন্ধ করবেন না।',
preparation_en='Collect stool in a clean container without urine or toilet-water contamination. Report NSAIDs, proton-pump inhibitors, recent gastrointestinal infection, and medicines; do not stop medication without advice.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত মল',
clinical_purpose_bn='Inflammatory bowel disease (IBD) ও irritable bowel syndrome-এর মতো অবস্থার পার্থক্য করতে সহায়তা এবং IBD-এর প্রদাহ ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='সংক্রমণ, NSAID ব্যবহার ও অন্যান্য অন্ত্রের প্রদাহেও calprotectin বাড়তে পারে। সীমান্তবর্তী বা অপ্রত্যাশিত ফল উপসর্গ ও চিকিৎসকের মূল্যায়নের ভিত্তিতে পুনরায় পরীক্ষা করা হতে পারে।'
WHERE id='test-batch2-calprotectin';

UPDATE diagnostic_tests SET
description_bn='Fecal fat পরীক্ষা মলে চর্বির পরিমাণ বা উপস্থিতি মূল্যায়ন করে। খাবারের চর্বি ঠিকমতো হজম বা শোষিত না হলে মলে চর্বি বেড়ে যেতে পারে।',
description_en='Assesses the amount or presence of fat in stool. Increased stool fat can occur when dietary fat is not properly digested or absorbed.',
preparation_bn='পরীক্ষার ধরন অনুযায়ী নির্দিষ্ট খাদ্যাভ্যাস বজায় রাখা এবং কখনও কয়েক দিনের মল সংগ্রহের প্রয়োজন হতে পারে। চিকিৎসক বা পরীক্ষাগারের নির্দেশ ছাড়া খাদ্যে চর্বি কমাবেন বা supplement বন্ধ করবেন না।',
preparation_en='Depending on the method, a specified dietary fat intake and collection over several days may be required. Do not restrict dietary fat or stop supplements unless instructed by the clinician or laboratory.',
sample_type_bn='Spot stool অথবা নির্ধারিত সময়ের সম্পূর্ণ সংগৃহীত মল',
clinical_purpose_bn='Steatorrhea ও fat malabsorption মূল্যায়ন এবং pancreatic insufficiency বা small-intestinal malabsorption-এর সম্ভাবনা অনুসন্ধানে ব্যবহৃত হয়।',
result_context_bn='মলে চর্বি বৃদ্ধি pancreatic, biliary বা intestinal সমস্যায় হতে পারে। সংগ্রহের সম্পূর্ণতা, খাদ্যগ্রহণ ও পরীক্ষাপদ্ধতি ফলকে প্রভাবিত করে; অন্যান্য পরীক্ষা দিয়ে কারণ নির্ধারণ করা হয়।'
WHERE id='test-batch2-fecalfat';

UPDATE diagnostic_tests SET
description_bn='H. pylori stool antigen পরীক্ষা মলে Helicobacter pylori ব্যাকটেরিয়ার antigen শনাক্ত করে। এটি পাকস্থলীর H. pylori সংক্রমণ নির্ণয় এবং চিকিৎসার পর সংক্রমণ নির্মূল হয়েছে কি না যাচাইয়ে ব্যবহৃত হয়।',
description_en='Detects Helicobacter pylori antigens in stool and is used to identify active infection and confirm eradication after treatment.',
preparation_bn='সাধারণত proton-pump inhibitor অন্তত ২ সপ্তাহ এবং antibiotic বা bismuth অন্তত ৪ সপ্তাহ বন্ধ থাকার পর পরীক্ষা বেশি নির্ভরযোগ্য হতে পারে; তবে ওষুধ কেবল চিকিৎসকের নির্দেশে সাময়িক বন্ধ করবেন। পরীক্ষাগারের নির্দেশ অনুসরণ করুন।',
preparation_en='Testing is generally more reliable after withholding proton-pump inhibitors for about 2 weeks and antibiotics or bismuth for about 4 weeks; stop medicines only under clinician guidance. Follow laboratory instructions.',
sample_type_bn='পরিষ্কার, শুকনো পাত্রে সংগৃহীত মল',
clinical_purpose_bn='সক্রিয় H. pylori সংক্রমণ শনাক্ত এবং eradication therapy-র পর সংক্রমণ নির্মূল হয়েছে কি না নিশ্চিত করতে ব্যবহৃত হয়।',
result_context_bn='PPI, antibiotic বা bismuth ব্যবহারে false-negative হতে পারে। চিকিৎসা শেষ হওয়ার অন্তত ৪ সপ্তাহ পর এবং PPI বন্ধের উপযুক্ত বিরতি রেখে test-of-cure করা হয়; antibody test দিয়ে eradication নিশ্চিত করা যায় না।'
WHERE id='test-batch2-hpyloristool';

UPDATE diagnostic_tests SET
description_bn='Urea breath test-এ নির্দিষ্ট isotope-যুক্ত urea পান করানোর পর নিঃশ্বাসে carbon dioxide-এর isotope মাপা হয়। H. pylori ব্যাকটেরিয়ার urease enzyme থাকলে পরীক্ষার সংকেত তৈরি হয়।',
description_en='After ingestion of isotope-labelled urea, the test measures labelled carbon dioxide in breath. Urease produced by H. pylori generates the test signal.',
preparation_bn='পরীক্ষার আগে সাধারণত নির্দিষ্ট সময় উপবাস করতে হয়। PPI প্রায় ২ সপ্তাহ এবং antibiotic বা bismuth প্রায় ৪ সপ্তাহ বন্ধ রাখার প্রয়োজন হতে পারে; চিকিৎসকের অনুমতি ছাড়া কোনো ওষুধ বন্ধ করবেন না। পরীক্ষাগারের নির্দিষ্ট নিয়ম মানুন।',
preparation_en='A fasting period is usually required. Proton-pump inhibitors may need to be withheld for about 2 weeks and antibiotics or bismuth for about 4 weeks; do not stop medicines without clinician approval. Follow the laboratory protocol.',
sample_type_bn='নির্ধারিত urea দ্রবণ গ্রহণের আগে ও পরে সংগৃহীত নিঃশ্বাসের নমুনা',
clinical_purpose_bn='সক্রিয় H. pylori সংক্রমণ শনাক্ত এবং চিকিৎসার পর eradication নিশ্চিত করতে ব্যবহৃত হয়।',
result_context_bn='PPI, antibiotic ও bismuth false-negative ফল দিতে পারে। চিকিৎসা শেষ হওয়ার অন্তত ৪ সপ্তাহ পর এবং PPI থেকে উপযুক্ত বিরতির পর test-of-cure করা হয়; ফল উপসর্গ ও চিকিৎসার ইতিহাসের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-breathurea';

UPDATE diagnostic_tests SET
description_bn='Fecal immunochemical test (FIT) মলে মানুষের haemoglobin শনাক্ত করে। এটি অন্ত্রের নিচের অংশ থেকে অল্প পরিমাণ রক্তপাত খুঁজে পেতে ব্যবহৃত হয়।',
description_en='Detects human haemoglobin in stool and is used to identify small amounts of bleeding, particularly from the lower gastrointestinal tract.',
preparation_bn='সাধারণত বিশেষ খাদ্যনিয়ন্ত্রণ বা উপবাস লাগে না। নির্ধারিত kit দিয়ে মলের নমুনা সংগ্রহ করুন এবং নির্দেশিত সময়ের মধ্যে জমা দিন। দৃশ্যমান রক্তপাত, মাসিক বা পাইলসের উপসর্গ থাকলে চিকিৎসককে জানান।',
preparation_en='Usually no dietary restriction or fasting is required. Collect the sample using the supplied kit and return it within the specified period. Tell the clinician about visible bleeding, menstruation, or haemorrhoid symptoms.',
sample_type_bn='নির্ধারিত FIT collection kit-এ সংগৃহীত মলের অল্প অংশ',
clinical_purpose_bn='উপসর্গহীন প্রাপ্তবয়স্কদের colorectal cancer screening programme-এ এবং নির্বাচিত ক্ষেত্রে অন্ত্রের রক্তপাতের প্রাথমিক অনুসন্ধানে ব্যবহৃত হয়।',
result_context_bn='Positive FIT হলে রক্তপাতের উৎস নির্ণয়ে সাধারণত colonoscopy প্রয়োজন। Negative ফল colorectal cancer পুরোপুরি বাদ দেয় না; উপসর্গ বা iron-deficiency anaemia থাকলে চিকিৎসকের মূল্যায়ন জরুরি।'
WHERE id='test-batch2-fit';

-- Staging-only diagnostic test content corrections: batch 6.
-- Selected gastrointestinal, microbiology and infectious-disease tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Clostridioides difficile toxin পরীক্ষা মলে C. difficile-এর toxin A ও/অথবা B শনাক্ত করে। সাধারণত antibiotic ব্যবহারের পর নতুন করে হওয়া পানির মতো ডায়রিয়ার ক্ষেত্রে পরীক্ষা করা হয়।',
description_en='Detects toxin A and/or B produced by Clostridioides difficile in stool, typically when evaluating new-onset watery diarrhoea after antibiotic exposure.',
preparation_bn='শুধু অনির্বাচিত গঠিত মল নয়, সাধারণত নতুন পানির মতো বা আকারহীন মলের নমুনা প্রয়োজন। সাম্প্রতিক antibiotic, হাসপাতালে ভর্তি ও laxative ব্যবহারের তথ্য জানান। পরীক্ষার আগে নিজে থেকে antibiotic বন্ধ করবেন না।',
preparation_en='A fresh unformed or watery stool specimen is generally required; formed stool is usually not tested. Report recent antibiotics, hospitalization, and laxative use. Do not stop prescribed antibiotics on your own.',
sample_type_bn='তাজা আকারহীন বা পানির মতো মল',
clinical_purpose_bn='উপসর্গযুক্ত রোগীর C. difficile infection (CDI) মূল্যায়নে ব্যবহৃত হয়; পরীক্ষার ফল clinical criteria ও প্রয়োজনে antigen/PCR-ভিত্তিক algorithm-এর সঙ্গে বিবেচনা করা হয়।',
result_context_bn='শুধু positive molecular test colonization-ও নির্দেশ করতে পারে, সক্রিয় toxin-mediated রোগ নয়। উপসর্গহীন ব্যক্তিকে সাধারণত পরীক্ষা করা হয় না এবং চিকিৎসার পর test-of-cure সাধারণত সুপারিশ করা হয় না।'
WHERE id='test-batch2-cdiff';

UPDATE diagnostic_tests SET
description_bn='Stool pancreatic elastase পরীক্ষা মলে pancreatic elastase-1 এনজাইমের মাত্রা মাপে। অগ্ন্যাশয়ের digestive enzyme উৎপাদন কমে গেলে মলের elastase কম হতে পারে।',
description_en='Measures pancreatic elastase-1 in stool. Low concentrations can indicate reduced pancreatic digestive enzyme output.',
preparation_bn='সাধারণত বিশেষ উপবাস লাগে না। সম্ভব হলে শক্ত বা আধা-শক্ত মলের নমুনা দিন; খুব পানির মতো মলে dilution-এর কারণে ফল মিথ্যা কম হতে পারে। pancreatic disease ও enzyme supplement ব্যবহারের তথ্য জানান।',
preparation_en='Usually no fasting is required. A formed or semi-formed stool specimen is preferred; watery stool can dilute the sample and produce a falsely low result. Report pancreatic disease and enzyme supplement use.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত মল; formed বা semi-formed নমুনা অগ্রাধিকারযোগ্য',
clinical_purpose_bn='Exocrine pancreatic insufficiency মূল্যায়নে, বিশেষত chronic pancreatitis, cystic fibrosis বা pancreatic surgery-পরবর্তী উপসর্গে ব্যবহৃত হয়।',
result_context_bn='কম elastase pancreatic insufficiency-এর পক্ষে যেতে পারে, তবে watery stool-এ ফল মিথ্যা কম হয়। ফল উপসর্গ, পুষ্টিগত অবস্থা ও অন্যান্য pancreatic assessment-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-elastase';

UPDATE diagnostic_tests SET
description_bn='Wound বা pus culture and sensitivity পরীক্ষায় ক্ষত বা পুঁজের নমুনা থেকে জীবাণু বৃদ্ধি করা হয় এবং শনাক্ত জীবাণুর বিরুদ্ধে কোন antibiotic কার্যকর হতে পারে তা পরীক্ষা করা হয়।',
description_en='Cultures a wound or pus specimen to identify bacterial pathogens and tests their antimicrobial susceptibility.',
preparation_bn='সম্ভব হলে antibiotic শুরু করার আগে নমুনা নেওয়া হয়, তবে চিকিৎসা বিলম্ব করা যাবে না। ক্ষতের উপরিভাগের swab-এর চেয়ে পরিষ্কারভাবে সংগৃহীত pus বা deep-tissue specimen অনেক ক্ষেত্রে বেশি উপযোগী। ব্যবহৃত antibiotic-এর তথ্য জানান।',
preparation_en='Collect before starting antibiotics when feasible, without delaying urgent treatment. Aspirated pus or a properly collected deep-tissue specimen is often more useful than a superficial wound swab. Report current antibiotics.',
sample_type_bn='ক্ষত থেকে সংগৃহীত pus, aspirate, deep-tissue specimen বা উপযুক্ত wound swab',
clinical_purpose_bn='ক্ষত, abscess বা surgical-site infection-এর জীবাণু শনাক্ত এবং উপযুক্ত antibiotic নির্বাচন করতে ব্যবহৃত হয়।',
result_context_bn='Surface swab-এ colonizing organism পাওয়া যেতে পারে, যা প্রকৃত সংক্রমণের কারণ নাও হতে পারে। Culture negative হলেও আগের antibiotic বা নমুনার সীমাবদ্ধতায় সংক্রমণ পুরোপুরি বাদ যায় না।'
WHERE id='test-batch2-woundculture';

UPDATE diagnostic_tests SET
description_bn='Throat swab culture-এ গলার পেছন ও tonsil-এর নির্দিষ্ট স্থান থেকে swab নিয়ে ব্যাকটেরিয়া, বিশেষত group A Streptococcus, আছে কি না পরীক্ষা করা হয়।',
description_en='Cultures a swab taken from the posterior throat and tonsillar areas to detect bacterial pathogens, particularly group A Streptococcus.',
preparation_bn='সম্ভব হলে antibiotic শুরু করার আগে নমুনা নিন। নমুনা দেওয়ার ঠিক আগে antiseptic gargle বা mouthwash ব্যবহার এড়িয়ে চলুন। swab যেন জিহ্বা, গাল বা দাঁতে না লাগে—এভাবে প্রশিক্ষিত কর্মী নমুনা নেন।',
preparation_en='Collect before antibiotics when feasible. Avoid antiseptic gargles or mouthwash immediately before sampling. A trained collector should swab the posterior throat and tonsillar areas while avoiding the tongue, cheeks, and teeth.',
sample_type_bn='Posterior pharynx ও tonsillar area থেকে সংগৃহীত throat swab',
clinical_purpose_bn='গলার ব্যাকটেরিয়াজনিত সংক্রমণ, বিশেষত group A streptococcal pharyngitis শনাক্তে ব্যবহৃত হয়; viral sore throat-এ bacterial culture প্রয়োজন হয় না।',
result_context_bn='Positive culture উপসর্গহীন carriage-ও নির্দেশ করতে পারে। Rapid antigen test বা molecular test-এর সঙ্গে ফল clinical presentation ও স্থানীয় নির্দেশিকা অনুযায়ী ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-throatswab';

UPDATE diagnostic_tests SET
description_bn='Vaginal swab microscopy-তে যোনিপথের স্রাব মাইক্রোস্কোপে পরীক্ষা করে yeast, clue cell, trichomonads, white blood cell এবং vaginal flora-এর বৈশিষ্ট্য দেখা হয়।',
description_en='Microscopically examines vaginal discharge for yeast, clue cells, trichomonads, white blood cells, and features of vaginal flora.',
preparation_bn='নমুনার আগে vaginal cream, pessary বা douche ব্যবহার করলে চিকিৎসককে জানান। সম্ভব হলে নমুনার ঠিক আগে যোনিপথে কোনো পণ্য ব্যবহার করবেন না। মাসিক, গর্ভাবস্থা, antibiotic বা antifungal ব্যবহারের তথ্য জানান।',
preparation_en='Tell the clinician about vaginal creams, pessaries, or douching. Avoid intravaginal products immediately before sampling when possible. Report menstruation, pregnancy, and recent antibiotics or antifungals.',
sample_type_bn='Vaginal wall বা posterior fornix থেকে সংগৃহীত vaginal discharge/swab',
clinical_purpose_bn='Vaginal discharge বা vaginitis-এর কারণ হিসেবে bacterial vaginosis, vulvovaginal candidiasis ও trichomoniasis মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Microscopy-এর sensitivity সীমিত; negative ফল সংক্রমণ পুরোপুরি বাদ দেয় না। প্রয়োজন অনুযায়ী pH, whiff test, culture বা nucleic acid amplification test করা হয়।'
WHERE id='test-batch2-vaginalswab';

UPDATE diagnostic_tests SET
description_bn='Endocervical swab culture-এ জরায়ুমুখের cervical canal থেকে নমুনা নিয়ে নির্দিষ্ট ব্যাকটেরিয়া বা অন্যান্য জীবাণু শনাক্তের চেষ্টা করা হয়।',
description_en='Cultures a specimen collected from the endocervical canal to detect selected bacterial or other microbial pathogens.',
preparation_bn='নমুনা নেওয়ার আগে সাম্প্রতিক antibiotic, vaginal medication, যৌনবাহিত সংক্রমণের ঝুঁকি ও উপসর্গ জানান। নির্দিষ্ট জীবাণু শনাক্তে culture-এর বদলে NAAT অধিক সংবেদনশীল হতে পারে; কোন পরীক্ষা হবে তা চিকিৎসক নির্ধারণ করেন।',
preparation_en='Report recent antibiotics, vaginal medicines, STI exposure risk, and symptoms. For some pathogens, nucleic acid amplification testing (NAAT) is more sensitive than culture; the clinician selects the appropriate test.',
sample_type_bn='Speculum examination-এর সময় endocervical canal থেকে সংগৃহীত swab',
clinical_purpose_bn='Cervicitis বা নির্বাচিত cervical infection-এর জীবাণু শনাক্তে ব্যবহৃত হয়; gonorrhoea ও chlamydia শনাক্তে সাধারণত নির্দিষ্ট NAAT পছন্দ করা হয়।',
result_context_bn='Culture-এ জীবাণু না পাওয়া সংক্রমণ পুরোপুরি বাদ দেয় না, বিশেষত antibiotic ব্যবহারের পর। নমুনার মান, পরীক্ষার লক্ষ্য জীবাণু ও NAAT ফলের সঙ্গে clinical assessment জরুরি।'
WHERE id='test-batch2-cervicalswab';

UPDATE diagnostic_tests SET
description_bn='Fungal culture পরীক্ষায় ত্বক, নখ, চুল বা শরীরের তরল/টিস্যুর নমুনা থেকে ছত্রাক বৃদ্ধি করে শনাক্ত করা হয়। ফল পেতে কয়েক দিন থেকে কয়েক সপ্তাহ লাগতে পারে।',
description_en='Attempts to grow and identify fungi from skin, nail, hair, tissue, or body-fluid specimens. Results may take days to several weeks.',
preparation_bn='নমুনার স্থান ও ধরন অনুযায়ী প্রস্তুতি আলাদা। topical বা oral antifungal ব্যবহারের তথ্য জানান; চিকিৎসকের নির্দেশ ছাড়া ওষুধ বন্ধ করবেন না। ত্বক বা নখের নমুনা পরিষ্কার ও শুকনো অবস্থায় সংগ্রহ করা হয়।',
preparation_en='Preparation depends on the specimen site and type. Report topical or oral antifungal use; do not stop treatment without advice. Skin or nail specimens are collected from an appropriately cleaned, dry area.',
sample_type_bn='ত্বক, নখ, চুল, tissue, sputum বা নির্দিষ্ট body fluid—সংক্রমণের স্থান অনুযায়ী',
clinical_purpose_bn='Dermatophyte, yeast বা গভীর fungal infection শনাক্ত এবং প্রয়োজন অনুযায়ী জীবাণুর প্রজাতি নির্ধারণে ব্যবহৃত হয়।',
result_context_bn='আগের antifungal চিকিৎসা, অল্প নমুনা বা ধীরগতির ছত্রাকে culture negative হতে পারে। দূষণ বা colonization-ও growth দিতে পারে; microscopy, histopathology ও clinical findings-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-fungalculture';

UPDATE diagnostic_tests SET
description_bn='AFB culture পরীক্ষায় sputum বা অন্য নমুনা থেকে acid-fast bacilli, বিশেষত Mycobacterium tuberculosis complex, বৃদ্ধি করে শনাক্ত করা হয়।',
description_en='Cultures specimens for acid-fast bacilli, particularly organisms in the Mycobacterium tuberculosis complex, allowing organism recovery and further identification.',
preparation_bn='ফুসফুসের TB সন্দেহে সাধারণত গভীর কাশি থেকে সংগৃহীত sputum লাগে; লালা নয়। নমুনা জীবাণুমুক্ত পাত্রে সংগ্রহ করুন এবং পরীক্ষাগারের নির্দেশ অনুযায়ী জমা দিন। TB-এর ওষুধ চললে তা জানান।',
preparation_en='For suspected pulmonary TB, a deep-cough sputum specimen is generally required rather than saliva. Collect into the sterile container and submit as instructed. Report current or recent TB treatment.',
sample_type_bn='Sputum; রোগের স্থান অনুযায়ী অন্য sterile body fluid, tissue বা aspirate',
clinical_purpose_bn='যক্ষ্মা ও অন্যান্য mycobacterial infection শনাক্ত, জীবাণু পৃথকীকরণ এবং প্রয়োজন অনুযায়ী drug susceptibility testing-এর জন্য ব্যবহৃত হয়।',
result_context_bn='Culture সংবেদনশীল হলেও ফল পেতে কয়েক সপ্তাহ লাগতে পারে। Negative culture TB পুরোপুরি বাদ দেয় না; smear, molecular test, imaging ও clinical assessment একত্রে বিবেচনা করা হয়।'
WHERE id='test-batch2-afbculture';

UPDATE diagnostic_tests SET
description_bn='GeneXpert MTB/RIF পরীক্ষা molecular পদ্ধতিতে Mycobacterium tuberculosis complex-এর genetic material শনাক্ত করে এবং rifampicin resistance-এর সঙ্গে সম্পর্কিত mutation খোঁজে।',
description_en='A rapid molecular assay that detects Mycobacterium tuberculosis complex DNA and mutations associated with rifampicin resistance.',
preparation_bn='ফুসফুসের TB-এর জন্য সাধারণত গভীর কাশি থেকে sputum সংগ্রহ করা হয়; লালা নয়। নমুনা সংগ্রহের আগে মুখ পরিষ্কার পানি দিয়ে কুলি করা যেতে পারে। আগের TB চিকিৎসা ও রোগের ইতিহাস জানান।',
preparation_en='For pulmonary TB, collect deep-cough sputum rather than saliva. Rinsing the mouth with plain water beforehand may be advised. Report previous TB treatment and relevant clinical history.',
sample_type_bn='সাধারণত sputum; extrapulmonary TB সন্দেহে পরীক্ষার অনুমোদিত পদ্ধতি অনুযায়ী নির্দিষ্ট body fluid বা tissue',
clinical_purpose_bn='সন্দেহভাজন TB দ্রুত শনাক্ত এবং rifampicin resistance-এর প্রাথমিক molecular evidence পেতে ব্যবহৃত হয়, যাতে দ্রুত চিকিৎসা-সিদ্ধান্ত নেওয়া যায়।',
result_context_bn='Rifampicin resistance শনাক্ত না হওয়া অন্য সব TB ওষুধে সংবেদনশীলতা নিশ্চিত করে না। পূর্বে চিকিৎসিত রোগীতে মৃত জীবাণুর DNA-ও positive হতে পারে; culture ও অতিরিক্ত drug-susceptibility test প্রয়োজন হতে পারে।'
WHERE id='test-batch2-genexpert';

UPDATE diagnostic_tests SET
description_bn='TB PCR পরীক্ষায় নমুনায় Mycobacterium tuberculosis complex-এর DNA শনাক্ত করা হয়। এটি দ্রুত molecular evidence দিতে পারে, তবে কোন PCR পদ্ধতি ব্যবহৃত হচ্ছে তার ওপর নির্ভর করে ফলের অর্থ বদলায়।',
description_en='Detects DNA from Mycobacterium tuberculosis complex in a specimen. Interpretation depends on the specific PCR assay and specimen type.',
preparation_bn='নমুনা রোগের স্থান অনুযায়ী sputum, tissue বা body fluid হতে পারে। নির্দিষ্ট পাত্র, সংগ্রহপদ্ধতি ও পরিবহনবিধি পরীক্ষাগারের কাছ থেকে জেনে নিন। আগের TB চিকিৎসা এবং বর্তমান ওষুধের তথ্য জানান।',
preparation_en='The specimen may be sputum, tissue, or body fluid depending on the suspected disease site. Confirm the required container, collection method, and transport conditions with the laboratory. Report previous TB treatment and current medicines.',
sample_type_bn='রোগের স্থান ও assay অনুযায়ী sputum, tissue, lymph-node aspirate বা নির্দিষ্ট body fluid',
clinical_purpose_bn='নির্বাচিত ক্ষেত্রে pulmonary বা extrapulmonary TB-এর molecular detection-এ ব্যবহৃত হয়; assay অনুমোদন ও নমুনার ধরন অনুযায়ী ব্যবহার নির্ধারিত হয়।',
result_context_bn='PCR positive হলে জীবিত জীবাণু আছে—এটি নিশ্চিত হয় না; পূর্বের চিকিৎসার পরও DNA থাকতে পারে। Negative ফল নমুনায় জীবাণু কম থাকলে TB বাদ দেয় না; clinical, imaging, culture ও অনুমোদিত rapid molecular test-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-tbpcr';

UPDATE diagnostic_tests SET
description_bn='Malaria rapid antigen test রক্তে Plasmodium পরজীবীর নির্দিষ্ট antigen শনাক্ত করে। এটি দ্রুত malaria-এর সম্ভাবনা যাচাইয়ে সহায়তা করে।',
description_en='Detects specific Plasmodium antigens in blood and provides a rapid test for possible malaria infection.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। জ্বর শুরুর সময়, ভ্রমণের ইতিহাস এবং আগে malaria-এর চিকিৎসা বা antimalarial ওষুধ নেওয়ার তথ্য জানান। গুরুতর অসুস্থ হলে পরীক্ষার ফলের অপেক্ষায় চিকিৎসা বিলম্ব করবেন না।',
preparation_en='No special preparation is usually required. Report fever onset, travel history, and previous malaria treatment or antimalarial use. Do not delay urgent care while awaiting a result if severely unwell.',
sample_type_bn='আঙুলের ডগা থেকে capillary whole blood অথবা শিরার EDTA whole blood—kit অনুযায়ী',
clinical_purpose_bn='জ্বর বা malaria-ঝুঁকিপূর্ণ এলাকায় ভ্রমণের পর malaria দ্রুত শনাক্তে ব্যবহৃত হয়; species-specific antigen থাকলে প্রজাতি সম্পর্কে ধারণা দিতে পারে।',
result_context_bn='Rapid test negative হলেও parasitaemia কম থাকলে malaria বাদ যায় না। Positive antigen চিকিৎসার পর কিছুদিন থাকতে পারে; প্রয়োজন অনুযায়ী thick/thin blood film ও পুনরায় পরীক্ষা করা হয়।'
WHERE id='test-batch2-malariaantigen';

UPDATE diagnostic_tests SET
description_bn='Dengue RT-PCR পরীক্ষায় রক্তে dengue virus-এর RNA শনাক্ত করা হয়। সংক্রমণের প্রাথমিক viremic পর্যায়ে এটি ভাইরাস শনাক্ত করতে পারে এবং serotype নির্ধারণেও সহায়তা করতে পারে।',
description_en='Detects dengue viral RNA in blood by reverse-transcription polymerase chain reaction, particularly during the early viraemic phase; some assays also identify serotype.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর শুরুর দিন ও আগের dengue সংক্রমণের ইতিহাস জানান। নমুনা সংগ্রহের দিন রোগের পর্যায়ের সঙ্গে মিলিয়ে পরীক্ষা নির্বাচন জরুরি; চিকিৎসকের পরামর্শ অনুযায়ী NS1 বা antibody test-ও লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report the day fever began and any previous dengue infection. Test selection should match the illness stage; NS1 antigen or antibody testing may also be appropriate.',
sample_type_bn='শিরার রক্ত থেকে serum বা plasma—নির্দিষ্ট assay অনুযায়ী',
clinical_purpose_bn='জ্বরের প্রথম কয়েক দিনে acute dengue infection molecularভাবে শনাক্ত এবং assay সমর্থন করলে dengue serotype নির্ধারণে ব্যবহৃত হয়।',
result_context_bn='রোগের পরবর্তী পর্যায়ে viral RNA কমে গেলে RT-PCR negative হতে পারে। Negative ফল dengue পুরোপুরি বাদ দেয় না; illness day, NS1/antibody result ও clinical assessment-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-denguepcr';

-- Staging-only diagnostic test content corrections: batch 7.
-- Selected infectious serology and viral monitoring tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Chikungunya IgM পরীক্ষা রক্তে chikungunya virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। উপসর্গ শুরুর কয়েক দিন পর antibody তৈরি হওয়ায় রোগের পর্যায় অনুযায়ী পরীক্ষার উপযোগিতা বদলায়।',
description_en='Detects IgM antibodies against chikungunya virus. Antibodies develop after the early phase of illness, so test performance depends on timing.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর ও গিঁটে ব্যথা শুরুর তারিখ, ভ্রমণ এবং dengue বা অন্য arboviral infection-এর সম্ভাবনা জানান। খুব শুরুর দিকে IgM negative হতে পারে; চিকিৎসক প্রয়োজনমতো পরে পুনরায় পরীক্ষা বা PCR দিতে পারেন।',
preparation_en='Fasting is usually unnecessary. Report the onset of fever and joint pain, travel, and possible dengue or other arboviral exposure. IgM may be negative early; repeat serology or PCR may be considered by the clinician.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='উপসর্গ ও epidemiological exposure-এর ভিত্তিতে chikungunya infection-এর serological evidence শনাক্তে ব্যবহৃত হয়।',
result_context_bn='IgM কিছু সময় স্থায়ী থাকতে পারে এবং অন্য alphavirus-এর সঙ্গে cross-reaction হতে পারে। Positive ফল সাম্প্রতিক সংক্রমণের পক্ষে গেলেও একা নিশ্চিত নয়; illness day ও প্রয়োজনমতো confirmatory test বিবেচ্য।'
WHERE id='test-batch2-chikungunya';

UPDATE diagnostic_tests SET
description_bn='Leptospira IgM পরীক্ষা রক্তে Leptospira জীবাণুর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি leptospirosis-এর সাম্প্রতিক সংক্রমণের serological evidence দিতে পারে।',
description_en='Detects IgM antibodies to Leptospira and may provide serological evidence of recent leptospirosis.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর, পেশিব্যথা, চোখ লাল হওয়া, বন্যার পানি বা প্রাণীর প্রস্রাবের সংস্পর্শ এবং উপসর্গ শুরুর তারিখ জানান। রোগের প্রথম দিকে antibody তৈরি না হওয়ায় negative হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report fever, muscle pain, red eyes, exposure to floodwater or animal urine, and symptom onset. Antibodies may not yet be detectable early in illness.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Leptospirosis সন্দেহে serological evidence শনাক্তে ব্যবহৃত হয়; রোগের পর্যায় ও স্থানীয় পরীক্ষাপদ্ধতি অনুযায়ী PCR বা MAT-এর প্রয়োজন হতে পারে।',
result_context_bn='IgM cross-reaction ও false-positive হতে পারে; খুব তাড়াতাড়ি পরীক্ষায় negative ফলও সম্ভব। Clinical findings, exposure history এবং প্রয়োজনমতো paired sera বা confirmatory assay-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-lepto';

UPDATE diagnostic_tests SET
description_bn='H. pylori antibody পরীক্ষা রক্তে Helicobacter pylori-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি পূর্বে বা বর্তমানে সংস্পর্শের ইঙ্গিত দিতে পারে, কিন্তু সক্রিয় সংক্রমণ নির্ভরযোগ্যভাবে আলাদা করতে পারে না।',
description_en='Detects antibodies to Helicobacter pylori in blood. Antibodies may reflect current or previous exposure and cannot reliably distinguish active from past infection.',
preparation_bn='সাধারণত উপবাস লাগে না। আগে H. pylori-এর চিকিৎসা নেওয়া হয়েছে কি না জানান। চিকিৎসার পরও antibody দীর্ঘদিন positive থাকতে পারে; সক্রিয় সংক্রমণ বা eradication যাচাইয়ে stool antigen বা urea breath test বেশি উপযোগী।',
preparation_en='Fasting is usually unnecessary. Report any previous H. pylori treatment. Antibodies can remain positive long after eradication; stool antigen or urea breath testing is preferred for active infection or test-of-cure.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma—assay অনুযায়ী',
clinical_purpose_bn='H. pylori exposure-এর serological evidence মূল্যায়নে সীমিত ক্ষেত্রে ব্যবহৃত হয়; সক্রিয় সংক্রমণ নির্ণয় বা চিকিৎসা সফলতা যাচাইয়ের জন্য একে একক পরীক্ষা হিসেবে ব্যবহার করা উচিত নয়।',
result_context_bn='Positive antibody ফল পূর্বের সংক্রমণ থেকেও হতে পারে এবং চিকিৎসার পর negative হতে সময় লাগে। উপসর্গ, ঝুঁকি ও active-infection test-এর সঙ্গে ফল বিবেচনা করা হয়।'
WHERE id='test-batch2-hpyloab';

UPDATE diagnostic_tests SET
description_bn='CMV IgM পরীক্ষা রক্তে cytomegalovirus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক বা পুনঃসক্রিয় সংক্রমণের ইঙ্গিত দিতে পারে, তবে একা সংক্রমণের সময় নিশ্চিত করে না।',
description_en='Detects IgM antibodies to cytomegalovirus (CMV). IgM may occur with recent or reactivated infection but does not by itself establish timing or prove primary infection.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা, অঙ্গ প্রতিস্থাপন, রোগপ্রতিরোধ ক্ষমতা কম থাকা এবং আগের CMV ফলের তথ্য জানান। গর্ভাবস্থায় ফল ব্যাখ্যার জন্য confirmatory serology বা avidity testing লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy, transplantation, immunosuppression, and previous CMV results. During pregnancy, confirmatory serology or avidity testing may be needed.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='সন্দেহভাজন সাম্প্রতিক CMV সংক্রমণের serological মূল্যায়নে, বিশেষত গর্ভাবস্থা বা immunocompromised অবস্থায়, ব্যবহৃত হয়।',
result_context_bn='False-positive IgM ও দীর্ঘস্থায়ী IgM হতে পারে। Positive ফল একা primary infection প্রমাণ করে না; CMV IgG, IgG avidity, paired samples ও প্রয়োজনমতো PCR-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-cmvigm';

UPDATE diagnostic_tests SET
description_bn='EBV VCA IgM পরীক্ষা Epstein–Barr virus-এর viral capsid antigen-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাধারণত প্রাথমিক EBV সংক্রমণের সময় দেখা যায়।',
description_en='Detects IgM antibodies to Epstein–Barr virus viral capsid antigen (VCA), which are commonly present during primary EBV infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর, গলাব্যথা, lymph node ফুলে যাওয়া, ক্লান্তি এবং আগের EBV পরীক্ষার তথ্য জানান। চিকিৎসক প্রয়োজন অনুযায়ী EBV VCA IgG ও EBNA antibody-ও দিতে পারেন।',
preparation_en='Fasting is usually unnecessary. Report fever, sore throat, swollen lymph nodes, fatigue, and previous EBV results. The clinician may also order EBV VCA IgG and EBNA antibodies.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Infectious mononucleosis এবং সাম্প্রতিক EBV সংক্রমণের serological মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='VCA IgM সাধারণত সাম্প্রতিক সংক্রমণের পক্ষে যায়, তবে false-positive বা দীর্ঘস্থায়ী positivity হতে পারে। VCA IgG ও EBNA pattern এবং উপসর্গের সঙ্গে ফল ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-ebvigm';

UPDATE diagnostic_tests SET
description_bn='Rubella IgG পরীক্ষা রক্তে rubella virus-এর বিরুদ্ধে IgG antibody-এর উপস্থিতি বা মাত্রা নির্ণয় করে। এটি সাধারণত পূর্বের সংক্রমণ বা টিকাদানের পর তৈরি immunity মূল্যায়নে ব্যবহৃত হয়।',
description_en='Measures rubella-specific IgG antibodies, generally to assess immunity from previous infection or vaccination.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা বা গর্ভধারণের পরিকল্পনা, rubella vaccination-এর ইতিহাস এবং আগের পরীক্ষার ফল জানান। সাম্প্রতিক rash বা exposure থাকলে IgM বা অন্য পরীক্ষা প্রয়োজন হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy or pregnancy plans, rubella vaccination history, and previous results. Recent rash or exposure may require IgM or other testing.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='বিশেষত গর্ভাবস্থার আগে বা antenatal care-এ rubella immunity মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Positive IgG সাধারণত immunity-এর পক্ষে যায়, তবে assay-specific threshold প্রযোজ্য। এটি acute infection নির্ণয় করে না; গর্ভাবস্থায় সাম্প্রতিক সংক্রমণের সন্দেহে IgM ও confirmatory assessment প্রয়োজন।'
WHERE id='test-batch2-rubellaigg';

UPDATE diagnostic_tests SET
description_bn='Toxoplasma IgM পরীক্ষা রক্তে Toxoplasma gondii-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক সংক্রমণের সম্ভাবনা মূল্যায়নে ব্যবহৃত হয়, তবে IgM দীর্ঘদিন positive থাকতে পারে।',
description_en='Detects IgM antibodies to Toxoplasma gondii. It may support assessment of recent infection, but IgM can persist and does not precisely date infection.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা, রোগপ্রতিরোধ ক্ষমতা কম থাকা, কাঁচা বা অপর্যাপ্ত রান্না করা মাংস এবং মাটি বা বিড়ালের মলের সংস্পর্শের তথ্য জানান। Positive হলে confirmatory testing লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy, immunosuppression, undercooked meat, and soil or cat-litter exposure. A positive result may require confirmatory testing.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='গর্ভাবস্থা বা immunocompromised অবস্থায় toxoplasmosis-এর সম্ভাব্য সাম্প্রতিক সংক্রমণের serological মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='IgM false-positive বা দীর্ঘস্থায়ী হতে পারে। Toxoplasma IgG, avidity testing, repeat sample এবং প্রয়োজনমতো PCR বা বিশেষজ্ঞ মূল্যায়নের সঙ্গে ফল ব্যাখ্যা জরুরি; একা IgM দিয়ে গর্ভস্থ শিশুর সংক্রমণ নির্ধারণ করা যায় না।'
WHERE id='test-batch2-toxoigm';

UPDATE diagnostic_tests SET
description_bn='Anti-HBc পরীক্ষা hepatitis B core antigen-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। Total anti-HBc সাধারণত অতীত বা বর্তমান প্রাকৃতিক HBV সংক্রমণের প্রমাণ; টিকা নেওয়ার ফলে এটি তৈরি হয় না।',
description_en='Detects antibodies to hepatitis B core antigen. Total anti-HBc generally indicates previous or current natural HBV infection and is not produced by vaccination alone.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের hepatitis B test, vaccination, সম্ভাব্য exposure, গর্ভাবস্থা এবং antiviral চিকিৎসার তথ্য জানান। ফল HBsAg ও anti-HBs-এর সঙ্গে একত্রে ব্যাখ্যা করা হয়।',
preparation_en='Fasting is usually unnecessary. Report previous hepatitis B tests, vaccination, possible exposure, pregnancy, and antiviral treatment. Interpret with HBsAg and anti-HBs.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='HBV সংক্রমণের অতীত বা বর্তমান exposure শনাক্ত এবং hepatitis B serology panel-এর অংশ হিসেবে সংক্রমণের পর্যায় মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Total anti-HBc positive হলে পূর্বের বা বর্তমান সংক্রমণ বোঝাতে পারে; isolated anti-HBc-এর একাধিক ব্যাখ্যা রয়েছে। IgM anti-HBc acute infection-এ সহায়ক; HBsAg, anti-HBs ও প্রয়োজনমতো HBV DNA-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-antihbc';

UPDATE diagnostic_tests SET
description_bn='Anti-HBs পরীক্ষা hepatitis B surface antigen-এর বিরুদ্ধে তৈরি antibody-এর মাত্রা মাপে। এটি hepatitis B টিকা বা পূর্বের সংক্রমণের পর immunity-এর প্রমাণ দিতে পারে।',
description_en='Measures antibodies to hepatitis B surface antigen and can indicate immunity following vaccination or recovery from past infection.',
preparation_bn='সাধারণত উপবাস লাগে না। hepatitis B vaccination-এর তারিখ, আগের HBV infection এবং immune suppression-এর তথ্য জানান। প্রয়োজন হলে টিকার নির্দিষ্ট সময় পর antibody পরীক্ষা করা হয়।',
preparation_en='Fasting is usually unnecessary. Report hepatitis B vaccination dates, previous HBV infection, and immunosuppression. When indicated, antibody testing is timed after the vaccine series.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Hepatitis B vaccination বা পূর্বের সংক্রমণের পর immunity মূল্যায়ন এবং নির্দিষ্ট ঝুঁকিপূর্ণ পেশা বা রোগীর ক্ষেত্রে vaccine response যাচাইয়ে ব্যবহৃত হয়।',
result_context_bn='Anti-HBs positive একা টিকা ও পূর্বের সংক্রমণের পার্থক্য করে না; anti-HBc ও HBsAg-এর সঙ্গে ব্যাখ্যা করতে হয়। Protective threshold assay ও clinical guideline অনুযায়ী বিবেচনা করা হয়।'
WHERE id='test-batch2-antihbs';

UPDATE diagnostic_tests SET
description_bn='HBeAg পরীক্ষা রক্তে hepatitis B e antigen শনাক্ত করে। এটি কিছু HBV সংক্রমণে ভাইরাসের সক্রিয় প্রতিলিপি তৈরি ও তুলনামূলক বেশি সংক্রমণক্ষমতার সঙ্গে সম্পর্কিত।',
description_en='Detects hepatitis B e antigen (HBeAg), which in some HBV infections is associated with active viral replication and increased infectivity.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের HBV test, antiviral চিকিৎসা এবং গর্ভাবস্থার তথ্য জানান। HBeAg-এর পাশাপাশি HBV DNA ও liver function test প্রয়োজন হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report previous HBV tests, antiviral treatment, and pregnancy. HBV DNA and liver function tests may also be needed.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Chronic hepatitis B-তে viral replication ও infectivity মূল্যায়নে HBV serology panel-এর অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='HBeAg negative হলেও precore বা basal core promoter variant-এর কারণে HBV replication চলতে পারে। তাই HBeAg একা viral load বা সংক্রমণক্ষমতা নির্ধারণ করে না; HBV DNA ও অন্যান্য ফলের সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-hbeag';

UPDATE diagnostic_tests SET
description_bn='Anti-HBe পরীক্ষা hepatitis B e antigen-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। HBeAg থেকে anti-HBe-তে পরিবর্তন কিছু রোগীর ক্ষেত্রে viral replication কমার সঙ্গে সম্পর্কিত হতে পারে।',
description_en='Detects antibodies to hepatitis B e antigen. Development of anti-HBe after HBeAg may be associated with reduced viral replication in some patients.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের HBeAg ও HBV DNA ফল, antiviral চিকিৎসা এবং liver disease-এর ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report previous HBeAg and HBV DNA results, antiviral treatment, and liver disease history.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Chronic hepatitis B-এর serological পর্যায় ও HBeAg seroconversion মূল্যায়নে অন্যান্য HBV marker-এর সঙ্গে ব্যবহৃত হয়।',
result_context_bn='Anti-HBe positive হলেই ভাইরাস নিষ্ক্রিয় বা সংক্রমণক্ষমতা নেই—এমন নয়। HBeAg-negative chronic hepatitis-এও HBV DNA বেশি থাকতে পারে; viral load ও liver assessment প্রয়োজন।'
WHERE id='test-batch2-antihbe';

-- Staging-only diagnostic test content corrections: batch 8.
-- Viral hepatitis, HIV monitoring and selected immunology tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Hepatitis A IgM পরীক্ষা রক্তে hepatitis A virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাধারণত সাম্প্রতিক বা চলমান acute hepatitis A সংক্রমণের প্রমাণ হিসেবে ব্যবহৃত হয়।',
description_en='Detects IgM antibodies to hepatitis A virus and is used as evidence of recent or current acute hepatitis A infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জন্ডিস, বমি, পেটব্যথা, অসুস্থতা শুরুর তারিখ, ভ্রমণ, দূষিত খাবার বা পানির সংস্পর্শ এবং টিকার ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report jaundice, vomiting, abdominal pain, symptom onset, travel, possible contaminated food or water exposure, and vaccination history.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Acute viral hepatitis-এর কারণ অনুসন্ধানে hepatitis A infection শনাক্ত করতে ব্যবহৃত হয়।',
result_context_bn='IgM সাধারণত উপসর্গ শুরুর সময় positive হয় এবং কয়েক মাস থাকতে পারে। উপসর্গহীন ব্যক্তির screening-এ false-positive হতে পারে; clinical findings ও liver function test-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-havigm';

UPDATE diagnostic_tests SET
description_bn='Hepatitis E IgM পরীক্ষা রক্তে hepatitis E virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক HEV সংক্রমণের serological evidence দিতে পারে।',
description_en='Detects IgM antibodies to hepatitis E virus and can provide serological evidence of recent HEV infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জন্ডিস, জ্বর, বমি, উপসর্গ শুরুর তারিখ, দূষিত পানি বা খাবারের সম্ভাব্য সংস্পর্শ এবং গর্ভাবস্থার তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report jaundice, fever, vomiting, symptom onset, possible contaminated water or food exposure, and pregnancy.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Acute hepatitis-এর কারণ অনুসন্ধানে hepatitis E সংক্রমণ শনাক্তে ব্যবহৃত হয়; গর্ভাবস্থায় বিশেষ clinical গুরুত্ব রয়েছে।',
result_context_bn='IgM false-positive বা দীর্ঘস্থায়ী হতে পারে এবং assay-ভেদে নির্ভরযোগ্যতা বদলায়। প্রয়োজনমতো HEV RNA, repeat serology ও liver assessment-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-hevigm';

UPDATE diagnostic_tests SET
description_bn='HIV viral load পরীক্ষা রক্তে HIV RNA-এর পরিমাণ মাপে। এটি শরীরে ভাইরাসের প্রতিলিপির মাত্রা এবং antiretroviral therapy-র প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
description_en='Quantifies HIV RNA in blood and is used to assess viral replication and monitor response to antiretroviral therapy.',
preparation_bn='সাধারণত উপবাস লাগে না। ART ওষুধের নাম, নিয়মিত গ্রহণ, সাম্প্রতিক সংক্রমণ বা টিকা এবং আগের viral load ফল জানান। চিকিৎসকের পরামর্শ ছাড়া ART বন্ধ বা পরিবর্তন করবেন না।',
preparation_en='Fasting is usually unnecessary. Report ART medicines and adherence, recent infections or vaccinations, and previous viral-load results. Do not stop or change ART without medical advice.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA plasma; নির্দিষ্ট assay অনুযায়ী',
clinical_purpose_bn='HIV চিকিৎসা শুরুর আগে baseline viral load নির্ধারণ এবং ART চলাকালে viral suppression ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='Undetectable ফল মানে assay-এর detection limit-এর নিচে; শরীর থেকে HIV নির্মূল হয়েছে—এমন নয়। খুব কম মাত্রার পরিবর্তন assay variability হতে পারে; ধারাবাহিক ফল ও চিকিৎসা-ইতিহাসের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-hivviral';

UPDATE diagnostic_tests SET
description_bn='CD4 count পরীক্ষায় রক্তে CD4 T-lymphocyte-এর সংখ্যা মাপা হয়। এই immune cell সংক্রমণের বিরুদ্ধে শরীরের প্রতিরক্ষা সমন্বয়ে গুরুত্বপূর্ণ ভূমিকা রাখে।',
description_en='Measures the number of CD4 T lymphocytes in blood. These immune cells coordinate important aspects of the body’s defence against infection.',
preparation_bn='সাধারণত উপবাস লাগে না। HIV চিকিৎসা, সাম্প্রতিক জ্বর বা সংক্রমণ, steroid বা immunosuppressive ওষুধ এবং আগের CD4 ফল জানান। সম্ভব হলে ধারাবাহিক পরীক্ষা একই laboratory-তে করানো সুবিধাজনক।',
preparation_en='Fasting is usually unnecessary. Report HIV treatment, recent fever or infection, steroid or immunosuppressive medicines, and previous CD4 results. Serial monitoring is often easier to compare when performed by the same laboratory.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood',
clinical_purpose_bn='HIV-এ immune status মূল্যায়ন, opportunistic infection-এর ঝুঁকি নির্ধারণে সহায়তা এবং নির্বাচিত রোগীর চিকিৎসা পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='CD4 count সংক্রমণ, stress, steroid ও দিনের সময় অনুযায়ী ওঠানামা করতে পারে। absolute count ও CD4 percentage, viral load এবং clinical condition একত্রে বিবেচনা করা হয়।'
WHERE id='test-batch2-cd4';

UPDATE diagnostic_tests SET
description_bn='HLA-B27 পরীক্ষা রক্তের শ্বেতকণিকার পৃষ্ঠে থাকা HLA-B27 protein marker শনাক্ত করে। এটি কিছু প্রদাহজনিত rheumatic disease-এর সঙ্গে সম্পর্কিত একটি inherited marker।',
description_en='Detects the inherited HLA-B27 cell-surface marker, which is associated with several inflammatory rheumatic conditions.',
preparation_bn='সাধারণত উপবাস লাগে না। কোমরব্যথা, চোখে প্রদাহ, psoriasis, inflammatory bowel disease এবং পরিবারের rheumatic disease-এর ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report back pain, eye inflammation, psoriasis, inflammatory bowel disease, and family history of rheumatic disease.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood বা assay-নির্দিষ্ট নমুনা',
clinical_purpose_bn='Ankylosing spondylitis ও অন্যান্য axial spondyloarthritis সন্দেহে clinical assessment-এর সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='HLA-B27 positive অনেক সুস্থ ব্যক্তিরও হতে পারে এবং positive ফল রোগ নিশ্চিত করে না। Negative ফলও spondyloarthritis পুরোপুরি বাদ দেয় না; উপসর্গ, examination ও imaging গুরুত্বপূর্ণ।'
WHERE id='test-batch2-hla27';

UPDATE diagnostic_tests SET
description_bn='ANA পরীক্ষা রক্তে cell nucleus-এর বিভিন্ন উপাদানের বিরুদ্ধে তৈরি antinuclear antibody শনাক্ত করে। কিছু systemic autoimmune disease-এ ANA positive হতে পারে।',
description_en='Screens for antinuclear antibodies directed against components of the cell nucleus, which may be present in systemic autoimmune diseases.',
preparation_bn='সাধারণত উপবাস লাগে না। autoimmune রোগের উপসর্গ, সংক্রমণ, ব্যবহৃত ওষুধ এবং আগের ANA ফল জানান। সম্ভব হলে পরীক্ষাপদ্ধতি—যেমন HEp-2 IFA বা নির্দিষ্ট immunoassay—জেনে নিন।',
preparation_en='Fasting is usually unnecessary. Report autoimmune symptoms, infections, medicines, and previous ANA results. Where possible, note the assay method, such as HEp-2 indirect immunofluorescence or a specific immunoassay.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Systemic lupus erythematosus, Sjögren syndrome, systemic sclerosis ও অন্যান্য connective-tissue disease সন্দেহে উপসর্গভিত্তিক মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Low-titre ANA সুস্থ ব্যক্তির মধ্যেও দেখা যায়; positive ফল একা autoimmune disease নির্ণয় করে না। titre, staining pattern, specific antibody, উপসর্গ ও examination-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-ana';

UPDATE diagnostic_tests SET
description_bn='Anti-dsDNA পরীক্ষা রক্তে double-stranded DNA-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি systemic lupus erythematosus (SLE)-এর সঙ্গে বিশেষভাবে সম্পর্কিত।',
description_en='Detects antibodies against double-stranded DNA, an autoantibody particularly associated with systemic lupus erythematosus (SLE).',
preparation_bn='সাধারণত উপবাস লাগে না। SLE-এর উপসর্গ, kidney involvement, আগের ANA ও anti-dsDNA ফল এবং ব্যবহৃত immunosuppressive ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report SLE symptoms, possible kidney involvement, previous ANA and anti-dsDNA results, and immunosuppressive medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='SLE নির্ণয়ের সহায়ক হিসেবে এবং পরিচিত SLE-তে, বিশেষত lupus nephritis-এর ঝুঁকি বা disease activity পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='Anti-dsDNA positive SLE-এর পক্ষে যায়, তবে assay-ভেদে specificity ও sensitivity আলাদা। Negative ফল SLE বাদ দেয় না; complement C3/C4, urinalysis, kidney function ও clinical findings-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-dsdna';

UPDATE diagnostic_tests SET
description_bn='Anti-CCP পরীক্ষা রক্তে cyclic citrullinated peptide-এর বিরুদ্ধে antibody শনাক্ত করে। এটি rheumatoid arthritis-এর সঙ্গে উচ্চ specificity-তে সম্পর্কিত হতে পারে।',
description_en='Detects antibodies to cyclic citrullinated peptides, which are relatively specific markers associated with rheumatoid arthritis.',
preparation_bn='সাধারণত উপবাস লাগে না। জয়েন্ট ফুলে যাওয়া, সকালের stiffness, উপসর্গের সময়কাল, rheumatoid factor এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report joint swelling, morning stiffness, symptom duration, rheumatoid factor results, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Rheumatoid arthritis সন্দেহে diagnosis সমর্থন, বিশেষত প্রাথমিক রোগে, এবং inflammatory arthritis-এর differential assessment-এ ব্যবহৃত হয়।',
result_context_bn='Anti-CCP positive rheumatoid arthritis-এর সম্ভাবনা বাড়ায়, কিন্তু একা রোগ নির্ণয় করে না। Negative ফলেও rheumatoid arthritis থাকতে পারে; joint examination, rheumatoid factor ও inflammatory markers-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-ccp';

UPDATE diagnostic_tests SET
description_bn='Complement C3 ও C4 পরীক্ষা রক্তে complement system-এর দুটি protein-এর মাত্রা মাপে। রোগপ্রতিরোধ ব্যবস্থার সক্রিয়তায় এদের মাত্রা কমতে বা কিছু প্রদাহজনিত অবস্থায় বদলাতে পারে।',
description_en='Measures circulating complement proteins C3 and C4. Their levels may fall through immune-complex consumption or change in selected inflammatory conditions.',
preparation_bn='সাধারণত উপবাস লাগে না। autoimmune রোগ, সাম্প্রতিক সংক্রমণ, কিডনির সমস্যা এবং immunosuppressive চিকিৎসার তথ্য জানান। আগের C3/C4 ফল থাকলে সঙ্গে রাখুন।',
preparation_en='Fasting is usually unnecessary. Report autoimmune disease, recent infection, kidney problems, and immunosuppressive treatment. Provide previous C3/C4 results if available.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='SLE ও immune-complex disease, glomerulonephritis এবং নির্বাচিত complement deficiency বা inflammatory condition-এর মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='C3 বা C4 কমা complement consumption-এর ইঙ্গিত দিতে পারে, কিন্তু একাধিক রোগে দেখা যায়। স্বাভাবিক ফল autoimmune disease বাদ দেয় না; urinalysis, kidney function ও clinical findings-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-c3c4';

UPDATE diagnostic_tests SET
description_bn='ANCA পরীক্ষা neutrophil-এর কিছু উপাদানের বিরুদ্ধে তৈরি antineutrophil cytoplasmic antibody শনাক্ত করে। এটি বিশেষত কিছু small-vessel vasculitis-এর মূল্যায়নে ব্যবহৃত হয়।',
description_en='Detects antineutrophil cytoplasmic antibodies directed against components of neutrophils and is used in the evaluation of selected small-vessel vasculitides.',
preparation_bn='সাধারণত উপবাস লাগে না। কিডনি, ফুসফুস, নাক-সাইনাস বা স্নায়ুর উপসর্গ, সংক্রমণ এবং ব্যবহৃত ওষুধের তথ্য জানান। পরীক্ষাটি IFA pattern ও MPO/PR3 antigen-specific assay—দুই ধাপে হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report kidney, lung, sinus, or nerve symptoms, infections, and medicines. Testing may include an immunofluorescence pattern and MPO/PR3 antigen-specific assays.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Granulomatosis with polyangiitis, microscopic polyangiitis ও eosinophilic granulomatosis with polyangiitis-এর মতো vasculitis সন্দেহে অন্যান্য clinical evidence-এর সঙ্গে ব্যবহৃত হয়।',
result_context_bn='ANCA positive অন্য রোগ বা সংক্রমণেও হতে পারে এবং vasculitis নিশ্চিত করে না। Negative ফলও রোগ বাদ দেয় না; MPO/PR3, urine, kidney function, imaging ও কখনও biopsy প্রয়োজন হয়।'
WHERE id='test-batch2-anca';

UPDATE diagnostic_tests SET
description_bn='Anti-TPO পরীক্ষা রক্তে thyroid peroxidase enzyme-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এই antibody autoimmune thyroid disease-এ, বিশেষত Hashimoto thyroiditis-এ, প্রায়ই পাওয়া যায়।',
description_en='Detects antibodies to thyroid peroxidase, an enzyme involved in thyroid hormone synthesis; these antibodies are common in autoimmune thyroid disease, particularly Hashimoto thyroiditis.',
preparation_bn='সাধারণত উপবাস লাগে না। thyroid medicine, pregnancy, thyroid surgery এবং আগের TSH বা thyroid antibody ফলের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report thyroid medicines, pregnancy, thyroid surgery, and previous TSH or thyroid antibody results.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Hypothyroidism বা goitre-এর সম্ভাব্য autoimmune কারণ মূল্যায়নে এবং নির্বাচিত ক্ষেত্রে thyroid dysfunction-এর ঝুঁকি বোঝার জন্য ব্যবহৃত হয়।',
result_context_bn='Anti-TPO positive হলেও thyroid hormone স্বাভাবিক থাকতে পারে; antibody level দিয়ে একা thyroid function বা রোগের তীব্রতা নির্ধারণ করা যায় না। TSH, free T4 ও clinical context গুরুত্বপূর্ণ।'
WHERE id='test-batch2-antitpo';

UPDATE diagnostic_tests SET
description_bn='Anti-thyroglobulin পরীক্ষা রক্তে thyroglobulin protein-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি কিছু autoimmune thyroid disease-এ পাওয়া যায় এবং thyroglobulin tumour-marker পরীক্ষার ব্যাখ্যায়ও প্রভাব ফেলতে পারে।',
description_en='Detects antibodies to thyroglobulin. These may occur in autoimmune thyroid disease and can interfere with interpretation of serum thyroglobulin tumour-marker measurements.',
preparation_bn='সাধারণত উপবাস লাগে না। thyroid surgery বা radioiodine treatment, thyroid cancer follow-up, thyroid medicine এবং আগের antibody ফলের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report thyroid surgery or radioiodine treatment, thyroid cancer follow-up, thyroid medicines, and previous antibody results.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Autoimmune thyroid disease-এর মূল্যায়নে এবং differentiated thyroid cancer follow-up-এ thyroglobulin ফল ব্যাখ্যার সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='Anti-thyroglobulin antibody থাকলে thyroglobulin assay-তে interference হয়ে ফল মিথ্যা কম বা অনির্ভরযোগ্য হতে পারে। TSH, anti-TPO, thyroglobulin ও clinical history-এর সঙ্গে ব্যাখ্যা প্রয়োজন।'
WHERE id='test-batch2-antitg';

-- Staging-only diagnostic test content corrections: batch 9.
-- Immunoglobulin, protein studies and hematology tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Total IgE পরীক্ষা রক্তে immunoglobulin E-এর মোট মাত্রা মাপে। IgE allergy ও parasitic immune response-এ ভূমিকা রাখে, তবে মোট IgE কোনো নির্দিষ্ট allergen শনাক্ত করে না।',
description_en='Measures the total concentration of immunoglobulin E (IgE). IgE participates in allergic and parasitic immune responses, but total IgE does not identify a specific allergen.',
preparation_bn='সাধারণত উপবাস লাগে না। allergy-এর উপসর্গ, asthma, eczema, পরজীবী সংক্রমণের ঝুঁকি এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report allergy symptoms, asthma, eczema, parasite exposure risk, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='নির্বাচিত ক্ষেত্রে allergic disease বা parasitic infection-এর মূল্যায়নে সহায়ক হিসেবে ব্যবহৃত হয়; নির্দিষ্ট allergy শনাক্তে allergen-specific IgE বা skin testing প্রয়োজন হতে পারে।',
result_context_bn='Total IgE allergy ছাড়াও parasitic infection, কিছু immune disorder এবং অন্যান্য অবস্থায় বাড়তে পারে; স্বাভাবিক মাত্রাতেও allergy থাকতে পারে। ফল উপসর্গ ও নির্দিষ্ট allergen testing-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-ige';

UPDATE diagnostic_tests SET
description_bn='Serum IgG পরীক্ষা রক্তে immunoglobulin G-এর মাত্রা মাপে। IgG হলো প্রধান circulating antibody, যা দীর্ঘমেয়াদি রোগপ্রতিরোধে গুরুত্বপূর্ণ।',
description_en='Measures serum immunoglobulin G, the major circulating antibody class involved in long-term immune protection.',
preparation_bn='সাধারণত উপবাস লাগে না। বারবার সংক্রমণ, autoimmune বা liver disease, protein loss এবং immunosuppressive ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report recurrent infections, autoimmune or liver disease, protein loss, and immunosuppressive medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Hypogammaglobulinemia বা antibody deficiency, recurrent infection, selected immune disorders এবং কিছু chronic inflammatory condition-এর মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='কম IgG primary বা secondary immunodeficiency কিংবা protein loss-এ হতে পারে; বেশি IgG chronic infection, inflammation বা monoclonal gammopathy-তে দেখা যায়। IgA, IgM, electrophoresis ও clinical findings-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-igg';

UPDATE diagnostic_tests SET
description_bn='Serum protein electrophoresis (SPEP) রক্তের serum protein-কে বিভিন্ন fraction-এ আলাদা করে। এতে albumin ও globulin pattern এবং monoclonal protein বা M-protein-এর সম্ভাব্য উপস্থিতি দেখা যায়।',
description_en='Separates serum proteins into fractions, displaying albumin and globulin patterns and helping detect a possible monoclonal protein (M-protein).',
preparation_bn='সাধারণত উপবাস লাগে না। monoclonal gammopathy, myeloma, kidney disease, liver disease, সংক্রমণ এবং আগের electrophoresis বা immunofixation ফল জানান।',
preparation_en='Fasting is usually unnecessary. Report monoclonal gammopathy, myeloma, kidney or liver disease, infection, and previous electrophoresis or immunofixation results.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum; plasma সাধারণত SPEP-এর বিকল্প নয়',
clinical_purpose_bn='Multiple myeloma ও অন্যান্য monoclonal gammopathy সন্দেহে, এবং নির্বাচিত chronic inflammatory, liver বা protein-loss অবস্থার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='M-spike থাকলেই malignancy নিশ্চিত নয়; MGUS-সহ বিভিন্ন অবস্থা হতে পারে। Immunofixation, serum free light chain, urine studies, blood count, calcium, kidney function ও clinical assessment প্রয়োজন হতে পারে।'
WHERE id='test-batch2-spep';

UPDATE diagnostic_tests SET
description_bn='G6PD পরীক্ষা লোহিত রক্তকণিকার glucose-6-phosphate dehydrogenase enzyme-এর কার্যক্ষমতা মাপে। এই enzyme কম থাকলে কিছু ওষুধ, সংক্রমণ বা fava bean-এর পর লোহিত রক্তকণিকা ভেঙে যেতে পারে।',
description_en='Measures glucose-6-phosphate dehydrogenase activity in red blood cells. Deficiency can predispose to haemolysis after certain medicines, infections, or fava bean exposure.',
preparation_bn='সাধারণত উপবাস লাগে না। সাম্প্রতিক haemolysis বা blood transfusion-এর তথ্য জানান; haemolytic episode-এর সময় বা ঠিক পরে ফল স্বাভাবিক দেখাতে পারে। চিকিৎসক প্রয়োজনে সুস্থ হওয়ার পর পুনরায় পরীক্ষা করতে পারেন।',
preparation_en='Fasting is usually unnecessary. Report recent haemolysis or blood transfusion; testing during or soon after an episode may appear falsely normal. Repeat testing after recovery may be advised.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood',
clinical_purpose_bn='G6PD deficiency শনাক্ত, haemolytic anaemia-এর কারণ অনুসন্ধান এবং ঝুঁকিপূর্ণ ওষুধ দেওয়ার আগে নির্বাচিত রোগীর enzyme status মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Reticulocyte বেশি থাকলে, acute haemolysis-এর সময় বা transfusion-এর পর G6PD activity মিথ্যা স্বাভাবিক হতে পারে। বয়স, sex ও assay-specific reference range অনুযায়ী ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-g6pd';

UPDATE diagnostic_tests SET
description_bn='Sickling test রক্তের লোহিত কণিকায় sickle-shaped পরিবর্তন আছে কি না নির্দিষ্ট laboratory condition-এ পরীক্ষা করে। এটি sickling haemoglobin-এর উপস্থিতির screening test, definitive genotype test নয়।',
description_en='Screens for sickling of red blood cells under specified laboratory conditions. It is a screening test for sickling haemoglobin, not a definitive genotype test.',
preparation_bn='সাধারণত উপবাস লাগে না। আগে blood transfusion, hydroxyurea বা sickle-cell disease-এর চিকিৎসার ইতিহাস জানান। screening positive হলে haemoglobin electrophoresis বা HPLC-এর মতো confirmatory test প্রয়োজন।',
preparation_en='Fasting is usually unnecessary. Report previous blood transfusion, hydroxyurea, or treatment for sickle-cell disease. A positive screen requires confirmation with haemoglobin electrophoresis, HPLC, or another definitive method.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood',
clinical_purpose_bn='Sickle haemoglobin-এর সম্ভাব্য উপস্থিতি প্রাথমিকভাবে শনাক্তে ব্যবহৃত হয়; confirmatory haemoglobin analysis-এর বিকল্প নয়।',
result_context_bn='Positive sickling test sickle cell trait ও disease-এর পার্থক্য করে না। Newborn screening, recent transfusion ও কিছু haemoglobin variant ফলকে প্রভাবিত করতে পারে; definitive haemoglobin analysis প্রয়োজন।'
WHERE id='test-batch2-sickling';

UPDATE diagnostic_tests SET
description_bn='RBC osmotic fragility test লোহিত রক্তকণিকা কম ঘনত্বের saline solution-এ কত সহজে ভেঙে যায় তা মাপে। এটি red-cell membrane-এর স্থিতিশীলতা সম্পর্কে ধারণা দেয়।',
description_en='Assesses how readily red blood cells haemolyse in progressively hypotonic saline solutions, providing information about red-cell membrane stability.',
preparation_bn='সাধারণত উপবাস লাগে না। সাম্প্রতিক blood transfusion, haemolysis, splenectomy এবং পারিবারিক রক্তরোগের ইতিহাস জানান। নমুনা সংগ্রহ ও পরীক্ষার সময়সীমা পরীক্ষাগারের নির্দিষ্ট নিয়মে মানতে হয়।',
preparation_en='Fasting is usually unnecessary. Report recent blood transfusion, haemolysis, splenectomy, and family history of blood disorders. Specimen timing and handling must follow the laboratory protocol.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত তাজা EDTA বা পরীক্ষাগার-নির্দিষ্ট anticoagulated whole blood',
clinical_purpose_bn='Hereditary spherocytosis সন্দেহে red-cell membrane fragility মূল্যায়নে সহায়ক হিসেবে ব্যবহৃত হয়; EMA binding test বা অন্যান্য membrane study বিকল্প/অতিরিক্ত পরীক্ষা হতে পারে।',
result_context_bn='Increased fragility hereditary spherocytosis ছাড়াও অন্য অবস্থায় দেখা যায়; iron deficiency বা thalassaemia-তে fragility কমতে পারে। CBC, blood film, reticulocyte count ও confirmatory testing-এর সঙ্গে ফল ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-osmfrag';

UPDATE diagnostic_tests SET
description_bn='Bleeding time ও clotting time হলো পুরোনো screening পদ্ধতি, যা যথাক্রমে প্রাথমিক platelet-related haemostasis এবং clot formation-এর সময় সম্পর্কে সীমিত ধারণা দেয়।',
description_en='Bleeding time and clotting time are older screening procedures that provide limited information about primary platelet-related haemostasis and clot formation time, respectively.',
preparation_bn='পরীক্ষার আগে aspirin, NSAID, anticoagulant, antiplatelet ও supplement ব্যবহারের তথ্য জানান। চিকিৎসকের নির্দেশ ছাড়া কোনো ওষুধ বন্ধ করবেন না। আধুনিক মূল্যায়নে CBC/platelet count, PT/INR, aPTT ও নির্দিষ্ট assay অধিক উপযোগী হতে পারে।',
preparation_en='Report aspirin, NSAIDs, anticoagulants, antiplatelet agents, and supplements. Do not stop medicines without medical advice. Modern assessment may rely more on CBC/platelet count, PT/INR, aPTT, and specific assays.',
sample_type_bn='Bleeding time-এর জন্য ত্বকে নিয়ন্ত্রিত ক্ষুদ্র puncture; clotting time-এর জন্য পরীক্ষাপদ্ধতি অনুযায়ী capillary বা venous whole blood',
clinical_purpose_bn='রক্তপাতজনিত সমস্যার প্রাথমিক অনুসন্ধানে ঐতিহাসিকভাবে ব্যবহৃত হলেও বর্তমানে routine screening-এর জন্য এই পরীক্ষাগুলোর সীমাবদ্ধতা রয়েছে।',
result_context_bn='Bleeding time ও clotting time-এর ফল পদ্ধতি ও operator-নির্ভর এবং অনেক bleeding disorder বাদ দিতে পারে না। অস্বাভাবিক বা স্বাভাবিক ফলের ভিত্তিতে একা সিদ্ধান্ত নয়; আধুনিক coagulation test ও clinical history প্রয়োজন।'
WHERE id='test-batch2-btct';

UPDATE diagnostic_tests SET
description_bn='Factor VII assay রক্তে coagulation factor VII-এর কার্যক্ষমতা বা পরিমাণ মাপে। Factor VII extrinsic coagulation pathway-এর গুরুত্বপূর্ণ উপাদান।',
description_en='Measures the activity or concentration of coagulation factor VII, a key component of the extrinsic clotting pathway.',
preparation_bn='সাধারণত উপবাস লাগে না। warfarin বা অন্য anticoagulant, liver disease, vitamin K deficiency, bleeding history এবং সাম্প্রতিক transfusion-এর তথ্য জানান। চিকিৎসকের নির্দেশ ছাড়া anticoagulant বন্ধ করবেন না।',
preparation_en='Fasting is usually unnecessary. Report warfarin or other anticoagulants, liver disease, vitamin K deficiency, bleeding history, and recent transfusion. Do not stop anticoagulants without medical advice.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত sodium-citrate anticoagulated platelet-poor plasma',
clinical_purpose_bn='অস্বাভাবিক PT/INR বা bleeding tendency-এর কারণ অনুসন্ধানে congenital বা acquired factor VII deficiency মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Factor VII activity কম congenital deficiency, vitamin K deficiency, liver disease বা warfarin-এর কারণে হতে পারে। PT/INR, mixing study ও অন্যান্য factor assay-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-factorvii';

UPDATE diagnostic_tests SET
description_bn='Protein C activity পরীক্ষা রক্তে activated protein C pathway-এর anticoagulant protein C-এর কার্যক্ষমতা মাপে। Protein C স্বাভাবিকভাবে clotting নিয়ন্ত্রণে সাহায্য করে।',
description_en='Measures the functional activity of protein C, a natural anticoagulant that helps regulate blood clot formation.',
preparation_bn='Acute thrombosis বা অসুস্থতার সময় ফল সাময়িক কম হতে পারে। warfarin, direct oral anticoagulant, heparin, liver disease, vitamin K deficiency ও সাম্প্রতিক thrombosis-এর তথ্য জানান। চিকিৎসকের পরামর্শ ছাড়া anticoagulant বন্ধ করবেন না; পরীক্ষার উপযুক্ত সময় বিশেষজ্ঞ নির্ধারণ করেন।',
preparation_en='Levels may be transiently reduced during acute thrombosis or illness. Report warfarin, direct oral anticoagulants, heparin, liver disease, vitamin K deficiency, and recent thrombosis. Never stop anticoagulants without advice; a specialist determines appropriate testing timing.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত sodium-citrate anticoagulated platelet-poor plasma',
clinical_purpose_bn='বিশেষত অল্প বয়সে বা অস্বাভাবিক স্থানে venous thrombosis এবং পারিবারিক ইতিহাস থাকলে inherited বা acquired protein C deficiency মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='কম activity একা inherited deficiency প্রমাণ করে না; warfarin, liver disease, vitamin K deficiency ও acute thrombosis ফল কমাতে পারে। উপযুক্ত সময়ে পুনরায় পরীক্ষা এবং antigen level বা genetic evaluation লাগতে পারে।'
WHERE id='test-batch2-proteinc';
COMMIT;
