UPDATE journal_entry_lines
  SET entity_id = (SELECT id FROM entities LIMIT 1)
  WHERE entity_id IS NULL;

ALTER TABLE journal_entry_lines
  ALTER COLUMN entity_id SET NOT NULL;
