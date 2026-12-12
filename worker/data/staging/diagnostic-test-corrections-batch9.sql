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
WHERE id='test-batch2-totalige';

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
WHERE id='test-batch2-osmoticfragility';

UPDATE diagnostic_tests SET
description_bn='Bleeding time ও clotting time হলো পুরোনো screening পদ্ধতি, যা যথাক্রমে প্রাথমিক platelet-related haemostasis এবং clot formation-এর সময় সম্পর্কে সীমিত ধারণা দেয়।',
description_en='Bleeding time and clotting time are older screening procedures that provide limited information about primary platelet-related haemostasis and clot formation time, respectively.',
preparation_bn='পরীক্ষার আগে aspirin, NSAID, anticoagulant, antiplatelet ও supplement ব্যবহারের তথ্য জানান। চিকিৎসকের নির্দেশ ছাড়া কোনো ওষুধ বন্ধ করবেন না। আধুনিক মূল্যায়নে CBC/platelet count, PT/INR, aPTT ও নির্দিষ্ট assay অধিক উপযোগী হতে পারে।',
preparation_en='Report aspirin, NSAIDs, anticoagulants, antiplatelet agents, and supplements. Do not stop medicines without medical advice. Modern assessment may rely more on CBC/platelet count, PT/INR, aPTT, and specific assays.',
sample_type_bn='Bleeding time-এর জন্য ত্বকে নিয়ন্ত্রিত ক্ষুদ্র puncture; clotting time-এর জন্য পরীক্ষাপদ্ধতি অনুযায়ী capillary বা venous whole blood',
clinical_purpose_bn='রক্তপাতজনিত সমস্যার প্রাথমিক অনুসন্ধানে ঐতিহাসিকভাবে ব্যবহৃত হলেও বর্তমানে routine screening-এর জন্য এই পরীক্ষাগুলোর সীমাবদ্ধতা রয়েছে।',
result_context_bn='Bleeding time ও clotting time-এর ফল পদ্ধতি ও operator-নির্ভর এবং অনেক bleeding disorder বাদ দিতে পারে না। অস্বাভাবিক বা স্বাভাবিক ফলের ভিত্তিতে একা সিদ্ধান্ত নয়; আধুনিক coagulation test ও clinical history প্রয়োজন।'
WHERE id='test-batch2-bleedingclotting';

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