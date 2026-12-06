import { createClient } from "@libsql/client";
import { readFile } from "node:fs/promises";
import { basename } from "node:path";

const EXPECTED_HOST = "medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io";
const allowed = new Set([
  "paracetamol-curex-import.sql",
  "ibuprofen-curex-import.sql",
  "cetirizine-curex-import.sql",
  "metformin-curex-import.sql",
  "omeprazole-curex-import.sql",
  "esomeprazole-curex-import.sql"
]);
const filename = basename(process.argv[2] || "");
if (!allowed.has(filename)) throw new Error("Import SQL file is not in the approved discovery-import allowlist");
const url = process.env.TURSO_DATABASE_URL || "libsql://" + EXPECTED_HOST;
const token = process.env.TURSO_AUTH_TOKEN;
if (!token) throw new Error("TURSO_AUTH_TOKEN is required");
const parsed = new URL(url);
if (parsed.protocol !== "libsql:" || parsed.hostname !== EXPECTED_HOST || parsed.port || parsed.username || parsed.password || parsed.pathname || parsed.search || parsed.hash) {
  throw new Error("Refusing import against a non-pinned MediSondhan Production Turso endpoint");
}
const sql = await readFile(filename, "utf8");
if (!sql.trim() || sql.length > 4 * 1024 * 1024) throw new Error("Import SQL is empty or exceeds the safe size limit");
if (!/INSERT INTO medicine_brands/i.test(sql) || !/ON CONFLICT/i.test(sql)) throw new Error("Import SQL must contain idempotent medicine_brands upserts");
const executableSql = sql.replace(/--[^\r\n]*/g, "").replace(/\/\*[\s\S]*?\*\//g, "");
if (/\b(?:DROP|DELETE|ALTER|CREATE|ATTACH|DETACH|PRAGMA|VACUUM)\b/i.test(executableSql)) throw new Error("Destructive or schema-changing SQL is not allowed in the discovery-import path");
const db = createClient({ url, authToken: token });
try {
  console.log("Mirroring idempotent discovery import to pinned Turso: " + filename);
  try {
    await db.executeMultiple("BEGIN IMMEDIATE;\n" + sql + "\nCOMMIT;");
  } catch (error) {
    try { await db.execute("ROLLBACK"); } catch {}
    throw error;
  }
  console.log(JSON.stringify({ok:true,filename,sqlBytes:sql.length,mode:"idempotent-discovery-import-mirror"}));
} finally {
  await db.close();
}
