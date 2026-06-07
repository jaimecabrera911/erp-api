CREATE OR REPLACE FUNCTION update_balances_on_post()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.status = 'posted' AND OLD.status = 'draft' THEN
    INSERT INTO balances (company_id, account_id, year, month, debit_balance, credit_balance, total_transactions)
    SELECT
      jel.company_id,
      jel.account_id,
      EXTRACT(YEAR FROM NEW.entry_date)::int,
      EXTRACT(MONTH FROM NEW.entry_date)::int,
      SUM(jel.debit),
      SUM(jel.credit),
      COUNT(*)
    FROM journal_entry_lines jel
    WHERE jel.journal_entry_id = NEW.id
    GROUP BY jel.company_id, jel.account_id
    ON CONFLICT (company_id, account_id, year, month)
    DO UPDATE SET
      debit_balance = COALESCE(balances.debit_balance, 0) + EXCLUDED.debit_balance,
      credit_balance = COALESCE(balances.credit_balance, 0) + EXCLUDED.credit_balance,
      total_transactions = COALESCE(balances.total_transactions, 0) + EXCLUDED.total_transactions,
      last_updated = now();
  END IF;

  IF NEW.status = 'voided' AND OLD.status = 'posted' THEN
    UPDATE balances b
    SET
      debit_balance = b.debit_balance - sub.debit_balance,
      credit_balance = b.credit_balance - sub.credit_balance,
      total_transactions = b.total_transactions - sub.tx_count,
      last_updated = now()
    FROM (
      SELECT
        jel.account_id,
        SUM(jel.debit) AS debit_balance,
        SUM(jel.credit) AS credit_balance,
        COUNT(*) AS tx_count
      FROM journal_entry_lines jel
      WHERE jel.journal_entry_id = NEW.id
      GROUP BY jel.account_id
    ) sub
    WHERE b.account_id = sub.account_id
      AND b.company_id = NEW.company_id
      AND b.year = EXTRACT(YEAR FROM NEW.entry_date)::int
      AND b.month = EXTRACT(MONTH FROM NEW.entry_date)::int;
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_update_balances ON journal_entries;

CREATE TRIGGER trg_update_balances
  AFTER UPDATE OF status ON journal_entries
  FOR EACH ROW
  WHEN (NEW.status IN ('posted', 'voided') AND OLD.status IS DISTINCT FROM NEW.status)
  EXECUTE FUNCTION update_balances_on_post();
