-- Seed: Chart of Accounts — Nivel 3 (auxiliares)
-- Nombres en español, UUIDs v4 automáticos
-- Ejecutar después de 001_chart_of_accounts_l1_l2.sql

DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  pid UUID;
BEGIN
  -- Helper macro: lookup parent by code level-2 and insert child
  -- (using a temporary approach with individual inserts)

  -- 11 — Activos Corrientes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '1105', 'Caja', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1110', 'Bancos', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1120', 'Cuentas por Cobrar', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1130', 'Inventarios', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1140', 'Gastos Prepagados', 3, pid, 'debit', true, true);

  -- 12 — Activos No Corrientes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '1205', 'Propiedades, Planta y Equipo', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1210', 'Vehículos', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1215', 'Equipo de Oficina', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1220', 'Equipo de Cómputo', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1225', 'Mejoras en Arrendamientos', 3, pid, 'debit', true, true);

  -- 13 — Activos Intangibles
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '1305', 'Software y Licencias', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1310', 'Crédito Mercantil', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '1315', 'Marcas y Patentes', 3, pid, 'debit', true, true);

  -- 14 — Depreciación y Amortización
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '1405', 'Dep. Acumulada — PPE', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '1410', 'Dep. Acumulada — Vehículos', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '1415', 'Amortización Acumulada', 3, pid, 'credit', true, true);

  -- 21 — Pasivos Corrientes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '2105', 'Proveedores', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2110', 'Impuestos por Pagar', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2115', 'Nómina por Pagar', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2120', 'Obligaciones Financieras Corto Plazo', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2125', 'Pasivos Acumulados', 3, pid, 'credit', true, true);

  -- 22 — Pasivos No Corrientes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '2205', 'Obligaciones Financieras Largo Plazo', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2210', 'Bonos por Pagar', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2215', 'Arrendamientos por Pagar', 3, pid, 'credit', true, true);

  -- 23 — Provisiones
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '2305', 'Provisiones Legales', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '2310', 'Provisiones Prestaciones Sociales', 3, pid, 'credit', true, true);

  -- 31 — Capital
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '3105', 'Capital Suscrito y Pagado', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '3110', 'Capital Adicional', 3, pid, 'credit', true, true);

  -- 32 — Reservas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '3205', 'Reserva Legal', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '3210', 'Reserva Estatutaria', 3, pid, 'credit', true, true);

  -- 33 — Resultados Acumulados
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '33');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '3305', 'Utilidades Acumuladas', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '3310', 'Pérdidas Acumuladas', 3, pid, 'debit', true, true);

  -- 34 — Resultado del Ejercicio
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '34');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '3405', 'Utilidad del Ejercicio', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '3410', 'Pérdida del Ejercicio', 3, pid, 'debit', true, true);

  -- 41 — Ingresos Operacionales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '4105', 'Venta de Bienes', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '4110', 'Prestación de Servicios', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '4115', 'Devoluciones en Ventas', 3, pid, 'debit', true, true);

  -- 42 — Ingresos No Operacionales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '4205', 'Ingresos Financieros', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '4210', 'Utilidad en Venta de Activos', 3, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '4215', 'Otros Ingresos No Operacionales', 3, pid, 'credit', true, true);

  -- 51 — Gastos Administrativos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '5105', 'Sueldos y Salarios', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5110', 'Prestaciones Sociales', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5115', 'Arrendamientos', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5120', 'Servicios Públicos', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5125', 'Útiles y Papelería', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5130', 'Honorarios Profesionales', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5135', 'Seguros', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5140', 'Depreciación', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5145', 'Amortización', 3, pid, 'debit', true, true);

  -- 52 — Gastos de Venta
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '5205', 'Publicidad y Mercadeo', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5210', 'Comisiones en Ventas', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5215', 'Fletes y Transporte', 3, pid, 'debit', true, true);

  -- 53 — Gastos Financieros
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '5305', 'Gastos Bancarios', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5310', 'Intereses', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5315', 'Diferencia en Cambio', 3, pid, 'debit', true, true);

  -- 54 — Gastos Tributarios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '54');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '5405', 'Impuesto de Renta', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5410', 'Impuesto al Consumo', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '5415', 'Impuesto de Industria y Comercio', 3, pid, 'debit', true, true);

  -- 61 — Costo de Ventas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '6105', 'Materia Prima', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '6110', 'Mano de Obra Directa', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '6115', 'Costos Indirectos de Fabricación', 3, pid, 'debit', true, true);

  -- 62 — Costo de Servicios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '6205', 'Costos Directos de Servicios', 3, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '6210', 'Costos Indirectos de Servicios', 3, pid, 'debit', true, true);
END $$;
