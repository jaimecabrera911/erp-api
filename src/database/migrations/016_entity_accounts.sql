ALTER TABLE entities
  ADD COLUMN receivables_account_id UUID REFERENCES accounts(id) ON DELETE SET NULL,
  ADD COLUMN payables_account_id UUID REFERENCES accounts(id) ON DELETE SET NULL;
