import { NextResponse } from 'next/server';
import { query } from '@/lib/db';

export async function GET(
  request: Request,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    const { id } = await params;
    
    // Get competition details
    const competitions = await query(
      `SELECT comp.*, c.name as country_name
       FROM competitions comp
       LEFT JOIN countries c ON comp.country_id = c.id
       WHERE comp.id = ? LIMIT 1`,
      [id]
    );

    if (competitions.length === 0) {
      return NextResponse.json({ error: 'Competition not found' }, { status: 404 });
    }

    const competition = competitions[0];

    // Get all clubs participating in this competition (current season)
    const clubs = await query(
      `SELECT 
        cc.club_id,
        cl.name as club_name,
        cl.canonical_slug as club_slug,
        cl.founded_year,
        co.name as country_name,
        (SELECT COUNT(*) FROM contracts WHERE club_id = cl.id AND is_active = TRUE) as squad_size,
        cc.joined_date
       FROM club_competitions cc
       JOIN clubs cl ON cc.club_id = cl.id
       LEFT JOIN countries co ON cl.country_id = co.id
       WHERE cc.competition_id = ? AND cc.season_id = 2
       ORDER BY cl.name`,
      [id]
    );

    // Get top scorers in this competition (current season)
    const topScorers = await query(
      `SELECT 
        ps.player_id,
        p.full_name as player_name,
        p.canonical_slug as player_slug,
        ps.club_id,
        cl.name as club_name,
        SUM(ps.goals) as total_goals,
        SUM(ps.appearances) as total_appearances
       FROM player_statistics ps
       JOIN players p ON ps.player_id = p.id
       JOIN clubs cl ON ps.club_id = cl.id
       WHERE ps.competition_id = ? AND ps.season_id = 2
       GROUP BY ps.player_id, p.full_name, p.canonical_slug, ps.club_id, cl.name
       HAVING total_goals > 0
       ORDER BY total_goals DESC, total_appearances ASC
       LIMIT 10`,
      [id]
    );

    return NextResponse.json({
      competition,
      clubs,
      topScorers,
    });
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch competition' }, { status: 500 });
  }
}
