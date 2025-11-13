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
    const transferId = searchParams.get('id');

    if (!transferId) {
      return NextResponse.json({ error: 'Transfer ID is required' }, { status: 400 });
    }

    const connection = await pool.getConnection();

    try {
      await connection.query('DELETE FROM transfers WHERE id = ?', [transferId]);

      return NextResponse.json({ success: true });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Delete transfer error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to delete transfer' },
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
      player_id,
      from_club_id,
      to_club_id,
      transfer_date,
      season_id,
      fee_amount,
      fee_type,
      shirt_number,
      contract_end_date
    } = data;

    // Validate required fields
    if (!player_id || !to_club_id || !transfer_date || !season_id) {
      return NextResponse.json(
        { error: 'Missing required fields: player_id, to_club_id, transfer_date, season_id' },
        { status: 400 }
      );
    }

    const connection = await pool.getConnection();

    try {
      // Use stored procedure to handle transfer relationally
      // This automatically:
      // 1. Deactivates old contracts
      // 2. Records the transfer
      // 3. Creates new contract at destination club
      await connection.query(
        `CALL sp_record_transfer(?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          player_id,
          from_club_id || null,
          to_club_id,
          season_id,
          transfer_date,
          fee_amount || null,
          fee_type || 'fixed',
          shirt_number || null,
          contract_end_date || null
        ]
      );

      // Get updated player info to return
      const [playerInfo] = await connection.query(
        `SELECT 
          p.id,
          p.full_name,
          c.name AS current_club,
          c.id AS current_club_id,
          co.shirt_number
        FROM players p
        LEFT JOIN contracts co ON p.id = co.player_id AND co.is_active = TRUE
        LEFT JOIN clubs c ON co.club_id = c.id
        WHERE p.id = ?`,
        [player_id]
      );

      return NextResponse.json({
        success: true,
        message: 'Transfer recorded successfully. Player contract updated automatically.',
        player: (playerInfo as any[])[0]
      });
    } finally {
      connection.release();
    }
  } catch (error: any) {
    console.error('Add transfer error:', error);
    return NextResponse.json(
      { error: error.message || 'Failed to record transfer' },
      { status: 500 }
    );
  }
}
