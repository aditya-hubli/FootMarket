# ⚽ FootMarket

A comprehensive football transfer market replica built with Next.js and MySQL. Track players, clubs, transfers, and competitions with real-time statistics and an admin dashboard.

![Next.js](https://img.shields.io/badge/Next.js-16.0.0-black)
![React](https://img.shields.io/badge/React-19-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.0-orange)
![TypeScript](https://img.shields.io/badge/TypeScript-5-blue)

## 🚀 Features

### Public Features
- **Player Profiles**: Comprehensive player information with statistics, transfer history, and market values
- **Club Pages**: View club squads, transfers, and competition participation
- **Competition Listings**: Browse leagues and tournaments with participating clubs
- **Transfer Activity**: Track all player movements with fees and dates
- **Advanced Statistics**: Goals, assists, defensive stats, passing accuracy, and more

### Admin Dashboard
- **Player Management**: Add, edit, and manage player profiles
- **Club Management**: Manage clubs and their competition registrations
- **Transfer System**: Record player transfers with automatic contract updates
- **Competition Management**: Create and manage leagues and tournaments
- **Database Explorer**: Browse and inspect database tables and views directly

## 🛠️ Tech Stack

**Frontend:**
- Next.js 16.0.0 (App Router with Turbopack)
- React 19
- TypeScript
- Tailwind CSS
- Lucide Icons

**Backend:**
- Next.js API Routes
- MySQL 8.0
- JWT Authentication
- Stored Procedures & Triggers

**Database Features:**
- 11 normalized tables
- 5 optimized views
- Stored procedures for complex operations
- Triggers for data integrity
- Comprehensive statistics tracking

## 📦 Installation

### Prerequisites
- Node.js 18+ 
- MySQL 8.0+
- npm or yarn

### 1. Clone the repository
```bash
git clone https://github.com/yourusername/footmarket.git
cd footmarket
```

### 2. Set up the database
```bash
# Login to MySQL
mysql -u root -p

# Run the database setup scripts (in order)
source database/schema/001_create_database.sql
source database/schema/002_tables.sql
source database/schema/003_stored_procedures.sql
source database/triggers/001_essential_triggers.sql
source database/views/001_essential_views.sql
source database/seeds/001_seed_data.sql
```

### 3. Configure environment variables
```bash
cd frontend
cp .env.example .env.local
```

Edit `.env.local` with your database credentials:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=footmarket
JWT_SECRET=your-super-secret-jwt-key-min-32-chars
```

### 4. Install dependencies and run
```bash
npm install
npm run dev
```

Visit `http://localhost:3000`

## 📁 Project Structure

```
footmarket/
├── frontend/               # Next.js application
│   ├── app/               # App router pages
│   │   ├── admin/        # Admin dashboard
│   │   ├── api/          # API routes
│   │   ├── clubs/        # Club pages
│   │   ├── competitions/ # Competition pages
│   │   ├── players/      # Player pages
│   │   └── transfers/    # Transfer listings
│   ├── components/       # React components
│   │   └── admin/       # Admin-specific components
│   ├── lib/             # Utilities (db, auth)
│   └── public/          # Static assets
└── database/            # MySQL database
    ├── schema/         # Database structure
    ├── triggers/       # Database triggers
    ├── views/          # SQL views
    └── seeds/          # Sample data
```

## 🔐 Authentication

### Default Admin Account
- **Email**: `admin@footmarket.com`
- **Password**: `admin123`

⚠️ **Change this password in production!**

## 📊 Database Schema

### Core Tables
- `players` - Player information and physical attributes
- `clubs` - Club profiles and metadata
- `transfers` - Transfer records with fees
- `contracts` - Player-club contracts with shirt numbers
- `competitions` - Leagues and tournaments
- `player_statistics` - Comprehensive performance stats (17 metrics)
- `countries` - Nations and ISO codes
- `positions` - Playing positions (GK, DF, MF, FW)
- `seasons` - Season definitions
- `users` - Authentication

### Key Views
- `vw_player_profiles` - Enriched player data with current club
- `vw_club_profiles` - Club details with squad size
- `vw_current_squads` - Active players per club
- `vw_transfer_activity` - Transfer history with club names
- `vw_player_statistics` - Aggregated career stats

## 🎯 Key Features Explained

### Transfer System
Uses stored procedure `sp_record_transfer` to:
1. Create transfer record
2. Deactivate old contract automatically (via trigger)
3. Create new contract at destination club
4. Update player's current club

### Statistics Tracking
17 comprehensive metrics:
- **General**: Minutes played, cards
- **Goalkeeper**: Saves, clean sheets, penalties saved
- **Attacking**: Goals, assists, dribbles, chances created
- **Defensive**: Tackles, duels, aerials, interceptions, clearances
- **Passing**: Pass completion, key passes

### Admin Dashboard
Protected routes with JWT authentication:
- Role-based access control
- Session management with httpOnly cookies
- Secure API endpoints

## 🧪 Sample Data

The database includes:
- 50 players across different positions
- 11 clubs from various countries
- 7 competitions (EPL, La Liga, Bundesliga, etc.)
- 17 recorded transfers
- 105 statistics records with realistic data

## 🚀 Deployment

### Database
1. Create production MySQL database
2. Run schema scripts in order
3. Update connection pooling settings in `lib/db.ts`

### Frontend
1. Build the application:
```bash
cd frontend
npm run build
```

2. Set production environment variables

3. Deploy to Vercel, Netlify, or your preferred platform

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- Inspired by Transfermarkt
- Built with Next.js and MySQL
- Icons by Lucide

## 📧 Contact

For questions or feedback, please open an issue on GitHub.

---

Made with ⚽ by [Your Name]
