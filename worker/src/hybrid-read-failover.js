import { classifyD1FailoverError } from "./d1-failover-classifier.js";
import { createD1Compat } from "./libsql-d1-adapter.js";

/**
 * Request-scoped D1-compatible read failover.
 *
 * This intentionally does NOT replay writes to Turso. D1 and Turso do not
 * share transactions, and arbitrary SQL replay is not exactly-once. Until the
 * durable change journal/reconciliation layer is installed, write operations
 * fail closed if D1 is unavailable rather than silently losing or duplicating
 * data.
 */
export function createHybridReadFailover(primaryD1, tursoClient, options = {}) {
  if (!primaryD1 || typeof primaryD1.prepare !== "function" || typeof primaryD1.batch !== "function") {
    throw new TypeError("Cloudflare D1 binding is required");
  }
  if (!tursoClient || typeof tursoClient.execute !== "function" || typeof tursoClient.batch !== "function") {
    throw new TypeError("Turso libSQL client is required");
  }

  const secondary = createD1Compat(tursoClient);
  const state = options.state || { mode: "primary", reason: null, switchedAt: null };

  function useSecondary() {
    state.mode = "secondary-read-only";
    state.reason ||= "D1 read quota or availability failure";
    state.switchedAt ||= new Date().toISOString();
  }

  function wrap(statement) {
    return {
      bind(...args) {
        const boundPrimary = statement.bind(...args);
        const sql = statement.sql;
        const boundSecondary = secondary.prepare(sql).bind(...args);
        return wrapBound(boundPrimary, boundSecondary);
      },
      ...wrapBound(statement, secondary.prepare(statement.sql)),
    };
  }

  function wrapBound(primaryStatement, secondaryStatement) {
    async function read(method, ...args) {
      if (state.mode === "secondary-read-only") return secondaryStatement[method](...args);
      try {
        return await primaryStatement[method](...args);
      } catch (error) {
        const classification = classifyD1FailoverError(error);
        if (!classification.failover) throw error;
        useSecondary();
        return secondaryStatement[method](...args);
      }
    }
    async function write(method, ...args) {
      if (state.mode === "secondary-read-only") {
        throw new Error("D1 is unavailable and Turso write failover is disabled until durable bidirectional synchronization is enabled");
      }
      return primaryStatement[method](...args);
    }
    return {
      bind(...values) {
        return wrapBound(primaryStatement.bind(...values), secondaryStatement.bind(...values));
      },
      first(...args) { return read("first", ...args); },
      all(...args) { return read("all", ...args); },
      run(...args) { return write("run", ...args); },
      toLibsqlStatement() { return secondaryStatement.toLibsqlStatement?.(); },
    };
  }

  return {
    state,
    prepare(sql) {
      const primaryStatement = primaryD1.prepare(sql);
      const secondaryStatement = secondary.prepare(sql);
      return wrapBound(primaryStatement, secondaryStatement);
    },
    async batch(statements) {
      if (state.mode === "secondary-read-only") {
        throw new Error("D1 is unavailable and Turso write failover is disabled until durable bidirectional synchronization is enabled");
      }
      return primaryD1.batch(statements);
    },
    async probePrimary() {
      try {
        await primaryD1.prepare("SELECT 1 AS hybrid_primary_probe").first();
        return { ok: true, mode: state.mode };
      } catch (error) {
        const classification = classifyD1FailoverError(error);
        if (classification.failover) useSecondary();
        return { ok: false, mode: state.mode, reason: classification.reason };
      }
    },
  };
}
