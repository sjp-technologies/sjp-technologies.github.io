import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import worker from "./index.js";
import { createD1Compat } from "./libsql-d1-adapter.js";

test("verified-only detail endpoint returns whitelisted public doctor, facility and test fields", async () => {
  const client = createClient({ url: ":memory:" });
  const db = createD1Compat(client);
  try {
    await client.executeMultiple(`
      CREATE TABLE doctors(
        id TEXT PRIMARY KEY,name_bn TEXT,name_en TEXT,degrees_bn TEXT,degrees_en TEXT,
        specialties_json TEXT,workplace_ids_json TEXT,chamber_locations_json TEXT,
        appointment_phone_public TEXT,profile_image TEXT,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT,created_by TEXT
      );
      CREATE TABLE facilities(
        id TEXT PRIMARY KEY,facility_type TEXT,name_bn TEXT,name_en TEXT,address_bn TEXT,address_en TEXT,
        area TEXT,city TEXT,district TEXT,phone_public_json TEXT,website TEXT,services_json TEXT,
        opening_hours_json TEXT,latitude REAL,longitude REAL,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT
      );
      CREATE TABLE diagnostic_tests(
        id TEXT PRIMARY KEY,name_bn TEXT,name_en TEXT,category_id TEXT,description_bn TEXT,description_en TEXT,
        preparation_bn TEXT,preparation_en TEXT,price_amount REAL,currency TEXT,price_source TEXT,
        price_checked_at TEXT,available_facility_ids_json TEXT,sample_type_bn TEXT,clinical_purpose_bn TEXT,
        result_context_bn TEXT,reference_range_bn TEXT,report_time_bn TEXT,last_verified_at TEXT,
        verification_status TEXT,source_refs_json TEXT
      );
      INSERT INTO doctors VALUES('doc-1','ডা. পরীক্ষা','Test Doctor','এমবিবিএস','MBBS','[]','[]','[]','01700000000',NULL,'2026-12-01','verified','secret-source','admin');
      INSERT INTO doctors VALUES('doc-pending','অযাচাইকৃত','Pending Doctor',NULL,NULL,'[]','[]','[]',NULL,NULL,NULL,'pending_review','[]','admin');
      INSERT INTO facilities VALUES('facility-1','hospital','পরীক্ষা হাসপাতাল','Test Hospital','চট্টগ্রাম','Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]',NULL,NULL,NULL,'2026-12-01','verified','secret-source');
      INSERT INTO diagnostic_tests VALUES('test-1','রক্ত পরীক্ষা','Blood Test','blood','বিবরণ','Description','প্রস্তুতি','Preparation',500,'BDT','provider','2026-12-01','[]','রক্ত','নির্ণয়','context','range','same day','2026-12-01','verified','secret-source');
    `);

    const env = { MEDISONDHAN_DB: db };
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
        general_information_bn TEXT,general_information_en TEXT,warnings_bn TEXT,warnings_en TEXT,
        last_verified_at TEXT,verification_status TEXT
      );
      CREATE TABLE medicine_brands(
        id TEXT PRIMARY KEY,medicine_id TEXT,brand_name_bn TEXT,brand_name_en TEXT,
        manufacturer_name_bn TEXT,manufacturer_name_en TEXT,strength TEXT,dosage_form TEXT,
        registration_number TEXT,price_amount REAL,currency TEXT,price_source TEXT,last_verified_at TEXT,
        verification_status TEXT
      );
      INSERT INTO medicines VALUES('para','প্যারাসিটামল','Paracetamol','tablet','500 mg','তথ্য','Info','সতর্কতা','Warnings','2026-12-01','verified');
      INSERT INTO medicine_brands VALUES('brand-1','para','নাপা','Napa','বেক্সিমকো','Beximco','500 mg','tablet','DGDA-1',1.5,'BDT','source','2026-12-01','verified');
      INSERT INTO medicine_brands VALUES('brand-pending','para','অন্য ব্র্যান্ড','Other Brand','কোম্পানি','Company','500 mg','tablet','DGDA-2',1.5,'BDT','source',NULL,'pending_review');
    `);
    const response = await worker.fetch(new Request("https://api.test/health-platform/detail?type=medicine&id=para"), { MEDISONDHAN_DB: db });
    assert.equal(response.status, 200);
    const data = await response.json();
    assert.equal(data.record.verified_brands.length, 1);
    assert.equal(data.record.verified_brands[0].brand_name_en, "Napa");
  } finally { client.close(); }
});

test("detail endpoint validates type and identifier", async () => {
  const client = createClient({ url: ":memory:" });
  const env = { MEDISONDHAN_DB: createD1Compat(client) };
  try {
    const invalidType = await worker.fetch(new Request("https://api.test/health-platform/detail?type=admin&id=x"), env);
    assert.equal(invalidType.status, 400);
    const prototypeType = await worker.fetch(new Request("https://api.test/health-platform/detail?type=__proto__&id=x"), env);
    assert.equal(prototypeType.status, 400);
    const invalidId = await worker.fetch(new Request("https://api.test/health-platform/detail?type=doctor&id="), env);
    assert.equal(invalidId.status, 400);
  } finally { client.close(); }
});
