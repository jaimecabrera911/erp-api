CREATE OR REPLACE FUNCTION prevent_entry_date_change_on_posted()
RETURNS TRIGGER AS $$
BEGIN
  IF OLD.status <> 'draft' AND NEW.entry_date IS DISTINCT FROM OLD.entry_date THEN
    RAISE EXCEPTION 'Cannot change entry_date on a % entry', OLD.status;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_prevent_entry_date_change ON journal_entries;

CREATE TRIGGER trg_prevent_entry_date_change
  BEFORE UPDATE OF entry_date ON journal_entries
  FOR EACH ROW
  EXECUTE FUNCTION prevent_entry_date_change_on_posted();
