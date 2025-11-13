'use client';

import { useState, useEffect } from 'react';
import { Plus, Trash2 } from 'lucide-react';
import AddTransferModal from '@/components/admin/AddTransferModal';
import DeleteConfirmModal from '@/components/admin/DeleteConfirmModal';

export default function AdminTransfersPage() {
  const [transfers, setTransfers] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [showAddModal, setShowAddModal] = useState(false);
  const [deleteModal, setDeleteModal] = useState<{
    isOpen: boolean;
    transferId: number | null;
    transferName: string;
  }>({ isOpen: false, transferId: null, transferName: '' });

  useEffect(() => {
    fetchTransfers();
  }, []);

  const fetchTransfers = async () => {
    try {
      const response = await fetch('/api/transfers?limit=50');
      const data = await response.json();
      setTransfers(data);
    } catch (error) {
      console.error('Failed to fetch transfers:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleAddSuccess = () => {
    fetchTransfers();
  };

  const handleDeleteClick = (transfer: any) => {
    setDeleteModal({
      isOpen: true,
      transferId: transfer.id,
      transferName: `${transfer.player_name} → ${transfer.to_club_name}`,
    });
  };

  const handleDeleteConfirm = async () => {
    if (!deleteModal.transferId) return;

    const response = await fetch(`/api/admin/transfers?id=${deleteModal.transferId}`, {
      method: 'DELETE',
    });

    if (!response.ok) {
      throw new Error('Failed to delete transfer');
    }

    await fetchTransfers();
  };

  return (
    <div>
      <AddTransferModal
        isOpen={showAddModal}
        onClose={() => setShowAddModal(false)}
        onSuccess={handleAddSuccess}
      />
      <DeleteConfirmModal
        isOpen={deleteModal.isOpen}
        onClose={() => setDeleteModal({ isOpen: false, transferId: null, transferName: '' })}
        onConfirm={handleDeleteConfirm}
        itemName={deleteModal.transferName}
        itemType="Transfer"
      />
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-white mb-2">Transfers Management</h1>
        <p className="text-gray-400">Record and manage player transfers</p>
      </div>

      <div className="bg-[#1e293b] rounded-lg p-4 mb-6">
        <button
          onClick={() => setShowAddModal(true)}
          className="w-full md:w-auto flex items-center justify-center space-x-2 bg-orange-600 hover:bg-orange-700 text-white px-6 py-2 rounded-lg transition"
        >
          <Plus className="w-5 h-5" />
          <span>Record New Transfer</span>
        </button>
      </div>

      {loading ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">Loading transfers...</p>
        </div>
      ) : transfers.length === 0 ? (
        <div className="bg-[#1e293b] rounded-lg p-12 text-center">
          <p className="text-gray-400">No transfers found. Add your first transfer!</p>
        </div>
      ) : (
        <div className="bg-[#1e293b] rounded-lg overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-[#0f172a] border-b border-gray-700">
                <tr>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">Player</th>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">From</th>
                  <th className="px-6 py-3 text-left text-xs font-bold text-gray-400 uppercase tracking-wider">To</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-400 uppercase tracking-wider">Fee</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-400 uppercase tracking-wider">Date</th>
                  <th className="px-6 py-3 text-right text-xs font-bold text-gray-400 uppercase tracking-wider">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-700">
                {transfers.map((transfer: any) => (
                  <tr key={transfer.id} className="hover:bg-[#0f172a] transition">
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm font-semibold text-white">{transfer.player_name}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm text-gray-300">{transfer.from_club_name || '—'}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="text-sm text-gray-300">{transfer.to_club_name}</div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <div className="text-sm font-bold text-orange-400">
                        {transfer.fee_amount ? `€${(transfer.fee_amount / 1000000).toFixed(1)}M` : 'Free'}
                      </div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <div className="text-sm text-gray-300">
                        {new Date(transfer.transfer_date).toLocaleDateString()}
                      </div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <button
                        onClick={() => handleDeleteClick(transfer)}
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
            <p className="text-gray-400 text-sm text-center">Showing {transfers.length} transfers</p>
          </div>
        </div>
      )}
    </div>
  );
}
