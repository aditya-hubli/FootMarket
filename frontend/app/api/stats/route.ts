import { NextResponse } from 'next/server';
import pool from '@/lib/db';

export async function GET() {
  try {
    const connection = await pool.getConnection();
    
    try {
      // Get counts efficiently with COUNT queries
      const [playersResult] = await connection.query(
        'SELECT COUNT(*) as count FROM players'
      );
      
      const [clubsResult] = await connection.query(
        'SELECT COUNT(*) as count FROM clubs'
      );
      
      const [transfersResult] = await connection.query(
        'SELECT COUNT(*) as count FROM transfers'
      );
      
      const [competitionsResult] = await connection.query(
        'SELECT COUNT(*) as count FROM competitions'
      );
      
      const players = playersResult as any[];
      const clubs = clubsResult as any[];
      const transfers = transfersResult as any[];
      const competitions = competitionsResult as any[];
      
      return NextResponse.json({
        playersCount: players[0]?.count || 0,
        clubsCount: clubs[0]?.count || 0,
        transfersCount: transfers[0]?.count || 0,
        competitionsCount: competitions[0]?.count || 0
      });
    } finally {
      connection.release();
    }
  } catch (error) {
    console.error('Stats fetch error:', error);
    return NextResponse.json(
      { playersCount: 0, clubsCount: 0, transfersCount: 0, competitionsCount: 0 },
      { status: 500 }
    );
  }
}
