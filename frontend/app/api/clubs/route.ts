import { NextResponse } from 'next/server';
import { query } from '@/lib/db';
import { Club } from '@/lib/types';

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const limit = searchParams.get('limit') || '20';

    const clubs = await query<Club>(
      `SELECT * FROM vw_club_profiles ORDER BY name ASC LIMIT ${parseInt(limit)}`
    );
    
    return NextResponse.json(clubs);
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch clubs' }, { status: 500 });
  }
}
