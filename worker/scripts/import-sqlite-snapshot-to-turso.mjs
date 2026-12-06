import { createHash } from "node:crypto";

/**
 * Copy a restored SQLite snapshot into an EMPTY Turso development database.
 * This script never creates, drops, or resets a remote database.
 */
function quoteIdentifier(value) {
  return '"' + String(value).replace(/"/g, '""') + '"';
}
function quoteLiteral(value) {
  return "'" + String(value).replace(/'/g, "''") + "'";
}
function resultRows(result) {
  return (result?.rows || []).map((row) => row);
}
async function scalar(client, sql, args = []) {
  const result = await client.execute({ sql, args });
  return result.rows?.[0]?.[0] ?? 0;
}

function canonicalValue(value) {
  if (typeof value === "bigint") return { type: "bigint", value: value.toString() };
  if (value instanceof Uint8Array) return { type: "blob", value: Array.from(value) };
  if (value instanceof ArrayBuffer) return { type: "blob", value: Array.from(new Uint8Array(value)) };
  if (value === null || value === undefined) return { type: "null" };
  if (typeof value === "number" && !Number.isFinite(value)) return { type: "number", value: String(value) };
  return { type: typeof value, value };
}

export async function tableChecksum(client, tableName, columns, { pageSize = 500 } = {}) {
  if (!Number.isInteger(pageSize) || pageSize < 1 || pageSize > 5000) {
    throw new RangeError("checksum pageSize must be between 1 and 5000");
  }
  if (!columns.length) return createHash("sha256").digest("hex");
  const selected = columns.map(quoteIdentifier).join(",");
  const orderBy = columns.map(quoteIdentifier).join(",");
  const table = quoteIdentifier(tableName);
  const hash = createHash("sha256");
  let offset = 0;
  while (true) {
    const result = await client.execute({
      sql: "SELECT " + selected + " FROM " + table + " ORDER BY " + orderBy + " LIMIT ? OFFSET ?",
      args: [pageSize, offset],
    });
    const rows = result.rows || [];
    for (const row of rows) {
      const encoded = JSON.stringify(columns.map((_, index) =>
        canonicalValue(Array.isArray(row) ? row[index] : row[columns[index]])
      ));
      // Length-prefix each row to avoid delimiter ambiguity; stream directly
      // into SHA-256 so large tables do not require retaining every row.
      const bytes = Buffer.from(encoded, "utf8");
      const length = Buffer.allocUnsafe(8);
      length.writeBigUInt64BE(BigInt(bytes.length));
      hash.update(length);
      hash.update(bytes);
    }
    offset += rows.length;
    if (rows.length < pageSize) break;
  }
  return hash.digest("hex");
}
async function executeBatched(tx, statements, chunkSize) {
  for (let offset = 0; offset < statements.length; offset += chunkSize) {
    await tx.batch(statements.slice(offset, offset + chunkSize));
  }
}

/**
 * Import all user tables and rows, then indexes/views/triggers.
 * Source and target are @libsql/client Client instances. Source may be local
 * file SQLite; target must be a disposable empty Turso development DB.
 */
export async function importSqliteSnapshot(source, target, { chunkSize = 100 } = {}) {
  if (!source || typeof source.execute !== "function" || !target || typeof target.execute !== "function") {
    throw new TypeError("Source and target libSQL clients are required");
  }
  if (!Number.isInteger(chunkSize) || chunkSize < 1 || chunkSize > 500) {
    throw new RangeError("chunkSize must be between 1 and 500");
  }

  const existing = resultRows(await target.execute(
    "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' AND name NOT LIKE '_cf_%' AND name NOT LIKE 'libsql_%'"
  ));
  if (existing.length) {
    throw new Error("Target database is not empty; refusing to overwrite existing tables");
  }

  const objects = resultRows(await source.execute(
    "SELECT type,name,sql FROM sqlite_master WHERE sql IS NOT NULL AND type IN ('table','index','view','trigger') AND name NOT LIKE 'sqlite_%' AND name NOT LIKE '_cf_%' ORDER BY CASE type WHEN 'table' THEN 0 WHEN 'index' THEN 1 WHEN 'view' THEN 2 WHEN 'trigger' THEN 3 ELSE 4 END, name"
  ));
  const tables = objects.filter((item) => item[0] === "table");
  const indexes = objects.filter((item) => item[0] === "index");
  const views = objects.filter((item) => item[0] === "view");
  const triggers = objects.filter((item) => item[0] === "trigger");
  if (!tables.length) throw new Error("Source SQLite snapshot has no user tables");
  if (tables.some((item) => /^\s*CREATE\s+VIRTUAL\s+TABLE/i.test(item[2] || ""))) {
    throw new Error("Source contains a virtual table; export and rebuild it separately before import");
  }

  // DDL for all tables is created first; SQLite permits FK references to tables
  // that are created later. Indexes/views/triggers are added after row transfer.
  for (const item of tables) await target.execute(item[2]);

  const tx = await target.transaction("write");
  const tableCounts = {};
  try {
    await tx.execute("PRAGMA defer_foreign_keys=ON");
    for (const item of tables) {
      const tableName = String(item[1]);
      const info = resultRows(await source.execute("PRAGMA table_xinfo(" + quoteLiteral(tableName) + ")"));
      const columns = info.filter((column) => Number(column[6] || 0) === 0).map((column) => String(column[1]));
      if (!columns.length) {
        tableCounts[tableName] = 0;
        continue;
      }
      const selected = columns.map(quoteIdentifier).join(",");
      const tableSql = quoteIdentifier(tableName);
      const total = Number(await scalar(source, "SELECT COUNT(*) FROM " + tableSql));
      const insertSql = "INSERT INTO " + tableSql + " (" + selected + ") VALUES (" + columns.map(() => "?").join(",") + ")";
      for (let offset = 0; offset < total; offset += chunkSize) {
        const page = resultRows(await source.execute({
          sql: "SELECT " + selected + " FROM " + tableSql + " LIMIT ? OFFSET ?",
          args: [chunkSize, offset],
        }));
        const statements = page.map((row) => ({
          sql: insertSql,
          args: columns.map((_, index) => row[index]),
        }));
        await executeBatched(tx, statements, chunkSize);
      }
      tableCounts[tableName] = total;
    }

    // Preserve AUTOINCREMENT counters even if the source previously deleted
    // rows above the current maximum ID.
    try {
      const sequences = resultRows(await source.execute("SELECT name,seq FROM sqlite_sequence"));
      for (const sequence of sequences) {
        await tx.execute({ sql: "UPDATE sqlite_sequence SET seq=? WHERE name=?", args: [sequence[1], sequence[0]] });
        const updated = await scalar(tx, "SELECT changes()");
        if (!Number(updated)) {
          await tx.execute({ sql: "INSERT INTO sqlite_sequence(name,seq) VALUES(?,?)", args: [sequence[0], sequence[1]] });
        }
      }
    } catch (error) {
      if (!/no such table/i.test(String(error?.message || error))) throw error;
    }
    await tx.commit();
  } catch (error) {
    try { await tx.rollback(); } catch {}
    throw error;
  } finally {
    try { tx.close(); } catch {}
  }

  for (const item of indexes) await target.execute(item[2]);
  for (const item of views) await target.execute(item[2]);
  for (const item of triggers) await target.execute(item[2]);

  const foreignKeyErrors = resultRows(await target.execute("PRAGMA foreign_key_check"));
  if (foreignKeyErrors.length) {
    throw new Error("Imported snapshot has " + foreignKeyErrors.length + " foreign-key violations");
  }

  const targetCounts = {};
  const tableChecksums = {};
  for (const item of tables) {
    const tableName = String(item[1]);
    const count = await scalar(target, "SELECT COUNT(*) FROM " + quoteIdentifier(tableName));
    targetCounts[tableName] = Number(count);
    if (targetCounts[tableName] !== tableCounts[tableName]) {
      throw new Error("Row-count mismatch for " + tableName + ": source=" + tableCounts[tableName] + ", target=" + targetCounts[tableName]);
    }
    const info = resultRows(await source.execute("PRAGMA table_xinfo(" + quoteLiteral(tableName) + ")"));
    const columns = info.filter((column) => Number(column[6] || 0) === 0).map((column) => String(column[1]));
    const sourceChecksum = await tableChecksum(source, tableName, columns);
    const targetChecksum = await tableChecksum(target, tableName, columns);
    if (sourceChecksum !== targetChecksum) {
      throw new Error("SHA-256 row checksum mismatch for " + tableName + ": source=" + sourceChecksum + ", target=" + targetChecksum);
    }
    tableChecksums[tableName] = sourceChecksum;
  }

  return {
    tables: tables.length,
    indexes: indexes.length,
    views: views.length,
    triggers: triggers.length,
    rowCounts: tableCounts,
    tableChecksums,
    checksumAlgorithm: "SHA-256 over sorted canonical row encodings",
    totalRows: Object.values(tableCounts).reduce((sum, count) => sum + count, 0),
    foreignKeyErrors: 0,
  };
}

async function main() {
  const sourcePath = process.env.SOURCE_SQLITE_PATH;
  let targetUrl = process.env.TURSO_DATABASE_URL;
  const authToken = process.env.TURSO_AUTH_TOKEN;
  if (!sourcePath || !targetUrl || !authToken) {
    throw new Error("SOURCE_SQLITE_PATH, TURSO_DATABASE_URL and TURSO_AUTH_TOKEN are required");
  }
  const targetRole = process.env.TURSO_TARGET_ROLE;
  if (targetRole === "development") {
    // Existing development-only path for disposable test databases.
  } else if (targetRole === "staging-import") {
    const org = String(process.env.TURSO_ORG || "").trim().toLowerCase();
    const expectedHost = "medisondhan-staging-" + org + ".aws-ap-southeast-1.turso.io";
    let parsed;
    try { parsed = new URL(targetUrl.trim()); } catch {
      throw new Error("Refusing Staging import: TURSO_DATABASE_URL is not a valid URL");
    }
    if (!org || parsed.protocol !== "libsql:" || parsed.hostname.toLowerCase() !== expectedHost ||
        !["", "/"].includes(parsed.pathname) || parsed.username || parsed.password || parsed.search || parsed.hash) {
      throw new Error("Refusing Staging import: configured Turso host/protocol is not the exact isolated staging endpoint");
    }
    targetUrl = parsed.protocol + "//" + parsed.host;
  } else if (targetRole === "production-import") {
    const expectedHost = "medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io";
    let parsed;
    try { parsed = new URL(targetUrl.trim()); } catch {
      throw new Error("Refusing Production import: TURSO_DATABASE_URL is not a valid URL");
    }
    // Accept the supported libsql:// and https:// URL forms, but pin the
    // hostname exactly so the existing medisondhan-test database can never
    // be selected accidentally. Ignore only harmless surrounding whitespace
    // and a trailing slash; reject paths, credentials, query strings and hashes.
    if (!["libsql:", "https:"].includes(parsed.protocol) ||
        parsed.hostname.toLowerCase() !== expectedHost ||
        !["", "/"].includes(parsed.pathname) ||
        parsed.username || parsed.password || parsed.search || parsed.hash) {
      throw new Error("Refusing Production import: configured Turso host/protocol is not the exact medisondhan-prod endpoint (configured host: " + parsed.hostname + ")");
    }
    targetUrl = parsed.protocol + "//" + parsed.host;
    if (process.env.ALLOW_PRODUCTION_SNAPSHOT_IMPORT !== "YES_IMPORT_MEDISONDHAN_PROD_SNAPSHOT") {
      throw new Error("Refusing Production import: explicit one-run approval flag is missing");
    }
  } else {
    throw new Error("Refusing import: TURSO_TARGET_ROLE must be development or production-import");
  }

  const { createClient } = await import("@libsql/client");
  const source = createClient({ url: "file:" + sourcePath, intMode: "bigint" });
  const target = createClient({ url: targetUrl, authToken, intMode: "bigint" });
  try {
    const report = await importSqliteSnapshot(source, target);
    console.log("PASS: SQLite snapshot imported into the explicitly pinned Turso target.");
    console.log(JSON.stringify(report, null, 2));
  } finally {
    source.close();
    target.close();
  }
}

if (process.argv[1] && import.meta.url === new URL("file://" + process.argv[1]).href) {
  main().catch((error) => {
    console.error("Snapshot import failed:", String(error?.message || error));
    process.exitCode = 1;
  });
}
