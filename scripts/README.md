# MediSondhan (মেডিসন্ধান) — ডেটা ভ্যালিডেশন ও অটোমেশন গাইডলাইন

এই ডকুমেন্টেশনটি **MediSondhan** প্ল্যাটফর্মের ডেটাবেজ এবং সার্চ ইনডেক্সের মান ও কাঠামো (Schema Integrity) সুরক্ষিত রাখার জন্য তৈরি করা হয়েছে। নতুন কোনো ডেটা যুক্ত করার আগে বা এআই (যেমন: ChatGPT / Gemini)-কে দিয়ে JSON ফাইল তৈরি করানোর সময় এই নিয়মগুলো অনুসরণ করতে হবে।

---

## ১. ফোল্ডার কাঠামো (Repository Structure)

আপনার GitHub রিপোজিটরিতে স্ক্রিপ্ট এবং অটোমেশন ফাইলগুলো নিচের কাঠামো অনুযায়ী সংরক্ষিত থাকবে:

```text
├── .github/
│   └── workflows/
│       └── validate-all-medisondhan-json.yml  # সব ধরনের JSON ফাইল যাচাইয়ের ওয়ার্কফ্লো
├── scripts/
│   ├── validate_doctors.js             # চিকিৎসকদের প্রোফাইল ভ্যালিডেটর
│   ├── validate_medicines.js           # ওষুধের মনোগ্রাফ ও মূল্য ভ্যালিডেটর
│   ├── validate_facilities.js          # হাসপাতাল ও ডায়াগনস্টিক সেন্টার ভ্যালিডেটর
│   ├── validate_tests.js               # ডায়াগনস্টিক পরীক্ষার (Test) ভ্যালিডেটর
│   ├── validate_ambulances.js          # জরুরি অ্যাম্বুলেন্স সার্ভিস ভ্যালিডেটর
│   ├── validate_search_index.js        # মূল সার্চ ইনডেক্স ভ্যালিডেটর
│   └── README.md                       # এই নির্দেশিকা ফাইলটি
```

---

## ২. কোন ভ্যালিডেটর কী যাচাই করে?

| স্ক্রিপ্টের নাম | লক্ষ্যবস্তু ফাইল | মূল যাচাইকৃত বিষয়সমূহ |
| :--- | :--- | :--- |
| **`validate_doctors.js`** | `*doctor*.json` | ডুপ্লিকেট `doctor_id`, বাংলা ও ইংরেজি নাম (`name_bn`, `name_en`), `geography_id` (`geo-...`), এবং চেম্বারের তথ্য। |
| **`validate_medicines.js`** | `*medicine*.json` | `generic`, `brand`, `product` (শক্তি ও ধরন), ১৪টি মনোগ্রাফ সেকশন, `BDT` মূল্য এবং `warning`। |
| **`validate_facilities.js`** | `*hospital*.json`, `*diagnostic*.json` | `facility_type`, `phone_public_json`, `services_json` এবং `geography_node_id`। |
| **`validate_tests.js`** | `*test*.json` | পরীক্ষার নাম (`name_bn`, `name_en`), বিবরণ, প্রস্তুতি, নমুনা ও `price_amount`। |
| **`validate_ambulances.js`** | `*ambulance*.json` | `service_type: "ambulance"`, verified স্ট্যাটাসে ফোন নম্বর এবং `pending_review` সাপোর্ট। |
| **`validate_search_index.js`** | `*search*index*.json` | ডুপ্লিকেট `id` ও `entity_type + entity_id`, বাংলা/ইংরেজি/বাংলিশ অ্যালিয়াস (`aliases_*_json`), `normalized_tokens` ও `searchable_text`। |

---

## ৩. লোকাল কম্পিউটারে ম্যানুয়াল পরীক্ষা (CLI Commands)

GitHub-এ পুশ (Push) করার আগে নিজের কম্পিউটারে টার্মিনাল থেকে নিচের কমান্ডগুলো চালিয়ে ফাইল যাচাই করতে পারবেন:

```bash
# ডাক্তারদের ডেটা যাচাই
node scripts/validate_doctors.js path/to/doctors.json

# ওষুধের ডেটা যাচাই
node scripts/validate_medicines.js path/to/medicines.json

# হাসপাতাল ও ডায়াগনস্টিক সেন্টার যাচাই
node scripts/validate_facilities.js path/to/facilities.json

# ডায়াগনস্টিক টেস্ট যাচাই
node scripts/validate_tests.js path/to/tests.json

# অ্যাম্বুলেন্স সেবা যাচাই
node scripts/validate_ambulances.js path/to/ambulances.json

# সার্চ ইনডেক্স যাচাই
node scripts/validate_search_index.js path/to/search_index.json
```

---

## ৪. এআই (ChatGPT / Gemini) ব্যবহারের বাধ্যতামূলক নিয়ম

ভবিষ্যতে কোনো এআই টুলকে দিয়ে নতুন ডেটা তৈরি বা কোড পরিবর্তনের সময় নিচের নিয়মগুলো স্পষ্টভাবে উল্লেখ করবেন:

1. **কোনো তথ্য অনুমান না করা (Zero Hallucination):** কোনো ডাক্তারের বিএমডিসি নম্বর, চেম্বারের সময়সূচি বা ফোন নম্বর নিশ্চিত না হলে তা বানিয়ে না লিখে খালি (`""`) অথবা `null` রাখতে হবে।
2. **ইংরেজি ও বাংলিশ সার্চ সাপোর্ট:** প্রতিটি রেকর্ডে বাংলা নামের পাশাপাশি অবশ্যই ইংরেজি নাম (`name_en` / `display_en`) এবং সার্চ ইনডেক্সে `aliases_banglish_json` যুক্ত রাখতে হবে, যাতে ইংরেজি প্রিফিক্স বা বাংলিশে সার্চ করলে ফলাফল আসে।
3. **সঠিক লোকেশন আইডি:** এলাকাভিত্তিক ফিল্টার সচল রাখতে `geography_id` বা `geography_node_id` অবশ্যই `geo-` প্রিফিক্স দিয়ে শুরু হতে হবে (যেমন: `geo-dhk-area-dhanmondi`, `geo-ctg-area-panchlaish`)।
4. **ডুপ্লিকেট এড়ানো:** প্রতিটি রেকর্ডের `id` / `doctor_id` / `product_id` সম্পূর্ণ ইউনিক (অদ্বিতীয়) হতে হবে।

---

## ৫. স্বয়ংক্রিয় সুরক্ষা (GitHub Actions & Branch Protection)

* রিপোজিটরিতে কোনো `.json` ফাইল পরিবর্তন বা Pull Request করা হলে **`.github/workflows/validate-all-medisondhan-json.yml`** স্বয়ংক্রিয়ভাবে ছয়টি ভ্যালিডেটর চালাবে।
* `production/medisondhan` Branch-এর Ruleset-এ এই workflow-এর status check বাধ্যতামূলক করা হয়েছে। কোনো একটি ভ্যালিডেটর Error দিলে check ব্যর্থ হবে এবং Pull Request Merge আটকে যাবে।
* Production deployment workflow-তেও ডেটা যাচাইয়ের ধাপ রয়েছে; validation ব্যর্থ হলে deployment থামবে।
* শুধুমাত্র Warning থাকলে (যেমন: কোনো ঐচ্ছিক ফিল্ড খালি থাকলে) সংশ্লিষ্ট ভ্যালিডেটরের নিয়ম অনুযায়ী check সফল হতে পারে। Warning-গুলো পরবর্তীতে পর্যালোচনা করে পূরণ করা উত্তম।


---

## ৬. বাংলা/ইংরেজি নাম নরমালাইজ করে ডুপ্লিকেট শনাক্তকরণ

`validate_doctor_duplicates.py` নতুন/পরিবর্তিত ডাক্তার JSON ফাইলের BMDC নম্বর এবং বাংলা/ইংরেজি নাম পরীক্ষা করে। এটি:
- আগে BMDC নম্বর মিলিয়ে দেখে; এরপর নরমালাইজ করা ইংরেজি ও বাংলা নামের exact match পরীক্ষা করে।
- `Dr.`, `Prof.`, `অধ্যাপক`, `সহযোগী অধ্যাপক`, `সহকারী অধ্যাপক`, `ডা.` ইত্যাদি শুরুর উপাধি এবং punctuation/অতিরিক্ত space উপেক্ষা করে।
- একই incoming batch-এর ভেতরের ডুপ্লিকেটও ধরে।
- পুরোনো baseline JSON-এর ঐতিহাসিক collision-কে নতুন error হিসেবে দেখায় না; incoming record-এর সঙ্গে মিল পেলে CI ব্যর্থ করে।

চালানোর উদাহরণ:

```bash
python3 scripts/validate_doctor_duplicates.py --baseline existing_doctors.json --incoming new_doctors.json
```

বর্তমান MediSondhan schema-তে BMDC ফিল্ডের নাম `bmdc_registration`, chamber-এর ফিল্ড `name` ও `phone`। নতুন প্রস্তাবিত `bmdc_number`-ও checker গ্রহণ করে; তবে JSON upload-এর বিদ্যমান schema validator-এর সঙ্গে সামঞ্জস্য রাখতে production data-তে canonical field names ব্যবহার করতে হবে। Chamber-এর বিকল্প `chamber_name`/`serial_number` কেবল duplicate checker-এর জন্য গ্রহণযোগ্য, বিদ্যমান upload schema-র বিকল্প নয়।

**সতর্কতা:** নামের exact normalized match একটি duplicate candidate; একই নামের দুইজন আলাদা চিকিৎসকও থাকতে পারেন। তাই CI candidate দেখিয়ে merge আটকে দেবে—পরিচয় নিশ্চিত না করে দুই প্রোফাইল এক করা যাবে না। Transliteration/বানানভেদ বা নামের অদলবদল এই exact-match পদ্ধতিতে শতভাগ ধরা সম্ভব নয়। Production database-এর সম্পূর্ণ doctor inventory JSON baseline হিসেবে সরবরাহ না করা পর্যন্ত এই check শুধু repository-র baseline JSON ও incoming JSON তুলনা করে; সরাসরি Production DB scan করে না।
