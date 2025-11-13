import { NextResponse } from 'next/server';
import pool from '@/lib/db';
import { verifyAuth } from '@/lib/auth';

export async function DELETE(request: Request) {
  try {
    // Verify admin authentication
    const session = await verifyAuth();
    if (!session || session.role !== 'admin') {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { searchParams } = new URL(request.url);
    const competitionId = searchParams.get('id');

    if (!competitionId) {
      return NextResponse.json({ error: 'Competition ID is required' }, { status: 400 });
    }

    const connection = await pool.getConnection();

    try {
      await connection.query('DELETE FROM competitions WHERE id = ?', [competitionId]);

      return NextResponse.json({ success: true });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Delete competition error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to delete competition' },
      { status: 500 }
    );
  }
}

export async function POST(request: Request) {
  try {
    // Verify admin authentication
    const session = await verifyAuth();
    if (!session || session.role !== 'admin') {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const data = await request.json();
    const { name, short_name, country_id, confederation, tier, type } = data;

    // Validate required fields
    if (!name || !type) {
      return NextResponse.json(
        { error: 'Missing required fields' },
        { status: 400 }
      );
    }

    const connection = await pool.getConnection();

    try {
      // Insert competition
      const [result] = await connection.query(
        `INSERT INTO competitions (
          name, short_name, country_id, tier, type
        ) VALUES (?, ?, ?, ?, ?)`,
        [
          name,
          short_name || null,
          country_id || null,
          tier || 1,
          type
        ]
      );

      return NextResponse.json({
        success: true,
        competitionId: (result as any).insertId
      });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Add competition error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to add competition' },
      { status: 500 }
    );
  }
}
