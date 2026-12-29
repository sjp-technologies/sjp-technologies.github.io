// MediSondhan Search Index JSON Validator (Node.js)
// ব্যবহার: node scripts/validate_search_index.js path/to/search_index.json

const fs = require('fs');

const REQUIRED_FIELDS = [
  'id',
  'entity_type',
  'entity_id',
  'display_bn',
  'display_en',
  'aliases_bn_json',
  'aliases_en_json',
  'aliases_banglish_json',
  'normalized_tokens',
  'district',
  'area',
  'specialty_or_category',
  'searchable_text',
  'updated_at',
  'geography_node_id'
];

const CRITICAL_NON_EMPTY = [
  'entity_type',
  'entity_id',
  'display_bn',
  'display_en',
  'normalized_tokens',
  'searchable_text'
];

const VALID_ENTITY_TYPES = [
  'doctor',
  'medicine',
  'hospital',
  'diagnostic_center',
  'diagnostic_test',
  'ambulance',
  'article'
];

function validateSingleIndexEntry(item, index, seenIds, seenEntityKeys) {
  let errors = 0;
  let warnings = 0;
  const label = `[Index ${index} | id:${item?.id ?? 'NO_ID'} | ${item?.entity_type || 'NO_TYPE'}:${item?.entity_id || 'NO_ENTITY'}]`;

  if (!item || typeof item !== 'object') {
    console.error(`❌ অবৈধ অবজেক্ট: ${label}`);
    return { errors: 1, warnings: 0 };
  }

  for (const field of REQUIRED_FIELDS) {
    if (!(field in item)) {
      console.error(`❌ ফিল্ড অনুপস্থিত (${field}): ${label}`);
      errors++;
    }
  }

  if (item.id === null || item.id === undefined || item.id === '') {
    console.error(`❌ id খালি বা null হতে পারবে না: ${label}`);
    errors++;
  } else {
    if (seenIds.has(item.id)) {
      console.error(`❌ ডুপ্লিকেট ইনডেক্স id পাওয়া গেছে (${item.id}): ${label}`);
      errors++;
    }
    seenIds.add(item.id);
  }

  if (item.entity_type && item.entity_id) {
    const compositeKey = `${item.entity_type}::${item.entity_id}`;
    if (seenEntityKeys.has(compositeKey)) {
      console.error(`❌ ডুপ্লিকেট entity_type + entity_id (${compositeKey}): ${label}`);
      errors++;
    }
    seenEntityKeys.add(compositeKey);
  }

  for (const field of CRITICAL_NON_EMPTY) {
    if (!item[field] || String(item[field]).trim() === '') {
      console.error(`❌ বাধ্যতামূলক ফিল্ড খালি (${field}): ${label}`);
      errors++;
    }
  }

  if (item.entity_type && !VALID_ENTITY_TYPES.includes(item.entity_type)) {
    console.warn(`⚠️ অপরিচিত entity_type (${item.entity_type}): ${label}`);
    warnings++;
  }

  for (const aliasField of ['aliases_bn_json', 'aliases_en_json', 'aliases_banglish_json']) {
    if (!Array.isArray(item[aliasField])) {
      console.error(`❌ ${aliasField} অবশ্যই একটি Array [...] হতে হবে: ${label}`);
      errors++;
    } else if (item[aliasField].length === 0) {
      console.warn(`⚠️ ${aliasField} তালিকা খালি (সার্চ ফলাফলের মান বাড়াতে alias যুক্ত করুন): ${label}`);
      warnings++;
    }
  }

  if (item.geography_node_id !== null && item.geography_node_id !== '' && !String(item.geography_node_id).startsWith('geo-')) {
    console.error(`❌ ভুল geography_node_id ফরম্যাট (${item.geography_node_id}): ${label}`);
    errors++;
  }

  return { errors, warnings };
}

function validateSearchIndexFile(filePath) {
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
  const seenEntityKeys = new Set();
  let totalErrors = 0;
  let totalWarnings = 0;

  items.forEach((item, index) => {
    const res = validateSingleIndexEntry(item, index, seenIds, seenEntityKeys);
    totalErrors += res.errors;
    totalWarnings += res.warnings;
  });

  console.log('\n--- সার্চ ইনডেক্স (Search Index) যাচাইকরণ সারাংশ ---');
  console.log(`মোট ইনডেক্স রেকর্ড: ${items.length}`);
  console.log(`ত্রুটি (Errors): ${totalErrors}`);
  console.log(`সতর্কতা (Warnings): ${totalWarnings}`);

  if (totalErrors === 0) {
    console.log('✅ সার্চ ইনডেক্স ফাইলটি সম্পূর্ণ বৈধ ও আপলোডের জন্য প্রস্তুত!');
  } else {
    console.log('❌ আপলোডের আগে উপরের ত্রুটিগুলো ঠিক করুন।');
    process.exit(1);
  }
}

const targetFile = process.argv[2];
if (!targetFile) {
  console.error('❌ ফাইলের পাথ দিন। উদাহরণ: node scripts/validate_search_index.js search_index.json');
  process.exit(1);
}
validateSearchIndexFile(targetFile);
