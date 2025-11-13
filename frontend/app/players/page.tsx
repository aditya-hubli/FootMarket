'use client';

import { useState, useEffect } from 'react';
import Link from 'next/link';
import { Search, Filter } from 'lucide-react';

export default function PlayersPage() {
  const [players, setPlayers] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');

  useEffect(() => {
    fetchPlayers();
  }, []);

  const fetchPlayers = async (search = '') => {
    setLoading(true);
    try {
      const url = search 
        ? `/api/players?search=${encodeURIComponent(search)}&limit=50`
        : '/api/players?limit=50';
      const res = await fetch(url);
      const data = await res.json();
      setPlayers(data);
    } catch (error) {
      console.error('Error fetching players:', error);
    }
    setLoading(false);
  };

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    fetchPlayers(searchQuery);
  };

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Header */}
      <div className="mb-8">
        <h1 className="text-4xl font-bold text-gray-900 mb-2">Players</h1>
        <p className="text-gray-600 text-lg">Browse all players in the database</p>
      </div>

      {/* Search Bar */}
      <div className="bg-white rounded-lg shadow-md p-6 mb-8 border border-gray-200">
        <form onSubmit={handleSearch} className="flex gap-4">
          <div className="flex-1 relative">
            <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-500 w-5 h-5" />
            <input
              type="text"
              placeholder="Search by player name..."
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              className="w-full pl-10 pr-4 py-3 border-2 border-gray-200 rounded-lg focus:border-blue-500 focus:outline-none text-gray-900"
            />
          </div>
          <button
            type="submit"
            className="bg-blue-600 hover:bg-blue-700 text-white px-8 py-3 rounded-lg font-semibold transition shadow-md"
          >
            Search
          </button>
          <button
            type="button"
            onClick={() => {
              setSearchQuery('');
              fetchPlayers('');
            }}
            className="bg-gray-200 hover:bg-gray-300 text-gray-800 px-6 py-3 rounded-lg font-semibold transition"
          >
            Clear
          </button>
        </form>
      </div>

      {/* Results Count */}
      <div className="mb-6">
        <p className="text-gray-700 font-semibold">
          {loading ? 'Loading...' : `${players.length} players found`}
        </p>
      </div>

      {/* Players Grid */}
      {loading ? (
        <div className="text-center py-12">
          <div className="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
          <p className="mt-4 text-gray-600 font-medium">Loading players...</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
          {players.map((player) => (
            <Link
              key={player.id}
              href={`/players/${player.canonical_slug}`}
              className="bg-white rounded-lg shadow-md hover:shadow-xl transition-all p-6 border-2 border-gray-100 hover:border-blue-500"
            >
              <div className="flex items-center justify-between mb-4">
                <div className="w-14 h-14 bg-blue-100 rounded-full flex items-center justify-center text-2xl">
                  ⚽
                </div>
              </div>

              <h3 className="font-bold text-lg text-gray-900 mb-1">{player.full_name}</h3>
              <p className="text-sm text-gray-700 font-medium mb-3">
                {player.age ? `${player.age} years` : 'Age unknown'}
              </p>

              <div className="space-y-2 text-sm border-t border-gray-200 pt-3">
                <div className="flex justify-between">
                  <span className="text-gray-600 font-medium">Position:</span>
                  <span className="font-semibold text-gray-900">{player.primary_position}</span>
                </div>
                <div className="flex justify-between">
                  <span className="text-gray-600 font-medium">Club:</span>
                  <span className="font-semibold text-gray-900 truncate ml-2">
                    {player.current_club || 'Free Agent'}
                  </span>
                </div>
                <div className="flex justify-between">
                  <span className="text-gray-600 font-medium">Nation:</span>
                  <span className="font-semibold text-gray-900">{player.primary_nationality}</span>
                </div>
              </div>
            </Link>
          ))}
        </div>
      )}

      {!loading && players.length === 0 && (
        <div className="text-center py-12 bg-white rounded-lg shadow-md border border-gray-200">
          <p className="text-gray-600 text-lg font-medium">No players found</p>
          <p className="text-gray-500 mt-2">Try adjusting your search criteria</p>
        </div>
      )}
    </div>
  );
}
