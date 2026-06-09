-- Make account_id nullable on sales_invoice_lines
ALTER TABLE sales_invoice_lines ALTER COLUMN account_id DROP NOT NULL;

-- Add product_id referencing products
ALTER TABLE sales_invoice_lines ADD COLUMN product_id UUID REFERENCES products(id) ON DELETE RESTRICT;

-- Add line_type column with check constraint
ALTER TABLE sales_invoice_lines ADD COLUMN line_type VARCHAR(20) NOT NULL DEFAULT 'account' CHECK (line_type IN ('product', 'account', 'section', 'note'));

-- Add sequence column for line ordering
ALTER TABLE sales_invoice_lines ADD COLUMN sequence INTEGER NOT NULL DEFAULT 0;
