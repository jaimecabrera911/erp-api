-- Seed: Chart of Accounts — Level 4 (subaccounts)
-- Based on Colombian PUC structure, Spanish names, auto UUIDs v4
-- Run after 002_chart_of_accounts_l3.sql

DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  pid UUID;
BEGIN
  -- 1105 — Caja
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '110501', 'Caja General', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '110502', 'Caja Menor', 4, pid, 'debit', true, true);

  -- 1110 — Bancos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '111001', 'Banco de Bogotá', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '111002', 'Bancolombia', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '111003', 'Davivienda', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '111004', 'BBVA', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '111005', 'Otros Bancos', 4, pid, 'debit', true, true);

  -- 1120 — Cuentas por Cobrar
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '112001', 'Clientes Nacionales', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '112002', 'Clientes del Exterior', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '112005', 'Cuentas por Cobrar a Socios', 4, pid, 'debit', true, true);

  -- 1130 — Inventarios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1130');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '113001', 'Inventario de Mercancías', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '113005', 'Inventario de Materias Primas', 4, pid, 'debit', true, true);

  -- 1140 — Gastos Prepagados
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1140');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '114001', 'Seguros Prepagados', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '114002', 'Arrendamientos Prepagados', 4, pid, 'debit', true, true);

  -- 1205 — Propiedades, Planta y Equipo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '120501', 'Terrenos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '120502', 'Edificios', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '120503', 'Maquinaria y Equipo', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '120504', 'Muebles y Enseres', 4, pid, 'debit', true, true);

  -- 1210 — Vehículos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '121001', 'Automóviles', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '121002', 'Camiones', 4, pid, 'debit', true, true);

  -- 1215 — Equipo de Oficina
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '121501', 'Equipos de Oficina', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '121502', 'Equipos de Comunicación', 4, pid, 'debit', true, true);

  -- 1220 — Equipo de Cómputo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '122001', 'Equipos de Procesamiento', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '122002', 'Periféricos', 4, pid, 'debit', true, true);

  -- 1225 — Mejoras en Arrendamientos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '122501', 'Mejoras en Propiedades Arrendadas', 4, pid, 'debit', true, true);

  -- 1305 — Software y Licencias
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '130501', 'Licencias', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '130502', 'Software', 4, pid, 'debit', true, true);

  -- 1310 — Crédito Mercantil
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '131001', 'Crédito Mercantil', 4, pid, 'debit', true, true);

  -- 1315 — Marcas y Patentes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '131501', 'Marcas', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '131502', 'Patentes', 4, pid, 'debit', true, true);

  -- 1405 — Dep. Acumulada — PPE
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '140501', 'Dep. Acumulada — Edificios', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '140502', 'Dep. Acumulada — Maquinaria', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '140503', 'Dep. Acumulada — Muebles', 4, pid, 'credit', true, true);

  -- 1410 — Dep. Acumulada — Vehículos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1410');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '141001', 'Dep. Acumulada — Vehículos', 4, pid, 'credit', true, true);

  -- 1415 — Amortización Acumulada
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1415');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '141501', 'Amortización Acumulada — Software', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '141502', 'Amortización Acumulada — Marcas', 4, pid, 'credit', true, true);

  -- 2105 — Proveedores
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '210501', 'Proveedores Nacionales', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '210502', 'Proveedores del Exterior', 4, pid, 'credit', true, true);

  -- 2110 — Impuestos por Pagar
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '211001', 'IVA por Pagar', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '211002', 'Retención en la Fuente por Pagar', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '211003', 'Impuesto de Renta por Pagar', 4, pid, 'credit', true, true);

  -- 2115 — Nómina por Pagar
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '211501', 'Salarios por Pagar', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '211502', 'Aportes Parafiscales por Pagar', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '211503', 'Seguridad Social por Pagar', 4, pid, 'credit', true, true);

  -- 2120 — Obligaciones Financieras Corto Plazo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '212001', 'Bancos Nacionales — CP', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '212002', 'Bancos del Exterior — CP', 4, pid, 'credit', true, true);

  -- 2125 — Pasivos Acumulados
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '212501', 'Intereses por Pagar', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '212502', 'Servicios Públicos por Pagar', 4, pid, 'credit', true, true);

  -- 2205 — Obligaciones Financieras Largo Plazo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '220501', 'Bancos Nacionales — LP', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '220502', 'Bancos del Exterior — LP', 4, pid, 'credit', true, true);

  -- 2210 — Bonos por Pagar
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '221001', 'Bonos Ordinarios', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '221002', 'Bonos Convertibles', 4, pid, 'credit', true, true);

  -- 2215 — Arrendamientos por Pagar
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '221501', 'Arrendamiento Financiero', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '221502', 'Arrendamiento Operativo', 4, pid, 'credit', true, true);

  -- 2305 — Provisiones Legales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '230501', 'Provisión Prestaciones Sociales', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '230502', 'Provisión Vacaciones', 4, pid, 'credit', true, true);

  -- 2310 — Provisiones Prestaciones Sociales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '231001', 'Cesantías', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '231002', 'Intereses a las Cesantías', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '231003', 'Prima de Servicios', 4, pid, 'credit', true, true);

  -- 3105 — Capital Suscrito y Pagado
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '310501', 'Capital Suscrito', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '310502', 'Capital Pagado', 4, pid, 'credit', true, true);

  -- 3110 — Capital Adicional
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '311001', 'Prima en Colocación de Acciones', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '311002', 'Donaciones', 4, pid, 'credit', true, true);

  -- 3205 — Reserva Legal
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '320501', 'Reserva Legal Obligatoria', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '320502', 'Reserva Legal Voluntaria', 4, pid, 'credit', true, true);

  -- 3210 — Reserva Estatutaria
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '321001', 'Reserva para Futuras Expansiones', 4, pid, 'credit', true, true);

  -- 3305 — Utilidades Acumuladas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '330501', 'Utilidades de Ejercicios Anteriores', 4, pid, 'credit', true, true);

  -- 3310 — Pérdidas Acumuladas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '331001', 'Pérdidas de Ejercicios Anteriores', 4, pid, 'debit', true, true);

  -- 3405 — Utilidad del Ejercicio
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '340501', 'Utilidad Neta del Período', 4, pid, 'credit', true, true);

  -- 3410 — Pérdida del Ejercicio
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3410');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '341001', 'Pérdida Neta del Período', 4, pid, 'debit', true, true);

  -- 4105 — Venta de Bienes
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '410501', 'Venta de Mercancías', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '410502', 'Venta de Productos Terminados', 4, pid, 'credit', true, true);

  -- 4110 — Prestación de Servicios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '411001', 'Servicios de Consultoría', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '411002', 'Servicios Técnicos', 4, pid, 'credit', true, true);

  -- 4115 — Devoluciones en Ventas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '411501', 'Devoluciones en Venta de Bienes', 4, pid, 'debit', true, true);

  -- 4205 — Ingresos Financieros
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '420501', 'Intereses Financieros', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '420502', 'Rendimientos Financieros', 4, pid, 'credit', true, true);

  -- 4210 — Utilidad en Venta de Activos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '421001', 'Utilidad Venta PPE', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '421002', 'Utilidad Venta Intangibles', 4, pid, 'credit', true, true);

  -- 4215 — Otros Ingresos No Operacionales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '421501', 'Arrendamientos', 4, pid, 'credit', true, true),
    (gen_random_uuid(), c_id, '421502', 'Indemnizaciones', 4, pid, 'credit', true, true);

  -- 5105 — Sueldos y Salarios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '510501', 'Sueldos Básicos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '510502', 'Horas Extras', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '510503', 'Comisiones', 4, pid, 'debit', true, true);

  -- 5110 — Prestaciones Sociales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '511001', 'Cesantías', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '511002', 'Intereses a las Cesantías', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '511003', 'Prima de Servicios', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '511004', 'Vacaciones', 4, pid, 'debit', true, true);

  -- 5115 — Arrendamientos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '511501', 'Arrendamiento Oficinas', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '511502', 'Arrendamiento Equipos', 4, pid, 'debit', true, true);

  -- 5120 — Servicios Públicos
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '512001', 'Energía Eléctrica', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '512002', 'Acueducto y Alcantarillado', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '512003', 'Teléfono e Internet', 4, pid, 'debit', true, true);

  -- 5125 — Útiles y Papelería
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '512501', 'Papelería', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '512502', 'Útiles de Oficina', 4, pid, 'debit', true, true);

  -- 5130 — Honorarios Profesionales
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5130');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '513001', 'Honorarios Contables', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '513002', 'Honorarios Jurídicos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '513003', 'Honorarios Auditoría', 4, pid, 'debit', true, true);

  -- 5135 — Seguros
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5135');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '513501', 'Seguro de Vehículos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '513502', 'Seguro de Propiedades', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '513503', 'Seguro de Vida', 4, pid, 'debit', true, true);

  -- 5140 — Depreciación
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5140');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '514001', 'Depreciación PPE', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '514002', 'Depreciación Vehículos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '514003', 'Depreciación Equipo Oficina', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '514004', 'Depreciación Equipo Cómputo', 4, pid, 'debit', true, true);

  -- 5145 — Amortización
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5145');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '514501', 'Amortización Software', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '514502', 'Amortización Marcas', 4, pid, 'debit', true, true);

  -- 5205 — Publicidad y Mercadeo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '520501', 'Publicidad en Medios', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '520502', 'Material POP', 4, pid, 'debit', true, true);

  -- 5210 — Comisiones en Ventas
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '521001', 'Comisiones Vendedores', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '521002', 'Comisiones Representantes', 4, pid, 'debit', true, true);

  -- 5215 — Fletes y Transporte
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '521501', 'Fletes en Ventas', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '521502', 'Transporte', 4, pid, 'debit', true, true);

  -- 5305 — Gastos Bancarios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '530501', 'Comisiones Bancarias', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '530502', 'Chequeras', 4, pid, 'debit', true, true);

  -- 5310 — Intereses
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '531001', 'Intereses Préstamos', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '531002', 'Intereses Moratorios', 4, pid, 'debit', true, true);

  -- 5315 — Diferencia en Cambio
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '531501', 'Diferencia en Cambio', 4, pid, 'debit', true, true);

  -- 5405 — Impuesto de Renta
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '540501', 'Impuesto Renta Corriente', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '540502', 'Impuesto Renta Diferido', 4, pid, 'debit', true, true);

  -- 5410 — Impuesto al Consumo
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5410');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '541001', 'IVA Descontable', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '541002', 'IVA No Descontable', 4, pid, 'debit', true, true);

  -- 5415 — Impuesto de Industria y Comercio
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5415');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '541501', 'ICA del Período', 4, pid, 'debit', true, true);

  -- 6105 — Materia Prima
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '610501', 'Materia Prima Nacional', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '610502', 'Materia Prima Importada', 4, pid, 'debit', true, true);

  -- 6110 — Mano de Obra Directa
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '611001', 'Mano de Obra Directa Producción', 4, pid, 'debit', true, true);

  -- 6115 — Costos Indirectos de Fabricación
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '611501', 'Material Indirecto', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '611502', 'Mano de Obra Indirecta', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '611503', 'Mantenimiento', 4, pid, 'debit', true, true);

  -- 6205 — Costos Directos de Servicios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '620501', 'Costos Directos Consultoría', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '620502', 'Costos Directos Mantenimiento', 4, pid, 'debit', true, true);

  -- 6210 — Costos Indirectos de Servicios
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active) VALUES
    (gen_random_uuid(), c_id, '621001', 'Material Indirecto Servicios', 4, pid, 'debit', true, true),
    (gen_random_uuid(), c_id, '621002', 'Herramientas', 4, pid, 'debit', true, true);
END $$;
