-- Drop conflicting tables first
DROP TABLE IF EXISTS account_tags_mapping CASCADE;
DROP TABLE IF EXISTS account_tags CASCADE;
DROP TABLE IF EXISTS tags CASCADE;
DROP TABLE IF EXISTS account_types CASCADE;

-- Create account_types catalog
CREATE TABLE account_types (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- Create tags catalog
CREATE TABLE tags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  name VARCHAR(100) NOT NULL,
  color VARCHAR(50),
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, name)
);

-- Create account_tags junction table
CREATE TABLE account_tags (
  account_id UUID NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
  tag_id UUID NOT NULL REFERENCES tags(id) ON DELETE RESTRICT,
  PRIMARY KEY (account_id, tag_id)
);

-- Migrate account_type VARCHAR to account_type_id UUID FK
ALTER TABLE accounts DROP COLUMN IF EXISTS account_type CASCADE;
ALTER TABLE accounts DROP COLUMN IF EXISTS account_type_id CASCADE;

-- Add the column as UUID type
ALTER TABLE accounts ADD COLUMN account_type_id UUID;

-- Add FK constraint
ALTER TABLE accounts
  ADD CONSTRAINT fk_accounts_account_type
  FOREIGN KEY (account_type_id) REFERENCES account_types(id)
  ON DELETE RESTRICT;

CREATE INDEX IF NOT EXISTS idx_accounts_account_type ON accounts(account_type_id);
CREATE INDEX IF NOT EXISTS idx_account_tags_account ON account_tags(account_id);
CREATE INDEX IF NOT EXISTS idx_account_tags_tag ON account_tags(tag_id);
CREATE INDEX IF NOT EXISTS idx_tags_company ON tags(company_id);

-- Seed standard account types
INSERT INTO account_types (id, name, description) VALUES
  ('11111111-1111-1111-1111-111111111111', 'Receivable', 'Cuentas por cobrar a clientes'),
  ('22222222-2222-2222-2222-222222222222', 'Payable', 'Cuentas por pagar a proveedores'),
  ('33333333-3333-3333-3333-333333333333', 'Bank and Cash', 'Caja y bancos'),
  ('44444444-4444-4444-4444-444444444444', 'Current Assets', 'Activos corrientes'),
  ('55555555-5555-5555-5555-555555555555', 'Non-current Assets', 'Activos no corrientes'),
  ('66666666-6666-6666-6666-666666666666', 'Fixed Assets', 'Propiedad, planta y equipo'),
  ('77777777-7777-7777-7777-777777777777', 'Current Liabilities', 'Pasivos corrientes'),
  ('88888888-8888-8888-8888-888888888888', 'Non-current Liabilities', 'Pasivos no corrientes'),
  ('99999999-9999-9999-9999-999999999999', 'Equity', 'Patrimonio neto'),
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'Income', 'Ingresos de actividades ordinarias'),
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'Expense', 'Gastos de administración y ventas'),
  ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'Cost of Revenue', 'Costos de ventas / producción')
ON CONFLICT (name) DO NOTHING;
