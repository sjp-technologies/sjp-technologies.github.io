-- Apply once to an existing SJP PLAY D1 database after the initial schema.
ALTER TABLE submissions ADD COLUMN thumbnail_key TEXT;
ALTER TABLE submissions ADD COLUMN view_count INTEGER NOT NULL DEFAULT 0;
