-- Seed: Chart of Accounts (Plan de Cuentas)
-- Niveles 1 y 2 — nombres en español, UUIDs v4 automáticos
-- Company placeholder: 00000000-0000-0000-0000-000000000001

DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  -- Level 1 IDs (store for parent references)
  l1_activos UUID;
  l1_pasivos UUID;
  l1_patrimonio UUID;
  l1_ingresos UUID;
  l1_gastos UUID;
  l1_costos UUID;
BEGIN
  -- Level 1: Grupos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1', 'Activos', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_activos;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2', 'Pasivos', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_pasivos;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3', 'Patrimonio', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_patrimonio;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4', 'Ingresos', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_ingresos;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5', 'Gastos', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_gastos;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6', 'Costos', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_costos;

  -- Level 2: Activos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '11', 'Activos Corrientes', 2, l1_activos, 'debit', false, true),
    (gen_random_uuid(), c_id, '12', 'Activos No Corrientes', 2, l1_activos, 'debit', false, true),
    (gen_random_uuid(), c_id, '13', 'Activos Intangibles', 2, l1_activos, 'debit', false, true),
    (gen_random_uuid(), c_id, '14', 'Depreciación y Amortización', 2, l1_activos, 'credit', false, true);

  -- Level 2: Pasivos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '21', 'Pasivos Corrientes', 2, l1_pasivos, 'credit', false, true),
    (gen_random_uuid(), c_id, '22', 'Pasivos No Corrientes', 2, l1_pasivos, 'credit', false, true),
    (gen_random_uuid(), c_id, '23', 'Provisiones', 2, l1_pasivos, 'credit', false, true);

  -- Level 2: Patrimonio
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '31', 'Capital', 2, l1_patrimonio, 'credit', false, true),
    (gen_random_uuid(), c_id, '32', 'Reservas', 2, l1_patrimonio, 'credit', false, true),
    (gen_random_uuid(), c_id, '33', 'Resultados Acumulados', 2, l1_patrimonio, 'credit', false, true),
    (gen_random_uuid(), c_id, '34', 'Resultado del Ejercicio', 2, l1_patrimonio, 'credit', false, true);

  -- Level 2: Ingresos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '41', 'Ingresos Operacionales', 2, l1_ingresos, 'credit', false, true),
    (gen_random_uuid(), c_id, '42', 'Ingresos No Operacionales', 2, l1_ingresos, 'credit', false, true);

  -- Level 2: Gastos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '51', 'Gastos Administrativos', 2, l1_gastos, 'debit', false, true),
    (gen_random_uuid(), c_id, '52', 'Gastos de Venta', 2, l1_gastos, 'debit', false, true),
    (gen_random_uuid(), c_id, '53', 'Gastos Financieros', 2, l1_gastos, 'debit', false, true),
    (gen_random_uuid(), c_id, '54', 'Gastos Tributarios', 2, l1_gastos, 'debit', false, true);

  -- Level 2: Costos
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '61', 'Costo de Ventas', 2, l1_costos, 'debit', false, true),
    (gen_random_uuid(), c_id, '62', 'Costo de Servicios', 2, l1_costos, 'debit', false, true);
END $$;
