CREATE TABLE sales_invoices (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  document_type VARCHAR(20) NOT NULL DEFAULT 'FV' CHECK (document_type IN ('FV', 'NC')),
  prefix VARCHAR(10) NOT NULL DEFAULT '',
  number INTEGER NOT NULL,
  entry_date DATE NOT NULL,
  customer_id UUID NOT NULL REFERENCES entities(id) ON DELETE RESTRICT,
  description TEXT,
  subtotal NUMERIC(18,4) NOT NULL DEFAULT 0,
  tax_total NUMERIC(18,4) NOT NULL DEFAULT 0,
  total NUMERIC(18,4) NOT NULL DEFAULT 0,
  status VARCHAR(20) NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'posted', 'voided')),
  related_invoice_id UUID REFERENCES sales_invoices(id) ON DELETE RESTRICT,
  created_by VARCHAR(200),
  posted_at TIMESTAMPTZ,
  voided_at TIMESTAMPTZ,
  void_reason TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, document_type, prefix, number)
);

CREATE TABLE sales_invoice_lines (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  invoice_id UUID NOT NULL REFERENCES sales_invoices(id) ON DELETE CASCADE,
  account_id UUID NOT NULL REFERENCES accounts(id) ON DELETE RESTRICT,
  description TEXT,
  quantity NUMERIC(18,4) NOT NULL DEFAULT 1,
  unit_price NUMERIC(18,4) NOT NULL DEFAULT 0,
  subtotal NUMERIC(18,4) NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE sales_invoice_taxes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  invoice_id UUID NOT NULL REFERENCES sales_invoices(id) ON DELETE CASCADE,
  tax_id UUID NOT NULL REFERENCES taxes(id) ON DELETE RESTRICT,
  taxable_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
  tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_si_company_date ON sales_invoices(company_id, entry_date);
CREATE INDEX idx_si_customer ON sales_invoices(customer_id);
CREATE INDEX idx_si_status ON sales_invoices(status);
CREATE INDEX idx_sil_invoice ON sales_invoice_lines(invoice_id);
CREATE INDEX idx_sit_invoice ON sales_invoice_taxes(invoice_id);
