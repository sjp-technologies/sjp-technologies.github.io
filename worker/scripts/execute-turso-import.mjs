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
  "esomeprazole-curex-import.sql",
  "cefuroxime-curex-import.sql",
  "linezolid-oushodh-import.sql",
  "atorvastatin-medex-import.sql"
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
// Split only on semicolons outside SQL string literals; source text may contain semicolons.
function splitSqlStatements(input) {
  const out = []; let start = 0; let inString = false;
  for (let i = 0; i < input.length; i++) {
    if (input[i] === "'") {
      if (inString && input[i + 1] === "'") { i++; continue; }
      inString = !inString;
    } else if (input[i] === ";" && !inString) {
      const statement = input.slice(start, i).trim();
      if (statement) out.push(statement);
      start = i + 1;
    }
  }
  const tail = input.slice(start).trim(); if (tail) out.push(tail);
  if (inString) throw new Error("Discovery SQL contains an unterminated string literal");
  return out;
}
const statements = splitSqlStatements(executableSql);
const isBrandUpsert = statement =>
  /^INSERT\s+INTO\s+medicine_brands\s*\(/i.test(statement) &&
  /ON\s+CONFLICT\s*\(\s*id\s*\)\s*DO\s+UPDATE/i.test(statement);
const isCefuroximeVerification = statement =>
  /^UPDATE\s+medicines\s+SET\s+verification_status\s*=\s*'verified'\s*,/i.test(statement) &&
  /WHERE\s+id\s*=\s*'gen-cefuroxime'\s*$/i.test(statement);
const isLinezolidImport = filename === "linezolid-oushodh-import.sql";
const isAtorvastatinImport = filename === "atorvastatin-medex-import.sql";
const isAtorvastatinGenericUpdate = statement =>
  isAtorvastatinImport &&
  /^UPDATE\\s+medicines\\s+SET\\s+verification_status\\s*=\\s*'verified'/i.test(statement) &&
  /WHERE\\s+id\\s*=\\s*'gen-atorvastatin'\\s*$/i.test(statement);
const isAtorvastatinSearchIndex = statement =>
  isAtorvastatinImport &&
  /^INSERT\\s+INTO\\s+search_index\\s*\\(/i.test(statement) &&
  /ON\\s+CONFLICT\\s*\\(\\s*entity_type\\s*,\\s*entity_id\\s*\\)\\s*DO\\s+UPDATE/i.test(statement);
const isAtorvastatinAudit = statement =>
  isAtorvastatinImport &&
  /^INSERT\\s+INTO\\s+audit_logs\\s*\\(/i.test(statement) &&
  /publish_atorvastatin_medex_catalogue/i.test(statement) &&
  /'gen-atorvastatin'/i.test(statement);
const isLinezolidGenericInsert = statement =>
  isLinezolidImport &&
  /^INSERT\s+OR\s+IGNORE\s+INTO\s+medicines\s*\(/i.test(statement) &&
  /VALUES\s*\(\s*'gen-linezolid'\s*,/i.test(statement);
const isLinezolidAudit = statement =>
  isLinezolidImport &&
  /^INSERT\s+INTO\s+audit_logs\s*\(/i.test(statement) &&
  /publish_linezolid_85_product_catalogue/i.test(statement) &&
  /'gen-linezolid'/i.test(statement);
const isLinezolidDuplicateCleanup = statement =>
  isLinezolidImport &&
  /^DELETE FROM medicine_brands WHERE medicine_id='gen-linezolid' AND id LIKE 'linz-%' AND id NOT IN \([^)]+\)$/i.test(statement);
const invalid = statements.find(statement =>
  !isBrandUpsert(statement) && !isCefuroximeVerification(statement) &&
  !isLinezolidGenericInsert(statement) && !isLinezolidAudit(statement) &&
  !isLinezolidDuplicateCleanup(statement) && !isAtorvastatinGenericUpdate(statement) &&
  !isAtorvastatinSearchIndex(statement) && !isAtorvastatinAudit(statement));
if (!statements.length || invalid) {
  throw new Error("Discovery SQL rejected by allowlist. Invalid statement prefix: " + JSON.stringify((invalid || "").slice(0, 240)));
}
if (statements.some(statement => /^INSERT INTO medicine_brands/i.test(statement) && !/ON CONFLICT\s*\(id\)\s*DO UPDATE/i.test(statement))) {
  throw new Error("Every brand discovery insert must be idempotent");
}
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
