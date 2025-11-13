import { NextResponse } from 'next/server';
import { query } from '@/lib/db';
import { Competition } from '@/lib/types';

export async function GET() {
  try {
    const competitions = await query<Competition>(
      `SELECT c.*, co.name as country_name 
       FROM competitions c
       LEFT JOIN countries co ON c.country_id = co.id
       ORDER BY c.type, c.tier, c.name`
    );
    
    return NextResponse.json(competitions);
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch competitions' }, { status: 500 });
  }
}
