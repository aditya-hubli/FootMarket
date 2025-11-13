'use client';

import { useState, useEffect } from 'react';
import { Plus, Trash2, Search } from 'lucide-react';
import AddClubModal from '@/components/admin/AddClubModal';
import DeleteConfirmModal from '@/components/admin/DeleteConfirmModal';

export default function AdminClubsPage() {
  const [clubs, setClubs] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [showAddModal, setShowAddModal] = useState(false);
  const [deleteModal, setDeleteModal] = useState<{
    isOpen: boolean;
    clubId: number | null;
    clubName: string;
  }>({ isOpen: false, clubId: null, clubName: '' });

  useEffect(() => {
    fetchClubs();
  }, []);

  const fetchClubs = async () => {
    try {
      const response = await fetch('/api/clubs?limit=100');
      const data = await response.json();
      setClubs(Array.isArray(data) ? data : []);
    } catch (error) {
      console.error('Failed to fetch clubs:', error);
      setClubs([]);
    } finally {
      setLoading(false);
    }
  };

  const filteredClubs = clubs.filter(club =>
    club.name?.toLowerCase().includes(searchQuery.toLowerCase())
  );

  const handleAddSuccess = () => {
    fetchClubs();
  };

  const handleDeleteClick = (club: any) => {
    setDeleteModal({
      isOpen: true,
      clubId: club.id,
      clubName: club.name || 'Unknown Club',
    });
  };

  const handleDeleteConfirm = async () => {
    if (!deleteModal.clubId) return;

    const response = await fetch(`/api/admin/clubs?id=${deleteModal.clubId}`, {
      method: 'DELETE',
    });

    if (!response.ok) {
      throw new Error('Failed to delete club');
    }

    await fetchClubs();
  };

  return (
    <div>
      <AddClubModal
        isOpen={showAddModal}
        onClose={() => setShowAddModal(false)}
        onSuccess={handleAddSuccess}
      />
      <DeleteConfirmModal
        isOpen={deleteModal.isOpen}
        onClose={() => setDeleteModal({ isOpen: false, clubId: null, clubName: '' })}
        onConfirm={handleDeleteConfirm}
        itemName={deleteModal.clubName}
        itemType="Club"
      />
      {/* Header */}
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-white mb-2">Clubs Management</h1>
        <p className="text-gray-400">Add or remove clubs from the database</p>
      </div>

      {/* Actions Bar */}
      <div className="bg-[#1e293b] rounded-lg p-4 mb-6 flex flex-col md:flex-row gap-4 items-center justify-between">
        <div className="relative flex-1 w-full md:max-w-md">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
          <input
            type="text"
            placeholder="Search clubs..."
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-[#0f172a] border border-gray-700 rounded-lg text-white placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>
        <button
          onClick={() => setShowAddModal(true)}
          className="w-full md:w-auto flex items-center justify-center space-x-2 bg-green-600 hover:bg-green-700 text-white px-6 py-2 rounded-lg transition"
        >
          <Plus className="w-5 h-5" />
          <span>Add New Club</span>
        </button>
      </div>

      {/* Clubs Table */}
      {loading ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">Loading clubs...</p>
        </div>
      ) : (
        <div className="bg-[#1e293b] rounded-lg overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-[#0f172a] border-b border-gray-700">
                <tr>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Club</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Country</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">League</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Founded</th>
                  <th className="px-6 py-4 text-right text-sm font-semibold text-gray-300">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-700">
                {filteredClubs.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="px-6 py-8 text-center text-gray-400">
                      No clubs found
                    </td>
                  </tr>
                ) : (
                  filteredClubs.map((club) => (
                    <tr key={club.id} className="hover:bg-[#0f172a] transition">
                      <td className="px-6 py-4">
                        <div className="flex items-center space-x-3">
                          <div className="w-10 h-10 bg-green-600 rounded-full flex items-center justify-center text-white font-bold">
                            {club.name?.substring(0, 2) || '??'}
                          </div>
                          <div>
                            <p className="text-white font-medium">{club.name || 'Unknown'}</p>
                          </div>
                        </div>
                      </td>
                      <td className="px-6 py-4 text-gray-300">{club.country || 'N/A'}</td>
                      <td className="px-6 py-4 text-gray-300">{club.league_name || 'N/A'}</td>
                      <td className="px-6 py-4 text-gray-300">{club.founded_year || 'N/A'}</td>
                      <td className="px-6 py-4">
                        <div className="flex items-center justify-end space-x-2">
                          <button
                            onClick={() => handleDeleteClick(club)}
                            className="p-2 hover:bg-red-600 rounded transition"
                            title="Delete"
                          >
                            <Trash2 className="w-4 h-4 text-red-400" />
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
          <div className="bg-[#0f172a] px-6 py-4 border-t border-gray-700">
            <p className="text-gray-400 text-sm">
              Showing {filteredClubs.length} of {clubs.length} clubs
            </p>
          </div>
        </div>
      )}
    </div>
  );
}
