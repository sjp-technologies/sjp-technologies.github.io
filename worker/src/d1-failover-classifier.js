/**
 * Narrow failover classifier for Cloudflare D1.
 *
 * Only quota exhaustion and transient infrastructure/connection failures are
 * eligible. SQL syntax, validation, authorization, and constraint errors must
 * remain visible and must never silently switch databases.
 */
const QUOTA_PATTERNS = [
  /\b(?:d1\s+)?error\s*7500\b/i,
  /daily\s+(?:row\s+)?read\s+(?:limit|quota)\s+(?:has\s+been\s+)?exceeded/i,
  /row\s+read\s+limit\s+exceeded/i,
  /exceeded\s+the\s+daily\s+read\s+limit/i,
  /d1.*(?:daily|row.read).*(?:limit|quota).*(?:exceed|reached)/i,
  /daily\\s+(?:row\\s+)?write\\s+(?:limit|quota)\\s+(?:has\\s+been\\s+)?exceeded/i,
  /row\\s+write\\s+limit\\s+exceeded/i,
  /exceeded\\s+the\\s+daily\\s+write\\s+limit/i,
  /d1.*(?:daily|row.write).*(?:limit|quota).*(?:exceed|reached)/i,
];

const TRANSIENT_PATTERNS = [
  /\b(?:SQLITE_BUSY|SQLITE_LOCKED)\b/i,
  /database is temporarily unavailable/i,
  /service unavailable/i,
  /upstream request timeout/i,
  /connection reset/i,
  /connection timed out/i,
  /network error/i,
];

function collectErrorText(error) {
  if (error == null) return "";
  const parts = [
    error.message,
    error.cause?.message,
    error.code,
    error.name,
    error.status,
    error.statusCode,
  ];
  return parts.filter((value) => value !== undefined && value !== null)
    .map(String).join(" | ");
}

export function classifyD1FailoverError(error) {
  const text = collectErrorText(error);
  if (!text) return { failover: false, reason: "unknown-error" };
  if (QUOTA_PATTERNS.some((pattern) => pattern.test(text))) {
    return { failover: true, reason: "d1-daily-quota-exhausted" };
  }
  if (TRANSIENT_PATTERNS.some((pattern) => pattern.test(text))) {
    return { failover: true, reason: "transient-database-unavailable" };
  }
  const status = Number(error?.status ?? error?.statusCode);
  if ([502, 503, 504].includes(status)) {
    return { failover: true, reason: "transient-http-" + status };
  }
  return { failover: false, reason: "non-failover-sql-or-application-error" };
}
