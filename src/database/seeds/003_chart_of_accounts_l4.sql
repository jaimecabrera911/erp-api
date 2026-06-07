DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
  pid UUID;
BEGIN
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '110505', 'CAJA GENERAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '110510', 'CAJAS MENORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '110515', 'MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '111005', 'MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '111010', 'MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '111505', 'MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '111510', 'MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112005', 'BANCOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112010', 'CORPORACIONES DE AHORRO Y VIVIENDA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112015', 'ORGANISMOS COOPERATIVOS FINANCIEROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112505', 'ROTATORIOS MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112510', 'ROTATORIOS MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112515', 'ESPECIALES MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112520', 'ESPECIALES MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112525', 'DE AMORTIZACION MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '112530', 'DE AMORTIZACION MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120505', 'AGRICULTURA, GANADERIA, CAZA Y SILVICULTURA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120510', 'PESCA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120515', 'EXPLOTACION DE MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120520', 'INDUSTRIA MANUFACTURERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120525', 'SUMINISTRO DE ELECTRICIDAD, GAS Y AGUA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120530', 'CONSTRUCCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120535', 'COMERCIO AL POR MAYOR Y AL POR MENOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120540', 'HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120545', 'TRANSPORTE, ALMACENAMIENTO Y COMUNICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120550', 'ACTIVIDAD FINANCIERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120555', 'ACTIVIDADES INMOBILIARIAS, EMPRESARIALES Y DE ALQUILER', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120560', 'ENSEÑANZA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120565', 'SERVICIOS SOCIALES Y DE SALUD', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120570', 'OTRAS ACTIVIDADES DE SERVICIOS COMUNITARIOS, SOCIALES Y PERSONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '120599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121005', 'AGRICULTURA, GANADERIA, CAZA Y SILVICULTURA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121010', 'PESCA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121015', 'EXPLOTACION DE MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121020', 'INDUSTRIA MANUFACTURERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121025', 'SUMINISTRO DE ELECTRICIDAD, GAS Y AGUA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121030', 'CONSTRUCCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121035', 'COMERCIO AL POR MAYOR Y AL POR MENOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121040', 'HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121045', 'TRANSPORTE, ALMACENAMIENTO Y COMUNICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121050', 'ACTIVIDAD FINANCIERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121055', 'ACTIVIDADES INMOBILIARIAS, EMPRESARIALES Y DE ALQUILER', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121060', 'ENSEÑANZA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121065', 'SERVICIOS SOCIALES Y DE SALUD', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121070', 'OTRAS ACTIVIDADES DE SERVICIOS COMUNITARIOS, SOCIALES Y PERSONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121505', 'BONOS PUBLICOS MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121510', 'BONOS PUBLICOS MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121515', 'BONOS ORDINARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121520', 'BONOS CONVERTIBLES EN ACCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '121595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122005', 'CEDULAS DE CAPITALIZACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122010', 'CEDULAS HIPOTECARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122015', 'CEDULAS DE INVERSION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122095', 'OTRAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122505', 'CERTIFICADOS DE DEPOSITO A TERMINO (C.D.T.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122510', 'CERTIFICADOS DE DEPOSITO DE AHORRO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122515', 'CERTIFICADOS DE AHORRO DE VALOR CONSTANTE (C.A.V.C.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122520', 'CERTIFICADOS DE CAMBIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122525', 'CERTIFICADOS CAFETEROS VALORIZABLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122530', 'CERTIFICADOS ELECTRICOS VALORIZABLES (C.E.V.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122535', 'CERTIFICADOS DE REEMBOLSO TRIBUTARIO (C.E.R.T.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122540', 'CERTIFICADOS DE DESARROLLO TURISTICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122545', 'CERTIFICADOS DE INVERSION FORESTAL (C.I.F.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '122595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1230');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123005', 'EMPRESAS COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123010', 'EMPRESAS INDUSTRIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123015', 'EMPRESAS DE SERVICIOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1235');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123505', 'TITULOS DE DESARROLLO AGROPECUARIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123510', 'TITULOS CANJEABLES POR CERTIFICADOS DE CAMBIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123515', 'TITULOS DE TESORERIA (T.E.S.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123520', 'TITULOS DE PARTICIPACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123525', 'TITULOS DE CREDITO DE FOMENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123530', 'TITULOS FINANCIEROS AGROINDUSTRIALES (T.F.A.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123535', 'TITULOS DE AHORRO CAFETERO (T.A.C.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123540', 'TITULOS DE AHORRO NACIONAL (T.A.N.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123545', 'TITULOS ENERGETICOS DE RENTABILIDAD CRECIENTE (T.E.R.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123550', 'TITULOS DE AHORRO EDUCATIVO (T.A.E.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123555', 'TITULOS FINANCIEROS INDUSTRIALES Y COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123560', 'TESOROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123565', 'TITULOS DE DEVOLUCION DE IMPUESTOS NACIONALES (TIDIS)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123570', 'TITULOS INMOBILIARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '123595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1240');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124005', 'BANCOS COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124010', 'COMPAÑIAS DE FINANCIAMIENTO COMERCIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124015', 'CORPORACIONES FINANCIERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124095', 'OTRAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1245');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124505', 'FIDEICOMISOS DE INVERSION MONEDA NACIONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '124510', 'FIDEICOMISOS DE INVERSION MONEDA EXTRANJERA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1250');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125005', 'ACCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125010', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125015', 'BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125020', 'CEDULAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125025', 'CERTIFICADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125030', 'PAPELES COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125035', 'TITULOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125040', 'ACEPTACIONES BANCARIAS O FINANCIERAS125095OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1255');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125505', 'BONOS DE FINANCIAMIENTO ESPECIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125510', 'BONOS DE FINANCIAMIENTO PRESUPUESTAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125515', 'BONOS PARA DESARROLLO SOCIAL Y SEGURIDAD INTERNA (B.D.S.I.)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '125595', 'OTRAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1260');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '126099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1295');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129505', 'APORTES EN COOPERATIVAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129510', 'DERECHOS EN CLUBES SOCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129515', 'ACCIONES O DERECHOS EN CLUBES DEPORTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129520', 'BONOS EN COLEGIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129595', 'DIVERSAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1299');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129905', 'ACCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129910', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129915', 'BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129920', 'CEDULAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129925', 'CERTIFICADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129930', 'PAPELES COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129935', 'TITULOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129940', 'ACEPTACIONES BANCARIAS O FINANCIERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129945', 'DERECHOS FIDUCIARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129950', 'DERECHOS DE RECOMPRA DE INVERSIONES NEGOCIADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129955', 'OBLIGATORIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129960', 'CUENTAS EN PARTICIPACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '129995', 'OTRAS INVERSIONES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '130505', 'NACIONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '130510', 'DEL EXTERIOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '130515', 'DEUDORES DEL SISTEMA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131005', 'CASA MATRIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131010', 'COMPAÑIAS VINCULADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131015', 'ACCIONISTAS O SOCIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131020', 'PARTICULARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131095', 'OTRAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131505', 'VENTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131510', 'PAGOS A NOMBRE DE CASA MATRIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131515', 'VALORES RECIBIDOS POR CASA MATRIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '131520', 'PRESTAMOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1320');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132005', 'FILIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132010', 'SUBSIDIARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132015', 'SUCURSALES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1323');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132301', 'A', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1325');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132505', 'A SOCIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '132510', 'A ACCIONISTAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1328');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1330');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133005', 'A PROVEEDORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133010', 'A CONTRATISTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133015', 'A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133020', 'A AGENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133025', 'A CONCESIONARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133030', 'DE ADJUDICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1332');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1335');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133505', 'PARA IMPORTACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133510', 'PARA SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133515', 'PARA CONTRATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133520', 'PARA RESPONSABILIDADES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133525', 'PARA JUICIOS EJECUTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133530', 'PARA ADQUISICION DE ACCIONES, CUOTAS O DERECHOS SOCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133535', 'EN GARANTIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '133595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1340');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134005', 'DE BIENES RAICES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134010', 'DE MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134015', 'DE FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134020', 'DE FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134025', 'DE FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134030', 'DE FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134035', 'DE SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134095', 'DE OTROS BIENES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1345');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134505', 'DIVIDENDOS Y/O PARTICIPACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134510', 'INTERESES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134515', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134520', 'HONORARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134525', 'SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134530', 'ARRENDAMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134535', 'CERT POR COBRAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '134595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1350');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135005', 'DE CONSTRUCCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135010', 'DE PRESTACION DE SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135095', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1355');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135505', 'ANTICIPO DE IMPUESTOS DE RENTA Y COMPLEMENTARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135510', 'ANTICIPO DE IMPUESTOS DE INDUSTRIA Y COMERCIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135515', 'RETENCION EN LA FUENTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135517', 'IMPUESTO A LAS VENTAS RETENIDO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135518', 'IMPUESTO DE INDUSTRIA Y COMERCIO RETENIDO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135520', 'SOBRANTES EN LIQUIDACION PRIVADA DE IMPUESTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135525', 'CONTRIBUCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135530', 'IMPUESTOS DESCONTABLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '135595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1360');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136005', 'A COMPAÑIAS ASEGURADORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136010', 'A TRANSPORTADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136015', 'POR TIQUETES AEREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136095', 'OTRAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1365');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136505', 'VIVIENDA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136510', 'VEHICULOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136515', 'EDUCACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136520', 'MEDICOS, ODONTOLOGICOS Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136525', 'CALAMIDAD DOMESTICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136530', 'RESPONSABILIDADES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '136595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1370');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '137005', 'CON GARANTIA REAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '137010', 'CON GARANTIA PERSONAL', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1380');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138005', 'DEPOSITARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138010', 'COMISIONISTAS DE BOLSAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138015', 'FONDO DE INVERSION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138020', 'CUENTAS POR COBRAR DE TERCEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138025', 'PAGOS POR CUENTA DE TERCEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138030', 'FONDOS DE INVERSION SOCIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '138095', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1385');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1390');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1399');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139905', 'CLIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139910', 'CUENTAS CORRIENTES COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139915', 'CUENTAS POR COBRAR A CASA MATRIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139920', 'CUENTAS POR COBRAR A VINCULADOS ECONOMICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139925', 'CUENTAS POR COBRAR A SOCIOS Y ACCIONISTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139930', 'ANTICIPOS Y AVANCES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139932', 'CUENTAS DE OPERACION CONJUNTA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139935', 'DEPOSITOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139940', 'PROMESAS DE COMPRAVENTA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139945', 'INGRESOS POR COBRAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139950', 'RETENCION SOBRE CONTRATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139955', 'RECLAMACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139960', 'CUENTAS POR COBRAR A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139965', 'PRESTAMOS A PARTICULARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139975', 'DEUDORES VARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '139980', 'DERECHOS DE RECOMPRA DE CARTERA NEGOCIADA', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '140599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1410');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '141099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1415');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '141599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1417');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '141799', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1420');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '142099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1425');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '142599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1428');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '142801', 'A', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '142899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1430');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143005', 'PRODUCTOS MANUFACTURADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143010', 'PRODUCTOS EXTRAIDOS Y/O PROCESADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143015', 'PRODUCTOS AGRICOLAS Y FORESTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143020', 'SUBPRODUCTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143025', 'PRODUCTOS DE PESCA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1435');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '143599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1440');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '144099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1445');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '144501', 'A', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '144599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '144505', 'ESPECIES MAYORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '144510', 'ESPECIES MENORES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1450');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145005', 'POR URBANIZAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145010', 'URBANIZADOS POR CONSTRUIR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1455');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145501', 'A', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145505', 'COMBUSTIBLES Y LUBRICANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145510', 'ABONOS Y FERTILIZANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145515', 'SEMILLAS TERMINADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145520', 'FUNGICIDAS Y HERBICIDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145525', 'MATERIALES Y REPUESTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145530', 'LOZA Y CRISTALERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145535', 'HERRAMIENTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145540', 'MEDICINAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145545', 'ELEMENTOS HOSPITALARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145550', 'INSTRUMENTAL QUIRURGICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145555', 'DOTACION Y SUMINISTRO A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145560', 'ELEMENTOS DE ROPERIA Y LENCERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '145595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1460');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '146099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1465');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '146599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1499');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '149905', 'PARA OBSOLESCENCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '149910', 'PARA DIFERENCIA DE INVENTARIO FISICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '149915', 'PARA PERDIDAS DE INVENTARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '149920', 'LIFO', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1504');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150405', 'URBANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150410', 'RURALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150499', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1506');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150605', 'TUBERIAS Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150610', 'COSTOS DE IMPORTACION MATERIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150615', 'PROYECTOS DE CONSTRUCCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1508');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150805', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150810', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150815', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150820', 'POZOS ARTESIANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150825', 'PROYECTOS DE EXPLORACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150830', 'PROYECTOS DE DESARROLLO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '150899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1512');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151205', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151210', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151215', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151220', 'EQUIPO MEDICO-CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151225', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151230', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151235', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151240', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151245', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151250', 'PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1516');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151605', 'EDIFICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151610', 'OFICINAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151615', 'ALMACENES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151620', 'FABRICAS Y PLANTAS INDUSTRIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151625', 'SALAS DE EXHIBICION Y VENTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151630', 'CAFETERIA Y CASINOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151635', 'SILOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151640', 'INVERNADEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151645', 'CASETAS Y CAMPAMENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151650', 'INSTALACIONES AGROPECUARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151655', 'VIVIENDAS PARA EMPLEADOS Y OBREROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151660', 'TERMINAL DE BUSES Y TAXIS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151663', 'TERMINAL MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151665', 'TERMINAL FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151670', 'PARQUEADEROS, GARAJES Y DEPOSITOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151675', 'HANGARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151680', 'BODEGAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151695', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '151699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1520');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1524');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152405', 'MUEBLES Y ENSERES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152410', 'EQUIPOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152495', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152499', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1528');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152805', 'EQUIPOS DE PROCESAMIENTO DE DATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152810', 'EQUIPOS DE TELECOMUNICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152815', 'EQUIPOS DE RADIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152820', 'SATELITES Y ANTENAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152825', 'LINEAS TELEFONICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152895', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '152899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1532');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153205', 'MEDICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153210', 'ODONTOLOGICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153215', 'LABORATORIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153220', 'INSTRUMENTAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153295', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1536');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153605', 'DE HABITACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153610', 'DE COMESTIBLES Y BEBIDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153695', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '153699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1540');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154005', 'AUTOS, CAMIONETAS Y CAMPEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154008', 'CAMIONES, VOLQUETAS Y FURGONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154010', 'TRACTOMULAS Y REMOLQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154015', 'BUSES Y BUSETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154017', 'RECOLECTORES Y CONTENEDORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154020', 'MONTACARGAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154025', 'PALAS Y GRUAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154030', 'MOTOCICLETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154035', 'BICICLETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154040', 'ESTIBAS Y CARRETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154045', 'BANDAS TRANSPORTADORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1544');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154405', 'BUQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154410', 'LANCHAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154415', 'REMOLCADORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154420', 'BOTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154425', 'BOYAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154430', 'AMARRES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154435', 'CONTENEDORES Y CHASSISES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154440', 'GABARRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154495', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154499', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1548');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154805', 'AVIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154810', 'AVIONETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154815', 'HELICOPTEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154820', 'TURBINAS Y MOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154825', 'MANUALES DE ENTRENAMIENTO PERSONAL TECNICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154830', 'EQUIPOS DE VUELO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154895', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '154899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1552');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155205', 'LOCOMOTORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155210', 'VAGONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155215', 'REDES FERREAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155295', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1556');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155605', 'INSTALACIONES PARA AGUA Y ENERGIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155610', 'ACUEDUCTO ACEQUIAS Y CANALIZACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155615', 'PLANTAS DE GENERACION HIDRAULICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155620', 'PLANTAS DE GENERACION TERMICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155625', 'PLANTAS DE GENERACION A GAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155628', 'PLANTAS DE GENERACION DIESEL, GASOLINA Y PETROLEO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155630', 'PLANTAS DE DISTRIBUCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155635', 'PLANTAS DE TRANSMISION Y SUBESTACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155640', 'OLEODUCTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155645', 'GASODUCTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155647', 'POLIDUCTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155650', 'REDES DE DISTRIBUCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155655', 'PLANTAS DE TRATAMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155660', 'REDES DE RECOLECCION DE AGUAS NEGRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155665', 'INSTALACIONES Y EQUIPO DE BOMBEO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155670', 'REDES DE DISTRIBUCION DE VAPOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155675', 'REDES DE AIRE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155680', 'REDES ALIMENTACION DE GAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155682', 'REDES EXTERNAS DE TELEFONIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155685', 'PLANTAS DESHIDRATADORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155695', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '155699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1560');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1562');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1564');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156405', 'CULTIVOS EN DESARROLLO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156410', 'CULTIVOS AMORTIZABLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156499', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1568');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156805', 'PAVIMENTACION Y PATIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156810', 'VIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156815', 'PUENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156820', 'CALLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156825', 'AERODROMOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156895', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '156899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1572');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '157205', 'MINAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '157210', 'CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '157299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1576');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '157699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1580');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1584');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158401', 'A', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158499', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158405', 'ESPECIES MENORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158410', 'ESPECIES MAYORES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1588');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158805', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158810', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158815', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158820', 'EQUIPO MEDICO CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158825', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158830', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158835', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158840', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158845', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158850', 'PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158855', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158860', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158865', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '158899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1592');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159205', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159210', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159215', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159220', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159225', 'EQUIPO MEDICO CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159230', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159235', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159240', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159245', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159250', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159255', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159260', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159265', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159299', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1596');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159605', 'EXCESO FISCAL SOBRE LA CONTABLE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159610', 'DEFECTO FISCAL SOBRE LA CONTABLE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159699', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1597');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159705', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159710', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159715', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159799', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1598');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159805', 'MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159815', 'POZOS ARTESIANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159820', 'YACIMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1599');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159904', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159906', 'MATERIALES PROYECTOS PETROLEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159908', 'CONSTRUCCIONES EN CURSO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159912', 'MAQUINARIA EN MONTAJE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159916', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159920', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159924', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159928', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159932', 'EQUIPO MEDICO CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159936', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159940', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159944', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159948', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159952', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159956', 'ACUEDUCTOS, PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159960', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159962', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159964', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159968', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159972', 'MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159980', 'POZOS ARTESIANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159984', 'YACIMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159988', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '159992', 'PROPIEDADES PLANTA Y EQUIPO EN TRANSITO', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1605');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '160505', 'FORMADO O ESTIMADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '160510', 'ADQUIRIDO O COMPRADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '160599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1610');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161005', 'ADQUIRIDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161010', 'FORMADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1615');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161505', 'ADQUIRIDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161510', 'FORMADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '161599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1620');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162005', 'CONCESIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162010', 'FRANQUICIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1625');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162505', 'DERECHOS DE AUTOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162510', 'PUESTO DE BOLSA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162515', 'EN FIDEICOMISOS INMOBILIARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162520', 'EN FIDEICOMISOS DE GARANTIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162525', 'EN FIDEICOMISOS DE ADMINISTRACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162530', 'DE EXHIBICION – PELICULAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162535', '', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '162599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1630');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '163099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1635');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '163599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1698');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169805', 'CREDITO MERCANTIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169810', 'MARCAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169815', 'PATENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169820', 'CONCESIONES Y FRANQUICIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169830', 'DERECHOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169835', 'KNOW HOW', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169840', 'LICENCIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '169899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1699');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1705');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170505', 'INTERESES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170510', 'HONORARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170515', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170520', 'SEGUROS Y FIANZAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170525', 'ARRENDAMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170530', 'BODEGAJES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170535', 'MANTENIMIENTO EQUIPOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170540', 'SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170545', 'SUSCRIPCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '170595', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1710');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171004', 'ORGANIZACION Y PREOPERATIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171008', 'REMODELACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171012', 'ESTUDIOS, INVESTIGACIONES Y PROYECTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171016', 'PROGRAMAS PARA COMPUTADOR (SOFTWARE)', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171020', 'UTILES Y PAPELERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171024', 'MEJORAS A PROPIEDADES AJENAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171028', 'CONTRIBUCIONES Y AFILIACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171032', 'ENTRENAMIENTO DE PERSONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171036', 'FERIAS Y EXPOSICIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171040', 'LICENCIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171044', 'PUBLICIDAD, PROPAGANDA Y PROMOCION Nueva denominación D.R.2894/94, ART.7', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171048', 'ELEMENTOS DE ASEO Y CAFETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171052', 'MOLDES Y TROQUELES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171056', 'INSTRUMENTAL QUIRURGICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171060', 'DOTACION Y SUMINISTRO A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171064', 'ELEMENTOS DE ROPERIA Y LENCERIA LOZA Y CRISTALERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171069', 'PLATERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171070', 'CUBIERTERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171072', 'DESCUENTO EN COLOCACION DE BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171076', 'IMPUESTO DE RENTA DIFERIDO "DEBITOS" POR DIFERENCIAS TEMPORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171080', 'CONCURSOS Y LICITACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1715');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171505', 'POZOS SECOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171510', 'POZOS NO COMERCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171515', 'OTROS COSTOS DE EXPLORACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '171599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1720');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '172005', 'PERFORACION Y EXPLOTACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '172010', 'PERFORACIONES CAMPOS EN DESARROLLO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '172015', 'FACILIDADES DE PRODUCCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '172020', 'SERVICIO A POZOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '172099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1730');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1798');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '179805', 'COSTOS DE EXPLORACION POR AMORTIZAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '179810', 'COSTOS DE EXPLOTACION Y DESARROLLO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '179899', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1805');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '180505', 'OBRAS DE ARTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '180510', 'BIBLIOTECAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '180595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '180599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1895');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189505', 'MAQUINAS PORTEADORAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189510', 'BIENES ENTREGADOS EN COMODATO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189515', 'AMORTIZACION ACUMULADA DE BIENES ENTREGADOS EN COMODATO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189520', 'BIENES RECIBIDOS EN PAGO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189525', 'DERECHOS SUCESORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189530', 'ESTAMPILLAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1899');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189905', 'BIENES DE ARTE Y CULTURA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '189995', 'DIVERSOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1905');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '190505', 'ACCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '190510', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '190515', 'DERECHOS FIDUCIARIOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1910');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191004', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191006', 'MATERIALES PROYECTOS PETROLEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191008', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191012', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191016', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191020', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191024', 'EQUIPO MEDICO CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191028', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191032', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191036', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191040', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191044', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191048', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191052', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191056', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191060', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191064', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191068', 'MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191072', 'POZOS ARTESIANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191076', 'YACIMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '191080', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '1995');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '199505', 'BIENES DE ARTE Y CULTURA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '199510', 'BIENES ENTREGADOS EN COMODATO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '199515', 'BIENES RECIBIDOS EN PAGO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '199520', 'INVENTARIO DE SEMOVIENTES', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '210505', 'SOBREGIROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '210510', 'PAGARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '210515', 'CARTAS DE CREDITO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '210520', 'ACEPTACIONES BANCARIAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211005', 'SOBREGIROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211010', 'PAGARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211015', 'CARTAS DE CREDITO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211020', 'ACEPTACIONES BANCARIAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211505', 'PAGARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211510', 'ACEPTACIONES FINANCIERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211515', 'CARTAS DE CREDITO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '211520', 'CONTRATOS DE ARRENDAMIENTO FINANCIERO (LEASING)', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212005', 'PAGARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212010', 'ACEPTACIONES FINANCIERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212020', 'CONTRATOS DE ARRENDAMIENTO FINANCIERO (LEASING)', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212505', 'SOBREGIROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212510', 'PAGARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '212515', 'HIPOTECARIAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2130');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2135');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213505', 'ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213510', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213515', 'BONOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213520', 'CEDULAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213525', 'CERTIFICADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213530', 'PAPELES COMERCIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213535', 'TITULOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213540', 'ACEPTACIONES BANCARIAS O FINANCIERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '213595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2140');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2145');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '214505', 'GOBIERNO NACIONAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '214510', 'ENTIDADES OFICIALES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2195');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219505', 'PARTICULARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219510', 'COMPAÑIAS VINCULADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219515', 'CASA MATRIZ', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219520', 'SOCIOS O ACCIONISTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219525', 'FONDOS Y COOPERATIVAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219530', 'DIRECTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '219595', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2205');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2210');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2215');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2220');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2225');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2305');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2310');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2315');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2320');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2330');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2335');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233505', 'GASTOS FINANCIEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233510', 'GASTOS LEGALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233515', 'LIBROS, SUSCRIPCIONES, PERIODICOS Y REVISTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233520', 'COMISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233525', 'HONORARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233530', 'SERVICIOS TECNICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233535', 'SERVICIOS DE MANTENIMIENTO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233540', 'ARRENDAMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233545', 'TRANSPORTES, FLETES Y ACARREOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233550', 'SERVICIOS PUBLICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233555', 'SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233560', 'GASTOS DE VIAJE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233565', 'GASTOS DE REPRESENTACION Y RELACIONES PUBLICAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233570', 'SERVICIOS ADUANEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '233595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2340');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2345');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2350');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2355');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '235505', 'ACCIONISTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '235510', 'SOCIOS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2357');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '235701', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2360');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236005', 'DIVIDENDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236010', 'PARTICIPACIONES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2365');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236505', 'SALARIOS Y PAGOS LABORALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236510', 'DIVIDENDOS Y/O PARTICIPACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236515', 'HONORARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236520', 'COMISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236525', 'SERVICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236530', 'ARRENDAMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236535', 'RENDIMIENTOS FINANCIEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236540', 'COMPRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236545', 'LOTERIAS, RIFAS, APUESTAS Y SIMILARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236550', 'POR PAGOS AL EXTERIOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236555', 'POR INGRESOS OBTENIDOS EN EL EXTERIOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236560', 'ENAJENACION PROPIEDADES PLANTA Y EQUIPO PERSONAS NATURALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236565', 'POR IMPUESTO DE TIMBRE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236570', 'OTRAS RETENCIONES Y PATRIMONIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236575', 'AUTORRETENCIONES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2367');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236701', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2368');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '236801', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2370');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237005', 'APORTES A ENTIDADES PROMOTORAS DE SALUD EPS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237006', 'APORTES A ADMINISTRADORAS DE RIESGOS PROFESIONALES ARP', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237010', 'APORTES AL I.C.B.F., SENA Y CAJAS DE COMPENSACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237015', 'APORTES AL F.I.C.', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237025', 'EMBARGOS JUDICIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237030', 'LIBRANZAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237035', 'SINDICATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237040', 'COOPERATIVAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237045', 'FONDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '237095', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2375');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2380');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238005', 'DEPOSITARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238010', 'COMISIONISTAS DE BOLSAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238015', 'SOCIEDAD ADMINISTRADORA - FONDOS DE INVERSION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238020', 'REINTEGROS POR PAGAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238025', 'FONDO DE PERSEVERANCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238030', 'FONDOS DE CESANTIAS Y/O PENSIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238035', 'DONACIONES ASIGNADAS POR PAGAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '238095', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2404');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '240405', 'VIGENCIA FISCAL CORRIENTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '240410', 'VIGENCIAS FISCALES ANTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2408');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2412');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '241205', 'VIGENCIA FISCAL CORRIENTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '241210', 'VIGENCIAS FISCALES ANTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2416');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2420');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2424');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '242405', 'VIGENCIA FISCAL CORRIENTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '242410', 'VIGENCIAS FISCALES ANTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2428');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2432');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2436');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '243605', 'VIGENCIA FISCAL CORRIENTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '243610', 'VIGENCIAS FISCALES ANTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2440');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2444');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '244405', 'DE HIDROCARBUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '244410', 'DE MINAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2448');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2452');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2456');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2460');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2464');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '246405', 'DE LICORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '246410', 'DE CERVEZAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '246415', 'DE CIGARRILLOS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2468');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2472');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2476');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2495');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2505');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2510');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '251005', 'LEY LABORAL ANTERIOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '251010', 'LEY 50 DE 1990 Y NORMAS POSTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2515');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2520');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2525');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2530');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253005', 'PRIMAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253010', 'AUXILIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253015', 'DOTACION Y SUMINISTRO A TRABAJADORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253020', 'BONIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253025', 'SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '253095', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2532');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2535');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2540');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2605');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260505', 'INTERESES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260510', 'COMISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260515', 'HONORARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260520', 'SERVICIOS TECNICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260525', 'TRANSPORTES, FLETES Y ACARREOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260530', 'GASTOS DE VIAJE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260535', 'SERVICIOS PUBLICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260540', 'REGALIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260545', 'GARANTIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260550', 'MATERIALES Y REPUESTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '260595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2610');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261005', 'CESANTIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261010', 'INTERESES SOBRE CESANTIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261015', 'VACACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261020', 'PRIMA DE SERVICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261025', 'PRESTACIONES EXTRALEGALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261030', 'VIATICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261095', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2615');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261505', 'DE RENTA Y COMPLEMENTARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261510', 'DE INDUSTRIA Y COMERCIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261515', 'TASA POR UTILIZACION DE PUERTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261520', 'DE VEHICULOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261525', 'DE HIDROCARBUROS Y MINAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '261595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2620');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262005', 'CALCULO ACTUARIAL PENSIONES DE JUBILACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262010', 'PENSIONES DE JUBILACION POR AMORTIZAR', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2625');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262505', 'ACUEDUCTO Y ALCANTARILLADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262510', 'ENERGIA ELECTRICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262515', 'TELEFONOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '262595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2630');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263005', 'TERRENOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263010', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263015', 'MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263020', 'EQUIPO DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263025', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263030', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263035', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263060', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263065', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263070', 'ENVASES Y EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263075', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263080', 'VIAS DE CUMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263085', 'POZOS ARTESIANOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263095', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2635');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263505', 'MULTAS Y SANCIONES AUTORIDADES ADMINISTRATIVAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263510', 'INTERESES POR MULTAS Y SANCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263515', 'RECLAMOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263520', 'LABORALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263525', 'CIVILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263530', 'PENALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263535', 'ADMINISTRATIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263540', 'COMERCIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '263595', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2640');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2695');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269505', 'PARA BENEFICENCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269510', 'PARA COMUNICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269515', 'PARA PERDIDA EN TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269520', 'PARA OPERACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269525', 'PARA PROTECCION DE BIENES AGOTABLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269530', 'PARA AJUSTES EN REDENCION DE UNIDADES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269535', 'AUTOSEGURO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269540', 'PLANES Y PROGRAMAS DE REFORESTACION Y ELECTRIFICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '269595', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2705');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270505', 'INTERESES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270510', 'COMISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270515', 'ARRENDAMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270520', 'HONORARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270525', 'SERVICIOS TECNICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270530', 'DE SUSCRIPTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270535', 'TRANSPORTES, FLETES Y ACARREOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270540', 'MERCANCIA EN TRANSITO YA VENDIDA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270545', 'MATRICULAS Y PENSIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270550', 'CUOTAS DE ADMINISTRACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '270595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2710');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '271005', 'REAJUSTE DEL SISTEMA', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2715');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2720');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2725');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '272505', 'POR DEPRECIACION FLEXIBLE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '272595', 'DIVERSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '272599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2805');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '280505', 'DE CLIENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '280510', 'SOBRE CONTRATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '280515', 'PARA OBRAS EN PROCESO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '280595', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2810');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281005', 'PARA FUTURA SUSCRIPCION DE ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281010', 'PARA FUTURO PAGO DE CUOTAS O DERECHOS SOCIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281015', 'PARA GARANTIA EN LA PRESTACION DE SERVICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281020', 'PARA GARANTIA DE CONTRATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281025', 'DE LICITACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281030', 'DE MANEJO DE BIENES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281035', 'FONDO DE RESERVA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281095', 'OTROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2815');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281505', 'VALORES RECIBIDOS PARA TERCEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '281510', 'VENTA POR CUENTA DE TERCEROS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2820');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2825');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '282505', 'CUMPLIMIENTO OBLIGACIONES LABORALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '282510', 'PARA ESTABILIDAD DE OBRA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '282515', 'GARANTIA CUMPLIMIENTO DE CONTRATOS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2830');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '283005', 'INDEMNIZACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '283010', 'DEPOSITOS JUDICIALES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2835');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '283505', 'CUOTAS NETAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '283510', 'GRUPOS EN FORMACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2840');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2895');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '289505', 'PRESTAMOS DE PRODUCTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '289510', 'REEMBOLSO DE COSTOS EXPLORATORIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '289515', 'PROGRAMA DE EXTENSION AGROPECUARIA', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2905');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '290501', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2910');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2915');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2920');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292015', 'INTERESES CAUSADOS SOBRE BONOS PENSIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292005', 'VALOR BONOS PENSIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292010', 'BONOS PENSIONALES POR AMORTIZAR', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '2925');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292505', 'VALOR TITULOS PENSIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292510', 'TITULOS PENSIONALES POR AMORTIZAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '292515', 'INTERESES CAUSADOS SOBRE TITULOS PENSIONALES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '310505', 'CAPITAL AUTORIZADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '310510', 'CAPITAL POR SUSCRIBIR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '310515', 'CAPITAL SUSCRITO POR COBRAR', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311005', 'ACCIONES PROPIAS READQUIRIDAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311010', 'CUOTAS O PARTES DE INTERES SOCIAL PROPIAS READQUIRIDAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311505', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311510', 'APORTES DE SOCIOS - FONDO MUTUO DE INVERSION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311515', 'CONTRIBUCION DE LA EMPRESA - FONDO MUTUO DE INVERSION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '311520', 'SUSCRIPCIONES DEL PUBLICO', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3120');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3125');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3130');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '320515', 'PRIMA EN COLOCACION DE CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321005', 'EN DINERO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321010', 'EN VALORES MOBILIARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321015', 'EN BIENES MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321020', 'EN BIENES INMUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321025', 'EN INTANGIBLES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '321501', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '322001', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '322505', 'DE ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '322510', 'DE CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330505', 'RESERVA LEGAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330510', 'RESERVAS POR DISPOSICIONES FISCALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330515', 'RESERVA PARA READQUISICION DE ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330516', 'ACCIONES PROPIAS READQUIRIDAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330517', 'RESERVA PARA READQUISICION DE CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330518', 'CUOTAS O PARTES DE INTERES SOCIAL PROPIAS READQUIRIDAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330520', 'RESERVA PARA EXTENSION AGROPECUARIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330525', 'RESERVA LEY 7a. DE 1990', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330530', 'RESERVA PARA REPOSICION DE SEMOVIENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330535', 'RESERVA LEY 4a DE 1980', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '330595', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331005', 'PARA FUTURAS CAPITALIZACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331010', 'PARA REPOSICION DE ACTIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331015', 'PARA FUTUROS ENSANCHES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331095', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331505', 'PARA BENEFICENCIA Y CIVISMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331510', 'PARA FUTURAS CAPITALIZACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331515', 'PARA FUTUROS ENSANCHES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331520', 'PARA ADQUISICION O REPOSICION DE PROPIEDADES PLANTA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331525', 'PARA INVESTIGACIONES Y DESARROLLO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331530', 'PARA FOMENTO ECONOMICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331535', 'PARA CAPITAL DE TRABAJO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331540', 'PARA ESTABILIZACION DE RENDIMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331545', 'A DISPOSICION DEL MAXIMO ORGANO SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '331595', 'OTRAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340505', 'DE CAPITAL SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340510', 'DE SUPERAVIT DE CAPITAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340515', 'DE RESERVAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340520', 'DE RESULTADOS DE EJERCICIOS ANTERIORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340525', 'DE ACTIVOS EN PERIODO IMPRODUCTIVO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340530', 'DE SANEAMIENTO FISCAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340535', 'DE AJUSTES DECRETO 3019 DE 1989', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340540', 'DE DIVIDENDOS Y PARTICIPACIONES DECRETADAS EN ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '340545', 'SUPERAVIT METODO DE PARTICIPACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3410');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3415');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3505');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3510');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3605');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '360501', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3610');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '361001', 'A', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3705');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3710');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3805');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '380505', 'ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '380510', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '380515', 'DERECHOS FIDUCIARIOS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3810');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381004', 'TERRENOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381006', 'MATERIALES PROYECTOS PETROLEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381008', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381012', 'MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381016', 'EQUIPO DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381020', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381024', 'EQUIPO MEDICO CIENTIFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381028', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381032', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381036', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381040', 'FLOTA Y EQUIPO AEREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381044', 'FLOTA Y EQUIPO FERREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381048', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381052', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381056', 'ENVASES Y EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381060', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381064', 'VIAS DE COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381068', 'MINAS Y CANTERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381072', 'POZOS ARTESIANOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381076', 'YACIMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '381080', 'SEMOVIENTES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '3895');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '389505', 'BIENES DE ARTE Y CULTURA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '389510', 'BIENES ENTREGADOS EN COMODATO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '389515', 'BIENES RECIBIDOS EN PAGO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '389520', 'INVENTARIO DE SEMOVIENTES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410505', 'CULTIVO DE CEREALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410510', 'CULTIVOS DE HORTALIZAS, LEGUMBRES Y PLANTAS ORNAMENTALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410515', 'CULTIVOS DE FRUTAS, NUECES Y PLANTAS AROMATICAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410520', 'CULTIVO DE CAFE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410525', 'CULTIVO DE FLORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410530', 'CULTIVO DE CAÑA DE AZUCAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410535', 'CULTIVO DE ALGODON Y PLANTAS PARA MATERIAL TEXTIL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410540', 'CULTIVO DE BANANO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410545', 'OTROS CULTIVOS AGRICOLAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410550', 'CRIA DE OVEJAS, CABRAS, ASNOS, MULAS Y BURDEGANOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410555', 'CRIA DE GANADO CABALLAR Y VACUNO.', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410560', 'PRODUCCION AVICOLA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410565', 'CRIA DE OTROS ANIMALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410570', 'SERVICIOS AGRICOLAS Y GANADEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410575', 'ACTIVIDAD DE CAZA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410580', 'ACTIVIDAD DE SILVICULTURA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '410599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411005', 'ACTIVIDAD DE PESCA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411010', 'EXPLOTACION DE CRIADEROS DE PECES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411505', 'CARBON', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411510', 'PETROLEO CRUDO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411512', 'GAS NATURAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411514', 'SERVICIOS RELACIONADOS CON EXTRACCION DE PETROLEO Y GAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411515', 'MINERALES DE HIERRO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411520', 'MINERALES METALIFEROS NO FERROSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411525', 'PIEDRA, ARENA Y ARCILLA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411527', 'PIEDRAS PRECIOSAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411528', 'ORO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411530', 'OTRAS MINAS Y CANTERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411532', 'PRESTACION DE SERVICIOS SECTOR MINERO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '411599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412001', 'PRODUCCION Y PROCESAMIENTO DE CARNES Y PRODUCTOS CARNICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412002', 'PRODUCTOS DE PESCADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412003', 'PRODUCTOS DE FRUTAS, LEGUMBRES Y HORTALIZAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412004', 'ELABORACION DE ACEITES Y GRASAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412005', 'ELABORACION DE PRODUCTOS LACTEOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412006', 'ELABORACION DE PRODUCTOS DE MOLINERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412007', 'ELABORACION DE ALMIDONES Y DERIVADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412008', 'ELABORACION DE ALIMENTOS PARA ANIMALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412009', 'ELABORACION DE PRODUCTOS PARA PANADERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412010', 'ELABORACION DE AZUCAR Y MELAZAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412011', 'ELABORACION DE CACAO, CHOCOLATE Y CONFITERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412012', 'ELABORACION DE PASTAS Y PRODUCTOS FARINACEOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412013', 'ELABORACION DE PRODUCTOS DE CAFE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412014', 'ELABORACION DE OTROS PRODUCTOS ALIMENTICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412015', 'ELABORACION DE BEBIDAS ALCOHOLICAS Y ALCOHOL ETILICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412016', 'ELABORACION DE VINOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412017', 'ELABORACION DE BEBIDAS MALTEADAS Y DE MALTA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412018', 'ELABORACION DE BEBIDAS NO ALCOHOLICAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412019', 'ELABORACION DE PRODUCTOS DE TABACO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412020', 'PREPARACION E HILATURA DE FIBRAS TEXTILES Y TEJEDURIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412021', 'ACABADO DE PRODUCTOS TEXTILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412022', 'ELABORACION DE ARTICULOS DE MATERIALES TEXTILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412023', 'ELABORACION DE TAPICES Y ALFOMBRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412024', 'ELABORACION DE CUERDAS, CORDELES, BRAMANTES Y REDES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412025', 'ELABORACION DE OTROS PRODUCTOS TEXTILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412026', 'ELABORACION DE TEJIDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412027', 'ELABORACION DE PRENDAS DE VESTIR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412028', 'PREPARACION, ADOBO Y TEÑIDO DE PIELES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412029', 'CURTIDO, ADOBO O PREPARACION DE CUERO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412030', 'ELABORACION DE MALETAS, BOLSOS Y SIMILARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412031', 'ELABORACION DE CALZADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412032', 'PRODUCCION DE MADERA, ARTICULOS DE MADERA Y CORCHO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412033', 'ELABORACION DE PASTA Y PRODUCTOS DE MADERA, PAPEL Y CARTON', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412034', 'EDICIONES Y PUBLICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412035', 'IMPRESION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412036', 'SERVICIOS RELACIONADOS CON LA EDICION Y LA IMPRESION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412037', 'REPRODUCCION DE GRABACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412038', 'ELABORACION DE PRODUCTOS DE HORNO DE COQUE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412039', 'ELABORACION DE PRODUCTOS DE LA REFINACION DE PETROLEO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412040', 'ELABORACION DE SUSTANCIAS QUIMICAS BASICAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412041', 'ELABORACION DE ABONOS Y COMPUESTOS DE NITROGENO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412042', 'ELABORACION DE PLASTICO Y CAUCHO SINTETICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412043', 'ELABORACION DE PRODUCTOS QUIMICOS DE USO AGROPECUARIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412044', 'ELABORACION DE PINTURAS, TINTAS Y MASILLAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412045', 'ELABORACION DE PRODUCTOS FARMACEUTICOS Y BOTANICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412046', 'ELABORACION DE JABONES, DETERGENTES Y PREPARADOS DE TOCADOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412047', 'ELABORACION DE OTROS PRODUCTOS QUIMICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412048', 'ELABORACION DE FIBRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412049', 'ELABORACION DE OTROS PRODUCTOS DE CAUCHO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412050', 'ELABORACION DE PRODUCTOS DE PLASTICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412051', 'ELABORACION DE VIDRIO Y PRODUCTOS DE VIDRIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412052', 'ELABORACION DE PRODUCTOS DE CERAMICA, LOZA, PIEDRA, ARCILLA Y PORCELANA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412053', 'ELABORACION DE CEMENTO, CAL Y YESO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412054', 'ELABORACION DE ARTICULOS DE HORMIGON, CEMENTO Y YESO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412055', 'CORTE, TALLADO Y ACABADO DE LA PIEDRA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412056', 'ELABORACION DE OTROS PRODUCTOS MINERALES NO METALICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412057', 'INDUSTRIAS BASICAS Y FUNDICION DE HIERRO Y ACERO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412058', 'PRODUCTOS PRIMARIOS DE METALES PRECIOSOS Y DE METALES NO FERROSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412059', 'FUNDICION DE METALES NO FERROSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412060', 'FABRICACION DE PRODUCTOS METALICOS PARA USO ESTRUCTURAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412061', 'FORJA, PRENSADO, ESTAMPADO, LAMINADO DE METAL Y PULVIMETALURGIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412062', 'REVESTIMIENTO DE METALES Y OBRAS DE INGENIERIA MECANICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412063', 'FABRICACION DE ARTICULOS DE FERRETERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412064', 'ELABORACION DE OTROS PRODUCTOS DE METAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412065', 'FABRICACION DE MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412066', 'FABRICACION DE EQUIPOS DE ELEVACION Y MANIPULACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412067', 'ELABORACION DE APARATOS DE USO DOMESTICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412068', 'ELABORACION DE EQUIPO DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412069', 'ELABORACION DE PILAS Y BATERIAS PRIMARIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412070', 'ELABORACION DE EQUIPO DE ILUMINACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412071', 'ELABORACION DE OTROS TIPOS DE EQUIPO ELECTRICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412072', 'FABRICACION DE EQUIPOS DE RADIO, TELEVISION Y COMUNICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412073', 'FABRICACION DE APARATOS E INSTRUMENTOS MEDICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412074', 'FABRICACION DE INSTRUMENTOS DE MEDICION Y CONTROL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412075', 'FABRICACION DE INSTRUMENTOS DE OPTICA Y EQUIPO FOTOGRAFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412076', 'FABRICACION DE RELOJES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412077', 'FABRICACION DE VEHICULOS AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412078', 'FABRICACION DE CARROCERIAS PARA AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412079', 'FABRICACION DE PARTES PIEZAS Y ACCESORIOS PARA AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412080', 'FABRICACION Y REPARACION DE BUQUES Y OTRAS EMBARCACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412081', 'FABRICACION DE LOCOMOTORAS Y MATERIAL RODANTE PARA FERROCARRILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412082', 'FABRICACION DE AERONAVES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412083', 'FABRICACION DE MOTOCICLETAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412084', 'FABRICACION DE BICICLETAS Y SILLAS DE RUEDAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412085', 'FABRICACION DE OTROS TIPOS DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412086', 'FABRICACION DE MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412087', 'FABRICACION DE JOYAS Y ARTICULOS CONEXOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412088', 'FABRICACION DE INSTRUMENTOS DE MUSICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412089', 'FABRICACION DE ARTICULOS Y EQUIPO PARA DEPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412090', 'FABRICACION DE JUEGOS Y JUGUETES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412091', 'RECICLAMIENTO DE DESPERDICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412095', 'PRODUCTOS DE OTRAS INDUSTRIAS MANUFACTURERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412505', 'GENERACION, CAPTACION Y DISTRIBUCION DE ENERGIA ELECTRICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412510', 'FABRICACION DE GAS Y DISTRIBUCION DE COMBUSTIBLES GASEOSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412515', 'CAPTACION, DEPURACION Y DISTRIBUCION DE AGUA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '412599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4130');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413005', 'PREPARACION DE TERRENOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413010', 'CONSTRUCCION DE EDIFICIOS Y OBRAS DE INGENIERIA CIVIL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413015', 'ACONDICIONAMIENTO DE EDIFICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413020', 'TERMINACION DE EDIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413025', 'ALQUILER DE EQUIPO CON OPERARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4135');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413502', 'VENTA DE VEHICULOS AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413504', 'MANTENIMIENTO, REPARACION Y LAVADO DE VEHICULOS AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413506', 'VENTA DE PARTES, PIEZAS Y ACCESORIOS DE VEHICULOS AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413508', 'VENTA DE COMBUSTIBLES SOLIDOS, LIQUIDOS, GASEOSOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413510', 'VENTA DE LUBRICANTES, ADITIVOS, LLANTAS Y LUJOS PARA AUTOMOTORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413512', 'VENTA A CAMBIO DE RETRIBUCION O POR CONTRATA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413514', 'VENTA DE INSUMOS, MATERIAS PRIMAS AGROPECUARIAS Y FLORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413516', 'VENTA DE OTROS INSUMOS Y MATERIAS PRIMAS NO AGROPECUARIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413518', 'VENTA DE ANIMALES VIVOS Y CUEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413520', 'VENTA DE PRODUCTOS EN ALMACENES NO ESPECIALIZADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413522', 'VENTA DE PRODUCTOS AGROPECUARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413524', 'VENTA DE PRODUCTOS TEXTILES, DE VESTIR, DE CUERO Y CALZADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413526', 'VENTA DE PAPEL Y CARTON', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413528', 'VENTA DE LIBROS, REVISTAS, ELEMENTOS DE PAPELERIA, UTILES Y TEXTOS ESCOLARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413530', 'VENTA DE JUEGOS, JUGUETES Y ARTICULOS DEPORTIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413532', 'VENTA DE INSTRUMENTOS QUIRURGICOS Y ORTOPEDICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413534', 'VENTA DE ARTICULOS EN RELOJERIAS Y JOYERIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413536', 'VENTA DE ELECTRODOMESTICOS Y MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413538', 'VENTA DE PRODUCTOS DE ASEO, FARMACEUTICOS, MEDICINALES, Y ARTICULOS DE TOCADOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413540', 'VENTA DE CUBIERTOS, VAJILLAS, CRISTALERIA, PORCELANAS, CERAMICAS Y OTROS ARTICULOS DE USO DOMESTICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413542', 'VENTA DE MATERIALES DE CONSTRUCCION, FONTANERIA Y CALEFACCION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413544', 'VENTA DE PINTURAS Y LACAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413546', 'VENTA DE PRODUCTOS DE VIDRIOS Y MARQUETERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413548', 'VENTA DE HERRAMIENTAS Y ARTICULOS DE FERRETERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413550', 'VENTA DE QUIMICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413552', 'VENTA DE PRODUCTOS INTERMEDIOS, DESPERDICIOS Y DESECHOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413554', 'VENTA DE MAQUINARIA, EQUIPO DE OFICINA Y PROGRAMAS DE COMPUTADOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413556', 'VENTA DE ARTICULOS EN CACHARRERIAS Y MISCELANEAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413558', 'VENTA DE INSTRUMENTOS MUSICALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413560', 'VENTA DE ARTICULOS EN CASAS DE EMPEÑO Y PRENDERIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413562', 'VENTA DE EQUIPO FOTOGRAFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413564', 'VENTA DE EQUIPO OPTICO Y DE PRECISION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413566', 'VENTA DE EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413568', 'VENTA DE EQUIPO PROFESIONAL Y CIENTIFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413570', 'VENTA DE LOTERIAS, RIFAS, CHANCE, APUESTAS Y SIMILARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413572', 'REPARACION DE EFECTOS PERSONALES Y ELECTRODOMESTICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413595', 'VENTA DE OTROS PRODUCTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '413599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4140');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414005', 'HOTELERIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414010', 'CAMPAMENTO Y OTROS TIPOS DE HOSPEDAJE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414015', 'RESTAURANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414020', 'BARES Y CANTINAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4145');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414505', 'SERVICIO DE TRANSPORTE POR CARRETERA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414510', 'SERVICIO DE TRANSPORTE POR VIA FERREA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414515', 'SERVICIO DE TRANSPORTE POR VIA ACUATICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414520', 'SERVICIO DE TRANSPORTE POR VIA AEREA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414525', 'SERVICIO DE TRANSPORTE POR TUBERIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414530', 'MANIPULACION DE CARGA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414535', 'ALMACENAMIENTO Y DEPOSITO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414540', 'SERVICIOS COMPLEMENTARIOS PARA EL TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414545', 'AGENCIAS DE VIAJE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414550', 'OTRAS AGENCIAS DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414555', 'SERVICIO POSTAL Y DE CORREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414560', 'SERVICIO TELEFONICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414565', 'SERVICIO DE TELEGRAFO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414570', 'SERVICIO DE TRANSMISION DE DATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414575', 'SERVICIO DE RADIO Y TELEVISION POR CABLE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414580', 'TRANSMISION DE SONIDO E IMAGENES POR CONTRATO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '414599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4150');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415005', 'VENTA DE INVERSIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415010', 'DIVIDENDOS DE SOCIEDADES ANONIMAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415015', 'PARTICIPACIONES DE SOCIEDADES LIMITADAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415020', 'INTERESES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415025', 'REAJUSTE MONETARIO - UPAC', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415030', 'COMISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415035', 'OPERACIONES DE DESCUENTO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415040', 'CUOTAS DE INSCRIPCION - CONSORCIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415045', 'CUOTAS DE ADMINISTRACION - CONSORCIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415050', 'REAJUSTE DEL SISTEMA - CONSORCIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415055', 'ELIMINACION DE SUSCRIPTORES - CONSORCIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415060', 'CUOTAS DE INGRESO O RETIRO - SOCIEDAD ADMINISTRADORA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415065', 'SERVICIOS A COMISIONISTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415070', 'INSCRIPCIONES Y CUOTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415075', 'RECUPERACION DE GARANTIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415080', 'INGRESOS METODO DE PARTICIPACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4155');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415505', 'ARRENDAMIENTOS DE BIENES INMUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415510', 'INMOBILIARIAS POR RETRIBUCION O CONTRATA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415515', 'ALQUILER EQUIPO DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415520', 'ALQUILER MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415525', 'ALQUILER DE EFECTOS PERSONALES Y ENSERES DOMESTICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415530', 'CONSULTORIA EN EQUIPO Y PROGRAMAS DE INFORMATICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415535', 'PROCESAMIENTO DE DATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415540', 'MANTENIMIENTO Y REPARACION DE MAQUINARIA DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415545', 'INVESTIGACIONES CIENTIFICAS Y DE DESARROLLO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415550', 'ACTIVIDADES EMPRESARIALES DE CONSULTORIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415555', 'PUBLICIDAD', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415560', 'DOTACION DE PERSONAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415565', 'INVESTIGACION Y SEGURIDAD', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415570', 'LIMPIEZA DE INMUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415575', 'FOTOGRAFIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415580', 'ENVASE Y EMPAQUE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415585', 'FOTOCOPIADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415590', 'MANTENIMIENTO Y REPARACION DE MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '415599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4160');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416005', 'ACTIVIDADES RELACIONADAS CON LA EDUCACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4165');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416505', 'SERVICIO HOSPITALARIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416510', 'SERVICIO MEDICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416515', 'SERVICIO ODONTOLOGICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416520', 'SERVICIO DE LABORATORIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416525', 'ACTIVIDADES VETERINARIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416530', 'ACTIVIDADES DE SERVICIOS SOCIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416595', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '416599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4170');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417005', 'ELIMINACION DE DESPERDICIOS Y AGUAS RESIDUALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417010', 'ACTIVIDADES DE ASOCIACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417015', 'PRODUCCION Y DISTRIBUCION DE FILMES Y VIDEOCINTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417020', 'EXHIBICION DE FILMES Y VIDEOCINTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417025', 'ACTIVIDAD DE RADIO Y TELEVISION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417030', 'ACTIVIDAD TEATRAL, MUSICAL Y ARTISTICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417035', 'GRABACION Y PRODUCCION DE DISCOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417040', 'ENTRETENIMIENTO Y ESPARCIMIENTO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417045', 'AGENCIAS DE NOTICIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417050', 'LAVANDERIAS Y SIMILARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417055', 'PELUQUERIAS Y SIMILARES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417060', 'SERVICIOS FUNERARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417065', 'ZONAS FRANCAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417095', 'ACTIVIDADES CONEXAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4175');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '417599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420505', 'MATERIA PRIMA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420510', 'MATERIAL DE DESECHO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420515', 'MATERIALES VARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420520', 'PRODUCTOS DE DIVERSIFICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420525', 'EXCEDENTES DE EXPORTACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420530', 'ENVASES Y EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420535', 'PRODUCTOS AGRICOLAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420540', 'DE PROPAGANDA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420545', 'PRODUCTOS EN REMATE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420550', 'COMBUSTIBLES Y LUBRICANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '420599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421005', 'INTERESES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421010', 'REAJUSTE MONETARIO - UPAC', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421015', 'DESCUENTOS AMORTIZADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421020', 'DIFERENCIA EN CAMBIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421025', 'FINANCIACION VEHICULOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421030', 'FINANCIACION SISTEMAS DE VIAJES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421035', 'ACEPTACIONES BANCARIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421040', 'DESCUENTOS COMERCIALES CONDICIONADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421045', 'DESCUENTOS BANCARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421050', 'COMISIONES CHEQUES DE OTRAS PLAZAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421055', 'MULTAS Y RECARGOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421060', 'SANCIONES CHEQUES DEVUELTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421095', 'OTROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421505', 'DE SOCIEDADES ANONIMAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421510', 'DE SOCIEDADES LIMITADAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4218');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421805', 'DE SOCIEDADES ANONIMAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '421810', 'DE SOCIEDADES LIMITADAS Y/O ASIMILADAS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422005', 'TERRENOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422010', 'CONSTRUCCIONES Y EDIFICIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422015', 'MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422020', 'EQUIPO DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422025', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422030', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422035', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422060', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422062', 'ENVASES Y EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422065', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422070', 'AERODROMOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422075', 'SEMOVIENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422505', 'SOBRE INVERSIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422510', 'DE CONCESIONARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422515', 'DE ACTIVIDADES FINANCIERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422520', 'POR VENTA DE SERVICIOS DE TALLER', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422525', 'POR VENTA DE SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422530', 'POR INGRESOS PARA TERCEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422535', 'POR DISTRIBUCION DE PELICULAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422540', 'DERECHOS DE AUTOR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422545', 'DERECHOS DE PROGRAMACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '422599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4230');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423005', 'ASESORIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423010', 'ASISTENCIA TECNICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423015', 'ADMINISTRACION DE VINCULADAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4235');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423505', 'DE BASCULA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423510', 'DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423515', 'DE PRENSA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423520', 'ADMINISTRATIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423525', 'TECNICOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423530', 'DE COMPUTACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423535', 'DE TELEFAX', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423540', 'TALLER DE VEHICULOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423545', 'DE RECEPCION DE AERONAVES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423550', 'DE TRANSPORTE PROGRAMA GAS NATURAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423555', 'POR CONTRATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423560', 'DE TRILLLA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423565', 'DE MANTENIMIENTO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423570', 'AL PERSONAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423575', 'DE CASINO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423580', 'FLETES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423585', 'ENTRE COMPAÑIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423595', 'OTROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '423599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4240');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424005', 'ACCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424010', 'CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424015', 'BONOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424020', 'CEDULAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424025', 'CERTIFICADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424030', 'PAPELES COMERCIALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424035', 'TITULOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424045', 'DERECHOS FIDUCIARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424050', 'OBLIGATORIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424095', 'OTRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4245');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424504', 'TERRENOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424506', 'MATERIALES INDUSTRIA PETROLERA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424508', 'CONSTRUCCIONES EN CURSO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424512', 'MAQUINARIA EN MONTAJE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424516', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424520', 'MAQUINARIA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424524', 'EQUIPO DE OFICINA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424528', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424532', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424536', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424540', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424544', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424548', 'FLOTA Y EQUIPO AEREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424552', 'FLOTA Y EQUIPO FERREO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424556', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424560', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424562', 'ENVASES Y EMPAQUES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424564', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424568', 'VIAS DE COMUNICACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424572', 'MINAS Y CANTERAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424580', 'POZOS ARTESIANOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424584', 'YACIMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424588', 'SEMOVIENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4248');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424805', 'INTANGIBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424810', 'OTROS ACTIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '424899', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4250');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425005', 'DEUDAS MALAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425010', 'SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425015', 'RECLAMOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425020', 'REINTEGRO POR PERSONAL EN COMISION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425025', 'REINTEGRO GARANTIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425030', 'DESCUENTOS CONCEDIDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425035', 'DE PROVISIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425040', 'GASTOS BANCARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425045', 'DE DEPRECIACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425050', 'REINTEGRO DE OTROS COSTOS Y GASTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4255');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425505', 'POR SINIESTRO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425510', 'POR SUMINISTROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425515', 'LUCRO CESANTE COMPAÑIAS DE SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425520', 'DAÑO EMERGENTE COMPAÑIAS DE SEGUROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425525', 'POR PERDIDA DE MERCANCIA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425530', 'POR INCUMPLIMIENTO DE CONTRATOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425535', 'DE TERCEROS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425540', 'POR INCAPACIDADES I.S.S.', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425595', 'OTRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '425599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4260');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '426099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4265');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '426599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4275');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '427599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4295');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429503', 'CERT', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429505', 'APROVECHAMIENTOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429507', 'AUXILIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429509', 'SUBVENCIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429511', 'INGRESOS POR INVESTIGACION Y DESARROLLO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429513', 'POR TRABAJOS EJECUTADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429515', 'REGALIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429517', 'DERIVADOS DE LAS EXPORTACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429519', 'OTROS INGRESOS DE EXPLOTACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429521', 'DE LA ACTIVIDAD GANADERA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429525', 'DERECHOS Y LICITACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429530', 'INGRESOS POR ELEMENTOS PERDIDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429533', 'MULTAS Y RECARGOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429535', 'PREAVISOS DESCONTADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429537', 'RECLAMOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429540', 'RECOBRO DE DAÑOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429543', 'PREMIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429545', 'BONIFICACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429547', 'PRODUCTOS DESCONTADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429549', 'RECONOCIMIENTOS I.S.S.', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429551', 'EXCEDENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429553', 'SOBRANTES DE CAJA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429555', 'SOBRANTES EN LIQUIDACION FLETES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429557', 'SUBSIDIOS ESTATALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429559', 'CAPACITACION DISTRIBUIDORES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429561', 'DE ESCRITURACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429563', 'REGISTRO PROMESAS DE VENTA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429567', 'UTILES, PAPELERIA Y FOTOCOPIAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429571', 'RESULTADOS MATRICULAS Y TRASPASOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429573', 'DECORACIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429575', 'MANEJO DE CARGA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429579', 'HISTORIA CLINICA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429581', 'AJUSTE AL PESO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429583', 'LLAMADAS TELEFONICAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '429599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '4705');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470505', 'INVERSIONES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470510', 'INVENTARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470515', 'PROPIEDADES, PLANTA Y EQUIPO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470520', 'INTANGIBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470525', 'ACTIVOS DIFERIDOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470530', 'OTROS ACTIVOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470535', 'PASIVOS SUJETOS DE AJUSTE', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470540', 'PATRIMONIO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470545', 'DEPRECIACION ACUMULADA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470550', 'DEPRECIACION DIFERIDA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470555', 'AGOTAMIENTO ACUMULADO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470560', 'AMORTIZACION ACUMULADA', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470565', 'INGRESOS OPERACIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470568', 'DEVOLUCIONES EN VENTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470570', 'INGRESOS NO OPERACIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470575', 'GASTOS OPERACIONALES DE ADMINISTRACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470580', 'GASTOS OPERACIONALES DE VENTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470585', 'GASTOS NO OPERACIONALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470590', 'COMPRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470591', 'DEVOLUCIONES EN COMPRAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470592', 'COSTO DE VENTAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '470594', 'COSTOS DE PRODUCCION O DE OPERACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510503', 'SALARIO INTEGRAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510506', 'SUELDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510512', 'JORNALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510515', 'HORAS EXTRAS Y RECARGOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510518', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510521', 'VIATICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510524', 'INCAPACIDADES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510527', 'AUXILIO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510530', 'CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510533', 'INTERESES SOBRE CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510536', 'PRIMA DE SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510539', 'VACACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510542', 'PRIMAS EXTRALEGALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510545', 'AUXILIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510548', 'BONIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510551', 'DOTACION Y SUMINISTRO A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510554', 'SEGUROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510557', 'CUOTAS PARTES PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510558', 'AMORTIZACION CALCULO ACTUARIAL PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510559', 'PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510560', 'INDEMNIZACIONES LABORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510561', 'AMORTIZACION BONOS PENSIONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510562', 'AMORTIZACION TITULOS PENSIONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510563', 'CAPACITACION AL PERSONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510566', 'GASTOS DEPORTIVOS Y DE RECREACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510568', 'APORTES A ADMINISTRADORAS DE RIESGOS PROFESIONALES ARP', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510569', 'APORTES A ENTIDADES PROMOTORAS DE SALUD EPS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510570', 'APORTES A FONDOS DE PENSIONES Y/O CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510572', 'APORTES CAJAS DE COMPENSACION FAMILIAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510575', 'APORTES I.C.B.F.', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510578', 'SENA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510581', 'APORTES SINDICALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510584', 'GASTOS MEDICOS Y DROGAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '510599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511005', 'JUNTA DIRECTIVA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511010', 'REVISORIA FISCAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511015', 'AUDITORIA EXTERNA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511020', 'AVALUOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511025', 'ASESORIA JURIDICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511030', 'ASESORIA FINANCIERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511035', 'ASESORIA TECNICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511505', 'INDUSTRIA Y COMERCIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511510', 'DE TIMBRES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511515', 'A LA PROPIEDAD RAIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511520', 'DERECHOS SOBRE INSTRUMENTOS PUBLICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511525', 'DE VALORIZACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511530', 'DE TURISMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511535', 'TASA POR UTILIZACION DE PUERTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511540', 'DE VEHICULOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511545', 'DE ESPECTACULOS PUBLICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511550', 'CUOTAS DE FOMENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511570', 'IVA DESCONTABLE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '511599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512005', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512010', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512015', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512020', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512025', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512030', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512035', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512060', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512065', 'AERODROMOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512070', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512505', 'CONTRIBUCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512510', 'AFILIACIONES Y SOSTENIMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '512599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5130');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513005', 'MANEJO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513010', 'CUMPLIMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513015', 'CORRIENTE DEBIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513020', 'VIDA COLECTIVA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513025', 'INCENDIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513030', 'TERREMOTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513035', 'SUSTRACCION Y HURTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513060', 'RESPONSABILIDAD CIVIL Y EXTRACONTRACTUAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513065', 'VUELO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513070', 'ROTURA DE MAQUINARIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513075', 'OBLIGATORIO ACCIDENTE DE TRANSITO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513080', 'LUCRO CESANTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513085', 'TRANSPORTE DE MERCANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5135');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513505', 'ASEO Y VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513510', 'TEMPORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513515', 'ASISTENCIA TECNICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513520', 'PROCESAMIENTO ELECTRONICO DE DATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513525', 'ACUEDUCTO Y ALCANTARILLADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513530', 'ENERGIA ELECTRICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513535', 'TELEFONO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513540', 'CORREO, PORTES Y TELEGRAMAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513545', 'FAX Y TELEX', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513550', 'TRANSPORTE, FLETES Y ACARREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513555', 'GAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '513599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5140');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514005', 'NOTARIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514010', 'REGISTRO MERCANTIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514015', 'TRAMITES Y LICENCIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514020', 'ADUANEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514025', 'CONSULARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5145');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514505', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514510', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514515', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514520', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514525', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514530', 'EQUIPO MEDICO-CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514535', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514540', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514545', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514550', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514555', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514560', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514565', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514570', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '514599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5150');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515005', 'INSTALACIONES ELECTRICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515010', 'ARREGLOS ORNAMENTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515015', 'REPARACIONES LOCATIVAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5155');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515505', 'ALOJAMIENTO Y MANUTENCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515510', 'PASAJES FLUVIALES Y/O MARITIMOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515515', 'PASAJES AEREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515520', 'PASAJES TERRESTRES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515525', 'PASAJES FERREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '515599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5160');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516005', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516010', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516015', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516020', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516025', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516030', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516035', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516040', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516045', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516050', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516055', 'ACUEDUCTOS, PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516060', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5165');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516505', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516510', 'INTANGIBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516515', 'CARGOS DIFERIDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516595', 'OTRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '516599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5195');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519505', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519510', 'LIBROS, SUSCRIPCIONES, PERIODICOS Y REVISTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519515', 'MUSICA AMBIENTAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519520', 'GASTOS DE REPRESENTACION Y RELACIONES PUBLICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519525', 'ELEMENTOS DE ASEO Y CAFETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519530', 'UTILES, PAPELERIA Y FOTOCOPIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519535', 'COMBUSTIBLES Y LUBRICANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519540', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519545', 'TAXIS Y BUSES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519550', 'ESTAMPILLAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519555', 'MICROFILMACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519560', 'CASINO Y RESTAURANTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519565', 'PARQUEADEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519570', 'INDEMNIZACION POR DAÑOS A TERCEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519575', 'POLVORA Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5199');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519905', 'INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519910', 'DEUDORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519915', 'PROPIEDADES, PLANTA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519995', 'OTROS ACTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '519999', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520503', 'SALARIO INTEGRAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520506', 'SUELDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520512', 'JORNALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520515', 'HORAS EXTRAS Y RECARGOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520518', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520521', 'VIATICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520524', 'INCAPACIDADES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520527', 'AUXILIO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520530', 'CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520533', 'INTERESES SOBRE CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520536', 'PRIMA DE SERVICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520539', 'VACACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520542', 'PRIMAS EXTRALEGALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520545', 'AUXILIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520548', 'BONIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520551', 'DOTACION Y SUMINISTRO A TRABAJADORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520554', 'SEGUROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520557', 'CUOTAS PARTES PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520558', 'AMORTIZACION CALCULO ACTUARIAL PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520559', 'PENSIONES DE JUBILACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520560', 'INDEMNIZACIONES LABORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520561', 'AMORTIZACION BONOS PENSIONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520562', 'AMORTIZACION TITULOS PENSIONALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520563', 'CAPACITACION AL PERSONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520566', 'GASTOS DEPORTIVOS Y DE RECREACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520568', 'APORTES A ADMINISTRADORAS DE RIESGOS PROFESIONALES ARP', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520569', 'APORTES A ENTIDADES PROMOTORAS DE SALUD EPS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520570', 'APORTES A FONDOS DE PENSIONES Y/O CESANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520572', 'APORTES CAJAS DE COMPENSACION FAMILIAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520575', 'APORTES I.C.B.F.', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520578', 'SENA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520581', 'APORTES SINDICALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520584', 'GASTOS MEDICOS Y DROGAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '520599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521005', 'JUNTA DIRECTIVA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521010', 'REVISORIA FISCAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521015', 'AUDITORIA EXTERNA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521020', 'AVALUOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521025', 'ASESORIA JURIDICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521030', 'ASESORIA FINANCIERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521035', 'ASESORIA TECNICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521505', 'INDUSTRIA Y COMERCIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521510', 'DE TIMBRES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521515', 'A LA PROPIEDAD RAIZ', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521520', 'DERECHOS SOBRE INSTRUMENTOS PUBLICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521525', 'DE VALORIZACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521530', 'DE TURISMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521535', 'TASA POR UTILIZACION DE PUERTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521540', 'DE VEHICULOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521545', 'DE ESPECTACULOS PUBLICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521550', 'CUOTAS DE FOMENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521555', 'LICORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521560', 'CERVEZAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521565', 'CIGARRILLOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521570', 'IVA DESCONTABLE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '521599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522005', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522010', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522015', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522020', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522025', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522030', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522035', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522060', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522065', 'AERODROMOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522070', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522505', 'CONTRIBUCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522510', 'AFILIACIONES Y SOSTENIMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '522599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5230');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523005', 'MANEJO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523010', 'CUMPLIMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523015', 'CORRIENTE DEBIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523020', 'VIDA COLECTIVA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523025', 'INCENDIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523030', 'TERREMOTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523035', 'SUSTRACCION Y HURTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523040', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523045', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523050', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523055', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523060', 'RESPONSABILIDAD CIVIL Y EXTRACONTRACTUAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523065', 'VUELO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523070', 'ROTURA DE MAQUINARIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523075', 'OBLIGATORIO ACCIDENTE DE TRANSITO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523080', 'LUCRO CESANTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5235');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523505', 'ASEO Y VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523510', 'TEMPORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523515', 'ASISTENCIA TECNICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523520', 'PROCESAMIENTO ELECTRONICO DE DATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523525', 'ACUEDUCTO Y ALCANTARILLADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523530', 'ENERGIA ELECTRICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523535', 'TELEFONO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523540', 'CORREO, PORTES Y TELEGRAMAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523545', 'FAX Y TELEX', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523550', 'TRANSPORTE, FLETES Y ACARREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523555', 'GAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523560', 'PUBLICIDAD, PROPAGANDA Y PROMOCION }', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '523599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5240');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524005', 'NOTARIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524010', 'REGISTRO MERCANTIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524015', 'TRAMITES Y LICENCIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524020', 'ADUANEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524025', 'CONSULARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5245');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524505', 'TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524510', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524515', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524520', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524525', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524530', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524535', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524540', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524545', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524550', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524555', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524560', 'ACUEDUCTOS PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524565', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524570', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '524599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5250');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525005', 'INSTALACIONES ELECTRICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525010', 'ARREGLOS ORNAMENTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525015', 'REPARACIONES LOCATIVAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5255');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525505', 'ALOJAMIENTO Y MANUTENCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525510', 'PASAJES FLUVIALES Y/O MARITIMOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525515', 'PASAJES AEREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525520', 'PASAJES TERRESTRES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525525', 'PASAJES FERREOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '525599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5260');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526005', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526010', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526015', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526020', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526025', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526030', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526035', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526040', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526045', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526050', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526055', 'ACUEDUCTOS, PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526060', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526065', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5265');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526505', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526510', 'INTANGIBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526515', 'CARGOS DIFERIDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526595', 'OTRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '526599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5270');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '527099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5275');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '527505', 'DE SOCIEDADES ANONIMAS Y/O ASIMILADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '527510', 'DE SOCIEDADES LIMITADAS Y/O ASIMILADAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5295');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529505', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529510', 'LIBROS, SUSCRIPCIONES, PERIODICOS Y REVISTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529515', 'MUSICA AMBIENTAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529520', 'GASTOS DE REPRESENTACION Y RELACIONES PUBLICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529525', 'ELEMENTOS DE ASEO Y CAFETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529530', 'UTILES, PAPELERIA Y FOTOCOPIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529535', 'COMBUSTIBLES Y LUBRICANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529540', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529545', 'TAXIS Y BUSES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529550', 'ESTAMPILLAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529555', 'MICROFILMACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529560', 'CASINO Y RESTAURANTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529565', 'PARQUEADEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529570', 'INDEMNIZACION POR DAÑOS A TERCEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529575', 'POLVORA Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5299');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529905', 'INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529910', 'DEUDORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529915', 'INVENTARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529920', 'PROPIEDADES, PLANTA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529995', 'OTROS ACTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '529999', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530505', 'GASTOS BANCARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530510', 'REAJUSTE MONETARIO - UPAC', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530515', 'COMISIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530520', 'INTERESES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530525', 'DIFERENCIA EN CAMBIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530530', 'GASTOS EN NEGOCIACION CERTIFICADOS DE CAMBIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530535', 'DESCUENTOS COMERCIALES CONDICIONADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530540', 'GASTOS MANEJO Y EMISION DE BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530545', 'PRIMA AMORTIZADA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '530599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531005', 'VENTA DE INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531010', 'VENTA DE CARTERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531015', 'VENTA DE PROPIEDADES PLANTA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531020', 'VENTA DE INTANGIBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531025', 'VENTA DE OTROS ACTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531030', 'RETIRO DE PROPIEDADES PLANTA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531035', 'RETIRO DE OTROS ACTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531040', 'PERDIDAS POR SINIESTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531095', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5313');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531305', 'DE SOCIEDADES ANONIMAS Y/O ASIMILADAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531310', 'DE SOCIEDADES LIMITADAS Y/O ASIMILADAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531505', 'COSTAS Y PROCESOS JUDICIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531510', 'ACTIVIDADES CULTURALES Y CIVICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531515', 'COSTOS Y GASTOS DE EJERCICIOS ANTERIORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531520', 'IMPUESTOS ASUMIDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '531599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5395');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539505', 'DEMANDAS LABORALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539510', 'DEMANDAS POR INCUMPLIMIENTO DE CONTRATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539515', 'INDEMNIZACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539520', 'MULTAS, SANCIONES Y LITIGIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539525', 'DONACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539530', 'CONSTITUCION DE GARANTIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539535', 'AMORTIZACION DE BIENES ENTREGADOS EN COMODATO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539595', 'OTROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '539599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5405');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '540505', 'IMPUESTO DE RENTA Y COMPLEMENTARIOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '5905');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '590505', 'GANANCIAS Y PERDIDAS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610505', 'CULTIVO DE CEREALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610510', 'CULTIVOS DE HORTALIZAS, LEGUMBRES Y PLANTAS ORNAMENTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610515', 'CULTIVOS DE FRUTAS, NUECES Y PLANTAS AROMATICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610520', 'CULTIVO DE CAFE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610525', 'CULTIVO DE FLORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610530', 'CULTIVO DE CAÑA DE AZUCAR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610535', 'CULTIVO DE ALGODON Y PLANTAS PARA MATERIAL TEXTIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610540', 'CULTIVO DE BANANO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610545', 'OTROS CULTIVOS AGRICOLAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610550', 'CRIA DE OVEJAS, CABRAS, ASNOS, MULAS Y BURDEGANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610555', 'CRIA DE GANADO CABALLAR Y VACUNO.', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610560', 'PRODUCCION AVICOLA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610565', 'CRIA DE OTROS ANIMALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610570', 'SERVICIOS AGRICOLAS Y GANADEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610575', 'ACTIVIDAD DE CAZA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610580', 'ACTIVIDAD DE SILVICULTURA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '610599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611005', 'ACTIVIDAD DE PESCA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611010', 'EXPLOTACION DE CRIADEROS DE PECES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611095', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611505', 'CARBON', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611510', 'PETROLEO CRUDO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611512', 'GAS NATURAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611514', 'SERVICIOS RELACIONADOS CON EXTRACCION DE PETROLEO Y GAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611515', 'MINERALES DE HIERRO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611520', 'MINERALES METALIFEROS NO FERROSOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611525', 'PIEDRA, ARENA Y ARCILLA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611527', 'PIEDRAS PRECIOSAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611528', 'ORO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611530', 'OTRAS MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611532', 'PRESTACION DE SERVICIOS SECTOR MINERO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '611599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612001', 'PRODUCCION Y PROCESAMIENTO DE CARNES Y PRODUCTOS CARNICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612002', 'PRODUCTOS DE PESCADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612003', 'PRODUCTOS DE FRUTAS, LEGUMBRES Y HORTALIZAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612004', 'ELABORACION DE ACEITES Y GRASAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612005', 'ELABORACION DE PRODUCTOS LACTEOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612006', 'ELABORACION DE PRODUCTOS DE MOLINERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612007', 'ELABORACION DE ALMIDONES Y DERIVADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612008', 'ELABORACION DE ALIMENTOS PARA ANIMALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612009', 'ELABORACION DE PRODUCTOS PARA PANADERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612010', 'ELABORACION DE AZUCAR Y MELAZAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612011', 'ELABORACION DE CACAO, CHOCOLATE Y CONFITERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612012', 'ELABORACION DE PASTAS Y PRODUCTOS FARINACEOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612013', 'ELABORACION DE PRODUCTOS DE CAFE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612014', 'ELABORACION DE OTROS PRODUCTOS ALIMENTICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612015', 'ELABORACION DE BEBIDAS ALCOHOLICAS Y ALCOHOL ETILICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612016', 'ELABORACION DE VINOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612017', 'ELABORACION DE BEBIDAS MALTEADAS Y DE MALTA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612018', 'ELABORACION DE BEBIDAS NO ALCOHOLICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612019', 'ELABORACION DE PRODUCTOS DE TABACO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612020', 'PREPARACION E HILATURA DE FIBRAS TEXTILES Y TEJEDURIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612021', 'ACABADO DE PRODUCTOS TEXTILES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612022', 'ELABORACION DE ARTICULOS DE MATERIALES TEXTILES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612023', 'ELABORACION DE TAPICES Y ALFOMBRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612024', 'ELABORACION DE CUERDAS, CORDELES, BRAMANTES Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612025', 'ELABORACION DE OTROS PRODUCTOS TEXTILES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612026', 'ELABORACION DE TEJIDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612027', 'ELABORACION DE PRENDAS DE VESTIR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612028', 'PREPARACION, ADOBO Y TEÑIDO DE PIELES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612029', 'CURTIDO, ADOBO O PREPARACION DE CUERO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612030', 'ELABORACION DE MALETAS, BOLSOS Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612031', 'ELABORACION DE CALZADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612032', 'PRODUCCION DE MADERA, ARTICULOS DE MADERA Y CORCHO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612033', 'ELABORACION DE PASTA Y PRODUCTOS DE MADERA, PAPEL Y CARTON', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612034', 'EDICIONES Y PUBLICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612035', 'IMPRESION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612036', 'SERVICIOS RELACIONADOS CON LA EDICION Y LA IMPRESION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612037', 'REPRODUCCION DE GRABACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612038', 'ELABORACION DE PRODUCTOS DE HORNO DE COQUE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612039', 'ELABORACION DE PRODUCTOS DE LA REFINACION DE PETROLEO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612040', 'ELABORACION DE SUSTANCIAS QUIMICAS BASICAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612041', 'ELABORACION DE ABONOS Y COMPUESTOS DE NITROGENO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612042', 'ELABORACION DE PLASTICO Y CAUCHO SINTETICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612043', 'ELABORACION DE PRODUCTOS QUIMICOS DE USO AGROPECUARIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612044', 'ELABORACION DE PINTURAS, TINTAS Y MASILLAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612045', 'ELABORACION DE PRODUCTOS FARMACEUTICOS Y BOTANICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612046', 'ELABORACION DE JABONES, DETERGENTES Y PREPARADOS DE TOCADOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612047', 'ELABORACION DE OTROS PRODUCTOS QUIMICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612048', 'ELABORACION DE FIBRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612049', 'ELABORACION DE OTROS PRODUCTOS DE CAUCHO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612050', 'ELABORACION DE PRODUCTOS DE PLASTICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612051', 'ELABORACION DE VIDRIO Y PRODUCTOS DE VIDRIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612052', 'ELABORACION DE PRODUCTOS DE CERAMICA, LOZA, PIEDRA, ARCILLA Y PORCELANA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612053', 'ELABORACION DE CEMENTO, CAL Y YESO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612054', 'ELABORACION DE ARTICULOS DE HORMIGON, CEMENTO Y YESO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612055', 'CORTE, TALLADO Y ACABADO DE LA PIEDRA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612056', 'ELABORACION DE OTROS PRODUCTOS MINERALES NO METALICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612057', 'INDUSTRIAS BASICAS Y FUNDICION DE HIERRO Y ACERO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612058', 'PRODUCTOS PRIMARIOS DE METALES PRECIOSOS Y DE METALES NO FERROSOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612059', 'FUNDICION DE METALES NO FERROSOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612060', 'FABRICACION DE PRODUCTOS METALICOS PARA USO ESTRUCTURAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612061', 'FORJA, PRENSADO, ESTAMPADO, LAMINADO DE METAL Y', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612062', 'REVESTIMIENTO DE METALES Y OBRAS DE INGENIERIA MECANICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612063', 'FABRICACION DE ARTICULOS DE FERRETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612064', 'ELABORACION DE OTROS PRODUCTOS DE METAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612065', 'FABRICACION DE MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612066', 'FABRICACION DE EQUIPOS DE ELEVACION Y MANIPULACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612067', 'ELABORACION DE APARATOS DE USO DOMESTICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612068', 'ELABORACION DE EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612069', 'ELABORACION DE PILAS Y BATERIAS PRIMARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612070', 'ELABORACION DE EQUIPO DE ILUMINACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612071', 'ELABORACION DE OTROS TIPOS DE EQUIPO ELECTRICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612072', 'FABRICACION DE EQUIPOS DE RADIO, TELEVISION Y COMUNICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612073', 'FABRICACION DE APARATOS E INSTRUMENTOS MEDICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612074', 'FABRICACION DE INSTRUMENTOS DE MEDICION Y CONTROL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612075', 'FABRICACION DE INSTRUMENTOS DE OPTICA Y EQUIPO FOTOGRAFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612076', 'FABRICACION DE RELOJES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612077', 'FABRICACION DE VEHICULOS AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612078', 'FABRICACION DE CARROCERIAS PARA AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612079', 'FABRICACION DE PARTES PIEZAS Y ACCESORIOS PARA AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612080', 'FABRICACION Y REPARACION DE BUQUES Y OTRAS EMBARCACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612081', 'FABRICACION DE LOCOMOTORAS Y MATERIAL RODANTE PARA FERROCARRILES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612082', 'FABRICACION DE AERONAVES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612083', 'FABRICACION DE MOTOCICLETAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612084', 'FABRICACION DE BICICLETAS Y SILLAS DE RUEDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612085', 'FABRICACION DE OTROS TIPOS DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612086', 'FABRICACION DE MUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612087', 'FABRICACION DE JOYAS Y ARTICULOS CONEXOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612088', 'FABRICACION DE INSTRUMENTOS DE MUSICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612089', 'FABRICACION DE ARTICULOS Y EQUIPO PARA DEPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612090', 'FABRICACION DE JUEGOS Y JUGUETES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612091', 'RECICLAMIENTO DE DESPERDICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612095', 'PRODUCTOS DE OTRAS INDUSTRIAS MANUFACTURERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6125');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612505', 'GENERACION, CAPTACION Y DISTRIBUCION DE ENERGIA ELECTRICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612510', 'FABRICACION DE GAS Y DISTRIBUCION DE COMBUSTIBLES GASEOSOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612515', 'CAPTACION, DEPURACION Y DISTRIBUCION DE AGUA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '612599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6130');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613005', 'PREPARACION DE TERRENOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613010', 'CONSTRUCCION DE EDIFICIOS Y OBRAS DE INGENIERIA CIVIL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613015', 'ACONDICIONAMIENTO DE EDIFICIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613020', 'TERMINACION DE EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613025', 'ALQUILER DE EQUIPO CON OPERARIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613095', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6135');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613502', 'VENTA DE VEHICULOS AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613504', 'MANTENIMIENTO, REPARACION Y LAVADO DE VEHICULOS AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613506', 'VENTA DE PARTES, PIEZAS Y ACCESORIOS DE VEHICULOS AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613508', 'VENTA DE COMBUSTIBLES SOLIDOS, LIQUIDOS, GASEOSOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613510', 'VENTA DE LUBRICANTES, ADITIVOS, LLANTAS Y LUJOS PARA AUTOMOTORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613512', 'VENTA A CAMBIO DE RETRIBUCION O POR CONTRATA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613514', 'VENTA DE INSUMOS, MATERIAS PRIMAS AGROPECUARIAS Y FLORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613516', 'VENTA DE OTROS INSUMOS Y MATERIAS PRIMAS NO AGROPECUARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613518', 'VENTA DE ANIMALES VIVOS Y CUEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613520', 'VENTA DE PRODUCTOS EN ALMACENES NO ESPECIALIZADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613522', 'VENTA DE PRODUCTOS AGROPECUARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613524', 'VENTA DE PRODUCTOS TEXTILES, DE VESTIR, DE CUERO Y CALZADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613526', 'VENTA DE PAPEL Y CARTON', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613528', 'VENTA DE LIBROS, REVISTAS, ELEMENTOS DE PAPELERIA, UTILES Y TEXTOS ESCOLARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613530', 'VENTA DE JUEGOS, JUGUETES Y ARTICULOS DEPORTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613532', 'VENTA DE INSTRUMENTOS QUIRURGICOS Y ORTOPEDICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613534', 'VENTA DE ARTICULOS EN RELOJERIAS Y JOYERIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613536', 'VENTA DE ELECTRODOMESTICOS Y MUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613538', 'VENTA DE PRODUCTOS DE ASEO, FARMACEUTICOS, MEDICINALES, Y ARTICULOS DE TOCADOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613540', 'VENTA DE CUBIERTOS, VAJILLAS, CRISTALERIA, PORCELANAS, CERAMICAS Y OTROS ARTICULOS DE USO DOMESTICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613542', 'VENTA DE MATERIALES DE CONSTRUCCION, FONTANERIA Y CALEFACCION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613544', 'VENTA DE PINTURAS Y LACAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613546', 'VENTA DE PRODUCTOS DE VIDRIOS Y MARQUETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613548', 'VENTA DE HERRAMIENTAS Y ARTICULOS DE FERRETERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613550', 'VENTA DE QUIMICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613552', 'VENTA DE PRODUCTOS INTERMEDIOS, DESPERDICIOS Y DESECHOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613554', 'VENTA DE MAQUINARIA, EQUIPO DE OFICINA Y PROGRAMAS DE COMPUTADOR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613556', 'VENTA DE ARTICULOS EN CACHARRERIAS Y MISCELANEAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613558', 'VENTA DE INSTRUMENTOS MUSICALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613560', 'VENTA DE ARTICULOS EN CASAS DE EMPEÑO Y PRENDERIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613562', 'VENTA DE EQUIPO FOTOGRAFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613564', 'VENTA DE EQUIPO OPTICO Y DE PRECISION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613566', 'VENTA DE EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613568', 'VENTA DE EQUIPO PROFESIONAL Y CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613570', 'VENTA DE LOTERIAS, RIFAS, CHANCE, APUESTAS Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613572', 'REPARACION DE EFECTOS PERSONALES Y ELECTRODOMESTICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613595', 'VENTA DE OTROS PRODUCTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '613599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6140');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614005', 'HOTELERIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614010', 'CAMPAMENTO Y OTROS TIPOS DE HOSPEDAJE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614015', 'RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614020', 'BARES Y CANTINAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614095', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6145');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614505', 'SERVICIO DE TRANSPORTE POR CARRETERA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614510', 'SERVICIO DE TRANSPORTE POR VIA FERREA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614515', 'SERVICIO DE TRANSPORTE POR VIA ACUATICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614520', 'SERVICIO DE TRANSPORTE POR VIA AEREA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614525', 'SERVICIO DE TRANSPORTE POR TUBERIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614530', 'MANIPULACION DE CARGA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614535', 'ALMACENAMIENTO Y DEPOSITO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614540', 'SERVICIOS COMPLEMENTARIOS PARA EL TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614545', 'AGENCIAS DE VIAJE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614550', 'OTRAS AGENCIAS DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614555', 'SERVICIO POSTAL Y DE CORREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614560', 'SERVICIO TELEFONICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614565', 'SERVICIO DE TELEGRAFO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614570', 'SERVICIO DE TRANSMISION DE DATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614575', 'SERVICIO DE RADIO Y TELEVISION POR CABLE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614580', 'TRANSMISION DE SONIDO E IMAGENES POR CONTRATO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '614599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6150');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615005', 'DE INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615010', 'DE SERVICIO DE BOLSA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6155');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615505', 'ARRENDAMIENTOS DE BIENES INMUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615510', 'INMOBILIARIAS POR RETRIBUCION O CONTRATA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615515', 'ALQUILER EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615520', 'ALQUILER MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615525', 'ALQUILER DE EFECTOS PERSONALES Y ENSERES DOMESTICOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615530', 'CONSULTORIA EN EQUIPO Y PROGRAMAS DE INFORMATICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615535', 'PROCESAMIENTO DE DATOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615540', 'MANTENIMIENTO Y REPARACION DE MAQUINARIA DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615545', 'INVESTIGACIONES CIENTIFICAS Y DE DESARROLLO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615550', 'ACTIVIDADES EMPRESARIALES DE CONSULTORIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615555', 'PUBLICIDAD', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615560', 'DOTACION DE PERSONAL', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615565', 'INVESTIGACION Y SEGURIDAD', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615570', 'LIMPIEZA DE INMUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615575', 'FOTOGRAFIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615580', 'ENVASE Y EMPAQUE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615585', 'FOTOCOPIADO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615590', 'MANTENIMIENTO Y REPARACION DE MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '615599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6160');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616005', 'ACTIVIDADES RELACIONADAS CON LA EDUCACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616095', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6165');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616505', 'SERVICIO HOSPITALARIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616510', 'SERVICIO MEDICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616515', 'SERVICIO ODONTOLOGICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616520', 'SERVICIO DE LABORATORIO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616525', 'ACTIVIDADES VETERINARIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616530', 'ACTIVIDADES DE SERVICIOS SOCIALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616595', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '616599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6170');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617005', 'ELIMINACION DE DESPERDICIOS Y AGUAS RESIDUALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617010', 'ACTIVIDADES DE ASOCIACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617015', 'PRODUCCION Y DISTRIBUCION DE FILMES Y VIDEOCINTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617020', 'EXHIBICION DE FILMES Y VIDEOCINTAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617025', 'ACTIVIDAD DE RADIO Y TELEVISION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617030', 'ACTIVIDAD TEATRAL, MUSICAL Y ARTISTICA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617035', 'GRABACION Y PRODUCCION DE DISCOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617040', 'ENTRETENIMIENTO Y ESPARCIMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617045', 'AGENCIAS DE NOTICIAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617050', 'LAVANDERIAS Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617055', 'PELUQUERIAS Y SIMILARES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617060', 'SERVICIOS FUNERARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617065', 'ZONAS FRANCAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617095', 'ACTIVIDADES CONEXAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '617099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6205');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '620599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6210');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '621099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6215');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '621599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6220');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '622099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '6225');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '622599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '7101');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '7201');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '7301');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '7401');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '810505', 'VALORES MOBILIARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '810510', 'BIENES MUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '810599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811005', 'VALORES MOBILIARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811010', 'BIENES MUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811015', 'BIENES INMUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811020', 'CONTRATOS DE GANADO EN PARTICIPACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811099', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811505', 'EN ARRENDAMIENTO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811510', 'EN PRESTAMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811515', 'EN DEPOSITO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811520', 'EN CONSIGNACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '811599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '812005', 'EJECUTIVOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '812010', 'INCUMPLIMIENTO DE CONTRATOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8125');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8195');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '819505', 'VALORES ADQUIRIDOS POR RECIBIR', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '819595', 'OTRAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '819599', 'AJUSTES POR INFLACION.', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8201');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '830505', 'BIENES MUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '830510', 'BIENES INMUEBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '830599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8310');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831005', 'ACCIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831010', 'BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831095', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8315');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831506', 'MATERIALES PROYECTOS PETROLEROS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831516', 'CONSTRUCCIONES Y EDIFICACIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831520', 'MAQUINARIA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831524', 'EQUIPO DE OFICINA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831528', 'EQUIPO DE COMPUTACION Y COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831532', 'EQUIPO MEDICO - CIENTIFICO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831536', 'EQUIPO DE HOTELES Y RESTAURANTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831540', 'FLOTA Y EQUIPO DE TRANSPORTE', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831544', 'FLOTA Y EQUIPO FLUVIAL Y/O MARITIMO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831548', 'FLOTA Y EQUIPO AEREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831552', 'FLOTA Y EQUIPO FERREO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831556', 'ACUEDUCTOS, PLANTAS Y REDES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831560', 'ARMAMENTO DE VIGILANCIA', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831562', 'ENVASES Y EMPAQUES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831564', 'PLANTACIONES AGRICOLAS Y FORESTALES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831568', 'VIAS DE COMUNICACION', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831572', 'MINAS Y CANTERAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831576', 'POZOS ARTESIANOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831580', 'YACIMIENTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831584', 'SEMOVIENTES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '831599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8320');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '832005', 'PAIS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '832010', 'EXTERIOR', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8325');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '832505', 'INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '832510', 'DEUDORES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '832595', 'OTROS ACTIVOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8330');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '833005', 'BONOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '833095', 'OTROS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8335');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8395');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839505', 'CHEQUES POSTFECHADOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839510', 'CERTIFICADOS DE DEPOSITO A TERMINO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839515', 'CHEQUES DEVUELTOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839520', 'BIENES Y VALORES EN FIDEICOMISO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839525', 'INTERESES SOBRE DEUDAS VENCIDAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839595', 'DIVERSAS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839599', 'AJUSTES POR INFLACION', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8399');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839905', 'INVERSIONES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839910', 'INVENTARIOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839915', 'PROPIEDADES PLANTA Y EQUIPO', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839920', 'INTANGIBLES', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839925', 'CARGOS DIFERIDOS', 4, pid, 'debit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '839995', 'OTROS ACTIVOS', 4, pid, 'debit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8401');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8501');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '8601');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9105');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '910505', 'VALORES MOBILIARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '910510', 'BIENES MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '910599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9110');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911005', 'VALORES MOBILIARIOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911010', 'BIENES MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911015', 'BIENES INMUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911020', 'CONTRATOS DE GANADO EN PARTICIPACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911099', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9115');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911505', 'EN ARRENDAMIENTO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911510', 'EN PRESTAMO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911515', 'EN DEPOSITO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911520', 'EN CONSIGNACION', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911525', 'EN COMODATO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '911599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9120');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '912005', 'LABORALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '912010', 'CIVILES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '912015', 'ADMINISTRATIVOS O ARBITRALES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '912020', 'TRIBUTARIOS', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9125');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9130');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9135');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9195');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9201');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9305');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '930505', 'BIENES MUEBLES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '930510', 'BIENES INMUEBLES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9395');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939505', 'DOCUMENTOS POR COBRAR DESCONTADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939510', 'CONVENIOS DE PAGO', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939515', 'CONTRATOS DE CONSTRUCCIONES E INSTALACIONES POR EJECUTAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939520', 'PEDIDOS COLOCADOS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939525', 'ADJUDICACIONES PENDIENTES DE LEGALIZAR', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939530', 'RESERVA ARTICULO 3o. LEY 4/80', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939535', 'RESERVA COSTO REPOSICION SEMOVIENTES', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939595', 'DIVERSAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939599', 'AJUSTES POR INFLACION', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9399');
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939905', 'CAPITAL SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939910', 'SUPERAVIT DE CAPITAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939915', 'RESERVAS', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939925', 'DIVIDENDOS O PARTICIPACIONES DECRETADAS EN ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL', 4, pid, 'credit', true, true);
  INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
  VALUES (gen_random_uuid(), c_id, '939930', 'RESULTADOS DE EJERCICIOS ANTERIORES', 4, pid, 'credit', true, true);
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9401');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9501');
  pid := (SELECT id FROM accounts WHERE company_id = c_id AND code = '9601');
END $$;
