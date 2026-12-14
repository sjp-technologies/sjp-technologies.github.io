import { createClient } from "@libsql/client";
import { readFile, readdir } from "node:fs/promises";
import { resolve } from "node:path";

const EXPECTED_HOST = "medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io";
const APPLY = process.argv.includes("--apply");
const directory = resolve("migrations-production");
const url = process.env.TURSO_DATABASE_URL || "libsql://"+EXPECTED_HOST;
const token = process.env.TURSO_AUTH_TOKEN;

if (!token) throw new Error("TURSO_AUTH_TOKEN is required");
const parsed = new URL(url);
if (parsed.protocol !== "libsql:" || parsed.hostname !== EXPECTED_HOST || parsed.port || parsed.username || parsed.password || parsed.pathname || parsed.search || parsed.hash) {
  throw new Error("Refusing migration against a non-pinned MediSondhan Production Turso endpoint");
}
if (APPLY && process.env.MEDISONDHAN_TURSO_MIGRATION_APPROVED !== "yes") {
  throw new Error("Applying migrations requires MEDISONDHAN_TURSO_MIGRATION_APPROVED=yes");
}

const db = createClient({ url, authToken: token });
const quote = value => "'" + String(value).replaceAll("'", "''") + "'";
try {
  const files = (await readdir(directory)).filter(name => /^\d+_.+\.sql$/.test(name)).sort();
  if (!files.length) throw new Error("Production migration directory is empty");
  const objects = await db.execute("SELECT name,type FROM sqlite_master WHERE type='table'");
  const tables = new Set(objects.rows.filter(row => row.type === "table").map(row => String(row.name)));
  const requiredTables = ["d1_migrations","medicines","medicine_brands","facilities","doctors","diagnostic_tests","health_articles","audit_logs","search_index","geography_nodes","emergency_services"];
  const missingTables = requiredTables.filter(name => !tables.has(name));
  if (missingTables.length) throw new Error("Turso baseline is missing required tables: " + missingTables.join(", "));
  const ledgerColumns = await db.execute("PRAGMA table_info(d1_migrations)");
  if (!ledgerColumns.rows.some(row => row.name === "name")) throw new Error("Turso d1_migrations ledger has no name column");
  const ledgerResult = await db.execute("SELECT name FROM d1_migrations");
  const applied = new Set(ledgerResult.rows.map(row => String(row.name)));
  const pending = files.filter(name => !applied.has(name));
  const unknown = [...applied].filter(name => !files.includes(name));
  const preGuidelinePending = pending.filter(name => Number(name.slice(0,4)) < 93);
  if (preGuidelinePending.length) {
    throw new Error("Turso migration history is missing a pre-0093 production migration; refusing out-of-order replay: " + preGuidelinePending.join(", "));
  }
  if (pending.length && !applied.has("0092_publish_azin_500_and_hold_azimex_azilit.sql")) {
    throw new Error("Expected production baseline through migration 0092 is not present in Turso ledger");
  }
  if (pending.includes("0093_shared_clinical_guidelines.sql")) {
    const guidelineTable = tables.has("medicine_clinical_guidelines");
    const brandColumns = await db.execute("PRAGMA table_info(medicine_brands)");
    const hasGuidelineColumn = brandColumns.rows.some(row => row.name === "clinical_guideline_id");
    if (guidelineTable || hasGuidelineColumn) {
      throw new Error("0093 is not in ledger but its schema effects already exist; manual reconciliation required");
    }
  }
  const unsafe = [];
  for (const name of pending) {
    const sql = await readFile(resolve(directory, name), "utf8");
    // SQLite trigger bodies legitimately contain BEGIN ... END. Remove complete
    // CREATE TRIGGER statements before checking for transaction-control commands.
    const executableSql = sql
      .replace(/--[^\r\n]*/g, "")
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/CREATE\s+TRIGGER\b[\s\S]*?\bBEGIN\b[\s\S]*?\bEND\s*;/gi, "");
    if (/^\s*(?:BEGIN|COMMIT|ROLLBACK|PRAGMA|VACUUM|ATTACH|DETACH)\b/im.test(executableSql)) unsafe.push(name);
  }
  console.log(JSON.stringify({
    mode: APPLY ? "APPLY_MISSING_PRODUCTION_MIGRATIONS" : "AUDIT_ONLY",
    databaseHost: parsed.hostname,
    migrationFiles: files.length,
    alreadyApplied: applied.size,
    pending: pending.length,
    pendingFiles: pending,
    ignoredLegacyLedgerEntries: unknown,
    baseline: "all current production migrations before 0093 must already be present",
    noProductionD1Writes: true
  }, null, 2));
  if (!APPLY && pending.length) process.exitCode = 2;
  if (APPLY) {
  for (const name of pending) {
    const sql = await readFile(resolve(directory, name), "utf8");
    const transaction = "BEGIN IMMEDIATE;\n" + sql + "\nINSERT INTO d1_migrations(name) VALUES (" + quote(name) + ");\nCOMMIT;";
    console.log("Applying Turso migration: " + name);
    try {
      await db.executeMultiple(transaction);
    } catch (error) {
      try { await db.execute("ROLLBACK"); } catch {}
      throw new Error("Turso migration failed: " + name + ": " + String(error?.message || error));
    }
    const check = await db.execute({ sql:"SELECT name FROM d1_migrations WHERE name=?", args:[name] });
    if (!check.rows.length) throw new Error("Migration ledger confirmation failed after applying " + name);
  }
  const finalObjects = await db.execute("SELECT name,type FROM sqlite_master WHERE type='table'");
  const finalTables = new Set(finalObjects.rows.filter(row => row.type === "table").map(row => String(row.name)));
  const finalBrandColumns = await db.execute("PRAGMA table_info(medicine_brands)");
  const finalLedger = await db.execute("SELECT name FROM d1_migrations");
  const finalApplied = new Set(finalLedger.rows.map(row => String(row.name)));
  const remaining = files.filter(name => !finalApplied.has(name));
  if (remaining.length || !finalTables.has("medicine_clinical_guidelines") || !finalBrandColumns.rows.some(row => row.name === "clinical_guideline_id")) {
    throw new Error("Post-migration schema/ledger verification failed: " + JSON.stringify({remaining, guidelineTable:finalTables.has("medicine_clinical_guidelines"), guidelineColumn:finalBrandColumns.rows.some(row => row.name === "clinical_guideline_id")}));
  }
  const countRows = async table => Number((await db.execute("SELECT COUNT(*) AS n FROM " + table)).rows[0].n);
  const brandStatuses = await db.execute("SELECT verification_status,COUNT(*) AS n FROM medicine_brands GROUP BY verification_status ORDER BY verification_status");
  const azithromycinReview = await db.execute("SELECT brand_name_en,verification_status,registry_match_status FROM medicine_brands WHERE medicine_id='gen-azithromycin' AND brand_name_en IN ('Azimex','Azilit') AND strength='500 mg' AND dosage_form='Tablet' ORDER BY brand_name_en");
  console.log(JSON.stringify({
    ok:true,
    appliedThisRun:pending.length,
    productionMigrationCount:files.length,
    remaining:0,
    guidelineTable:true,
    guidelineColumn:true,
    finalInventory:{
      genericMedicines:await countRows("medicines"),
      brandProducts:await countRows("medicine_brands"),
      clinicalGuidelines:await countRows("medicine_clinical_guidelines"),
      diagnosticTests:await countRows("diagnostic_tests"),
      brandStatuses:brandStatuses.rows,
      azithromycinCandidates:azithromycinReview.rows
    }
  },null,2));
  }
} finally {
  await db.close();
}
