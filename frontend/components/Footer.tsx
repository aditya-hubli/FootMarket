export default function Footer() {
  return (
    <footer className="bg-gray-900 text-gray-400 mt-16">
      <div className="container mx-auto px-4 py-8">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          <div>
            <h3 className="text-white font-bold mb-4">Transfermarkt Replica</h3>
            <p className="text-sm">
              A demonstration project replicating the Transfermarkt football database and website.
            </p>
          </div>
          
          <div>
            <h4 className="text-white font-semibold mb-4">Quick Links</h4>
            <ul className="space-y-2 text-sm">
              <li><a href="/players" className="hover:text-white transition">Players</a></li>
              <li><a href="/clubs" className="hover:text-white transition">Clubs</a></li>
              <li><a href="/transfers" className="hover:text-white transition">Transfers</a></li>
              <li><a href="/competitions" className="hover:text-white transition">Competitions</a></li>
            </ul>
          </div>
          
          <div>
            <h4 className="text-white font-semibold mb-4">About</h4>
            <ul className="space-y-2 text-sm">
              <li><a href="#" className="hover:text-white transition">About This Project</a></li>
              <li><a href="#" className="hover:text-white transition">Database Schema</a></li>
              <li><a href="#" className="hover:text-white transition">GitHub Repository</a></li>
            </ul>
          </div>
          
          <div>
            <h4 className="text-white font-semibold mb-4">Legal</h4>
            <ul className="space-y-2 text-sm">
              <li className="text-xs">This is a demonstration project.</li>
              <li className="text-xs">All data is placeholder/sample data.</li>
              <li className="text-xs">Not affiliated with Transfermarkt.</li>
            </ul>
          </div>
        </div>
        
        <div className="border-t border-gray-800 mt-8 pt-6 text-center text-sm">
          <p>&copy; 2025 Transfermarkt Replica. Educational Project Only.</p>
        </div>
      </div>
    </footer>
  );
}
