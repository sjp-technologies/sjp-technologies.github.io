CREATE TABLE IF NOT EXISTS submissions (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  category TEXT NOT NULL,
  language TEXT NOT NULL DEFAULT 'বাংলা',
  original_filename TEXT NOT NULL,
  mime_type TEXT NOT NULL,
  file_size INTEGER NOT NULL,
  object_key TEXT,
  thumbnail_key TEXT,
  view_count INTEGER NOT NULL DEFAULT 0,
  rights_confirmed INTEGER NOT NULL DEFAULT 0,
  permission_evidence TEXT,
  upload_token_hash TEXT NOT NULL,
  submission_mode TEXT NOT NULL DEFAULT 'review' CHECK(submission_mode IN ('review','draft')),
  status TEXT NOT NULL CHECK(status IN ('uploading','pending_review','draft','published','rejected')),
  rejection_reason TEXT,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  published_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_submissions_status_created ON submissions(status, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_submissions_published ON submissions(published_at DESC) WHERE status='published';
