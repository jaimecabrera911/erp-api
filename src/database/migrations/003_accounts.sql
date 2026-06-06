CREATE TABLE accounts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  code VARCHAR(20) NOT NULL,
  name VARCHAR(200) NOT NULL,
  level INTEGER NOT NULL CHECK (level BETWEEN 1 AND 8),
  parent_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  nature VARCHAR(10) NOT NULL CHECK (nature IN ('debit', 'credit')),
  accepts_entry BOOLEAN DEFAULT false,
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, code),
  CHECK (
    CASE level
      WHEN 1 THEN LENGTH(code) = 1
      WHEN 2 THEN LENGTH(code) = 2
      WHEN 3 THEN LENGTH(code) = 4
      WHEN 4 THEN LENGTH(code) = 6
      WHEN 5 THEN LENGTH(code) = 8
      ELSE LENGTH(code) BETWEEN 1 AND 20
    END
  )
);

CREATE INDEX idx_accounts_company ON accounts(company_id);
CREATE INDEX idx_accounts_parent ON accounts(parent_account_id);
CREATE INDEX idx_accounts_code ON accounts(company_id, code);
