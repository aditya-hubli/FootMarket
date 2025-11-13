'use client';

import { useState, useEffect } from 'react';
import { Plus, Edit2, Trash2, Search } from 'lucide-react';
import AddPlayerModal from '@/components/admin/AddPlayerModal';
import EditPlayerModal from '@/components/admin/EditPlayerModal';
import DeleteConfirmModal from '@/components/admin/DeleteConfirmModal';

export default function AdminPlayersPage() {
  const [players, setPlayers] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [showAddModal, setShowAddModal] = useState(false);
  const [editModal, setEditModal] = useState<{
    isOpen: boolean;
    player: any;
  }>({ isOpen: false, player: null });
  const [deleteModal, setDeleteModal] = useState<{
    isOpen: boolean;
    playerId: number | null;
    playerName: string;
  }>({ isOpen: false, playerId: null, playerName: '' });

  useEffect(() => {
    fetchPlayers();
  }, []);

  const fetchPlayers = async () => {
    try {
      const response = await fetch('/api/players?limit=100&admin=true');
      const data = await response.json();
      setPlayers(data);
    } catch (error) {
      console.error('Failed to fetch players:', error);
    } finally {
      setLoading(false);
    }
  };

  const filteredPlayers = players.filter(player =>
    player.full_name?.toLowerCase().includes(searchQuery.toLowerCase())
  );

  const handleAddSuccess = () => {
    fetchPlayers();
  };

  const handleEditClick = (player: any) => {
    setEditModal({ isOpen: true, player });
  };

  const handleEditSuccess = () => {
    fetchPlayers();
  };

  const handleDeleteClick = (player: any) => {
    setDeleteModal({
      isOpen: true,
      playerId: player.id,
      playerName: player.full_name || 'Unknown Player',
    });
  };

  const handleDeleteConfirm = async () => {
    if (!deleteModal.playerId) return;

    const response = await fetch(`/api/admin/players?id=${deleteModal.playerId}`, {
      method: 'DELETE',
    });

    if (!response.ok) {
      throw new Error('Failed to delete player');
    }

    // Refresh the list
    await fetchPlayers();
  };

  return (
    <div>
      <AddPlayerModal
        isOpen={showAddModal}
        onClose={() => setShowAddModal(false)}
        onSuccess={handleAddSuccess}
      />
      <EditPlayerModal
        isOpen={editModal.isOpen}
        onClose={() => setEditModal({ isOpen: false, player: null })}
        onSuccess={handleEditSuccess}
        player={editModal.player}
      />
      <DeleteConfirmModal
        isOpen={deleteModal.isOpen}
        onClose={() => setDeleteModal({ isOpen: false, playerId: null, playerName: '' })}
        onConfirm={handleDeleteConfirm}
        itemName={deleteModal.playerName}
        itemType="Player"
      />
      {/* Header */}
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-white mb-2">Players Management</h1>
        <p className="text-gray-400">Add, edit, or remove players from the database</p>
      </div>

      {/* Actions Bar */}
      <div className="bg-[#1e293b] rounded-lg p-4 mb-6 flex flex-col md:flex-row gap-4 items-center justify-between">
        <div className="relative flex-1 w-full md:max-w-md">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
          <input
            type="text"
            placeholder="Search players..."
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            className="w-full pl-10 pr-4 py-2 bg-[#0f172a] border border-gray-700 rounded-lg text-white placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>
        <button
          onClick={() => setShowAddModal(true)}
          className="w-full md:w-auto flex items-center justify-center space-x-2 bg-blue-600 hover:bg-blue-700 text-white px-6 py-2 rounded-lg transition"
        >
          <Plus className="w-5 h-5" />
          <span>Add New Player</span>
        </button>
      </div>

      {/* Players Table */}
      {loading ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">Loading players...</p>
        </div>
      ) : (
        <div className="bg-[#1e293b] rounded-lg overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-[#0f172a] border-b border-gray-700">
                <tr>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Player</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Position</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Nationality</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Age</th>
                  <th className="px-6 py-4 text-left text-sm font-semibold text-gray-300">Current Club</th>
                  <th className="px-6 py-4 text-right text-sm font-semibold text-gray-300">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-700">
                {filteredPlayers.length === 0 ? (
                  <tr>
                    <td colSpan={6} className="px-6 py-8 text-center text-gray-400">
                      No players found
                    </td>
                  </tr>
                ) : (
                  filteredPlayers.map((player) => (
                    <tr key={player.id} className="hover:bg-[#0f172a] transition">
                      <td className="px-6 py-4">
                        <div className="flex items-center space-x-3">
                          <div className="w-10 h-10 bg-blue-600 rounded-full flex items-center justify-center text-white font-bold">
                            {player.full_name?.charAt(0) || '?'}
                          </div>
                          <div>
                            <p className="text-white font-medium">{player.full_name || 'Unknown'}</p>
                          </div>
                        </div>
                      </td>
                      <td className="px-6 py-4 text-gray-300">{player.primary_position || 'N/A'}</td>
                      <td className="px-6 py-4 text-gray-300">{player.nationality || 'N/A'}</td>
                      <td className="px-6 py-4 text-gray-300">{player.age || 'N/A'}</td>
                      <td className="px-6 py-4 text-gray-300">{player.current_club || 'Free Agent'}</td>
                      <td className="px-6 py-4">
                        <div className="flex items-center justify-end space-x-2">
                          <button
                            onClick={() => handleEditClick(player)}
                            className="p-2 hover:bg-blue-600 rounded transition"
                            title="Edit"
                          >
                            <Edit2 className="w-4 h-4 text-blue-400" />
                          </button>
                          <button
                            onClick={() => handleDeleteClick(player)}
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
              Showing {filteredPlayers.length} of {players.length} players
            </p>
          </div>
        </div>
      )}
    </div>
  );
}
