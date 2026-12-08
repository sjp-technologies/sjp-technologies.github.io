import test from "node:test";
import assert from "node:assert/strict";
import { classifyD1FailoverError } from "./d1-failover-classifier.js";

test("recognizes Cloudflare D1 daily read quota exhaustion", () => {
  for (const message of [
    "D1_ERROR: 7500: daily row read limit exceeded",
    "Daily read quota has been exceeded",
    "D1 daily row read limit reached",
  ]) {
    assert.deepEqual(classifyD1FailoverError(new Error(message)), {
      failover: true,
      reason: "d1-daily-quota-exhausted",
    });
  }
});

test("recognizes Cloudflare D1 daily write quota exhaustion", () => {
  for (const message of [
    "D1_ERROR: 7500: daily row write limit exceeded",
    "Daily write quota has been exceeded",
    "D1 daily row write limit reached",
  ]) {
    assert.deepEqual(classifyD1FailoverError(new Error(message)), {
      failover: true,
      reason: "d1-daily-quota-exhausted",
    });
  }
});

test("recognizes transient database availability errors", () => {
  assert.equal(classifyD1FailoverError(new Error("SQLITE_BUSY")).failover, true);
  assert.deepEqual(classifyD1FailoverError({ status: 503 }), {
    failover: true,
    reason: "transient-http-503",
  });
});

test("does not fail over on application, SQL, authorization, or constraint errors", () => {
  for (const message of [
    "SQLITE_CONSTRAINT: UNIQUE constraint failed",
    "no such table: medicine_brands",
    "SQLITE_ERROR: near FROM: syntax error",
    "Unauthorized",
    "Invalid medicine identifier",
  ]) {
    assert.equal(classifyD1FailoverError(new Error(message)).failover, false, message);
  }
});

test("does not mistake SQLITE_TOOBIG statement-size errors for daily quota exhaustion", () => {
  for (const message of [
    "statement too long: SQLITE_TOOBIG [code: 7500]",
    "D1_ERROR: 7500: statement too long",
    "SQLITE_TOOBIG",
  ]) {
    assert.equal(classifyD1FailoverError(new Error(message)).failover, false, message);
  }
});

test("unknown errors are not treated as failover signals", () => {
  assert.deepEqual(classifyD1FailoverError(null), {
    failover: false,
    reason: "unknown-error",
  });
});
