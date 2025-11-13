import { NextResponse } from 'next/server';
import { query } from '@/lib/db';
import { Transfer } from '@/lib/types';

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const limit = searchParams.get('limit') || '50';

    const transfers = await query<Transfer>(
      `SELECT * FROM vw_transfer_activity ORDER BY transfer_date DESC LIMIT ${parseInt(limit)}`
    );
    
    return NextResponse.json(transfers);
  } catch (error) {
    console.error('API Error:', error);
    return NextResponse.json({ error: 'Failed to fetch transfers' }, { status: 500 });
  }
}
