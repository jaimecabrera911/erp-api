CREATE TABLE product_categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  code VARCHAR(20) NOT NULL,
  name VARCHAR(200) NOT NULL,
  description TEXT,
  parent_id UUID REFERENCES product_categories(id) ON DELETE RESTRICT,
  income_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  expense_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, code)
);

CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  code VARCHAR(50) NOT NULL,
  name VARCHAR(300) NOT NULL,
  description TEXT,
  category_id UUID REFERENCES product_categories(id) ON DELETE RESTRICT,
  sale_price NUMERIC(15,2) NOT NULL DEFAULT 0,
  cost_price NUMERIC(15,2) NOT NULL DEFAULT 0,
  unit_of_measure VARCHAR(10) NOT NULL DEFAULT 'Unit',
  active BOOLEAN NOT NULL DEFAULT true,
  income_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  expense_account_id UUID REFERENCES accounts(id) ON DELETE RESTRICT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, code)
);

CREATE INDEX idx_pc_company ON product_categories(company_id);
CREATE INDEX idx_prod_company ON products(company_id);
CREATE INDEX idx_prod_category ON products(category_id);
