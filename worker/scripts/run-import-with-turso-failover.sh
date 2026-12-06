#!/usr/bin/env bash
set -euo pipefail
sql_file="${1:?SQL file is required}"
report_query="${2:?Verification query is required}"
quota_error() {
  grep -Eiq 'daily row read limit|daily row write limit|code: 7500|D1 Error 7500'
}
run_d1_file() {
  set +e
  output="$(npx --yes wrangler@4 d1 execute medisondhan-prod --remote --config wrangler.production.toml --file "$sql_file" 2>&1)"
  status=$?
  set -e
  printf '%s\n' "$output"
  return "$status"
}
if run_d1_file; then
  # Keep the fallback replica current even while D1 is healthy.
  node scripts/execute-turso-import.mjs "$sql_file"
  set +e
  report="$(npx --yes wrangler@4 d1 execute medisondhan-prod --remote --config wrangler.production.toml --command "$report_query" 2>&1)"
  report_status=$?
  set -e
  printf '%s\n' "$report"
  if [ "$report_status" -ne 0 ]; then
    if printf '%s' "$report" | quota_error; then
      echo "D1 quota was exhausted during the verification query; the import is mirrored to Turso."
      echo "TURSO_FAILOVER=true" >> "$GITHUB_ENV"
    else
      exit "$report_status"
    fi
  fi
else
  status=$?
  if [ "$status" -ne 0 ] && printf '%s' "$output" | quota_error; then
    echo "D1 daily quota exhausted; applying this idempotent discovery import to Turso."
    node scripts/execute-turso-import.mjs "$sql_file"
    echo "TURSO_FAILOVER=true" >> "$GITHUB_ENV"
  else
    exit "$status"
  fi
fi
