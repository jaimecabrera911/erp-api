const jwt = require('jsonwebtoken');

const companyId = 'a78a4b87-dbbf-4a1a-b73a-a1bfbe08567f';
const token = jwt.sign(
  { sub: 'test-user', empresaId: companyId, roles: ['admin'], email: 'test@test.com' },
  'super-secret-change-in-production',
  { expiresIn: '1h' },
);
console.log(token);
