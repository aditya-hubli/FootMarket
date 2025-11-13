'use client';

import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { useState, useEffect } from 'react';
import { Search, Menu, X, LogIn, LogOut, UserCircle, Settings } from 'lucide-react';

export default function Header() {
  const router = useRouter();
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [user, setUser] = useState<any>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    checkAuth();
  }, []);

  const checkAuth = async () => {
    try {
      const response = await fetch('/api/auth/session');
      if (response.ok) {
        const data = await response.json();
        if (data.authenticated) {
          setUser(data.user);
        }
      }
    } catch (error) {
      console.error('Auth check failed:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleLogout = async () => {
    try {
      await fetch('/api/auth/logout', { method: 'POST' });
      setUser(null);
      router.push('/login');
    } catch (error) {
      console.error('Logout failed:', error);
    }
  };

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    if (searchQuery.trim()) {
      router.push(`/players?search=${encodeURIComponent(searchQuery)}`);
      setSearchQuery('');
    }
  };

  return (
    <header className="bg-[#0f172a] text-white shadow-lg sticky top-0 z-50">
      <div className="container mx-auto px-4">
        {/* Top Bar */}
        <div className="flex items-center justify-between py-3 border-b border-blue-800">
          <Link href="/" className="flex items-center space-x-2">
            <div className="w-10 h-10 bg-blue-600 rounded-full flex items-center justify-center">
              <span className="text-white font-bold text-xl">FM</span>
            </div>
            <span className="text-xl font-bold hidden sm:block">FootMarket</span>
          </Link>

          {/* Mobile Menu Button */}
          <button
            className="md:hidden"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
          >
            {mobileMenuOpen ? <X className="w-6 h-6" /> : <Menu className="w-6 h-6" />}
          </button>
        </div>

        {/* Navigation - Desktop */}
        <nav className="hidden md:flex items-center space-x-6 py-3 text-sm font-medium">
          <Link href="/" className="hover:text-blue-300 transition">
            Home
          </Link>
          <Link href="/players" className="hover:text-blue-300 transition">
            Players
          </Link>
          <Link href="/clubs" className="hover:text-blue-300 transition">
            Clubs
          </Link>
          <Link href="/transfers" className="hover:text-blue-300 transition">
            Transfers
          </Link>
          <Link href="/competitions" className="hover:text-blue-300 transition">
            Competitions
          </Link>
          
          {/* Auth Section */}
          <div className="ml-auto flex items-center space-x-4">
            {loading ? (
              <div className="text-gray-400 text-sm">Loading...</div>
            ) : user ? (
              <>
                {user.role === 'admin' && (
                  <Link 
                    href="/admin" 
                    className="flex items-center space-x-1 hover:text-blue-300 transition"
                  >
                    <Settings className="w-4 h-4" />
                    <span>Admin</span>
                  </Link>
                )}
                <div className="flex items-center space-x-2 text-gray-300">
                  <UserCircle className="w-5 h-5" />
                  <span className="text-sm">{user.email}</span>
                </div>
                <button
                  onClick={handleLogout}
                  className="flex items-center space-x-1 hover:text-red-400 transition"
                >
                  <LogOut className="w-4 h-4" />
                  <span>Logout</span>
                </button>
              </>
            ) : (
              <Link 
                href="/login" 
                className="flex items-center space-x-1 bg-blue-600 hover:bg-blue-700 px-4 py-2 rounded transition"
              >
                <LogIn className="w-4 h-4" />
                <span>Login</span>
              </Link>
            )}
          </div>
        </nav>
      </div>

      {/* Mobile Menu */}
      {mobileMenuOpen && (
        <div className="md:hidden bg-[#0f172a] border-t border-blue-800">
          <nav className="flex flex-col space-y-2 p-4">
            <Link 
              href="/" 
              className="py-2 px-4 hover:bg-blue-800 rounded transition"
              onClick={() => setMobileMenuOpen(false)}
            >
              Home
            </Link>
            <Link 
              href="/players" 
              className="py-2 px-4 hover:bg-blue-800 rounded transition"
              onClick={() => setMobileMenuOpen(false)}
            >
              Players
            </Link>
            <Link 
              href="/clubs" 
              className="py-2 px-4 hover:bg-blue-800 rounded transition"
              onClick={() => setMobileMenuOpen(false)}
            >
              Clubs
            </Link>
            <Link 
              href="/transfers" 
              className="py-2 px-4 hover:bg-blue-800 rounded transition"
              onClick={() => setMobileMenuOpen(false)}
            >
              Transfers
            </Link>
            <Link 
              href="/competitions" 
              className="py-2 px-4 hover:bg-blue-800 rounded transition"
              onClick={() => setMobileMenuOpen(false)}
            >
              Competitions
            </Link>
          </nav>
        </div>
      )}
    </header>
  );
}
