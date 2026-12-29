// MediSondhan Diagnostic Test JSON Validator (Node.js)
// ব্যবহার: node scripts/validate_tests.js path/to/tests.json

const fs = require('fs');

const REQUIRED_FIELDS = [
  'id',
  'name_bn',
  'name_en',
  'category_id',
  'description_bn',
  'description_en',
  'preparation_bn',
  'preparation_en',
  'price_amount',
  'currency',
  'price_source',
  'price_checked_at',
  'available_facility_ids_json',
  'verification_status',
  'source_refs_json',
  'last_verified_at',
  'created_at',
  'updated_at',
  'created_by',
  'updated_by',
  'data_version',
  'sample_type_bn',
  'clinical_purpose_bn',
  'result_context_bn',
  'reference_range_bn',
  'report_time_bn'
];

const CRITICAL_NON_EMPTY = [
  'id',
  'name_bn',
  'name_en',
  'description_bn',
  'description_en'
];

function validateSingleTest(item, index, seenIds) {
  let errors = 0;
  let warnings = 0;
  const label = `[Index ${index} | ${item?.id || 'NO_ID'}]`;

  if (!item || typeof item !== 'object') {
    console.error(`❌ অবৈধ অবজেক্ট: ${label}`);
    return { errors: 1, warnings: 0 };
  }

  if (item.id) {
    if (seenIds.has(item.id)) {
      console.error(`❌ ডুপ্লিকেট id পাওয়া গেছে: ${label}`);
      errors++;
    }
    seenIds.add(item.id);
  }

  for (const field of REQUIRED_FIELDS) {
    if (!(field in item)) {
      console.error(`❌ ফিল্ড অনুপস্থিত (${field}): ${label}`);
      errors++;
    }
  }

  for (const field of CRITICAL_NON_EMPTY) {
    if (!item[field] || String(item[field]).trim() === '') {
      console.error(`❌ বাধ্যতামূলক ফিল্ড খালি (${field}): ${label}`);
      errors++;
    }
  }

  if (item.price_amount !== null && item.price_amount !== undefined && typeof item.price_amount !== 'number') {
    console.error(`❌ price_amount অবশ্যই সংখ্যা (Number) অথবা null হতে হবে: ${label}`);
    errors++;
  }

  if (item.currency !== undefined && item.currency !== null && item.currency !== '' && item.currency !== 'BDT') {
    console.warn(`⚠️ currency 'BDT' নয় (${item.currency}): ${label}`);
    warnings++;
  }

  for (const field of ['available_facility_ids_json', 'source_refs_json']) {
    if (!Array.isArray(item[field])) {
      console.error(`❌ ${field} অবশ্যই একটি Array [...] হতে হবে: ${label}`);
      errors++;
    }
  }

  if (Array.isArray(item.source_refs_json) && item.source_refs_json.length === 0) {
    console.warn(`⚠️ source_refs_json তালিকা খালি: ${label}`);
    warnings++;
  }

  if (item.data_version !== undefined && item.data_version !== null && typeof item.data_version !== 'number') {
    console.error(`❌ data_version অবশ্যই সংখ্যা (Number) হতে হবে: ${label}`);
    errors++;
  }

  return { errors, warnings };
}

function validateTestsFile(filePath) {
  let rawData;
  try {
    rawData = fs.readFileSync(filePath, 'utf8');
  } catch (err) {
    console.error(`❌ ফাইল পড়া যাচ্ছে না: ${err.message}`);
    process.exit(1);
  }

  let parsed;
  try {
    parsed = JSON.parse(rawData);
  } catch (err) {
    console.error(`❌ অবৈধ JSON ফরম্যাট: ${err.message}`);
    process.exit(1);
  }

  const items = Array.isArray(parsed) ? parsed : [parsed];
  const seenIds = new Set();
  let totalErrors = 0;
  let totalWarnings = 0;

  items.forEach((item, index) => {
    const result = validateSingleTest(item, index, seenIds);
    totalErrors += result.errors;
    totalWarnings += result.warnings;
  });

  console.log('\n--- Diagnostic Test JSON যাচাইকরণ সারাংশ ---');
  console.log(`মোট রেকর্ড: ${items.length}`);
  console.log(`ত্রুটি (Errors): ${totalErrors}`);
  console.log(`সতর্কতা (Warnings): ${totalWarnings}`);

  if (totalErrors === 0) {
    console.log('✅ Diagnostic Test JSON ফাইলটি বৈধ।');
  } else {
    console.log('❌ আপলোডের আগে উপরের ত্রুটিগুলো ঠিক করুন।');
    process.exit(1);
  }
}

const targetFile = process.argv[2];
if (!targetFile) {
  console.error('❌ ফাইলের পাথ দিন। উদাহরণ: node scripts/validate_tests.js tests.json');
  process.exit(1);
}
validateTestsFile(targetFile);
