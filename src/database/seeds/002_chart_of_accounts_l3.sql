DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  pid UUID;
BEGIN

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1105', 'CAJA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1110', 'BANCOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1115', 'REMESAS EN TRANSITO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1120', 'CUENTAS DE AHORRO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '11');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1125', 'FONDOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1205', 'ACCIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1210', 'CUOTAS O PARTES DE INTERES SOCIAL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1215', 'BONOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1220', 'CEDULAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1225', 'CERTIFICADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1230', 'PAPELES COMERCIALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1235', 'TITULOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1240', 'ACEPTACIONES BANCARIAS O FINANCIERAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1245', 'DERECHOS FIDUCIARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1250', 'DERECHOS DE RECOMPRA DE INVERSIONES NEGOCIADAS (REPOS)', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1255', 'OBLIGATORIAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1260', 'CUENTAS EN PARTICIPACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1295', 'OTRAS INVERSIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '12');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1299', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1305', 'CLIENTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1310', 'CUENTAS CORRIENTES COMERCIALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1315', 'CUENTAS POR COBRAR A CASA MATRIZ', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1320', 'CUENTAS POR COBRAR A VINCULADOS ECONOMICOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1323', 'CUENTAS POR COBRAR A DIRECTORES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1325', 'CUENTA S POR COBRAR A SOCIOS Y ACCIONISTAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1328', 'APORTES POR COBRAR', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1330', 'ANTICIPOS Y AVANCES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1332', 'CUENTAS DE OPERACION CONJUNTA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1335', 'DEPOSITOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1340', 'PROMESAS DE COMPRA VENTA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1345', 'INGRESOS POR COBRAR', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1350', 'RETENCION SOBRE CONTRATOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1355', 'ANTICIPO DE IMPUESTOS Y CONTRIBUCIONES O SALDOS A FAVOR', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1360', 'RECLAMACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1365', 'CUENTAS POR COBRAR A TRABAJADORES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1370', 'PRESTAMOS A PARTICULARES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1380', 'DEUDORES VARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1385', 'DERECHOS DE RECOMPRA DE CARTERA NEGOCIADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1390', 'DEUDAS DE DIFICIL COBRO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '13');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1399', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1405', 'MATERIAS PRIMAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1410', 'PRODUCTOS EN PROCESO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1415', 'OBRAS DE CONSTRUCCION EN CURSO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1417', 'OBRAS DE URBANISMO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1420', 'CONTRATOS EN EJECUCION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1425', 'CULTIVOS EN DESARROLLO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1428', 'PLANTACIONES AGRICOLAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1430', 'PRODUCTOS TERMINADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1435', 'MERCANCIAS NO FABRICADAS POR LA EMPRESA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1440', 'BIENES RAICES PARA LA VENTA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1445', 'SEMOVIENTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1450', 'TERRENOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1455', '', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1460', 'ENVASES Y EMPAQUES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1465', 'INVENTARIOS EN TRANSITO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '14');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1499', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1504', 'TERRENOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1506', 'MATERIALES PROYECTOS PETROLEROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1508', 'CONSTRUCCIONES EN CURSO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1512', 'MAQUINARIA Y EQUIPOS EN MONTAJE', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1516', 'CONSTRUCCIONES Y EDIFICACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1520', 'MAQUINARIA Y EQUIPO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1524', 'EQUIPO DE OFICINA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1528', 'EQUIPO DE COMPUTACION Y COMUNICACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1532', 'EQUIPO MEDICO - CIENTIFICO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1536', 'EQUIPO DE HOTELES Y RESTAURANTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1540', 'FLOTA Y EQUIPO DE TRANSPORTE', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1544', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1548', 'FLOTA Y EQUIPO AEREO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1552', 'FLOTA Y EQUIPO FERREO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1556', 'ACUEDUCTOS PLANTAS Y REDES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1560', 'ARMAMENTO DE VIGILANCIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1562', 'ENVASES Y EMPAQUES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1564', 'PLANTACIONES AGRICOLAS Y FORESTALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1568', 'VIAS DE COMUNICACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1572', 'MINAS Y CANTERAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1576', 'POZOS ARTESIANOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1580', 'YACIMIENTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1584', 'SEMOVIENTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1588', 'PROPIEDADES PLANTA Y EQUIPO EN TRANSITO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1592', 'DEPRECIACION ACUMULADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1596', 'DEPRECIACION DIFERIDA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1597', 'AMORTIZACION ACUMULADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1598', 'AGOTAMIENTO ACUMULADO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '15');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1599', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1605', 'CREDITO MERCANTIL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1610', 'MARCAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1615', 'PATENTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1620', 'CONCESIONES Y FRANQUICIAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1625', 'DERECHOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1630', 'KNOW HOW', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1635', 'LICENCIAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1698', 'DEPRECIACION Y/O AMORTIZACION ACUMULADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '16');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1699', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1705', 'GASTOS PAGADOS POR ANTICIPADO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1710', 'CARGOS DIFERIDOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1715', 'COSTOS DE EXPLORACION POR AMORTIZAR', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1720', 'COSTOS DE EXPLOTACION Y DESARROLLO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1730', 'CARGOS POR CORRECCION MONETARIA DIFERIDA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '17');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1798', 'AMORTIZACION ACUMULADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '18');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1805', 'BIENES DE ARTE Y CULTURA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '18');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1895', 'DIVERSOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '18');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1899', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '19');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1905', 'DE INVERSIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '19');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1910', 'DE PROPIEDADES PLANTA Y EQUIPO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '19');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '1995', 'DE OTROS ACTIVOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2105', 'BANCOS NACIONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2110', 'BANCOS DEL EXTERIOR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2115', 'CORPORACIONES FINANCIERAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2120', 'COMPAÑIAS DE FINANCIAMIENTO COMERCIAL', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2125', 'CORPORACIONES DE AHORRO Y VIVIENDA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2130', 'ENTIDADES FINANCIERAS DEL EXTERIOR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2135', 'COMPROMISOS DE RECOMPRA DE INVERSIONES NEGOCIADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2140', 'COMPROMISOS DE RECOMPRA DE CARTERA NEGOCIADA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2145', 'OBLIGACIONES GUBERNAMENTALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '21');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2195', 'OTRAS OBLIGACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2205', 'NACIONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2210', 'DEL EXTERIOR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2215', 'CUENTAS CORRIENTES COMERCIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2220', 'CASA MATRIZ', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '22');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2225', 'COMPAÑIAS VINCULADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2305', 'CUENTAS CORRIENTES COMERCIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2310', 'A CASA MATRIZ', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2315', 'A COMPAÑIAS VINCULADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2320', 'A CONTRATISTAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2330', 'ORDENES DE COMPRA POR UTILIZAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2335', 'COSTOS Y GASTOS POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2340', 'INSTALAMENTOS POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2345', 'ACREEDORES OFICIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2350', 'REGALIAS POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2355', 'DEUDAS CON ACCIONISTAS O SOCIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2357', 'DEUDAS CON DIRECTORES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2360', 'DIVIDENDOS O PARTICIPACIONES POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2365', 'RETENCION EN LA FUENTE', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2367', 'IMPUESTO A LAS VENTAS RETENIDO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2368', 'IMPUESTO DE INDUSTRIA Y COMERCIO RETENIDO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2370', 'RETENCIONES Y APORTES DE NOMINA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2375', 'CUOTAS POR DEVOLVER', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '23');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2380', 'ACREEDORES VARIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2404', 'DE RENTA Y COMPLEMENTARIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2408', 'IMPUESTO SOBRE LAS VENTAS POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2412', 'DE INDUSTRIA Y COMERCIO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2416', 'A LA PROPIEDAD RAIZ', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2420', 'DERECHOS SOBRE INSTRUMENTOS PUBLICOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2424', 'DE VALORIZACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2428', 'DE TURISMO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2432', 'TASA POR UTILIZACION DE PUERTOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2436', 'DE VEHICULOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2440', 'DE ESPECTACULOS PUBLICOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2444', 'DE HIDROCARBUROS Y MINAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2448', 'REGALIAS E IMPUESTOS A LA PEQUEÑA Y MEDIANA MINERIA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2452', 'A LAS EXPORTACIONES CAFETERAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2456', 'A LAS IMPORTACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2460', 'CUOTAS DE FOMENTO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2464', 'DE LICORES, CERVEZAS Y CIGARRILLOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2468', 'AL SACRIFICIO DE GANADO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2472', 'AL AZAR Y JUEGOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2476', 'GRAVAMENES Y REGALIAS POR UTILIZACION DEL SUELO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '24');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2495', 'OTROS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2505', 'SALARIOS POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2510', 'CESANTIAS CONSOLIDADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2515', 'INTERESES SOBRE CESANTIAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2520', 'PRIMA DE SERVICIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2525', 'VACACIONES CONSOLIDADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2530', 'PRESTACIONES EXTRALEGALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2532', 'PENSIONES POR PAGAR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2535', 'CUOTAS PARTES PENSIONES DE JUBILACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '25');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2540', 'INDEMNIZACIONES LABORALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2605', 'PARA COSTOS Y GASTOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2610', 'PARA OBLIGACIONES LABORALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2615', 'PARA OBLIGACIONES FISCALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2620', 'PENSIONES DE JUBILACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2625', 'PARA OBRAS DE URBANISMO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2630', 'PARA MANTENIMIENTO Y REPARACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2635', 'PARA CONTINGENCIAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2640', 'PARA OBLIGACIONES DE GARANTIAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '26');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2695', 'PROVISIONES DIVERSAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '27');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2705', 'INGRESOS RECIBIDOS POR ANTICIPADO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '27');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2710', 'ABONOS DIFERIDOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '27');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2715', 'UTILIDAD DIFERIDA EN VENTAS A PLAZOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '27');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2720', 'CREDITO POR CORRECCION MONETARIA DIFERIDA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '27');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2725', 'IMPUESTOS DIFERIDOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2805', 'ANTICIPOS Y AVANCES RECIBIDOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2810', 'DEPOSITOS RECIBIDOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2815', 'INGRESOS RECIBIDOS PARA TERCEROS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2820', 'CUENTAS DE OPERACION CONJUNTA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2825', 'RETENCIONES A TERCEROS SOBRE CONTRATOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3205', 'PRIMA EN COLOCACION DE ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3210', 'DONACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3215', 'CREDITO MERCANTIL', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3220', 'SUPERAVIT POR METODO DE PARTICIPACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '32');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3225', 'SUPERAVIT POR VALORIZACION DE INVERSIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2830', 'EMBARGOS JUDICIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2835', 'ACREEDORES DEL SISTEMA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2840', 'CUENTAS EN PARTICIPACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '28');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2895', 'DIVERSOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '29');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2905', 'BONOS EN CIRCULACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '29');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2910', 'BONOS OBLIGATORIAMENTE CONVERTIBLES EN ACCIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '29');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2915', 'PAPELES COMERCIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '29');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2920', 'BONOS PENSIONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '29');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '2925', 'TITULOS PENSIONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3105', 'CAPITAL SUSCRITO Y PAGADO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3110', 'ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL PROPIAS READQUIRIDAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3115', 'APORTES SOCIALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3120', 'CAPITAL ASIGNADO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3125', 'INVERSION SUPLEMENTARIA AL CAPITAL ASIGNADO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '31');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3130', 'CAPITAL DE PERSONAS NATURALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '33');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3305', 'RESERVAS OBLIGATORIAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '33');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3310', 'RESERVAS ESTATUTARIAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '33');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3315', 'RESERVAS OCASIONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '34');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3405', 'AJUSTES POR INFLACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '34');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3410', 'SANEAMIENTO FISCAL', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '34');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3415', 'AJUSTES POR INFLACION DECRETO 3019 DE 1989', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '35');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3505', 'DIVIDENDOS DECRETADOS EN ACCIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '35');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3510', 'PARTICIPACIONES DECRETADAS EN CUOTAS O PARTES DE INTERES SOCIAL', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '36');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3605', 'UTILIDAD DEL EJERCICIO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '36');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3610', 'PERDIDA DEL EJERCICIO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '37');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3705', 'UTILIDADES ACUMULADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '37');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3710', 'PERDIDAS ACUMULADAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '38');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3805', 'DE INVERSIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '38');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3810', 'DE PROPIEDADES PLANTA Y EQUIPO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '38');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '3895', 'DE OTROS ACTIVOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4105', 'AGRICULTURA, GANADERIA, CAZA Y SILVICULTURA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4110', 'PESCA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4115', 'EXPLOTACION DE MINAS Y CANTERAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4120', 'INDUSTRIAS MANUFACTURERAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4125', 'SUMINISTRO DE ELECTRICIDAD, GAS Y AGUA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4130', 'CONSTRUCCION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4135', 'COMERCIO AL POR MAYOR Y AL POR MENOR', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4140', 'HOTELES Y RESTAURANTES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4145', 'TRANSPORTE, ALMACENAMIENTO Y COMUNICACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4150', 'ACTIVIDAD FINANCIERA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4155', 'ACTIVIDADES INMOBILIARIAS, EMPRESARIALES Y DE ALQUILER', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4160', 'ENSEÑANZA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4165', 'SERVICIOS SOCIALES Y DE SALUD', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4170', 'OTRAS ACTIVIDADES DE SERVICIOS COMUNITARIOS, SOCIALES Y PERSONALES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '41');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4175', 'DEVOLUCIONES EN VENTAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4205', 'OTRAS VENTAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4210', 'FINANCIEROS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4215', 'DIVIDENDOS Y PARTICIPACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4218', 'INGRESOS METODO DE PARTICIPACION', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4220', 'ARRENDAMIENTOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4225', 'COMISIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4230', 'HONORARIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4235', 'SERVICIOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4240', 'UTILIDAD EN VENTA DE INVERSIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4245', 'UTILIDAD EN VENTA DE PROPIEDADES PLANTA Y EQUIPO', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4248', 'UTILIDAD EN VENTA DE OTROS BIENES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4250', 'RECUPERACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4255', 'INDEMNIZACIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4260', 'PARTICIPACIONES EN CONCESIONES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4265', 'INGRESOS DE EJERCICIOS ANTERIORES', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4275', 'DEVOLUCIONES EN OTRAS VENTAS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '42');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4295', 'DIVERSOS', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '47');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '4705', 'CORRECCION MONETARIA', 3, pid, 'credit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5105', 'GASTOS DE PERSONAL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5110', 'HONORARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5115', 'IMPUESTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5120', 'ARRENDAMIENTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5125', 'CONTRIBUCIONES Y AFILIACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5130', 'SEGUROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5135', 'SERVICIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5140', 'GASTOS LEGALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5145', 'MANTENIMIENTO Y REPARACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5150', 'ADECUACION E INSTALACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5155', 'GASTOS DE VIAJE', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5160', 'DEPRECIACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5165', 'AMORTIZACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5195', 'DIVERSOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '51');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5199', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5205', 'GASTOS DE PERSONAL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5210', 'HONORARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5215', 'IMPUESTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5220', 'ARRENDAMIENTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5225', 'CONTRIBUCIONES Y AFILIACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5230', 'SEGUROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5235', 'SERVICIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5240', 'GASTOS LEGALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5245', 'MANTENIMIENTO Y REPARACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5250', 'ADECUACION E INSTALACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5255', 'GASTOS DE VIAJE', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5260', 'DEPRECIACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5265', 'AMORTIZACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5270', 'FINANCIEROS - REAJUSTE DEL SISTEMA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5275', 'PERDIDAS METODO DE PARTICIPACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5295', 'DIVERSOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '52');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5299', 'PROVISIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5305', 'FINANCIEROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5310', 'PERDIDA EN VENTA Y RETIRO DE BIENES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5313', 'PERDIDAS METODO DE PARTICIPACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5315', 'GASTOS EXTRAORDINARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '53');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5395', 'GASTOS DIVERSOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '54');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5405', 'IMPUESTO DE RENTA Y COMPLEMENTARIOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '59');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '5905', 'GANANCIAS Y PERDIDAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6105', 'AGRICULTURA, GANADERIA, CAZA Y SILVICULTURA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6110', 'PESCA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6115', 'EXPLOTACION DE MINAS Y CANTERAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6120', 'INDUSTRIAS MANUFACTURERAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6125', 'SUMINISTRO DE ELECTRICIDAD, GAS Y AGUA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6130', 'CONSTRUCCION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6135', 'COMERCIO AL POR MAYOR Y AL POR MENOR', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6140', 'HOTELES Y RESTAURANTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6145', 'TRANSPORTE, ALMACENAMIENTO Y COMUNICACIONES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6150', 'ACTIVIDAD FINANCIERA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6155', 'ACTIVIDADES INMOBILIARIAS, EMPRESARIALES Y DE ALQUILER', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6160', 'ENSEÑANZA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6165', 'SERVICIOS SOCIALES Y DE SALUD', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '61');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6170', 'OTRAS ACTIVIDADES DE SERVICIOS COMUNITARIOS, SOCIALES Y PERSONALES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6205', 'DE MERCANCIAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6210', 'DE MATERIAS PRIMAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6215', 'DE MATERIALES INDIRECTOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6220', 'COMPRA DE ENERGIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '62');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '6225', 'DEVOLUCIONES EN COMPRAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '71');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '7101', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '72');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '7201', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '73');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '7301', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '74');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '7401', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8105', 'BIENES Y VALORES ENTREGADOS EN CUSTODIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8110', 'BIENES Y VALORES ENTREGADOS EN GARANTIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8115', 'BIENES Y VALORES EN PODER DE TERCEROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8120', 'LITIGIOS Y/O DEMANDAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8125', 'PROMESAS DE COMPRAVENTA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '81');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8195', 'DIVERSAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '82');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8201', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8305', 'BIENES RECIBIDOS EN ARRENDAMIENTO FINANCIERO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8310', 'TITULOS DE INVERSION NO COLOCADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8315', 'PROPIEDADES PLANTA Y EQUIPO TOTALMENTE DEPRECIADOS, AGOTADOS Y/O AMORTIZADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8320', 'CREDITOS A FAVOR NO UTILIZADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8325', 'ACTIVOS CASTIGADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8330', 'TITULOS DE INVERSION AMORTIZADOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8335', 'CAPITALIZACION POR REVALORIZACION DE PATRIMONIO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8395', 'OTRAS CUENTAS DEUDORAS DE CONTROL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '83');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8399', 'AJUSTES POR INFLACION ACTIVOS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '84');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8401', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '85');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8501', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '86');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '8601', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9105', 'BIENES Y VALORES RECIBIDOS EN CUSTODIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9110', 'BIENES Y VALORES RECIBIDOS EN GARANTIA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9115', 'BIENES Y VALORES RECIBIDOS DE TERCEROS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9120', 'LITIGIOS Y/O DEMANDAS', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9125', 'PROMESAS DE COMPRAVENTA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9130', 'CONTRATOS DE ADMINISTRACION DELEGADA', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9135', 'CUENTAS EN PARTICIPACION', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '91');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9195', 'OTRAS RESPONSABILIDADES CONTINGENTES', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '92');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9201', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '93');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9305', 'CONTRATOS DE ARRENDAMIENTO FINANCIERO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '93');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9395', 'OTRAS CUENTAS DE ORDEN ACREEDORAS DE CONTROL', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '93');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9399', 'AJUSTES POR INFLACION PATRIMONIO', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '94');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9401', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '95');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9501', 'a', 3, pid, 'debit', true, true);

  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '96');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '9601', 'a', 3, pid, 'debit', true, true);

END $$;
