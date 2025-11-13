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
    const clubId = searchParams.get('id');

    if (!clubId) {
      return NextResponse.json({ error: 'Club ID is required' }, { status: 400 });
    }

    const connection = await pool.getConnection();

    try {
      await connection.query('DELETE FROM clubs WHERE id = ?', [clubId]);

      return NextResponse.json({ success: true });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Delete club error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to delete club' },
      { status: 500 }
    );
  }
}

export async function PUT(request: Request) {
  try {
    const session = await verifyAuth();
    if (!session || session.role !== 'admin') {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // Clubs are immutable - cannot be updated
    return NextResponse.json(
      { error: 'Clubs cannot be updated after creation' },
      { status: 403 }
    );
  } catch (error: any) {
    console.error('Update club error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to update club' },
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
    const { name, short_name, founded_year, country_id } = data;

    // Validate required fields
    if (!name) {
      return NextResponse.json(
        { error: 'Club name is required' },
        { status: 400 }
      );
    }

    const connection = await pool.getConnection();

    try {
      // Generate canonical slug from name
      const canonical_slug = name
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, '-')
        .replace(/^-|-$/g, '');

      // Insert club
      const [result] = await connection.query(
        `INSERT INTO clubs (
          name, short_name, founded_year, country_id, canonical_slug
        ) VALUES (?, ?, ?, ?, ?)`,
        [
          name,
          short_name || null,
          founded_year || null,
          country_id || null,
          canonical_slug
        ]
      );

      return NextResponse.json({
        success: true,
        clubId: (result as any).insertId
      });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Add club error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to add club' },
      { status: 500 }
    );
  }
}
