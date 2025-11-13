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
    const playerId = searchParams.get('id');

    if (!playerId) {
      return NextResponse.json({ error: 'Player ID is required' }, { status: 400 });
    }

    const connection = await pool.getConnection();

    try {
      // Delete player (cascade will handle related records if set up)
      await connection.query('DELETE FROM players WHERE id = ?', [playerId]);

      return NextResponse.json({ success: true });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Delete player error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to delete player' },
      { status: 500 }
    );
  }
}

export async function PUT(request: Request) {
  try {
    // Verify admin authentication
    const session = await verifyAuth();
    if (!session || session.role !== 'admin') {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const { searchParams } = new URL(request.url);
    const playerId = searchParams.get('id');

    if (!playerId) {
      return NextResponse.json({ error: 'Player ID is required' }, { status: 400 });
    }

    const data = await request.json();
    const {
      full_name,
      birth_date,
      primary_position_id,
      nationality_id,
      preferred_foot,
      shirt_number
    } = data;

    const connection = await pool.getConnection();

    try {
      // Update player with new data
      await connection.query(
        `UPDATE players SET
          primary_position_id = ?,
          preferred_foot = ?
        WHERE id = ?`,
        [
          primary_position_id,
          preferred_foot || null,
          playerId
        ]
      );

      // Update shirt number in current contract
      if (shirt_number) {
        await connection.query(
          `UPDATE contracts SET shirt_number = ? 
           WHERE player_id = ? AND is_active = TRUE`,
          [shirt_number, playerId]
        );
      }

      return NextResponse.json({ success: true });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Update player error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to update player' },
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
    const {
      full_name,
      birth_date,
      nationality_id,
      primary_position_id,
      preferred_foot,
      height_cm,
      weight_kg,
      club_id,
      shirt_number,
      contract_start_date,
      contract_end_date
    } = data;

    // Validate required fields
    if (!full_name || !nationality_id || !primary_position_id || !preferred_foot || !height_cm || !weight_kg || !club_id || !shirt_number || !contract_end_date) {
      return NextResponse.json(
        { error: 'Missing required fields: full_name, nationality_id, primary_position_id, preferred_foot, height_cm, weight_kg, club_id, shirt_number, contract_end_date' },
        { status: 400 }
      );
    }

    // Validate contract end date is in the future
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const endDate = new Date(contract_end_date);
    
    if (endDate <= today) {
      return NextResponse.json(
        { error: 'Contract end date must be after today\'s date' },
        { status: 400 }
      );
    }

    const connection = await pool.getConnection();

    try {
      await connection.beginTransaction();

      // Generate canonical slug from full name
      const canonical_slug = full_name
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, '-')
        .replace(/^-|-$/g, '');

      // Insert player
      const [playerResult] = await connection.query(
        `INSERT INTO players (
          full_name, birth_date, nationality_id, primary_position_id, preferred_foot, height_cm, weight_kg, canonical_slug
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          full_name,
          birth_date || null,
          nationality_id,
          primary_position_id,
          preferred_foot,
          height_cm,
          weight_kg,
          canonical_slug
        ]
      );

      const playerId = (playerResult as any).insertId;

      // Create initial contract
      await connection.query(
        `INSERT INTO contracts (
          player_id, club_id, season_id, start_date, end_date, shirt_number, is_active
        ) VALUES (?, ?, ?, ?, ?, ?, TRUE)`,
        [
          playerId,
          club_id,
          1, // default season_id
          contract_start_date || new Date().toISOString().split('T')[0],
          contract_end_date,
          shirt_number
        ]
      );

      await connection.commit();

      return NextResponse.json({
        success: true,
        playerId
      });
    } catch (error) {
      await connection.rollback();
      throw error;
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Add player error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to add player' },
      { status: 500 }
    );
  }
}
