const mysql = require('mysql2/promise');

(async () => {
  try {
    const conn = await mysql.createConnection({
      host: 'localhost',
      user: 'root',
      password: 'Adi1Mjay$',
      database: 'footmarket'
    });

    console.log('✓ Connected to database\n');

    // Test the exact query from the API
    const [tables] = await conn.query(`
      SELECT 
        TABLE_NAME as name,
        TABLE_ROWS as rows,
        TABLE_TYPE as type
      FROM information_schema.TABLES 
      WHERE TABLE_SCHEMA = 'footmarket'
      ORDER BY TABLE_NAME
    `);

    console.log('Query result:');
    console.log('Type:', typeof tables);
    console.log('Is Array:', Array.isArray(tables));
    console.log('Length:', tables.length);
    console.log('\nFirst 3 tables:');
    console.log(JSON.stringify(tables.slice(0, 3), null, 2));

    await conn.end();
  } catch (error) {
    console.error('Error:', error);
  }
})();
