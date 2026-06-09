import { Client } from 'pg';
import * as fs from 'fs';
import * as path from 'path';

const client = new Client({
  host: 'aws-1-us-east-2.pooler.supabase.com',
  port: 5432,
  user: 'postgres.pnrvsygtqqocwrorziuh',
  password: 'Jaca.57688*',
  database: 'postgres',
  ssl: {
    rejectUnauthorized: false
  }
});

async function main() {
  try {
    await client.connect();
    console.log('Connected to database successfully!');

    const runMigration = async (fileName: string) => {
      const sqlPath = path.join(__dirname, '../src/database/migrations/', fileName);
      const sql = fs.readFileSync(sqlPath, 'utf8');
      console.log(`Running migration ${fileName}...`);
      await client.query(sql);
      console.log(`Migration ${fileName} completed successfully!`);
    };

    // await runMigration('013_sales_invoices.sql');
    // await runMigration('015_invoice_sections_and_products.sql');
    // await runMigration('016_entity_accounts.sql');
    await runMigration('018_account_types_tags.sql');

  } catch (err) {
    console.error('Migration failed:', err);
  } finally {
    await client.end();
  }
}

main();
