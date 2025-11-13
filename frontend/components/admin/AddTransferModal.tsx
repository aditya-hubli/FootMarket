'use client';

import { X } from 'lucide-react';
import { useState, useEffect } from 'react';

interface AddTransferModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSuccess: () => void;
}

export default function AddTransferModal({ isOpen, onClose, onSuccess }: AddTransferModalProps) {
  const [formData, setFormData] = useState({
    player_id: '',
    from_club_id: '',
    to_club_id: '',
    transfer_date: '',
    season_id: '1',
    fee_amount: '',
    fee_type: 'fixed',
    shirt_number: '',
    contract_end_date: ''
  });
  const [players, setPlayers] = useState<any[]>([]);
  const [clubs, setClubs] = useState<any[]>([]);
  const [selectedPlayerCurrentClub, setSelectedPlayerCurrentClub] = useState<string>('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  useEffect(() => {
    if (isOpen) {
      fetchPlayers();
      fetchClubs();
    }
  }, [isOpen]);

  const fetchPlayers = async () => {
    try {
      const res = await fetch('/api/players?limit=1000');
      if (res.ok) {
        const data = await res.json();
        setPlayers(data);
      }
    } catch (err) {
      console.error('Failed to fetch players:', err);
    }
  };

  const fetchClubs = async () => {
    try {
      const res = await fetch('/api/clubs?limit=1000');
      if (res.ok) {
        const data = await res.json();
        setClubs(data);
      }
    } catch (err) {
      console.error('Failed to fetch clubs:', err);
    }
  };

  const handlePlayerChange = async (playerId: string) => {
    setFormData({ ...formData, player_id: playerId, from_club_id: '' });
    setSelectedPlayerCurrentClub('');
    
    if (!playerId) return;

    // Get player's current club automatically
    const player = players.find(p => p.id === parseInt(playerId));
    if (player?.current_club_id) {
      setFormData(prev => ({ ...prev, player_id: playerId, from_club_id: player.current_club_id.toString() }));
      setSelectedPlayerCurrentClub(player.current_club || 'Unknown Club');
    } else {
      setFormData(prev => ({ ...prev, player_id: playerId, from_club_id: '' }));
      setSelectedPlayerCurrentClub('Free Agent');
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setError('');

    try {
      const res = await fetch('/api/admin/transfers', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(formData)
      });

      if (!res.ok) {
        const data = await res.json();
        throw new Error(data.error || 'Failed to record transfer');
      }

      onSuccess();
      onClose();
      setFormData({
        player_id: '',
        from_club_id: '',
        to_club_id: '',
        transfer_date: '',
        season_id: '1',
        fee_amount: '',
        fee_type: 'fixed',
        shirt_number: '',
        contract_end_date: ''
      });
    } catch (err: any) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-lg max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        <div className="flex items-center justify-between p-6 border-b border-gray-200">
          <h2 className="text-2xl font-bold text-gray-900">Record New Transfer</h2>
          <button onClick={onClose} className="text-gray-400 hover:text-gray-600 transition">
            <X className="w-6 h-6" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {error && (
            <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
              {error}
            </div>
          )}

          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div className="md:col-span-2">
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Player *
              </label>
              <select
                required
                value={formData.player_id}
                onChange={(e) => handlePlayerChange(e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Player</option>
                {players.map((player) => (
                  <option key={player.id} value={player.id}>
                    {player.full_name} {player.current_club ? `(${player.current_club})` : '(Free Agent)'}
                  </option>
                ))}
              </select>
            </div>

            {/* Show current club (auto-detected, read-only) */}
            {formData.player_id && (
              <div className="md:col-span-2">
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Current Club (Auto-Detected)
                </label>
                <div className="w-full px-3 py-2 bg-gray-100 border border-gray-300 rounded-lg text-gray-900 font-semibold">
                  {selectedPlayerCurrentClub || 'Free Agent'}
                </div>
                <p className="text-xs text-gray-500 mt-1">
                  This player will be transferred FROM this club automatically
                </p>
              </div>
            )}

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                To Club *
              </label>
              <select
                required
                value={formData.to_club_id}
                onChange={(e) => setFormData({ ...formData, to_club_id: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Club</option>
                {clubs.map((club) => (
                  <option key={club.id} value={club.id}>
                    {club.name}
                  </option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Transfer Date *
              </label>
              <input
                type="date"
                required
                value={formData.transfer_date}
                onChange={(e) => setFormData({ ...formData, transfer_date: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Season ID *
              </label>
              <select
                required
                value={formData.season_id}
                onChange={(e) => setFormData({ ...formData, season_id: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="1">2024/25</option>
                <option value="2">2023/24</option>
                <option value="3">2022/23</option>
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Fee Type
              </label>
              <select
                value={formData.fee_type}
                onChange={(e) => setFormData({ ...formData, fee_type: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="fixed">Fixed</option>
                <option value="undisclosed">Undisclosed</option>
                <option value="free">Free</option>
                <option value="loan">Loan Fee</option>
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Fee Amount (€)
              </label>
              <input
                type="number"
                value={formData.fee_amount}
                onChange={(e) => setFormData({ ...formData, fee_amount: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="50000000"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Shirt Number
              </label>
              <input
                type="number"
                min="1"
                max="99"
                value={formData.shirt_number}
                onChange={(e) => setFormData({ ...formData, shirt_number: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="7"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Contract End Date
              </label>
              <input
                type="date"
                value={formData.contract_end_date}
                onChange={(e) => setFormData({ ...formData, contract_end_date: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              />
            </div>
          </div>

          <div className="flex gap-3 pt-4">
            <button
              type="button"
              onClick={onClose}
              className="flex-1 px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition font-medium"
            >
              Cancel
            </button>
            <button
              type="submit"
              disabled={loading}
              className="flex-1 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition font-medium disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {loading ? 'Recording...' : 'Record Transfer'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
