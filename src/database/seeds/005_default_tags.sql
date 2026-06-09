DO $$
DECLARE
  c_id UUID := (SELECT id FROM companies LIMIT 1);
BEGIN

INSERT INTO tags (id, company_id, name, color, active) VALUES
  (gen_random_uuid(), c_id, 'Fiscal',     '#dc2626', true),
  (gen_random_uuid(), c_id, 'Auditoría',  '#2563eb', true),
  (gen_random_uuid(), c_id, 'Internacional','#7c3aed', true),
  (gen_random_uuid(), c_id, 'Moneda Extranjera','#d97706', true),
  (gen_random_uuid(), c_id, 'Crédito',    '#059669', true),
  (gen_random_uuid(), c_id, 'Débito',     '#b91c1c', true),
  (gen_random_uuid(), c_id, 'Patrimonio', '#4f46e5', true),
  (gen_random_uuid(), c_id, 'Provisiones','#ca8a04', true),
  (gen_random_uuid(), c_id, 'Cierre',     '#6b7280', true),
  (gen_random_uuid(), c_id, 'Consolidación','#0891b2', true)
ON CONFLICT (company_id, name) DO NOTHING;

END $$;
