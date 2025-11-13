'use client';

import { useState, useEffect } from 'react';
import { Plus, Trash2 } from 'lucide-react';
import AddCompetitionModal from '@/components/admin/AddCompetitionModal';
import DeleteConfirmModal from '@/components/admin/DeleteConfirmModal';

export default function AdminCompetitionsPage() {
  const [competitions, setCompetitions] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [showAddModal, setShowAddModal] = useState(false);
  const [deleteModal, setDeleteModal] = useState<{
    isOpen: boolean;
    competitionId: number | null;
    competitionName: string;
  }>({ isOpen: false, competitionId: null, competitionName: '' });

  useEffect(() => {
    fetchCompetitions();
  }, []);

  const fetchCompetitions = async () => {
    try {
      const response = await fetch('/api/competitions');
      const data = await response.json();
      setCompetitions(data);
    } catch (error) {
      console.error('Failed to fetch competitions:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleAddSuccess = () => {
    fetchCompetitions();
  };

  const handleDeleteClick = (competition: any) => {
    setDeleteModal({
      isOpen: true,
      competitionId: competition.id,
      competitionName: competition.name || 'Unknown Competition',
    });
  };

  const handleDeleteConfirm = async () => {
    if (!deleteModal.competitionId) return;

    const response = await fetch(`/api/admin/competitions?id=${deleteModal.competitionId}`, {
      method: 'DELETE',
    });

    if (!response.ok) {
      throw new Error('Failed to delete competition');
    }

    await fetchCompetitions();
  };

  return (
    <div>
      <AddCompetitionModal
        isOpen={showAddModal}
        onClose={() => setShowAddModal(false)}
        onSuccess={handleAddSuccess}
      />
      <DeleteConfirmModal
        isOpen={deleteModal.isOpen}
        onClose={() => setDeleteModal({ isOpen: false, competitionId: null, competitionName: '' })}
        onConfirm={handleDeleteConfirm}
        itemName={deleteModal.competitionName}
        itemType="Competition"
      />
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-white mb-2">Competitions Management</h1>
        <p className="text-gray-400">Add and manage football competitions</p>
      </div>

      <div className="bg-[#1e293b] rounded-lg p-4 mb-6">
        <button
          onClick={() => setShowAddModal(true)}
          className="w-full md:w-auto flex items-center justify-center space-x-2 bg-purple-600 hover:bg-purple-700 text-white px-6 py-2 rounded-lg transition"
        >
          <Plus className="w-5 h-5" />
          <span>Add New Competition</span>
        </button>
      </div>

      {loading ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">Loading competitions...</p>
        </div>
      ) : competitions.length === 0 ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">No competitions found. Add your first competition!</p>
        </div>
      ) : (
        <div className="bg-[#1e293b] rounded-lg overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-[#0f172a] border-b border-gray-700">
                <tr>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">Name</th>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">Short Name</th>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">Country</th>
                  <th className="px-6 py-3 text-center text-xs font-bold text-gray-400 uppercase tracking-wider">Type</th>
                  <th className="px-6 py-3 text-center text-xs font-bold text-gray-400 uppercase tracking-wider">Tier</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-400 uppercase tracking-wider">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-700">
                {competitions.map((competition: any) => (
                  <tr key={competition.id} className="hover:bg-[#0f172a] transition">
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm font-semibold text-white">{competition.name}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm text-gray-300">{competition.short_name || '—'}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm text-gray-300">{competition.country_name || '—'}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                      <span className="px-2 py-1 text-xs font-semibold rounded-full bg-purple-600/20 text-purple-400">
                        {competition.type}
                      </span>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                      <div className="text-sm font-bold text-purple-400">{competition.tier || '—'}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <button
                        onClick={() => handleDeleteClick(competition)}
                        className="p-2 hover:bg-red-600 rounded transition inline-flex items-center justify-center"
                        title="Delete"
                      >
                        <Trash2 className="w-4 h-4 text-red-400" />
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <div className="px-6 py-4 bg-[#0f172a] border-t border-gray-700">
            <p className="text-gray-400 text-sm text-center">Total competitions: {competitions.length}</p>
          </div>
        </div>
      )}
    </div>
  );
}
