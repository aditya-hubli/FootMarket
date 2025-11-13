'use client';

import { useState, useEffect } from 'react';
import Link from 'next/link';
import { TrendingUp, Users, Building2, ArrowRight } from 'lucide-react';

export default function Home() {
  const [topPlayers, setTopPlayers] = useState<any[]>([]);
  const [latestTransfers, setLatestTransfers] = useState<any[]>([]);
  const [topClubs, setTopClubs] = useState<any[]>([]);
  const [stats, setStats] = useState({ playersCount: 0, clubsCount: 0, transfersCount: 0 });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchData() {
      try {
        const [playersRes, transfersRes, clubsRes, statsRes] = await Promise.all([
          fetch('/api/players?limit=6'),
          fetch('/api/transfers?limit=10'),
          fetch('/api/clubs?limit=8'),
          fetch('/api/stats')
        ]);

        const [players, transfers, clubs, statistics] = await Promise.all([
          playersRes.ok ? playersRes.json() : [],
          transfersRes.ok ? transfersRes.json() : [],
          clubsRes.ok ? clubsRes.json() : [],
          statsRes.ok ? statsRes.json() : { playersCount: 0, clubsCount: 0, transfersCount: 0 }
        ]);

        console.log('Fetched data:', { 
          playersCount: players.length, 
          transfersCount: transfers.length, 
          clubsCount: clubs.length,
          stats: statistics 
        });

        setTopPlayers(players);
        setLatestTransfers(transfers);
        setTopClubs(clubs);
        setStats(statistics);
      } catch (error) {
        console.error('Error fetching homepage data:', error);
      } finally {
        setLoading(false);
      }
    }

    fetchData();
  }, []);

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Hero Section */}
      <section className="bg-gradient-to-r from-[#1e40af] to-blue-700 text-white rounded-lg p-8 md:p-12 mb-12 shadow-xl">
        <h1 className="text-4xl md:text-5xl font-bold mb-4">
          Welcome to FootMarket
        </h1>
        <p className="text-lg md:text-xl text-blue-50 mb-6 max-w-2xl">
          Explore comprehensive football player data, transfer history, market values, and club information all in one place.
        </p>
        <div className="flex flex-wrap gap-4">
          <Link 
            href="/players"
            className="bg-white text-blue-700 px-6 py-3 rounded-lg font-semibold hover:bg-blue-50 transition inline-flex items-center gap-2 shadow-md"
          >
            Browse Players <ArrowRight className="w-5 h-5" />
          </Link>
          <Link 
            href="/transfers"
            className="bg-blue-900 text-white px-6 py-3 rounded-lg font-semibold hover:bg-blue-950 transition inline-flex items-center gap-2 shadow-md"
          >
            View Transfers <ArrowRight className="w-5 h-5" />
          </Link>
        </div>
      </section>

      {/* Stats Overview */}
      <section className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-12">
        <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-blue-600">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-gray-700 text-sm font-semibold">Total Players</p>
              <p className="text-3xl font-bold text-gray-900">
                {loading ? '...' : stats.playersCount}
              </p>
            </div>
            <Users className="w-12 h-12 text-blue-600 opacity-60" />
          </div>
        </div>
        
        <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-indigo-600">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-gray-700 text-sm font-semibold">Football Clubs</p>
              <p className="text-3xl font-bold text-gray-900">
                {loading ? '...' : stats.clubsCount}
              </p>
            </div>
            <Building2 className="w-12 h-12 text-indigo-600 opacity-60" />
          </div>
        </div>
        
        <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-cyan-600">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-gray-700 text-sm font-semibold">Transfers Tracked</p>
              <p className="text-3xl font-bold text-gray-900">
                {loading ? '...' : stats.transfersCount}
              </p>
            </div>
            <TrendingUp className="w-12 h-12 text-cyan-600 opacity-60" />
          </div>
        </div>
      </section>

      {/* Top Players */}
      <section className="mb-12">
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-2xl font-semibold text-gray-700">Top Players by Market Value</h2>
          <Link href="/players" className="text-blue-600 hover:text-blue-700 font-semibold inline-flex items-center gap-1">
            View All <ArrowRight className="w-4 h-4" />
          </Link>
        </div>
        
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {loading ? (
            <div className="col-span-full text-center py-8 text-gray-500">
              Loading players...
            </div>
          ) : topPlayers.length === 0 ? (
            <div className="col-span-full text-center py-8 text-gray-500">
              No players found
            </div>
          ) : (
            topPlayers.map((player: any) => (
            <Link 
              key={player.id}
              href={`/players/${player.canonical_slug}`}
              className="bg-white rounded-lg shadow-md hover:shadow-xl transition-all p-6 border-2 border-gray-100 hover:border-blue-500"
            >
              <div className="flex items-start justify-between mb-4">
                <div className="flex-1">
                  <h3 className="font-bold text-lg text-gray-900 mb-1">{player.full_name}</h3>
                  <p className="text-sm text-gray-700 font-medium">{player.primary_position} • {player.age} years</p>
                </div>
                <div className="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center text-2xl">
                  ⚽
                </div>
              </div>
              
              <div className="space-y-2 text-sm">
                <div className="flex justify-between">
                  <span className="text-gray-600 font-medium">Club:</span>
                  <span className="font-semibold text-gray-900">{player.current_club || 'Free Agent'}</span>
                </div>
                <div className="flex justify-between">
                  <span className="text-gray-600 font-medium">Nationality:</span>
                  <span className="font-semibold text-gray-900">{player.primary_nationality}</span>
                </div>
                {player.latest_market_value && (
                  <div className="flex justify-between pt-2 border-t border-gray-200">
                    <span className="text-gray-600 font-medium">Market Value:</span>
                    <span className="font-bold text-blue-600">
                      €{(player.latest_market_value / 1000000).toFixed(1)}M
                    </span>
                  </div>
                )}
                </div>
              </Link>
            ))
          )}
        </div>
      </section>      {/* Latest Transfers */}
      <section className="mb-12">
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-2xl font-semibold text-gray-700">Latest Transfers</h2>
          <Link href="/transfers" className="text-blue-600 hover:text-blue-700 font-semibold inline-flex items-center gap-1">
            View All <ArrowRight className="w-4 h-4" />
          </Link>
        </div>
        
        <div className="bg-white rounded-lg shadow-md overflow-hidden border border-gray-200">
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-gray-100 border-b-2 border-gray-200">
                <tr>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-700 uppercase tracking-wider">Player</th>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-700 uppercase tracking-wider">From</th>
                  <th className="px-6 py-3 text-center text-xs font-bold text-gray-700 uppercase tracking-wider">To</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-700 uppercase tracking-wider">Fee</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-700 uppercase tracking-wider">Date</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-200">
                {loading ? (
                  <tr>
                    <td colSpan={5} className="px-6 py-8 text-center text-gray-500">
                      Loading transfers...
                    </td>
                  </tr>
                ) : latestTransfers.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="px-6 py-8 text-center text-gray-500">
                      No transfers found
                    </td>
                  </tr>
                ) : (
                  latestTransfers.map((transfer: any) => (
                  <tr key={transfer.id} className="hover:bg-blue-50 transition">
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm font-semibold text-gray-900">{transfer.player_name}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm text-gray-700">{transfer.from_club_name || '—'}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                      <div className="text-sm text-gray-700">{transfer.to_club_name}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <div className="text-sm font-bold text-blue-600">
                        {transfer.fee_amount ? `€${(transfer.fee_amount / 1000000).toFixed(1)}M` : 'Free'}
                      </div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <div className="text-sm text-gray-700 font-medium">
                        {new Date(transfer.transfer_date).toLocaleDateString()}
                      </div>
                    </td>
                  </tr>
                ))
              )}
              </tbody>
            </table>
          </div>
        </div>
      </section>

      {/* Top Clubs */}
      <section>
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-2xl font-semibold text-gray-700">Featured Clubs</h2>
          <Link href="/clubs" className="text-blue-600 hover:text-blue-700 font-semibold inline-flex items-center gap-1">
            View All <ArrowRight className="w-4 h-4" />
          </Link>
        </div>
        
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          {loading ? (
            <div className="col-span-full text-center py-8 text-gray-500">
              Loading clubs...
            </div>
          ) : topClubs.length === 0 ? (
            <div className="col-span-full text-center py-8 text-gray-500">
              No clubs found
            </div>
          ) : (
            topClubs.map((club: any) => (
            <div
              key={club.id}
              className="bg-white rounded-lg shadow-md p-6 text-center border-2 border-gray-100"
            >
              <div className="w-16 h-16 bg-blue-100 rounded-full mx-auto mb-3 flex items-center justify-center text-3xl">
                🏆
              </div>
              <h3 className="font-bold text-gray-900 mb-1">{club.short_name || club.name}</h3>
              <p className="text-xs text-gray-600 font-medium">Est. {club.founded_year}</p>
            </div>
          ))
        )}
        </div>
      </section>
    </div>
  );
}
