ALTER TABLE journal_entry_lines
  ADD COLUMN entity_id UUID NOT NULL REFERENCES entities(id) ON DELETE RESTRICT;

CREATE INDEX idx_jel_entity ON journal_entry_lines(entity_id);
