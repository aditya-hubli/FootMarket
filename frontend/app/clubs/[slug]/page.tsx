import Link from 'next/link';
import { ArrowLeft, MapPin, Calendar, Users, TrendingUp } from 'lucide-react';
import { notFound } from 'next/navigation';

async function getClub(slug: string) {
  try {
    const res = await fetch(`${process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000'}/api/clubs/${slug}`, {
      cache: 'no-store'
    });
    if (!res.ok) return null;
    return await res.json();
  } catch {
    return null;
  }
}

export default async function ClubDetailPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const data = await getClub(slug);

  if (!data) {
    notFound();
  }

  const { club, squad, transfers } = data;

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Back Button */}
      <Link 
        href="/clubs"
        className="inline-flex items-center gap-2 text-blue-600 hover:text-blue-700 font-semibold mb-6"
      >
        <ArrowLeft className="w-4 h-4" />
        Back to Clubs
      </Link>

      {/* Club Header */}
      <div className="bg-gradient-to-r from-[#1e40af] to-blue-700 text-white rounded-lg shadow-xl p-8 mb-8">
        <div className="flex flex-col md:flex-row items-start md:items-center gap-6">
          <div className="w-24 h-24 bg-white rounded-full flex items-center justify-center text-5xl shadow-lg">
            🏆
          </div>
          <div className="flex-1">
            <h1 className="text-4xl font-bold mb-2">{club.name}</h1>
            {club.short_name && club.short_name !== club.name && (
              <p className="text-xl text-blue-100 mb-3">{club.short_name}</p>
            )}
            <div className="flex flex-wrap gap-4 text-sm">
              <div className="flex items-center gap-2">
                <Calendar className="w-4 h-4" />
                <span>Founded: {club.founded_year}</span>
              </div>
              <div className="flex items-center gap-2">
                <MapPin className="w-4 h-4" />
                <span>{club.country_name}</span>
              </div>
              <div className="flex items-center gap-2">
                <Users className="w-4 h-4" />
                <span>{squad?.length || 0} players in squad</span>
              </div>
            </div>
          </div>
          <div className={`px-4 py-2 rounded-lg font-bold ${club.is_active ? 'bg-green-500' : 'bg-gray-500'}`}>
            {club.is_active ? 'Active' : 'Inactive'}
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Main Content */}
        <div className="lg:col-span-2 space-y-8">
          {/* Current Squad */}
          {squad && squad.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-2xl font-bold text-gray-900 mb-6 flex items-center gap-2">
                <Users className="w-6 h-6 text-blue-600" />
                Current Squad ({squad.length} players)
              </h2>
              <div className="overflow-x-auto">
                <table className="w-full">
                  <thead className="bg-gray-100 border-b-2 border-gray-200">
                    <tr>
                      <th className="px-4 py-3 text-left text-xs font-bold text-gray-700 uppercase">#</th>
                      <th className="px-4 py-3 text-left text-xs font-bold text-gray-700 uppercase">Player</th>
                      <th className="px-4 py-3 text-left text-xs font-bold text-gray-700 uppercase">Position</th>
                      <th className="px-4 py-3 text-right text-xs font-bold text-gray-700 uppercase">Age</th>
                      <th className="px-4 py-3 text-right text-xs font-bold text-gray-700 uppercase">Value</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-gray-200">
                    {squad.map((player: any, index: number) => (
                      <tr key={player.id} className="hover:bg-blue-50 transition">
                        <td className="px-4 py-3 text-sm text-gray-600 font-medium">{player.shirt_number || '-'}</td>
                        <td className="px-4 py-3">
                          <Link 
                            href={`/players/${player.canonical_slug}`}
                            className="text-sm font-semibold text-blue-600 hover:text-blue-800"
                          >
                            {player.full_name}
                          </Link>
                        </td>
                        <td className="px-4 py-3 text-sm text-gray-700 font-medium">{player.primary_position}</td>
                        <td className="px-4 py-3 text-sm text-gray-700 text-right">{player.age}</td>
                        <td className="px-4 py-3 text-sm text-right text-gray-400">—</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          )}

          {/* Recent Transfers */}
          {transfers && transfers.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-2xl font-bold text-gray-900 mb-6 flex items-center gap-2">
                <TrendingUp className="w-6 h-6 text-blue-600" />
                Recent Transfers
              </h2>
              <div className="space-y-4">
                {transfers.map((transfer: any) => (
                  <div key={transfer.id} className="border-l-4 border-blue-600 pl-4 py-2">
                    <div className="flex justify-between items-start">
                      <div>
                        <Link 
                          href={`/players/${transfer.player_id}`}
                          className="font-bold text-blue-600 hover:text-blue-800"
                        >
                          {transfer.player_name}
                        </Link>
                        <p className="text-sm text-gray-600">
                          From: {transfer.from_club_name || 'Free Transfer'}
                        </p>
                        <p className="text-sm text-gray-600">{transfer.season_name}</p>
                      </div>
                      <div className="text-right">
                        <p className="font-bold text-blue-600">
                          {transfer.fee_amount 
                            ? `€${(transfer.fee_amount / 1000000).toFixed(1)}M`
                            : 'Free'}
                        </p>
                        <p className="text-xs text-gray-600">
                          {new Date(transfer.transfer_date).toLocaleDateString()}
                        </p>
                      </div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>

        {/* Sidebar */}
        <div className="space-y-8">
          {/* Club Info */}
          <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
            <h3 className="font-bold text-gray-900 mb-4 text-xl">Club Details</h3>
            <div className="space-y-3 text-sm">
              <div>
                <label className="text-gray-600 font-semibold">Full Name</label>
                <p className="text-gray-900 font-bold">{club.official_name || club.name}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Short Name</label>
                <p className="text-gray-900 font-bold">{club.short_name}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Founded</label>
                <p className="text-gray-900 font-bold">{club.founded_year}</p>
              </div>
              <div>
                <label className="text-gray-600 font-semibold">Country</label>
                <p className="text-gray-900 font-bold">{club.country_name}</p>
              </div>
            </div>
          </div>

          {/* Quick Stats */}
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-lg shadow-md p-6 border-2 border-blue-200">
            <h3 className="font-bold text-gray-900 mb-4">Quick Facts</h3>
            <div className="space-y-3 text-sm">
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Squad Size:</span>
                <span className="font-bold text-gray-900">{squad?.length || 0} players</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Status:</span>
                <span className={`font-bold ${club.is_active ? 'text-green-600' : 'text-gray-600'}`}>
                  {club.is_active ? 'Active' : 'Inactive'}
                </span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Profile Created:</span>
                <span className="font-bold text-gray-900">
                  {new Date(club.created_at).toLocaleDateString()}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
