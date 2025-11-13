const mysql = require('mysql2/promise');

(async () => {
  try {
    const pool = mysql.createPool({
      host: 'localhost',
      user: 'root',
      password: 'Adi1Mjay$',
      database: 'footmarket',
      waitForConnections: true,
      connectionLimit: 10,
      queueLimit: 0,
    });

    console.log('✓ Pool created\n');

    const connection = await pool.getConnection();
    console.log('✓ Connection acquired\n');

    // Test the exact query from the API
    const [tables] = await connection.query(`
      SELECT 
        TABLE_NAME as name,
        TABLE_ROWS as rows,
        TABLE_TYPE as type
      FROM information_schema.TABLES 
      WHERE TABLE_SCHEMA = 'footmarket'
      ORDER BY TABLE_NAME
    `);

    console.log('Query result type:', typeof tables);
    console.log('Is array:', Array.isArray(tables));
    console.log('Length:', tables.length);
    console.log('\nFirst few tables:');
    console.log(JSON.stringify(tables.slice(0, 5), null, 2));

    connection.release();
    await pool.end();
    
    console.log('\n✓ Success!');
  } catch (error) {
    console.error('ERROR:', error.message);
    console.error('Stack:', error.stack);
  }
})();
