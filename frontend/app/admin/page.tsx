'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { Users, Building2, TrendingUp, Trophy, ArrowRight } from 'lucide-react';

export default function AdminDashboard() {
  const [stats, setStats] = useState({
    players: 0,
    clubs: 0,
    transfers: 0,
    competitions: 0,
  });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchStats();
  }, []);

  const fetchStats = async () => {
    try {
      const [playersRes, clubsRes, transfersRes, competitionsRes] = await Promise.all([
        fetch('/api/players?limit=1000'),
        fetch('/api/clubs?limit=1000'),
        fetch('/api/transfers?limit=1000'),
        fetch('/api/competitions'),
      ]);

      const [players, clubs, transfers, competitions] = await Promise.all([
        playersRes.json(),
        clubsRes.json(),
        transfersRes.json(),
        competitionsRes.json(),
      ]);

      setStats({
        players: players.length,
        clubs: clubs.length,
        transfers: transfers.length,
        competitions: competitions.length,
      });
    } catch (error) {
      console.error('Failed to fetch stats:', error);
    } finally {
      setLoading(false);
    }
  };

  const cards = [
    {
      title: 'Players',
      count: stats.players,
      icon: Users,
      href: '/admin/players',
      color: 'bg-blue-600',
    },
    {
      title: 'Clubs',
      count: stats.clubs,
      icon: Building2,
      href: '/admin/clubs',
      color: 'bg-green-600',
    },
    {
      title: 'Transfers',
      count: stats.transfers,
      icon: TrendingUp,
      href: '/admin/transfers',
      color: 'bg-orange-600',
    },
    {
      title: 'Competitions',
      count: stats.competitions,
      icon: Trophy,
      href: '/admin/competitions',
      color: 'bg-purple-600',
    },
  ];

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-white mb-2">Admin Dashboard</h1>
        <p className="text-gray-400">Manage all FootMarket content from here</p>
      </div>

      {loading ? (
        <div className="text-white text-center py-12">Loading statistics...</div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
          {cards.map((card) => (
            <Link
              key={card.href}
              href={card.href}
              className="bg-[#1e293b] rounded-lg p-6 hover:shadow-xl transition-all hover:scale-105"
            >
              <div className="flex items-center justify-between mb-4">
                <div className={`${card.color} p-3 rounded-lg`}>
                  <card.icon className="w-6 h-6 text-white" />
                </div>
                <ArrowRight className="w-5 h-5 text-gray-400" />
              </div>
              <h3 className="text-gray-400 text-sm mb-1">{card.title}</h3>
              <p className="text-3xl font-bold text-white">{card.count}</p>
            </Link>
          ))}
        </div>
      )}

      {/* Quick Actions */}
      <div className="bg-[#1e293b] rounded-lg p-6">
        <h2 className="text-xl font-bold text-white mb-4">Quick Actions</h2>
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
          <Link
            href="/admin/players"
            className="bg-blue-600 hover:bg-blue-700 text-white px-4 py-3 rounded-lg text-center font-medium transition"
          >
            Add New Player
          </Link>
          <Link
            href="/admin/clubs"
            className="bg-green-600 hover:bg-green-700 text-white px-4 py-3 rounded-lg text-center font-medium transition"
          >
            Add New Club
          </Link>
          <Link
            href="/admin/transfers"
            className="bg-orange-600 hover:bg-orange-700 text-white px-4 py-3 rounded-lg text-center font-medium transition"
          >
            Record Transfer
          </Link>
          <Link
            href="/admin/competitions"
            className="bg-purple-600 hover:bg-purple-700 text-white px-4 py-3 rounded-lg text-center font-medium transition"
          >
            Add Competition
          </Link>
        </div>
      </div>

      {/* Info Section */}
      <div className="mt-8 bg-blue-600/10 border border-blue-600 rounded-lg p-6">
        <h3 className="text-blue-400 font-semibold mb-2">Welcome to Admin Panel</h3>
        <p className="text-gray-300 text-sm">
          From this dashboard, you have full control to create, update, and delete all content on FootMarket. 
          Click on any card above to start managing content, or use the quick actions for common tasks.
        </p>
      </div>
    </div>
  );
}
