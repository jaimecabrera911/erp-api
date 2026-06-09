INSERT INTO account_types (id, name, description) VALUES
  (gen_random_uuid(), 'Receivable',    'Cuentas por cobrar: clientes, deudores'),
  (gen_random_uuid(), 'Payable',       'Cuentas por pagar: proveedores, acreedores'),
  (gen_random_uuid(), 'Liquidity',     'Banco y caja / Liquidez: bancos, caja, efectivo'),
  (gen_random_uuid(), 'Current Assets','Activo circulante: inventarios, anticipos, impuestos a favor'),
  (gen_random_uuid(), 'Non-current Assets','Activo no circulante: activos de largo plazo'),
  (gen_random_uuid(), 'Fixed Assets',  'Activos fijos: propiedad, planta y equipo'),
  (gen_random_uuid(), 'Current Liabilities','Pasivo circulante: obligaciones de corto plazo'),
  (gen_random_uuid(), 'Non-current Liabilities','Pasivo no circulante: obligaciones de largo plazo'),
  (gen_random_uuid(), 'Equity',        'Patrimonio: capital, reservas, resultados acumulados'),
  (gen_random_uuid(), 'Income',        'Ingresos: ventas e ingresos operacionales'),
  (gen_random_uuid(), 'Other Income',  'Otros ingresos: ingresos no operacionales'),
  (gen_random_uuid(), 'Expenses',      'Gastos: gastos operacionales/administrativos'),
  (gen_random_uuid(), 'Cost of Revenue','Costo de ventas: COGS'),
  (gen_random_uuid(), 'Depreciation',  'Depreciación: gasto por depreciación/amortización'),
  (gen_random_uuid(), 'Off-Balance Sheet','Fuera de balance: cuentas informativas')
ON CONFLICT (name) DO NOTHING;
