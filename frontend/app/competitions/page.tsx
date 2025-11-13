'use client';

import { useState, useEffect } from 'react';
import { Trophy, Globe, Award } from 'lucide-react';
import Link from 'next/link';

export default function CompetitionsPage() {
  const [competitions, setCompetitions] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchCompetitions();
  }, []);

  const fetchCompetitions = async () => {
    setLoading(true);
    try {
      const res = await fetch('/api/competitions');
      const data = await res.json();
      setCompetitions(data);
    } catch (error) {
      console.error('Error fetching competitions:', error);
    }
    setLoading(false);
  };

  const groupByType = () => {
    return competitions.reduce((acc, comp) => {
      const type = comp.type || 'other';
      if (!acc[type]) acc[type] = [];
      acc[type].push(comp);
      return acc;
    }, {} as Record<string, any[]>);
  };

  const getIcon = (type: string) => {
    switch (type.toLowerCase()) {
      case 'league':
        return <Trophy className="w-6 h-6" />;
      case 'international':
        return <Globe className="w-6 h-6" />;
      case 'continental':
        return <Globe className="w-6 h-6" />;
      case 'cup':
        return <Award className="w-6 h-6" />;
      default:
        return <Trophy className="w-6 h-6" />;
    }
  };

  const getColorClass = (type: string) => {
    switch (type.toLowerCase()) {
      case 'league':
        return 'border-blue-600 bg-blue-50';
      case 'international':
        return 'border-indigo-600 bg-indigo-50';
      case 'continental':
        return 'border-purple-600 bg-purple-50';
      case 'cup':
        return 'border-cyan-600 bg-cyan-50';
      default:
        return 'border-gray-600 bg-gray-50';
    }
  };

  return (
    <div className="container mx-auto px-4 py-8">
      {/* Header */}
      <div className="mb-8">
        <h1 className="text-4xl font-bold text-gray-900 mb-2">Competitions</h1>
        <p className="text-gray-600 text-lg">Browse all football competitions</p>
      </div>

      {/* Stats */}
      {!loading && competitions.length > 0 && (
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
          <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-blue-600">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-700 text-sm font-semibold">Total Competitions</p>
                <p className="text-3xl font-bold text-gray-900">{competitions.length}</p>
              </div>
              <Trophy className="w-12 h-12 text-blue-600 opacity-60" />
            </div>
          </div>
          
          <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-indigo-600">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-700 text-sm font-semibold">Leagues</p>
                <p className="text-3xl font-bold text-gray-900">
                  {competitions.filter(c => c.type === 'league').length}
                </p>
              </div>
              <Trophy className="w-12 h-12 text-indigo-600 opacity-60" />
            </div>
          </div>
          
          <div className="bg-white rounded-lg shadow-md p-6 border-l-4 border-cyan-600">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-700 text-sm font-semibold">International</p>
                <p className="text-3xl font-bold text-gray-900">
                  {competitions.filter(c => c.type === 'international' || c.type === 'continental').length}
                </p>
              </div>
              <Globe className="w-12 h-12 text-cyan-600 opacity-60" />
            </div>
          </div>
        </div>
      )}

      {/* Competitions Grid */}
      {loading ? (
        <div className="text-center py-12">
          <div className="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
          <p className="mt-4 text-gray-600 font-medium">Loading competitions...</p>
        </div>
      ) : (
        <div className="space-y-8">
          {Object.entries(groupByType()).map(([type, comps]) => {
            const competitions = comps as any[];
            return (
            <div key={type}>
              <h2 className="text-2xl font-bold text-gray-900 mb-4 flex items-center gap-3">
                {getIcon(type)}
                {type.replace('_', ' ').replace(/\b\w/g, (l) => l.toUpperCase())}
                <span className="text-gray-500 text-lg font-normal">({competitions.length})</span>
              </h2>
              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                {competitions.map((comp: any) => (
                  <Link
                    key={comp.id}
                    href={`/competitions/${comp.id}`}
                    className={`rounded-lg shadow-md hover:shadow-xl transition-all p-6 border-l-4 cursor-pointer ${getColorClass(type)}`}
                  >
                    <div className="flex items-start justify-between mb-4">
                      <div className="flex-1">
                        <h3 className="font-bold text-lg text-gray-900 mb-1">{comp.name}</h3>
                        {comp.short_name && comp.short_name !== comp.name && (
                          <p className="text-sm text-gray-600 font-medium">{comp.short_name}</p>
                        )}
                      </div>
                      <div className="text-3xl">{getIcon(type)}</div>
                    </div>
                    
                    <div className="space-y-2 text-sm border-t border-gray-200 pt-3">
                      {comp.country_name && (
                        <div className="flex justify-between">
                          <span className="text-gray-600 font-medium">Country:</span>
                          <span className="font-semibold text-gray-900">{comp.country_name}</span>
                        </div>
                      )}
                      {comp.tier && (
                        <div className="flex justify-between">
                          <span className="text-gray-600 font-medium">Tier Level:</span>
                          <span className="font-semibold text-gray-900">{comp.tier}</span>
                        </div>
                      )}
                      <div className="flex justify-between">
                        <span className="text-gray-600 font-medium">Type:</span>
                        <span className="font-semibold text-gray-900 text-xs">
                          {(comp.type || 'other').replace('_', ' ').toUpperCase()}
                        </span>
                      </div>
                    </div>
                  </Link>
                ))}
              </div>
            </div>
          );})}
        </div>
      )}

      {!loading && competitions.length === 0 && (
        <div className="text-center py-12 bg-white rounded-lg shadow-md border border-gray-200">
          <p className="text-gray-600 text-lg font-medium">No competitions found</p>
        </div>
      )}
    </div>
  );
}
