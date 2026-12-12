-- MediSondhan public account and contribution-submission foundation.
-- Isolated feature branch only. DO NOT apply to Dev, Staging, or Production yet.
-- All public submissions remain private until an authorized reviewer approves them.
PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS public_users (
 id TEXT PRIMARY KEY, email TEXT NOT NULL, email_normalized TEXT NOT NULL UNIQUE,
 account_status TEXT NOT NULL DEFAULT 'active' CHECK(account_status IN ('active','suspended','closed')),
 email_verified_at TEXT, created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')), last_login_at TEXT
);
CREATE TABLE IF NOT EXISTS public_email_login_tokens (
 token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES public_users(id) ON DELETE CASCADE,
 purpose TEXT NOT NULL CHECK(purpose IN ('verify_email','login')), expires_at TEXT NOT NULL, consumed_at TEXT,
 attempt_count INTEGER NOT NULL DEFAULT 0 CHECK(attempt_count>=0), request_fingerprint TEXT,
 created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);
CREATE INDEX IF NOT EXISTS idx_public_email_tokens_user_created ON public_email_login_tokens(user_id,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_public_email_tokens_expiry ON public_email_login_tokens(expires_at,consumed_at);
CREATE TABLE IF NOT EXISTS public_user_sessions (
 session_token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES public_users(id) ON DELETE CASCADE,
 expires_at TEXT NOT NULL, revoked_at TEXT, created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')), last_seen_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_public_sessions_user_expiry ON public_user_sessions(user_id,expires_at,revoked_at);
CREATE TABLE IF NOT EXISTS public_auth_rate_limits (
 scope TEXT NOT NULL, key_hash TEXT NOT NULL, window_started_at TEXT NOT NULL,
 request_count INTEGER NOT NULL DEFAULT 0 CHECK(request_count>=0),
 updated_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')), PRIMARY KEY(scope,key_hash,window_started_at)
);
CREATE INDEX IF NOT EXISTS idx_public_auth_rate_limits_window ON public_auth_rate_limits(window_started_at);
CREATE TABLE IF NOT EXISTS doctor_submissions (
 id TEXT PRIMARY KEY, submitted_by_user_id TEXT NOT NULL REFERENCES public_users(id) ON DELETE RESTRICT,
 submitter_role TEXT NOT NULL CHECK(submitter_role IN ('doctor','representative')),
 payload_json TEXT NOT NULL CHECK(json_valid(payload_json)),
 professional_verification_status TEXT NOT NULL DEFAULT 'not_checked'
 CHECK(professional_verification_status IN ('not_checked','evidence_requested','verified','failed','not_applicable')),
 status TEXT NOT NULL DEFAULT 'pending_review'
 CHECK(status IN ('pending_review','reviewing','needs_changes','approved','rejected')),
 duplicate_candidate_ids_json TEXT NOT NULL DEFAULT '[]' CHECK(json_valid(duplicate_candidate_ids_json)),
 reviewer_uid TEXT, review_note TEXT, reviewed_at TEXT,
 created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 updated_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_status_created ON doctor_submissions(status,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_submitter_created ON doctor_submissions(submitted_by_user_id,created_at DESC);
CREATE TABLE IF NOT EXISTS medicine_submissions (
 id TEXT PRIMARY KEY, submitted_by_user_id TEXT NOT NULL REFERENCES public_users(id) ON DELETE RESTRICT,
 payload_json TEXT NOT NULL CHECK(json_valid(payload_json)),
 dgda_match_status TEXT NOT NULL DEFAULT 'not_checked'
 CHECK(dgda_match_status IN ('not_checked','matched','unmatched','not_applicable')),
 status TEXT NOT NULL DEFAULT 'pending_review'
 CHECK(status IN ('pending_review','reviewing','needs_changes','approved','rejected')),
 duplicate_candidate_ids_json TEXT NOT NULL DEFAULT '[]' CHECK(json_valid(duplicate_candidate_ids_json)),
 reviewer_uid TEXT, review_note TEXT, reviewed_at TEXT,
 created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 updated_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);
CREATE INDEX IF NOT EXISTS idx_medicine_submissions_status_created ON medicine_submissions(status,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_medicine_submissions_submitter_created ON medicine_submissions(submitted_by_user_id,created_at DESC);
