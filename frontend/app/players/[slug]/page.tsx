import Link from 'next/link';
import { ArrowLeft, Calendar, MapPin, Ruler, Weight, TrendingUp } from 'lucide-react';
import { notFound } from 'next/navigation';

async function getPlayer(slug: string) {
  try {
    const res = await fetch(`${process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000'}/api/players/${slug}`, {
      cache: 'no-store'
    });
    if (!res.ok) return null;
    return await res.json();
  } catch {
    return null;
  }
}

export default async function PlayerDetailPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const data = await getPlayer(slug);

  if (!data) {
    notFound();
  }

  const { player, marketValues, transfers, statistics } = data;

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Back Button */}
      <Link 
        href="/players"
        className="inline-flex items-center gap-2 text-blue-600 hover:text-blue-700 font-semibold mb-6"
      >
        <ArrowLeft className="w-4 h-4" />
        Back to Players
      </Link>

      {/* Player Header */}
      <div className="bg-gradient-to-r from-[#1e40af] to-blue-700 text-white rounded-lg shadow-xl p-8 mb-8">
        <div className="flex flex-col md:flex-row items-start md:items-center gap-6">
          <div className="w-24 h-24 bg-white rounded-full flex items-center justify-center text-5xl shadow-lg">
            ⚽
          </div>
          <div className="flex-1">
            <h1 className="text-4xl font-bold mb-2">{player.full_name}</h1>
            {player.known_as !== player.full_name && (
              <p className="text-xl text-blue-100 mb-3">&quot;{player.known_as}&quot;</p>
            )}
            <div className="flex flex-wrap gap-4 text-sm">
              <div className="flex items-center gap-2">
                <Calendar className="w-4 h-4" />
                <span>{player.age} years old</span>
              </div>
              <div className="flex items-center gap-2">
                <MapPin className="w-4 h-4" />
                <span>{player.birth_place}, {player.primary_nationality}</span>
              </div>
            </div>
          </div>
          {player.latest_market_value && (
            <div className="bg-white text-gray-900 rounded-lg p-6 shadow-lg">
              <div className="text-sm text-gray-600 font-semibold mb-1">Current Market Value</div>
              <div className="text-3xl font-bold text-blue-600">
                €{(player.latest_market_value / 1000000).toFixed(1)}M
              </div>
              <div className="text-xs text-gray-500 mt-1">
                as of {new Date(player.market_value_date).toLocaleDateString()}
              </div>
            </div>
          )}
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Main Content */}
        <div className="lg:col-span-2 space-y-8">
          {/* Player Info */}
          <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
            <h2 className="text-2xl font-bold text-gray-900 mb-6">Player Information</h2>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label className="text-sm text-gray-600 font-semibold">Position</label>
                <p className="text-lg font-bold text-gray-900">{player.primary_position}</p>
                <p className="text-sm text-gray-600">{player.position_category}</p>
              </div>
              <div>
                <label className="text-sm text-gray-600 font-semibold">Current Club</label>
                <p className="text-lg font-bold text-gray-900">{player.current_club || 'Free Agent'}</p>
                {player.shirt_number && (
                  <p className="text-sm text-gray-600">Shirt #{player.shirt_number}</p>
                )}
              </div>
              <div>
                <label className="text-sm text-gray-600 font-semibold">Date of Birth</label>
                <p className="text-lg font-bold text-gray-900">
                  {new Date(player.birth_date).toLocaleDateString()}
                </p>
              </div>
              <div>
                <label className="text-sm text-gray-600 font-semibold">Nationality</label>
                <p className="text-lg font-bold text-gray-900">{player.primary_nationality}</p>
              </div>
              <div className="flex items-center gap-2">
                <Ruler className="w-5 h-5 text-blue-600" />
                <div>
                  <label className="text-sm text-gray-600 font-semibold">Height</label>
                  <p className="text-lg font-bold text-gray-900">{player.height_cm} cm</p>
                </div>
              </div>
              <div className="flex items-center gap-2">
                <Weight className="w-5 h-5 text-blue-600" />
                <div>
                  <label className="text-sm text-gray-600 font-semibold">Weight</label>
                  <p className="text-lg font-bold text-gray-900">{player.weight_kg} kg</p>
                </div>
              </div>
              <div>
                <label className="text-sm text-gray-600 font-semibold">Preferred Foot</label>
                <p className="text-lg font-bold text-gray-900">{player.preferred_foot}</p>
              </div>
            </div>
          </div>

          {/* Player Statistics */}
          {statistics && statistics.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-2xl font-semibold text-gray-700 mb-6">Performance Statistics</h2>
              <div className="space-y-6">
                {statistics.map((stat: any, index: number) => {
                  const isGoalkeeper = player.position_category === 'Goalkeeper';
                  const isDefender = player.position_category === 'Defender';
                  const isAttacker = player.position_category === 'Attacker' || player.position_category === 'Midfielder';
                  
                  // Calculate per game stats
                  const goalsPerGame = stat.appearances > 0 ? (stat.goals / stat.appearances).toFixed(2) : '0.00';
                  const assistsPerGame = stat.appearances > 0 ? (stat.assists / stat.appearances).toFixed(2) : '0.00';
                  const contributionsPerGame = stat.appearances > 0 ? ((stat.goals + stat.assists) / stat.appearances).toFixed(2) : '0.00';
                  const minutesPerGame = stat.appearances > 0 ? Math.round(stat.minutes_played / stat.appearances) : 0;

                  return (
                    <div key={`stat-${stat.id || index}-${stat.season_id || index}-${stat.competition_id || index}`} className="border-l-4 border-blue-600 pl-6 py-4 bg-gradient-to-r from-blue-50 to-white">
                      <div className="flex justify-between items-start mb-4">
                        <div>
                          <p className="font-bold text-xl text-gray-900">{stat.season_name}</p>
                          <p className="text-sm text-gray-600">{stat.competition_name || 'All Competitions'}</p>
                        </div>
                        <div className="text-right">
                          <p className="text-sm text-gray-600">Appearances</p>
                          <p className="font-bold text-2xl text-blue-600">{stat.appearances}</p>
                        </div>
                      </div>

                      {/* General Stats */}
                      <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
                        <div className="bg-white rounded-lg p-3 shadow-sm border border-gray-100">
                          <p className="text-xs text-gray-600 font-semibold mb-1">Minutes Played</p>
                          <p className="text-lg font-bold text-gray-900">{stat.minutes_played?.toLocaleString()}</p>
                          <p className="text-xs text-gray-500 mt-1">{minutesPerGame} avg/game</p>
                        </div>
                        {stat.yellow_cards !== null && (
                          <div className="bg-white rounded-lg p-3 shadow-sm border border-gray-100">
                            <p className="text-xs text-gray-600 font-semibold mb-1">Yellow Cards</p>
                            <p className="text-lg font-bold text-yellow-600">{stat.yellow_cards}</p>
                          </div>
                        )}
                        {stat.red_cards !== null && stat.red_cards > 0 && (
                          <div className="bg-white rounded-lg p-3 shadow-sm border border-gray-100">
                            <p className="text-xs text-gray-600 font-semibold mb-1">Red Cards</p>
                            <p className="text-lg font-bold text-red-600">{stat.red_cards}</p>
                          </div>
                        )}
                      </div>

                      {/* Goalkeeper Stats */}
                      {isGoalkeeper && (
                        <div>
                          <h3 className="font-bold text-gray-900 mb-3 text-sm uppercase tracking-wide">Goalkeeper Performance</h3>
                          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
                            {stat.saves !== null && (
                              <div className="bg-green-50 rounded-lg p-3 shadow-sm border border-green-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Saves</p>
                                <p className="text-2xl font-bold text-green-700">{stat.saves}</p>
                              </div>
                            )}
                            {stat.clean_sheets !== null && (
                              <div className="bg-blue-50 rounded-lg p-3 shadow-sm border border-blue-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Clean Sheets</p>
                                <p className="text-2xl font-bold text-blue-700">{stat.clean_sheets}</p>
                              </div>
                            )}
                            {stat.goals_conceded !== null && (
                              <div className="bg-red-50 rounded-lg p-3 shadow-sm border border-red-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Goals Conceded</p>
                                <p className="text-2xl font-bold text-red-700">{stat.goals_conceded}</p>
                                <p className="text-xs text-gray-600 mt-1">{(stat.goals_conceded / stat.appearances).toFixed(2)} per game</p>
                              </div>
                            )}
                            {stat.penalties_saved !== null && stat.penalties_saved > 0 && (
                              <div className="bg-purple-50 rounded-lg p-3 shadow-sm border border-purple-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Penalties Saved</p>
                                <p className="text-2xl font-bold text-purple-700">{stat.penalties_saved}</p>
                              </div>
                            )}
                          </div>
                        </div>
                      )}

                      {/* Attacking Stats */}
                      {!isGoalkeeper && stat.goals !== null && (
                        <div>
                          <h3 className="font-bold text-gray-900 mb-3 text-sm uppercase tracking-wide">Attacking Performance</h3>
                          <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
                            <div className="bg-green-50 rounded-lg p-3 shadow-sm border border-green-200">
                              <p className="text-xs text-gray-700 font-semibold mb-1">Goals</p>
                              <p className="text-2xl font-bold text-green-700">{stat.goals}</p>
                              <p className="text-xs text-gray-600 mt-1">{goalsPerGame} per game</p>
                            </div>
                            {stat.assists !== null && (
                              <div className="bg-blue-50 rounded-lg p-3 shadow-sm border border-blue-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Assists</p>
                                <p className="text-2xl font-bold text-blue-700">{stat.assists}</p>
                                <p className="text-xs text-gray-600 mt-1">{assistsPerGame} per game</p>
                              </div>
                            )}
                            {stat.goals !== null && stat.assists !== null && (
                              <div className="bg-purple-50 rounded-lg p-3 shadow-sm border border-purple-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Goal Contributions</p>
                                <p className="text-2xl font-bold text-purple-700">{stat.goals + stat.assists}</p>
                                <p className="text-xs text-gray-600 mt-1">{contributionsPerGame} per game</p>
                              </div>
                            )}
                            {stat.dribbles_successful !== null && stat.dribbles !== null && stat.dribbles > 0 && (
                              <div className="bg-yellow-50 rounded-lg p-3 shadow-sm border border-yellow-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Dribbles</p>
                                <p className="text-2xl font-bold text-yellow-700">{stat.dribbles_successful}/{stat.dribbles}</p>
                                <p className="text-xs text-gray-600 mt-1">{((stat.dribbles_successful / stat.dribbles) * 100).toFixed(0)}% success</p>
                              </div>
                            )}
                            {stat.chances_created !== null && stat.chances_created > 0 && (
                              <div className="bg-indigo-50 rounded-lg p-3 shadow-sm border border-indigo-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Chances Created</p>
                                <p className="text-2xl font-bold text-indigo-700">{stat.chances_created}</p>
                              </div>
                            )}
                          </div>
                        </div>
                      )}

                      {/* Defensive Stats */}
                      {!isGoalkeeper && (stat.tackles !== null || stat.interceptions !== null) && (
                        <div>
                          <h3 className="font-bold text-gray-900 mb-3 text-sm uppercase tracking-wide">Defensive Performance</h3>
                          <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
                            {stat.tackles_won !== null && stat.tackles !== null && stat.tackles > 0 && (
                              <div className="bg-red-50 rounded-lg p-3 shadow-sm border border-red-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Tackles Won</p>
                                <p className="text-2xl font-bold text-red-700">{stat.tackles_won}/{stat.tackles}</p>
                                <p className="text-xs text-gray-600 mt-1">{((stat.tackles_won / stat.tackles) * 100).toFixed(0)}% success</p>
                              </div>
                            )}
                            {stat.duels_won !== null && (
                              <div className="bg-orange-50 rounded-lg p-3 shadow-sm border border-orange-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Duels Won</p>
                                <p className="text-2xl font-bold text-orange-700">{stat.duels_won}</p>
                              </div>
                            )}
                            {stat.aerials_won !== null && (
                              <div className="bg-purple-50 rounded-lg p-3 shadow-sm border border-purple-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Aerials Won</p>
                                <p className="text-2xl font-bold text-purple-700">{stat.aerials_won}</p>
                              </div>
                            )}
                            {stat.interceptions !== null && (
                              <div className="bg-blue-50 rounded-lg p-3 shadow-sm border border-blue-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Interceptions</p>
                                <p className="text-2xl font-bold text-blue-700">{stat.interceptions}</p>
                              </div>
                            )}
                            {stat.clearances !== null && (
                              <div className="bg-green-50 rounded-lg p-3 shadow-sm border border-green-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Clearances</p>
                                <p className="text-2xl font-bold text-green-700">{stat.clearances}</p>
                              </div>
                            )}
                          </div>
                        </div>
                      )}

                      {/* Passing Stats */}
                      {!isGoalkeeper && stat.passes_total !== null && (
                        <div>
                          <h3 className="font-bold text-gray-900 mb-3 text-sm uppercase tracking-wide">Passing Performance</h3>
                          <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
                            <div className="bg-blue-50 rounded-lg p-3 shadow-sm border border-blue-200">
                              <p className="text-xs text-gray-700 font-semibold mb-1">Pass Accuracy</p>
                              <p className="text-2xl font-bold text-blue-700">
                                {stat.passes_completed && stat.passes_total ? 
                                  `${((stat.passes_completed / stat.passes_total) * 100).toFixed(1)}%` : 
                                  'N/A'}
                              </p>
                              <p className="text-xs text-gray-600 mt-1">{stat.passes_completed}/{stat.passes_total}</p>
                            </div>
                            {stat.key_passes !== null && (
                              <div className="bg-purple-50 rounded-lg p-3 shadow-sm border border-purple-200">
                                <p className="text-xs text-gray-700 font-semibold mb-1">Key Passes</p>
                                <p className="text-2xl font-bold text-purple-700">{stat.key_passes}</p>
                              </div>
                            )}
                          </div>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </div>
          )}

          {/* Transfer History */}
          {transfers && transfers.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Transfer History</h2>
              <div className="space-y-4">
                {transfers.map((transfer: any) => (
                  <div key={transfer.id} className="border-l-4 border-blue-600 pl-4 py-2">
                    <div className="flex justify-between items-start mb-2">
                      <div>
                        <p className="font-bold text-gray-900">
                          {transfer.from_club_name || 'Free Transfer'} → {transfer.to_club_name}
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
                    <p className="text-sm text-gray-600">
                      Contract: {new Date(transfer.contract_start).toLocaleDateString()} - {new Date(transfer.contract_end).toLocaleDateString()}
                    </p>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>

        {/* Sidebar */}
        <div className="space-y-8">
          {/* Market Value History */}
          {marketValues && marketValues.length > 0 && (
            <div className="bg-white rounded-lg shadow-md p-6 border border-gray-200">
              <h2 className="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
                <TrendingUp className="w-5 h-5 text-blue-600" />
                Market Value History
              </h2>
              <div className="space-y-3">
                {marketValues.map((mv: any) => (
                  <div key={mv.id} className="flex justify-between items-center py-2 border-b border-gray-100 last:border-0">
                    <span className="text-sm text-gray-600 font-medium">
                      {new Date(mv.as_of_date).toLocaleDateString()}
                    </span>
                    <span className="font-bold text-blue-600">
                      €{(mv.market_value / 1000000).toFixed(1)}M
                    </span>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Quick Stats */}
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-lg shadow-md p-6 border-2 border-blue-200">
            <h3 className="font-bold text-gray-900 mb-4">Quick Facts</h3>
            <div className="space-y-3 text-sm">
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Status:</span>
                <span className="font-bold text-gray-900">
                  {player.is_retired ? 'Retired' : 'Active'}
                </span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Profile Created:</span>
                <span className="font-bold text-gray-900">
                  {new Date(player.created_at).toLocaleDateString()}
                </span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-700 font-medium">Last Updated:</span>
                <span className="font-bold text-gray-900">
                  {new Date(player.updated_at).toLocaleDateString()}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
