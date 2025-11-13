import { NextResponse } from 'next/server';
import { query } from '@/lib/db';
import { Player } from '@/lib/types';

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const limit = searchParams.get('limit') || '20';
    const search = searchParams.get('search') || '';
    const admin = searchParams.get('admin') === 'true';

    let sql = 'SELECT * FROM vw_player_profiles';
    
    const params: any[] = [];

    if (search) {
      sql += ' WHERE full_name LIKE ?';
      params.push(`%${search}%`);
    }
    
    sql += ' ORDER BY id DESC LIMIT ' + parseInt(limit);

    const players = await query<Player>(sql, params.length > 0 ? params : undefined);
    
    return NextResponse.json(players);
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch players' }, { status: 500 });
  }
}