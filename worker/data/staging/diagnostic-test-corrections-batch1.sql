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

COMMIT;
