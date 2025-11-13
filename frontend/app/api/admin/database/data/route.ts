import { NextResponse } from 'next/server';
import pool from '@/lib/db';
import { verifyAuth } from '@/lib/auth';

export async function GET(request: Request) {
  try {
    // Verify admin authentication
    const session = await verifyAuth();
    if (!session || session.role !== 'admin') {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { searchParams } = new URL(request.url);
    const tableName = searchParams.get('table');

    if (!tableName) {
      return NextResponse.json({ error: 'Table name is required' }, { status: 400 });
    }

    // Validate table name to prevent SQL injection
    const validTableName = /^[a-zA-Z0-9_]+$/.test(tableName);
    if (!validTableName) {
      return NextResponse.json({ error: 'Invalid table name' }, { status: 400 });
    }

    const connection = await pool.getConnection();

    try {
      // Get table data (limited to 100 rows for performance)
      const [data] = await connection.query(`SELECT * FROM ${tableName} LIMIT 100`);

      return NextResponse.json({ data });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Database data error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to fetch table data' },
      { status: 500 }
    );
  }
}
