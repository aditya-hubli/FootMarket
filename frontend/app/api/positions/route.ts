import { NextResponse } from 'next/server';
import pool from '@/lib/db';

export async function GET() {
  try {
    const connection = await pool.getConnection();
    
    try {
      const [positions] = await connection.query(
        'SELECT id, name, code, category FROM positions ORDER BY id'
      );

      return NextResponse.json({ positions });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Positions API Error:', error);
    return NextResponse.json(
      { error: 'Failed to fetch positions' },
      { status: 500 }
    );
  }
}
