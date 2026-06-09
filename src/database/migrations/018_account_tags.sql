DROP TABLE IF EXISTS account_tags_mapping CASCADE;
DROP TABLE IF EXISTS account_tags CASCADE;

CREATE TABLE account_tags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id VARCHAR(50) NOT NULL,
  name VARCHAR(100) NOT NULL,
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  CONSTRAINT uq_account_tag_company_name UNIQUE (company_id, name)
);

CREATE TABLE account_tags_mapping (
  account_id UUID NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
  tag_id UUID NOT NULL REFERENCES account_tags(id) ON DELETE CASCADE,
  PRIMARY KEY (account_id, tag_id)
);
