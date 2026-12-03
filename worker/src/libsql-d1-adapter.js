/**
 * D1-compatible adapter over @libsql/client.
 *
 * Scope: the current MediSondhan Worker uses only prepare(), bind(), first(),
 * all(), run(), and batch(). This adapter deliberately implements only those
 * operations. It does not pretend to emulate Cloudflare bindings or Durable
 * Objects.
 */
function normalizeArgs(args = []) {
  return args.map((value) => value === undefined ? null : value);
}

function rowsToObjects(result) {
  const columns = Array.isArray(result?.columns) ? result.columns : [];
  const rows = Array.isArray(result?.rows) ? result.rows : [];
  return rows.map((row) => {
    if (row && !Array.isArray(row) && typeof row === "object") {
      const out = {};
      for (const column of columns) {
        const name = typeof column === "string" ? column : column.name;
        if (name) out[name] = row[name] !== undefined ? row[name] : row[columns.indexOf(column)];
      }
      if (!columns.length) return { ...row };
      return out;
    }
    const out = {};
    columns.forEach((column, index) => {
      const name = typeof column === "string" ? column : column.name;
      if (name) out[name] = row[index];
    });
    return out;
  });
}

function d1Result(result, includeRows = true) {
  const meta = {
    changes: Number(result?.rowsAffected ?? result?.rows_affected ?? 0),
    last_row_id: result?.lastInsertRowid ?? result?.last_insert_rowid ?? null,
    rows_read: Number(result?.rowsRead ?? result?.rows_read ?? 0),
    rows_written: Number(result?.rowsWritten ?? result?.rows_written ?? 0),
  };
  return {
    success: true,
    meta,
    ...(includeRows ? { results: rowsToObjects(result) } : {}),
  };
}

class LibsqlPreparedStatement {
  constructor(client, sql, args = []) {
    this.client = client;
    this.sql = sql;
    this.args = args;
  }

  bind(...args) {
    return new LibsqlPreparedStatement(this.client, this.sql, normalizeArgs(args));
  }

  async first(columnName) {
    const result = await this.client.execute({ sql: this.sql, args: this.args });
    const row = rowsToObjects(result)[0] ?? null;
    if (columnName === undefined || row === null) return row;
    return row[columnName] ?? null;
  }

  async all() {
    const result = await this.client.execute({ sql: this.sql, args: this.args });
    return d1Result(result, true);
  }

  async run() {
    const result = await this.client.execute({ sql: this.sql, args: this.args });
    return d1Result(result, false);
  }

  toLibsqlStatement() {
    return { sql: this.sql, args: this.args };
  }
}

export function createD1Compat(client) {
  if (!client || typeof client.execute !== "function" || typeof client.batch !== "function") {
    throw new TypeError("A compatible @libsql/client instance is required");
  }

  return {
    prepare(sql) {
      if (typeof sql !== "string" || !sql.trim()) throw new TypeError("SQL must be a non-empty string");
      return new LibsqlPreparedStatement(client, sql);
    },

    async batch(statements) {
      if (!Array.isArray(statements) || statements.length === 0) return [];
      const normalized = statements.map((statement) => {
        if (!(statement instanceof LibsqlPreparedStatement) || statement.client !== client) {
          throw new TypeError("batch() accepts only statements prepared by this adapter instance");
        }
        return statement.toLibsqlStatement();
      });
      const results = await client.batch(normalized, "write");
      return results.map((result) => d1Result(result, true));
    },
  };
}
