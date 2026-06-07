CREATE TABLE taxes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  name VARCHAR(100) NOT NULL,
  code VARCHAR(20) NOT NULL,
  tax_type VARCHAR(20) NOT NULL CHECK (tax_type IN ('iva', 'retefuente', 'ica', 'reteiva', 'reteica')),
  rate NUMERIC(5,2) NOT NULL CHECK (rate >= 0),
  account_id UUID NOT NULL REFERENCES accounts(id) ON DELETE RESTRICT,
  advance_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  purchase_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  is_withholding BOOLEAN NOT NULL DEFAULT false,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, code)
);

CREATE INDEX idx_taxes_company ON taxes(company_id);
