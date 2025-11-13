import { NextResponse } from 'next/server';
import { query } from '@/lib/db';

export async function GET(
  request: Request,
  { params }: { params: Promise<{ slug: string }> }
) {
  try {
    const { slug } = await params;
    
    console.log('Looking up player with slug:', slug);
    
    // Get player details using view
    let players;
    if (!isNaN(Number(slug))) {
      players = await query(
        'SELECT * FROM vw_player_profiles WHERE id = ? LIMIT 1',
        [slug]
      );
    } else {
      players = await query(
        'SELECT * FROM vw_player_profiles WHERE canonical_slug = ? LIMIT 1',
        [slug]
      );
      
      // If not found by slug, try name search
      if (players.length === 0) {
        const nameGuess = slug.split('-').map(word => 
          word.charAt(0).toUpperCase() + word.slice(1)
        ).join(' ');
        
        players = await query(
          'SELECT * FROM vw_player_profiles WHERE full_name LIKE ? LIMIT 1',
          [`%${nameGuess}%`]
        );
      }
    }

    if (players.length === 0) {
      return NextResponse.json({ error: 'Player not found' }, { status: 404 });
    }

    const player = players[0];

    // Get transfer history with clubs and seasons
    const transfers = await query(
      `SELECT 
        t.id,
        t.transfer_date,
        t.fee_amount,
        t.fee_type,
        fc.name as from_club_name,
        fc.canonical_slug as from_club_slug,
        tc.name as to_club_name,
        tc.canonical_slug as to_club_slug,
        s.name as season_name
      FROM transfers t
      LEFT JOIN clubs fc ON t.from_club_id = fc.id
      JOIN clubs tc ON t.to_club_id = tc.id
      JOIN seasons s ON t.season_id = s.id
      WHERE t.player_id = ?
      ORDER BY t.transfer_date DESC`,
      [player.id]
    );

    // Get player statistics with competition and season info
    const statistics = await query(
      `SELECT 
        ps.id,
        ps.season_id,
        ps.competition_id,
        ps.appearances,
        ps.goals,
        ps.assists,
        ps.yellow_cards,
        ps.red_cards,
        ps.minutes_played,
        ps.saves,
        ps.clean_sheets,
        ps.goals_conceded,
        ps.penalties_saved,
        ps.dribbles_successful,
        ps.dribbles,
        ps.chances_created,
        ps.tackles_won,
        ps.tackles,
        ps.duels_won,
        ps.aerials_won,
        ps.interceptions,
        ps.clearances,
        ps.passes_completed,
        ps.passes_total,
        ps.key_passes,
        cl.name as club_name,
        c.name as competition_name,
        s.name as season_name
      FROM player_statistics ps
      JOIN clubs cl ON ps.club_id = cl.id
      JOIN competitions c ON ps.competition_id = c.id
      JOIN seasons s ON ps.season_id = s.id
      WHERE ps.player_id = ?
      ORDER BY s.start_date DESC`,
      [player.id]
    );

    // Get market value history (optional - table may not exist)
    let marketValues = [];
    try {
      marketValues = await query(
        `SELECT id, market_value, as_of_date
         FROM player_market_values
         WHERE player_id = ?
         ORDER BY as_of_date DESC
         LIMIT 10`,
        [player.id]
      );
    } catch (error: any) {
      if (error.code !== 'ER_NO_SUCH_TABLE') {
        throw error;
      }
      // Table doesn't exist, return empty array
    }

    return NextResponse.json({
      player,
      transfers,
      statistics,
      marketValues,
    });
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch player' }, { status: 500 });
  }
}
