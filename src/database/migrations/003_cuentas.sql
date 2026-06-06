CREATE TABLE cuentas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID NOT NULL REFERENCES empresas(id) ON DELETE RESTRICT,
  codigo VARCHAR(20) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  nivel INTEGER NOT NULL CHECK (nivel BETWEEN 1 AND 8),
  cuenta_padre_id UUID REFERENCES cuentas(id) ON DELETE RESTRICT,
  naturaleza VARCHAR(10) NOT NULL CHECK (naturaleza IN ('deudora', 'acreedora')),
  acepta_movimiento BOOLEAN DEFAULT false,
  activa BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (empresa_id, codigo),
  CHECK (
    CASE nivel
      WHEN 1 THEN LENGTH(codigo) = 1
      WHEN 2 THEN LENGTH(codigo) = 2
      WHEN 3 THEN LENGTH(codigo) = 4
      WHEN 4 THEN LENGTH(codigo) = 6
      WHEN 5 THEN LENGTH(codigo) = 8
      ELSE LENGTH(codigo) BETWEEN 1 AND 20
    END
  )
);

CREATE INDEX idx_cuentas_empresa ON cuentas(empresa_id);
CREATE INDEX idx_cuentas_padre ON cuentas(cuenta_padre_id);
CREATE INDEX idx_cuentas_codigo ON cuentas(empresa_id, codigo);
