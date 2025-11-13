import Link from 'next/link';
import { ArrowLeft, Trophy, MapPin, Calendar, Users } from 'lucide-react';
import { notFound } from 'next/navigation';

async function getCompetition(id: string) {
  try {
    const res = await fetch(
      `${process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000'}/api/competitions/${id}`,
      { cache: 'no-store' }
    );
    if (!res.ok) return null;
    return await res.json();
  } catch {
    return null;
  }
}

export default async function CompetitionDetailPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const data = await getCompetition(id);

  if (!data) {
    notFound();
  }

  const { competition, clubs, topScorers } = data;

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Back Button */}
      <Link 
        href="/competitions"
        className="inline-flex items-center gap-2 text-blue-600 hover:text-blue-700 font-semibold mb-6"
      >
        <ArrowLeft className="w-4 h-4" />
        Back to Competitions
      </Link>

      {/* Competition Header */}
      <div className="bg-gradient-to-r from-[#1e40af] to-blue-700 text-white rounded-lg shadow-xl p-8 mb-8">
        <div className="flex flex-col md:flex-row items-start md:items-center gap-6">
          <div className="w-24 h-24 bg-white rounded-full flex items-center justify-center text-5xl shadow-lg">
            🏆
          </div>
          <div className="flex-1">
            <h1 className="text-4xl font-bold mb-2">{competition.name}</h1>
            {competition.short_name && competition.short_name !== competition.name && (
              <p className="text-xl text-blue-100 mb-3">{competition.short_name}</p>
            )}
            <div className="flex flex-wrap gap-4 text-sm">
              <div className="flex items-center gap-2">
                <Trophy className="w-4 h-4" />
                <span>Tier {competition.tier}</span>
              </div>
              <div className="flex items-center gap-2">
                <MapPin className="w-4 h-4" />
                <span>{competition.country_name || 'International'}</span>
              </div>
              <div className="flex items-center gap-2">
                <Users className="w-4 h-4" />
                <span>{clubs.length} participating clubs</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Main Content - Participating Clubs */}
        <div className="lg:col-span-2 space-y-8">
          <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
            <h2 className="text-2xl font-bold text-gray-900 mb-6 flex items-center gap-2">
              <Users className="w-6 h-6 text-blue-600" />
              Participating Clubs ({clubs.length})
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {clubs.map((club: any) => (
                <Link
                  key={club.club_id}
                  href={`/clubs/${club.club_slug}`}
                  className="flex items-center gap-4 p-4 border border-gray-200 rounded-lg hover:bg-blue-50 hover:border-blue-300 transition"
                >
                  <div className="w-12 h-12 bg-gradient-to-br from-blue-500 to-blue-700 rounded-full flex items-center justify-center text-white text-2xl shadow-md">
                    🏆
                  </div>
                  <div className="flex-1">
                    <h3 className="font-bold text-gray-900">{club.club_name}</h3>
                    <p className="text-sm text-gray-600">{club.country_name}</p>
                    {club.squad_size > 0 && (
                      <p className="text-xs text-gray-500 mt-1">
                        {club.squad_size} players
                      </p>
                    )}
                  </div>
                </Link>
              ))}
            </div>
          </div>

          {/* Top Scorers if available */}
          {topScorers && topScorers.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">
                Top Scorers
              </h2>
              <div className="space-y-3">
                {topScorers.map((player: any, index: number) => (
                  <div key={player.player_id} className="flex items-center gap-4 p-3 border-l-4 border-blue-600">
                    <div className="text-2xl font-bold text-blue-600 w-8">
                      {index + 1}
                    </div>
                    <div className="flex-1">
                      <Link 
                        href={`/players/${player.player_slug}`}
                        className="font-bold text-blue-600 hover:text-blue-800"
                      >
                        {player.player_name}
                      </Link>
                      <p className="text-sm text-gray-600">{player.club_name}</p>
                    </div>
                    <div className="text-right">
                      <p className="text-2xl font-bold text-gray-900">{player.total_goals}</p>
                      <p className="text-xs text-gray-600">goals</p>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>

        {/* Sidebar */}
        <div className="space-y-8">
          {/* Competition Info */}
          <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
            <h3 className="font-bold text-gray-900 mb-4 text-xl">Competition Details</h3>
            <div className="space-y-3 text-sm">
              <div>
                <label className="text-gray-600 font-semibold">Full Name</label>
                <p className="text-gray-900 font-bold">{competition.name}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Short Name</label>
                <p className="text-gray-900 font-bold">{competition.short_name}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Type</label>
                <p className="text-gray-900 font-bold capitalize">{competition.type}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Tier</label>
                <p className="text-gray-900 font-bold">{competition.tier}</p>
              </div>
              {competition.country_name && (
                <div>
                  <label className="text-gray-600 font-semibold">Country</label>
                  <p className="text-gray-900 font-bold">{competition.country_name}</p>
                </div>
              )}
            </div>
          </div>

          {/* Quick Stats */}
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-lg shadow-md p-6 border-2 border-blue-200">
            <h3 className="font-bold text-gray-900 mb-4">Quick Facts</h3>
            <div className="space-y-3 text-sm">
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Total Clubs:</span>
                <span className="font-bold text-gray-900">{clubs.length}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Total Players:</span>
                <span className="font-bold text-gray-900">
                  {clubs.reduce((sum: number, club: any) => sum + (club.squad_size || 0), 0)}
                </span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Type:</span>
                <span className="font-bold text-gray-900 capitalize">{competition.type}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
