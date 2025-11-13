'use client';

import { X } from 'lucide-react';
import { useState, useEffect } from 'react';

interface Country {
  id: number;
  name: string;
  iso2: string;
}

interface Club {
  id: number;
  name: string;
}

interface AddPlayerModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSuccess: () => void;
}

export default function AddPlayerModal({ isOpen, onClose, onSuccess }: AddPlayerModalProps) {
  const [formData, setFormData] = useState({
    full_name: '',
    birth_date: '',
    nationality_id: '',
    primary_position_id: '',
    preferred_foot: '',
    height_cm: '',
    weight_kg: '',
    club_id: '',
    shirt_number: '',
    contract_start_date: '',
    contract_end_date: ''
  });
  const [countries, setCountries] = useState<Country[]>([]);
  const [clubs, setClubs] = useState<Club[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  // Fetch countries and clubs on mount
  useEffect(() => {
    const fetchData = async () => {
      try {
        const [countriesRes, clubsRes] = await Promise.all([
          fetch('/api/countries'),
          fetch('/api/clubs?limit=100')
        ]);
        
        if (countriesRes.ok) {
          const data = await countriesRes.json();
          setCountries(data.countries || []);
        }
        
        if (clubsRes.ok) {
          const data = await clubsRes.json();
          setClubs(data || []);
        }
      } catch (err) {
        console.error('Failed to fetch data:', err);
      }
    };
    
    if (isOpen) {
      fetchData();
      // Set default contract dates
      const today = new Date();
      const futureDate = new Date();
      futureDate.setFullYear(today.getFullYear() + 2);
      
      setFormData(prev => ({
        ...prev,
        contract_start_date: today.toISOString().split('T')[0],
        contract_end_date: futureDate.toISOString().split('T')[0]
      }));
    }
  }, [isOpen]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setError('');

    // Validate contract dates
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const endDate = new Date(formData.contract_end_date);
    
    if (endDate <= today) {
      setError('Contract end date must be after today\'s date');
      setLoading(false);
      return;
    }

    try {
      const res = await fetch('/api/admin/players', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(formData)
      });

      if (!res.ok) {
        const data = await res.json();
        throw new Error(data.error || 'Failed to add player');
      }

      onSuccess();
      onClose();
      // Reset form
      setFormData({
        full_name: '',
        birth_date: '',
        nationality_id: '',
        primary_position_id: '',
        preferred_foot: '',
        height_cm: '',
        weight_kg: '',
        club_id: '',
        shirt_number: '',
        contract_start_date: '',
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
          <h2 className="text-2xl font-bold text-gray-900">Add New Player</h2>
          <button
            onClick={onClose}
            className="text-gray-400 hover:text-gray-600 transition"
          >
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
                Full Name *
              </label>
              <input
                type="text"
                required
                value={formData.full_name}
                onChange={(e) => setFormData({ ...formData, full_name: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="e.g., Cristiano Ronaldo dos Santos Aveiro"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Date of Birth
              </label>
              <input
                type="date"
                value={formData.birth_date}
                onChange={(e) => setFormData({ ...formData, birth_date: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Nationality *
              </label>
              <select
                required
                value={formData.nationality_id}
                onChange={(e) => setFormData({ ...formData, nationality_id: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Country</option>
                {countries.map((country) => (
                  <option key={country.id} value={country.id}>
                    {country.name} ({country.iso2})
                  </option>
                ))}
              </select>
            </div>

            <div className="md:col-span-2">
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Primary Position *
              </label>
              <select
                required
                value={formData.primary_position_id}
                onChange={(e) => setFormData({ ...formData, primary_position_id: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Position</option>
                <option value="1">Goalkeeper (GK)</option>
                <option value="2">Right-Back (RB)</option>
                <option value="3">Right Wing-Back (RWB)</option>
                <option value="4">Centre-Back (CB)</option>
                <option value="5">Left-Back (LB)</option>
                <option value="6">Left Wing-Back (LWB)</option>
                <option value="7">Sweeper (SW)</option>
                <option value="8">Defensive Midfield (DM)</option>
                <option value="9">Central Midfield (CM)</option>
                <option value="10">Right Midfield (RM)</option>
                <option value="11">Left Midfield (LM)</option>
                <option value="12">Attacking Midfield (AM)</option>
                <option value="13">Right Winger (RW)</option>
                <option value="14">Left Winger (LW)</option>
                <option value="15">Centre-Forward (CF)</option>
                <option value="16">Striker (ST)</option>
                <option value="17">Second Striker (SS)</option>
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Preferred Foot *
              </label>
              <select
                required
                value={formData.preferred_foot}
                onChange={(e) => setFormData({ ...formData, preferred_foot: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Foot</option>
                <option value="left">Left</option>
                <option value="right">Right</option>
                <option value="both">Both</option>
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Height (cm) *
              </label>
              <input
                type="number"
                required
                min="150"
                max="220"
                value={formData.height_cm}
                onChange={(e) => setFormData({ ...formData, height_cm: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="e.g., 180"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Weight (kg) *
              </label>
              <input
                type="number"
                required
                min="50"
                max="120"
                value={formData.weight_kg}
                onChange={(e) => setFormData({ ...formData, weight_kg: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="e.g., 75"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Jersey Number *
              </label>
              <input
                type="number"
                required
                min="1"
                max="99"
                value={formData.shirt_number}
                onChange={(e) => setFormData({ ...formData, shirt_number: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
                placeholder="1-99"
              />
            </div>

            <div className="md:col-span-2">
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Initial Club *
              </label>
              <select
                required
                value={formData.club_id}
                onChange={(e) => setFormData({ ...formData, club_id: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              >
                <option value="">Select Club</option>
                {clubs.map((club) => (
                  <option key={club.id} value={club.id}>
                    {club.name}
                  </option>
                ))}
              </select>
              <p className="text-xs text-gray-500 mt-1">
                All players must start with a club. Cannot be free agent initially.
              </p>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Contract Start Date *
              </label>
              <input
                type="date"
                required
                value={formData.contract_start_date}
                onChange={(e) => setFormData({ ...formData, contract_start_date: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">
                Contract End Date *
              </label>
              <input
                type="date"
                required
                value={formData.contract_end_date}
                onChange={(e) => setFormData({ ...formData, contract_end_date: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900"
              />
              <p className="text-xs text-gray-500 mt-1">
                Must be after today's date
              </p>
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
              {loading ? 'Adding...' : 'Add Player'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
