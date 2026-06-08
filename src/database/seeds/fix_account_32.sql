DO $$
DECLARE
  c_id UUID := 'a78a4b87-dbbf-4a1a-b73a-a1bfbe08567f';
  parent_3 UUID;
  l2_32 UUID;
  l3_3205 UUID;
  l3_3220 UUID;
BEGIN
  SELECT id INTO parent_3 FROM accounts WHERE company_id = c_id AND code = '3';

  IF NOT EXISTS (SELECT 1 FROM accounts WHERE company_id = c_id AND code = '32') THEN
    INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
    VALUES (gen_random_uuid(), c_id, '32', 'SUPERAVIT DE CAPITAL', 2, parent_3, 'credit', false, true)
    RETURNING id INTO l2_32;
    RAISE NOTICE 'Created 32 - SUPERAVIT DE CAPITAL';
  ELSE
    SELECT id INTO l2_32 FROM accounts WHERE company_id = c_id AND code = '32';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM accounts WHERE company_id = c_id AND code = '3205') THEN
    INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
    VALUES (gen_random_uuid(), c_id, '3205', 'PRIMA EN COLOCACION DE ACCIONES, CUOTAS O PARTES DE INTERES SOCIAL', 3, l2_32, 'credit', true, true)
    RETURNING id INTO l3_3205;
    RAISE NOTICE 'Created 3205';
  ELSE
    SELECT id INTO l3_3205 FROM accounts WHERE company_id = c_id AND code = '3205';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM accounts WHERE company_id = c_id AND code = '3220') THEN
    INSERT INTO accounts (id, company_id, code, name, level, parent_account_id, nature, accepts_entry, active)
    VALUES (gen_random_uuid(), c_id, '3220', 'SUPERAVIT POR METODO DE PARTICIPACION', 3, l2_32, 'credit', true, true)
    RETURNING id INTO l3_3220;
    RAISE NOTICE 'Created 3220';
  ELSE
    SELECT id INTO l3_3220 FROM accounts WHERE company_id = c_id AND code = '3220';
  END IF;

  UPDATE accounts SET parent_account_id = l2_32 WHERE company_id = c_id AND code IN ('3210', '3215', '3225') AND parent_account_id IS NULL;

  UPDATE accounts SET parent_account_id = l3_3205 WHERE company_id = c_id AND code = '320515' AND parent_account_id IS NULL;
  UPDATE accounts SET parent_account_id = l3_3220 WHERE company_id = c_id AND code = '322001' AND parent_account_id IS NULL;

  UPDATE accounts SET nature = 'credit' WHERE company_id = c_id AND code IN ('3210', '3215', '3225') AND nature = 'debit';

  RAISE NOTICE 'Account 32 fix complete';
END;
$$;
