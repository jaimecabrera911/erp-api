DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  l1_1 UUID;
  l1_2 UUID;
  l1_3 UUID;
  l1_4 UUID;
  l1_5 UUID;
  l1_6 UUID;
  l1_7 UUID;
  l1_8 UUID;
  l1_9 UUID;
BEGIN

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1', 'ACTIVO', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_1;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2', 'PASIVO', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_2;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3', 'PATRIMONIO', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_3;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4', 'INGRESOS', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_4;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5', 'GASTOS', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_5;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6', 'COSTOS DE VENTAS', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_6;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '7', 'COSTOS DE PRODUCCION O DE OPERACION', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_7;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8', 'CUENTAS DE ORDEN DEUDORAS', 1, NULL, 'debit', false, true)
  RETURNING id INTO l1_8;

  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9', 'CUENTAS DE ORDEN ACREEDORAS', 1, NULL, 'credit', false, true)
  RETURNING id INTO l1_9;

  -- Level 2 under 1
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '11', 'DISPONIBLE', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '12', 'INVERSIONES', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '13', 'DEUDORES', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '14', 'INVENTARIOS', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '15', 'PROPIEDADES PLANTA Y EQUIPO', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '16', 'INTANGIBLES', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '17', 'DIFERIDOS', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '18', 'OTROS ACTIVOS', 2, l1_1, 'debit', false, true),
    (gen_random_uuid(), c_id, '19', 'VALORIZACIONES', 2, l1_1, 'debit', false, true);

  -- Level 2 under 2
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '21', 'OBLIGACIONES FINANCIERAS', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '22', 'PROVEEDORES', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '23', 'CUENTAS POR PAGAR', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '24', 'IMPUESTOS, GRAVAMENES Y TASAS', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '25', 'OBLIGACIONES LABORALES', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '26', 'PASIVOS ESTIMADOS Y PROVISIONES', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '27', 'DIFERIDOS', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '28', 'OTROS PASIVOS', 2, l1_2, 'credit', false, true),
    (gen_random_uuid(), c_id, '29', 'BONOS Y PAPELES COMERCIALES', 2, l1_2, 'credit', false, true);

  -- Level 2 under 3
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '31', 'CAPITAL SOCIAL', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '32', 'SUPERAVIT DE CAPITAL', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '33', 'RESERVAS', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '34', 'REVALORIZACION DEL PATRIMONIO', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '35', 'DIVIDENDOS O PARTICIPACIONES DECRETADOS EN ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '36', 'RESULTADOS DEL EJERCICIO', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '37', 'RESULTADOS DE EJERCICIOS ANTERIORES', 2, l1_3, 'credit', false, true),
    (gen_random_uuid(), c_id, '38', 'SUPERAVIT POR VALORIZACIONES', 2, l1_3, 'credit', false, true);

  -- Level 2 under 4
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '41', 'OPERACIONALES', 2, l1_4, 'credit', false, true),
    (gen_random_uuid(), c_id, '42', 'NO OPERACIONALES', 2, l1_4, 'credit', false, true),
    (gen_random_uuid(), c_id, '47', 'AJUSTES POR INFLACION', 2, l1_4, 'credit', false, true);

  -- Level 2 under 5
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '51', 'OPERACIONALES DE ADMINISTRACION', 2, l1_5, 'debit', false, true),
    (gen_random_uuid(), c_id, '52', 'OPERACIONALES DE VENTAS', 2, l1_5, 'debit', false, true),
    (gen_random_uuid(), c_id, '53', 'NO OPERACIONALES', 2, l1_5, 'debit', false, true),
    (gen_random_uuid(), c_id, '54', 'IMPUESTO DE RENTA Y COMPLEMENTARIOS', 2, l1_5, 'debit', false, true),
    (gen_random_uuid(), c_id, '59', 'GANANCIAS Y PERDIDAS', 2, l1_5, 'debit', false, true);

  -- Level 2 under 6
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '61', 'COSTO DE VENTAS Y DE PRESTACION DE SERVICIOS', 2, l1_6, 'debit', false, true),
    (gen_random_uuid(), c_id, '62', 'COMPRAS', 2, l1_6, 'debit', false, true);

  -- Level 2 under 7
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '71', 'MATERIA PRIMA', 2, l1_7, 'debit', false, true),
    (gen_random_uuid(), c_id, '72', 'MANO DE OBRA DIRECTA', 2, l1_7, 'debit', false, true),
    (gen_random_uuid(), c_id, '73', 'COSTOS INDIRECTOS', 2, l1_7, 'debit', false, true),
    (gen_random_uuid(), c_id, '74', 'CONTRATOS DE SERVICIOS', 2, l1_7, 'debit', false, true);

  -- Level 2 under 8
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '81', 'DERECHOS CONTINGENTES', 2, l1_8, 'debit', false, true),
    (gen_random_uuid(), c_id, '82', 'DEUDORAS FISCALES', 2, l1_8, 'debit', false, true),
    (gen_random_uuid(), c_id, '83', 'DEUDORAS DE CONTROL', 2, l1_8, 'debit', false, true),
    (gen_random_uuid(), c_id, '84', 'DERECHOS CONTINGENTES POR CONTRA', 2, l1_8, 'debit', false, true),
    (gen_random_uuid(), c_id, '85', 'DEUDORAS FISCALES POR CONTRA', 2, l1_8, 'debit', false, true),
    (gen_random_uuid(), c_id, '86', 'DEUDORAS DE CONTROL POR CONTRA', 2, l1_8, 'debit', false, true);

  -- Level 2 under 9
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '91', 'RESPONSABILIDADES CONTINGENTES', 2, l1_9, 'credit', false, true),
    (gen_random_uuid(), c_id, '92', 'ACREEDORAS FISCALES', 2, l1_9, 'credit', false, true),
    (gen_random_uuid(), c_id, '93', 'ACREEDORAS DE CONTROL', 2, l1_9, 'credit', false, true),
    (gen_random_uuid(), c_id, '94', 'RESPONSABILIDADES CONTINGENTES POR CONTRA', 2, l1_9, 'credit', false, true),
    (gen_random_uuid(), c_id, '95', 'ACREEDORAS FISCALES POR CONTRA', 2, l1_9, 'credit', false, true),
    (gen_random_uuid(), c_id, '96', 'ACREEDORAS DE CONTROL POR CONTRA', 2, l1_9, 'credit', false, true);

END $$;
