// Production deployment trigger: re-run validation after enabling workflow_dispatch.
import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import worker from "./index.js";
import { createD1Compat } from "./libsql-d1-adapter.js";

function journalBinding() {
  return {
    idFromName: () => "test-journal",
    get: () => ({
      async fetch(request) {
        const url = new URL(request.url);
        if (url.pathname === "/state") {
          return new Response(JSON.stringify({ ok: true, mode: "d1-primary", pendingD1: 0, pendingTurso: 0 }), { status: 200 });
        }
        return new Response(JSON.stringify({ ok: false, error: "Read-only test journal route not implemented" }), { status: 404 });
      }
    })
  };
}

test("verified-only detail endpoint returns whitelisted public doctor, facility and test fields", async () => {
  const client = createClient({ url: ":memory:" });
  const db = createD1Compat(client);
  try {
    await client.executeMultiple(`
      CREATE TABLE doctors(
        id TEXT PRIMARY KEY,name_bn TEXT,name_en TEXT,degrees_bn TEXT,degrees_en TEXT,
        designation TEXT,designation_en TEXT,designation_bn TEXT,institution TEXT,
        specialties_json TEXT,workplace_ids_json TEXT,chamber_locations_json TEXT,
        appointment_phone_public TEXT,profile_image TEXT,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT,created_by TEXT
      );
      CREATE TABLE facilities(
        id TEXT PRIMARY KEY,facility_type TEXT,name_bn TEXT,name_en TEXT,address_bn TEXT,address_en TEXT,
        area TEXT,city TEXT,district TEXT,upazila TEXT,phone_public_json TEXT,website TEXT,services_json TEXT,
        opening_hours_json TEXT,latitude REAL,longitude REAL,image_url TEXT,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT
      );
      CREATE TABLE diagnostic_tests(
        id TEXT PRIMARY KEY,name_bn TEXT,name_en TEXT,category_id TEXT,description_bn TEXT,description_en TEXT,
        preparation_bn TEXT,preparation_en TEXT,price_amount REAL,price_min_amount REAL,price_max_amount REAL,currency TEXT,price_source TEXT,
        price_checked_at TEXT,available_facility_ids_json TEXT,sample_type_bn TEXT,clinical_purpose_bn TEXT,
        result_context_bn TEXT,reference_range_bn TEXT,report_time_bn TEXT,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT
      );
      INSERT INTO doctors(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,appointment_phone_public,profile_image,last_verified_at,verification_status,source_refs_json,created_by) VALUES('doc-1','ডা. পরীক্ষা','Test Doctor','এমবিবিএস','MBBS','[]','[]','[]','01700000000',NULL,'2026-12-01','verified','secret-source','admin');
      INSERT INTO doctors(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,appointment_phone_public,profile_image,last_verified_at,verification_status,source_refs_json,created_by) VALUES('doc-pending','অযাচাইকৃত','Pending Doctor',NULL,NULL,'[]','[]','[]',NULL,NULL,NULL,'pending_review','[]','admin');
      INSERT INTO facilities VALUES('facility-1','hospital','পরীক্ষা হাসপাতাল','Test Hospital','চট্টগ্রাম','Chattogram','Panchlaish','Chattogram','Chattogram','Panchlaish','[]',NULL,'[]',NULL,NULL,NULL,NULL,'2026-12-01','verified','secret-source');
      INSERT INTO diagnostic_tests VALUES('test-1','রক্ত পরীক্ষা','Blood Test','blood','বিবরণ','Description','প্রস্তুতি','Preparation',500,NULL,NULL,'BDT','provider','2026-12-01','[]','রক্ত','নির্ণয়','context','range','same day','2026-12-01','verified','secret-source');
    `);

    const env = { MEDISONDHAN_DB: db, MEDISONDHAN_JOURNAL: journalBinding() };
    const doctor = await worker.fetch(new Request("https://api.test/health-platform/detail?type=doctor&id=doc-1"), env);
    assert.equal(doctor.status, 200);
    const doctorData = await doctor.json();
    assert.equal(doctorData.record.name_bn, "ডা. পরীক্ষা");
    assert.equal(doctorData.record.appointment_phone_public, "01700000000");
    assert.equal("verification_status" in doctorData.record, false);
    assert.equal("source_refs_json" in doctorData.record, false);
    assert.equal(doctor.headers.get("access-control-allow-origin"), "*");

    const pending = await worker.fetch(new Request("https://api.test/health-platform/detail?type=doctor&id=doc-pending"), env);
    assert.equal(pending.status, 404);

    const facility = await worker.fetch(new Request("https://api.test/health-platform/detail?type=facility&id=facility-1"), env);
    assert.equal(facility.status, 200);
    assert.equal((await facility.json()).record.address_en, "Chattogram");

    const diagnostic = await worker.fetch(new Request("https://api.test/health-platform/detail?type=diagnostic_test&id=test-1"), env);
    assert.equal(diagnostic.status, 200);
    assert.equal((await diagnostic.json()).record.sample_type_bn, "রক্ত");
  } finally { client.close(); }
});

test("medicine detail includes only verified brand products", async () => {
  const client = createClient({ url: ":memory:" });
  const db = createD1Compat(client);
  try {
    await client.executeMultiple(`
      CREATE TABLE medicines(
        id TEXT PRIMARY KEY,generic_name_bn TEXT,generic_name_en TEXT,dosage_form TEXT,strength TEXT,
        general_information_bn TEXT,general_information_en TEXT,warnings_bn TEXT,warnings_en TEXT,image_url TEXT,
        last_verified_at TEXT,verification_status TEXT
      );
      CREATE TABLE medicine_brands(
        id TEXT PRIMARY KEY,medicine_id TEXT,brand_name_bn TEXT,brand_name_en TEXT,
        manufacturer_name_bn TEXT,manufacturer_name_en TEXT,strength TEXT,dosage_form TEXT,
        registration_number TEXT,registry_match_status TEXT,price_amount REAL,currency TEXT,
        price_source TEXT,price_pack_size TEXT,price_pack_amount REAL,price_checked_at TEXT,
        minimum_age_years REAL,maximum_age_years REAL,age_limit_note_bn TEXT,pregnancy_category TEXT,
        pregnancy_note_bn TEXT,pregnancy_note_en TEXT,age_limit_note_en TEXT,
        mechanism_of_action_bn TEXT,mechanism_of_action_en TEXT,effectiveness_bn TEXT,effectiveness_en TEXT,
        approved_uses_bn TEXT,approved_uses_en TEXT,therapeutic_class_en TEXT,indications_bn TEXT,
        indications_en TEXT,adult_dose_bn TEXT,adult_dose_en TEXT,child_dose_bn TEXT,child_dose_en TEXT,
        side_effects_bn TEXT,side_effects_en TEXT,cautions_bn TEXT,cautions_en TEXT,warnings_en TEXT,
        contraindications_en TEXT,interactions_en TEXT,source_refs_json TEXT,last_verified_at TEXT,
        verification_status TEXT,clinical_guideline_id TEXT,image_url TEXT
      );
      ALTER TABLE medicine_brands ADD COLUMN product_details_json TEXT NOT NULL DEFAULT '{}';
      CREATE TABLE medicine_clinical_guidelines(
        id TEXT PRIMARY KEY,medicine_id TEXT,active_ingredients_json TEXT,strength TEXT,dosage_form TEXT,
        adult_dose_en TEXT,child_dose_en TEXT,pregnancy_category TEXT,pregnancy_note_en TEXT,
        mechanism_of_action_en TEXT,effectiveness_en TEXT,approved_uses_en TEXT,therapeutic_class_en TEXT,
        indications_en TEXT,side_effects_en TEXT,cautions_en TEXT,warnings_en TEXT,
        contraindications_en TEXT,interactions_en TEXT,guideline_status TEXT,last_verified_at TEXT,
        clinical_sections_json TEXT,pregnancy_guidelines_json TEXT,lactation_guidelines_json TEXT,
        section_review_json TEXT,evidence_quality TEXT,reviewer_id TEXT,reviewed_at TEXT,completion_checked_at TEXT
      );
      INSERT INTO medicines VALUES('para','প্যারাসিটামল','Paracetamol','tablet','500 mg','তথ্য','Info','সতর্কতা','Warnings',NULL,'2026-12-01','verified');
      INSERT INTO medicine_brands(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,strength,dosage_form,registration_number,registry_match_status,price_amount,currency,price_source,last_verified_at,verification_status,clinical_guideline_id)
      VALUES('brand-1','para','নাপা','Napa','বেক্সিমকো','Beximco','500 mg','tablet','DAR-1','not_checked',1.5,'BDT','source','2026-12-01','verified','guideline-para-500');
      UPDATE medicine_brands SET product_details_json='{"route_of_administration":{"value":"Oral"},"indications":{"value":"Indications text"},"mechanism_of_action":{"value":"Mechanism text"},"therapeutic_class":{"value":"Therapeutic class"},"adult_dosage":{"value":"Adult dosage"},"paediatric_dosage":{"value":"Paediatric dosage"},"side_effects":{"value":"Side effects"},"contraindications":{"value":"Contraindications"},"warnings_and_precautions":{"value":"Warnings"},"drug_interactions":{"value":"Interactions"},"pregnancy_and_breastfeeding":{"value":"Pregnancy and breastfeeding"},"storage_shelf_life":{"value":"Store below 25 C"},"overdose_management":{"value":"Overdose management"}}' WHERE id='brand-1';
      INSERT INTO medicine_brands(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,strength,dosage_form,registration_number,registry_match_status,price_amount,currency,price_source,last_verified_at,verification_status)
      VALUES('brand-pending','para','অন্য ব্র্যান্ড','Other Brand','কোম্পানি','Company','500 mg','tablet','DAR-2','not_checked',1.5,'BDT','source',NULL,'pending_review');
      INSERT INTO medicine_clinical_guidelines(
        id,medicine_id,active_ingredients_json,strength,dosage_form,adult_dose_en,child_dose_en,
        pregnancy_category,pregnancy_note_en,mechanism_of_action_en,effectiveness_en,approved_uses_en,
        therapeutic_class_en,indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
        interactions_en,guideline_status,last_verified_at,clinical_sections_json,pregnancy_guidelines_json,
        lactation_guidelines_json,section_review_json,evidence_quality,reviewer_id,reviewed_at,completion_checked_at
      ) VALUES(
        'guideline-para-500','para','[{"name":"Paracetamol","strength":"500 mg"}]','500 mg','Tablet',
        'Shared adult dose','Shared child dose','Not classified','Shared pregnancy note',
        'Shared mechanism','Shared effectiveness','Shared uses','Analgesic','Pain and fever',
        'Shared adverse effects','Shared cautions','Shared warnings','Shared contraindications',
        'Shared interactions','incomplete','2026-12-01',
        '{"identification_composition":{"status":"complete","content":"Paracetamol 500 mg tablet","source_ids":["src1"]}}',
        '{"trimester_1":{"status":"needs_review"},"trimester_2":{"status":"needs_review"},"trimester_3":{"status":"needs_review"}}',
        '{"human_milk_transfer":{"status":"unavailable","rationale":"No reliable product-specific data identified"}}',
        '{"identification_composition":"reviewed","pregnancy_guidelines":"needs_review"}',
        'moderate','clinical-reviewer','2026-12-06','2026-12-06'
      );
    `);
    const response = await worker.fetch(new Request("https://api.test/health-platform/detail?type=medicine&id=para"), { MEDISONDHAN_DB: db, MEDISONDHAN_JOURNAL: journalBinding() });
    assert.equal(response.status, 200);
    const data = await response.json();
    assert.equal(data.record.verified_brands.length, 1);
    assert.equal(data.record.verified_brands[0].brand_name_en, "Napa");
    assert.equal(data.record.verified_brands[0].route_en, "Oral");
    assert.equal(data.record.verified_brands[0].storage_en, "Store below 25 C");
    const brand=data.record.verified_brands[0];
    for(const [field,value] of [
      ["indications_en","Indications text"],
      ["mechanism_of_action_en","Mechanism text"],
      ["therapeutic_class_en","Therapeutic class"],
      ["side_effects_en","Side effects"],
      ["contraindications_en","Contraindications"],
      ["warnings_en","Warnings"],
      ["interactions_en","Interactions"],
      ["pregnancy_note_en","Pregnancy and breastfeeding"],
      ["overdose_management_en","Overdose management"]
    ]) assert.equal(brand[field],value,field+" should be hydrated from product_details_json");
    assert.match(brand.adult_dose_en,/CONVENTIONAL 500 mg TABLET/);
    assert.match(brand.child_dose_en,/SYRUP \/ ORAL SUSPENSION/);
    assert.equal("clinical_guideline" in brand, false, "internal guideline payload must not be serialized in public brand details");
    assert.equal("clinical_guideline_id" in brand, false, "internal guideline ID must not be serialized");
  } finally { client.close(); }
});

test("detail endpoint validates type and identifier", async () => {
  const client = createClient({ url: ":memory:" });
  const env = { MEDISONDHAN_DB: createD1Compat(client), MEDISONDHAN_JOURNAL: journalBinding() };
  try {
    const invalidType = await worker.fetch(new Request("https://api.test/health-platform/detail?type=admin&id=x"), env);
    assert.equal(invalidType.status, 400);
    const prototypeType = await worker.fetch(new Request("https://api.test/health-platform/detail?type=__proto__&id=x"), env);
    assert.equal(prototypeType.status, 400);
    const invalidId = await worker.fetch(new Request("https://api.test/health-platform/detail?type=doctor&id="), env);
    assert.equal(invalidId.status, 400);
  } finally { client.close(); }
});
