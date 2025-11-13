import { NextResponse } from 'next/server';
import pool from '@/lib/db';
import { verifyAuth } from '@/lib/auth';

export async function GET() {
  try {
    console.log('[Database Tables API] Request received');
    
    // Verify admin authentication
    const session = await verifyAuth();
    console.log('[Database Tables API] Session:', session);
    
    if (!session || session.role !== 'admin') {
      console.log('[Database Tables API] Unauthorized access attempt');
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const connection = await pool.getConnection();
    console.log('[Database Tables API] Database connection acquired');

    try {
      // Get all tables and views in the database
      const [tables] = await connection.query(`
        SELECT 
          TABLE_NAME as name,
          TABLE_ROWS as \`rows\`,
          TABLE_TYPE as type
        FROM information_schema.TABLES 
        WHERE TABLE_SCHEMA = 'footmarket'
        ORDER BY TABLE_NAME
      `);

      console.log('[Database Tables API] Tables fetched:', tables);
      console.log('[Database Tables API] Number of tables:', Array.isArray(tables) ? tables.length : 'Not an array');
      
      return NextResponse.json({ tables });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Database tables error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to fetch tables' },
      { status: 500 }
    );
  }
}
