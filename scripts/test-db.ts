import { Client } from 'pg';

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

    // Check if product_categories exists
    const categoriesCheck = await client.query(`
      SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_schema = 'public' 
        AND table_name = 'product_categories'
      );
    `);
    const categoriesExist = categoriesCheck.rows[0].exists;
    console.log('Table product_categories exists:', categoriesExist);

    if (categoriesExist) {
      const cols = await client.query(`
        SELECT column_name, data_type, is_nullable 
        FROM information_schema.columns 
        WHERE table_name = 'product_categories';
      `);
      console.log('Columns in product_categories:');
      console.table(cols.rows);
    }

    // Check if products exists
    const productsCheck = await client.query(`
      SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_schema = 'public' 
        AND table_name = 'products'
      );
    `);
    const productsExist = productsCheck.rows[0].exists;
    console.log('Table products exists:', productsExist);

    if (productsExist) {
      const cols = await client.query(`
        SELECT column_name, data_type, is_nullable 
        FROM information_schema.columns 
        WHERE table_name = 'products';
      `);
      console.log('Columns in products:');
      console.table(cols.rows);
    }

  } catch (err) {
    console.error('Error during execution:', err);
  } finally {
    await client.end();
  }
}

main();
