-- MediSondhan public account and contribution-submission foundation.
-- Isolated feature branch only. DO NOT apply to Dev, Staging, or Production yet.
-- All public submissions remain private until an authorized reviewer approves them.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS public_users (
 id TEXT PRIMARY KEY, email TEXT NOT NULL, email_normalized TEXT NOT NULL UNIQUE, password_hash TEXT NOT NULL, terms_accepted_at TEXT NOT NULL,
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
 id TEXT PRIMARY KEY,
 submitted_by_user_id TEXT NOT NULL REFERENCES public_users(id) ON DELETE RESTRICT,
 submitter_role TEXT NOT NULL CHECK(submitter_role IN ('doctor','representative')),
 professional_category TEXT NOT NULL CHECK(professional_category IN ('mbbs','bds','unani','ayurvedic','homeopathic')),
 registration_authority TEXT NOT NULL CHECK(registration_authority IN ('bmdc','bbuasm','bhmec')),
 registration_number_normalized TEXT NOT NULL,
 designation TEXT NOT NULL CHECK(length(trim(designation))>0),
 workplaces_json TEXT NOT NULL CHECK(json_valid(workplaces_json) AND json_type(workplaces_json)='array' AND json_array_length(workplaces_json)>0),
 payload_json TEXT NOT NULL CHECK(json_valid(payload_json)),
 professional_verification_status TEXT NOT NULL DEFAULT 'not_checked'
 CHECK(professional_verification_status IN ('not_checked','system_match_candidate','manual_review','evidence_requested','verified','failed')),
 status TEXT NOT NULL DEFAULT 'pending_review'
 CHECK(status IN ('pending_review','reviewing','needs_changes','approved','rejected')),
 duplicate_candidate_ids_json TEXT NOT NULL DEFAULT '[]' CHECK(json_valid(duplicate_candidate_ids_json)),
 reviewer_uid TEXT, review_note TEXT, reviewed_at TEXT,
 created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 updated_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 CHECK(status <> 'approved' OR professional_verification_status='verified'),
 CHECK((professional_category IN ('mbbs','bds') AND registration_authority='bmdc') OR (professional_category IN ('unani','ayurvedic') AND registration_authority='bbuasm') OR (professional_category='homeopathic' AND registration_authority='bhmec'))
);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_status_created ON doctor_submissions(status,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_submitter_created ON doctor_submissions(submitted_by_user_id,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_registration ON doctor_submissions(registration_authority,registration_number_normalized);
CREATE INDEX IF NOT EXISTS idx_doctor_submissions_category_status ON doctor_submissions(professional_category,status);

-- Append-only evidence trail for each official-source or manual verification attempt.
CREATE TABLE IF NOT EXISTS doctor_verification_checks (
 id TEXT PRIMARY KEY,
 doctor_submission_id TEXT NOT NULL REFERENCES doctor_submissions(id) ON DELETE CASCADE,
 authority_code TEXT NOT NULL CHECK(authority_code IN ('bmdc','bbuasm','bhmec')),
 method TEXT NOT NULL CHECK(method IN ('official_public_register','official_written_response','official_document_review','manual_contact')),
 result TEXT NOT NULL CHECK(result IN ('match_candidate','no_match','ambiguous','unavailable','confirmed','failed')),
 source_reference TEXT,
 checked_by TEXT NOT NULL,
 checked_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 discrepancy_note TEXT,
 admin_decision TEXT CHECK(admin_decision IN ('verified','failed','manual_review')),
 admin_decided_by TEXT,
 admin_decided_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_doctor_verification_checks_submission ON doctor_verification_checks(doctor_submission_id,checked_at DESC);
CREATE INDEX IF NOT EXISTS idx_doctor_verification_checks_authority ON doctor_verification_checks(authority_code,result,checked_at DESC);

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
