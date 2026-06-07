CREATE TABLE entities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE RESTRICT,
  entity_type VARCHAR(20) NOT NULL CHECK (entity_type IN ('customer', 'supplier', 'employee', 'bank', 'other')),
  document_type VARCHAR(10) NOT NULL DEFAULT 'NIT' CHECK (document_type IN ('NIT', 'CC', 'CE', 'PP', 'NIT_EXT')),
  document_number VARCHAR(30) NOT NULL,
  business_name VARCHAR(300) NOT NULL,
  trade_name VARCHAR(300),
  address VARCHAR(300),
  phone VARCHAR(50),
  email VARCHAR(200),
  contact_person VARCHAR(200),
  city VARCHAR(100),
  tax_regime VARCHAR(50),
  retention_agent BOOLEAN DEFAULT false,
  great_contributor BOOLEAN DEFAULT false,
  self_retaining BOOLEAN DEFAULT false,
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (company_id, document_type, document_number)
);

CREATE INDEX idx_entities_company ON entities(company_id);
CREATE INDEX idx_entities_type ON entities(company_id, entity_type);
