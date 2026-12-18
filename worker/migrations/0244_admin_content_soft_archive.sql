-- Owner-managed soft archive for public MediSondhan content.
-- Keeps source records and relationships intact; archived records are hidden from public use.
CREATE TABLE IF NOT EXISTS admin_content_state (
  entity_type TEXT NOT NULL,
  entity_id TEXT NOT NULL,
  state TEXT NOT NULL CHECK(state IN ('active','archived')),
  previous_status TEXT,
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_by TEXT NOT NULL DEFAULT 'owner',
  PRIMARY KEY(entity_type, entity_id)
);
CREATE INDEX IF NOT EXISTS idx_admin_content_state_state
  ON admin_content_state(entity_type, state);
