'use client';

import { useState, useEffect } from 'react';
import { Search } from 'lucide-react';
import Link from 'next/link';

export default function ClubsPage() {
  const [clubs, setClubs] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchClubs();
  }, []);

  const fetchClubs = async () => {
    setLoading(true);
    try {
      const res = await fetch('/api/clubs?limit=100');
      const data = await res.json();
      setClubs(data);
    } catch (error) {
      console.error('Error fetching clubs:', error);
    }
    setLoading(false);
  };

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Header */}
      <div className="mb-8">
        <h1 className="text-4xl font-bold text-gray-900 mb-2">Football Clubs</h1>
        <p className="text-gray-600 text-lg">Browse all clubs in the database</p>
      </div>

      {/* Results Count */}
      <div className="mb-6">
        <p className="text-gray-700 font-semibold">
          {loading ? 'Loading...' : `${clubs.length} clubs found`}
        </p>
      </div>

      {/* Clubs Grid */}
      {loading ? (
        <div className="text-center py-12">
          <div className="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
          <p className="mt-4 text-gray-600 font-medium">Loading clubs...</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-6">
          {clubs.map((club) => (
            <Link
              key={club.id}
              href={`/clubs/${club.canonical_slug}`}
              className="bg-white rounded-lg shadow-md hover:shadow-xl transition-all p-6 text-center border-2 border-gray-100 hover:border-blue-300 cursor-pointer"
            >
              <div className="w-20 h-20 bg-blue-100 rounded-full mx-auto mb-4 flex items-center justify-center text-4xl">
                🏆
              </div>
              <h3 className="font-bold text-gray-900 mb-2 text-lg">{club.short_name || club.name}</h3>
              {club.short_name && club.short_name !== club.name && (
                <p className="text-sm text-gray-600 mb-2">{club.name}</p>
              )}
              <div className="text-xs text-gray-500 space-y-1 pt-3 border-t border-gray-200">
                <p className="font-semibold">Est. {club.founded_year}</p>
                <p className={`inline-block px-2 py-1 rounded ${club.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-600'}`}>
                  {club.is_active ? 'Active' : 'Inactive'}
                </p>
              </div>
            </Link>
          ))}
        </div>
      )}

      {!loading && clubs.length === 0 && (
        <div className="text-center py-12 bg-white rounded-lg shadow-md border border-gray-200">
          <p className="text-gray-600 text-lg font-medium">No clubs found</p>
        </div>
      )}
    </div>
  );
}
