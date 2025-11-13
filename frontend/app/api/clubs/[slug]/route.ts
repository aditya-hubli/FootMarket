import { NextResponse } from 'next/server';
import { query } from '@/lib/db';

export async function GET(
  request: Request,
  { params }: { params: Promise<{ slug: string }> }
) {
  try {
    const { slug } = await params;
    
    // Get club details
    const clubs = await query(
      `SELECT c.*, co.name as country_name
      FROM clubs c
      LEFT JOIN countries co ON c.country_id = co.id
      WHERE c.canonical_slug = ? LIMIT 1`,
      [slug]
    );

    if (clubs.length === 0) {
      return NextResponse.json({ error: 'Club not found' }, { status: 404 });
    }

    const club = clubs[0];

    // Get current squad (all players with active contracts at this club)
    const squad = await query(
      `SELECT p.* 
       FROM vw_player_profiles p
       WHERE p.current_club_id = ?
       ORDER BY 
         CASE p.position_category
           WHEN 'Goalkeeper' THEN 1
           WHEN 'Defender' THEN 2
           WHEN 'Midfielder' THEN 3
           WHEN 'Attacker' THEN 4
           ELSE 5
         END,
         p.full_name`,
      [club.id]
    );

    // Get club transfers (incoming)
    const transfers = await query(
      `SELECT t.*, 
        p.full_name as player_name,
        fc.name as from_club_name,
        s.name as season_name
      FROM transfers t
      JOIN players p ON t.player_id = p.id
      LEFT JOIN clubs fc ON t.from_club_id = fc.id
      JOIN seasons s ON t.season_id = s.id
      WHERE t.to_club_id = ?
      ORDER BY t.transfer_date DESC
      LIMIT 20`,
      [club.id]
    );

    return NextResponse.json({
      club,
      squad,
      transfers,
    });
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch club' }, { status: 500 });
  }
}
