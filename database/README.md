# Transfermarkt Replica - MySQL Database

Production-grade MySQL database schema for a football (soccer) transfer market tracking application, covering all core database concepts including normalization, indexing, partitioning, replication, transactions, views, stored procedures, triggers, and data quality management.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Quick Start](#quick-start)
- [Database Structure](#database-structure)
- [Core Concepts Covered](#core-concepts-covered)
- [Installation](#installation)
- [Usage Examples](#usage-examples)
- [Performance Optimization](#performance-optimization)
- [Backup and Recovery](#backup-and-recovery)
- [Data Ingestion](#data-ingestion)
- [API Integration](#api-integration)
- [Troubleshooting](#troubleshooting)

## 🎯 Overview

This database schema replicates the core functionality of Transfermarkt, the world's leading football transfer market platform. It tracks:

- **Players**: 10,000+ professional footballers with detailed profiles
- **Clubs**: Global football teams and organizations
- **Transfers**: Historical and current player movements
- **Market Values**: Time-series valuation data
- **Matches & Statistics**: Performance tracking
- **Contracts**: Player-club relationships
- **Injuries**: Medical records
- **Agents & Managers**: Supporting entities

**Technology Stack:**
- MySQL 8.0+
- InnoDB storage engine
- UTF-8 MB4 character set
- JSON support for flexible data

## ✨ Features

### Data Management
- ✅ Comprehensive player profiles with career history
- ✅ Club squads and transfer activity tracking
- ✅ Historical market value trends
- ✅ Match statistics and performance analytics
- ✅ Injury tracking and availability status
- ✅ Multi-nationality and dual citizenship support

### Database Features
- ✅ **Normalization**: 3NF compliant schema
- ✅ **Indexing**: Full-text, B-tree, composite, covering indexes
- ✅ **Partitioning**: Range partitioning for time-series data
- ✅ **Views**: Materialized-style views for complex queries
- ✅ **Stored Procedures**: Reusable business logic
- ✅ **Triggers**: Data validation and audit logging
- ✅ **Transactions**: ACID compliance with isolation
- ✅ **JSON Support**: Flexible schema for varied sources
- ✅ **Foreign Keys**: Referential integrity enforcement
- ✅ **Audit Trail**: Complete change history

### Performance
- ✅ Query optimization with strategic indexes
- ✅ Partition pruning for large tables
- ✅ Covering indexes to reduce I/O
- ✅ Read replica support
- ✅ Connection pooling ready

### Data Quality
- ✅ Deduplication strategies
- ✅ Data validation triggers
- ✅ Quality issue tracking
- ✅ Provenance tracking (data source recording)
- ✅ Conflict resolution mechanisms

## 🚀 Quick Start

### Prerequisites
- MySQL Server 8.0 or higher
- MySQL Workbench (recommended) or mysql CLI
- Administrator/root access

### 5-Minute Setup

1. **Clone/Download** this database folder

2. **Open MySQL Workbench** and connect to your server

3. **Run scripts in order:**
   ```sql
   -- Step 1: Create database
   Source: migrations/001_create_database.sql
   
   -- Step 2: Create tables
   Source: migrations/002_create_tables.sql
   
   -- Step 3: Create indexes
   Source: migrations/003_create_indexes.sql
   
   -- Step 4: Seed reference data
   Source: seeds/001_seed_reference_data.sql
   
   -- Step 5: (Optional) Load sample data for testing
   Source: seeds/002_seed_sample_data.sql
   ```

4. **Verify installation:**
   ```sql
   USE transfermarkt_replica;
   SELECT * FROM vw_player_profiles LIMIT 5;
   ```

📖 **Detailed instructions**: See [00_SETUP_INSTRUCTIONS.md](./00_SETUP_INSTRUCTIONS.md)

## 📊 Database Structure

### Core Tables (20+)

| Category | Tables |
|----------|--------|
| **Core Entities** | `players`, `clubs`, `transfers`, `contracts`, `market_values` |
| **Matches & Stats** | `matches`, `player_match_stats`, `player_season_stats` |
| **Reference Data** | `countries`, `positions`, `competitions`, `seasons`, `stadiums` |
| **Supporting** | `injuries`, `agents`, `managers`, `media` |
| **Data Management** | `raw_ingest`, `audit_log`, `data_quality_issues` |
| **Admin** | `users`, `user_sessions`, `system_settings` |

### Key Views (6)

- `vw_player_profiles` - Complete player information
- `vw_club_profiles` - Club details with squad summary
- `vw_transfer_activity` - Recent transfers with full context
- `vw_market_value_trends` - Historical value tracking
- `vw_current_squads` - Active players per club
- `vw_top_players_by_value` - Leaderboard

### Stored Procedures (6)

- `sp_get_player_profile` - Retrieve complete player data
- `sp_search_players` - Fuzzy name search with filters
- `sp_upsert_player` - Insert or update player (ETL)
- `sp_upsert_market_value` - Update valuations
- `sp_get_club_squad` - Club squad with stats
- `sp_calculate_player_season_stats` - Aggregate match stats

### Triggers (5)

- Auto-generate SEO-friendly slugs
- Audit logging on updates
- Data validation (transfers, contracts)
- Auto-calculate derived fields (minutes played)

## 🎓 Core Concepts Covered

This database demonstrates all major database concepts:

### 1. **Schema Design & Normalization**
- Third Normal Form (3NF) compliance
- Minimal data redundancy
- Clear entity relationships
- Strategic denormalization for performance

### 2. **Indexing Strategies**
```sql
-- B-tree indexes on foreign keys
CREATE INDEX ix_transfers_player ON transfers(player_id);

-- Full-text indexes for search
CREATE FULLTEXT INDEX ft_players_name ON players(full_name, known_as);

-- Composite indexes for filtering
CREATE INDEX ix_transfers_player_date ON transfers(player_id, transfer_date);

-- Covering indexes (include columns)
CREATE INDEX ix_players_list_covering ON players(id, full_name, birth_date, primary_position_id);

-- Generated column indexes (for JSON)
ALTER TABLE players ADD COLUMN primary_nationality VARCHAR(3) 
  GENERATED ALWAYS AS (JSON_UNQUOTE(JSON_EXTRACT(nationality, '$[0]'))) STORED,
  ADD INDEX ix_primary_nationality (primary_nationality);
```

### 3. **Partitioning**
```sql
-- Range partitioning by year for matches
CREATE TABLE matches (...) 
PARTITION BY RANGE (YEAR(match_date)) (
  PARTITION p2020 VALUES LESS THAN (2021),
  PARTITION p2021 VALUES LESS THAN (2022),
  PARTITION pmax VALUES LESS THAN MAXVALUE
);

-- Benefits: faster queries, easier archival, maintenance windows
```

### 4. **Transactions & Isolation**
```sql
START TRANSACTION;

-- Complex multi-table update (player merge)
UPDATE transfers SET player_id = @new_id WHERE player_id = @old_id;
UPDATE contracts SET player_id = @new_id WHERE player_id = @old_id;
INSERT INTO audit_log (...) VALUES (...);

COMMIT;
```

### 5. **Views**
```sql
-- Complex view for player profiles (joins 5+ tables)
CREATE VIEW vw_player_profiles AS
SELECT p.*, 
  (SELECT market_value FROM market_values WHERE player_id = p.id ORDER BY as_of_date DESC LIMIT 1) AS latest_value,
  (SELECT name FROM clubs JOIN contracts ON club_id = clubs.id WHERE player_id = p.id AND is_active = TRUE) AS current_club
FROM players p;
```

### 6. **Stored Procedures**
```sql
-- Encapsulate business logic
DELIMITER $$
CREATE PROCEDURE sp_search_players(
  IN p_search_term VARCHAR(255),
  IN p_limit INT
)
BEGIN
  SELECT * FROM vw_player_profiles
  WHERE MATCH(full_name, known_as) AGAINST(p_search_term IN NATURAL LANGUAGE MODE)
  LIMIT p_limit;
END$$
DELIMITER ;
```

### 7. **Triggers**
```sql
-- Auto-generate slugs before insert
CREATE TRIGGER trg_players_before_insert
BEFORE INSERT ON players
FOR EACH ROW
BEGIN
  IF NEW.canonical_slug IS NULL THEN
    SET NEW.canonical_slug = LOWER(REPLACE(NEW.full_name, ' ', '-'));
  END IF;
END;
```

### 8. **Constraints**
```sql
-- Foreign keys
FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE

-- Unique constraints
UNIQUE KEY (player_id, as_of_date)

-- Check constraints (via triggers)
-- Validates transfer_date logic, contract dates, etc.
```

### 9. **JSON Support**
```sql
-- Store flexible data
ALTER TABLE players ADD COLUMN nationality JSON DEFAULT NULL;

-- Insert JSON array
INSERT INTO players (full_name, nationality) 
VALUES ('John Doe', JSON_ARRAY('ENG', 'IRL'));

-- Query JSON
SELECT * FROM players WHERE JSON_CONTAINS(nationality, '"BRA"');
```

### 10. **Full-Text Search**
```sql
-- Create full-text index
CREATE FULLTEXT INDEX ft_players_name ON players(full_name, known_as);

-- Natural language search
SELECT * FROM players 
WHERE MATCH(full_name, known_as) AGAINST('Messi' IN NATURAL LANGUAGE MODE);

-- Boolean mode search
SELECT * FROM players 
WHERE MATCH(full_name, known_as) AGAINST('+Cristiano +Ronaldo' IN BOOLEAN MODE);
```

### 11. **Audit Logging**
```sql
-- Every change tracked
INSERT INTO audit_log (entity_type, entity_id, action, old_values, new_values)
VALUES ('players', 123, 'update', 
  JSON_OBJECT('height_cm', 180), 
  JSON_OBJECT('height_cm', 182));
```

### 12. **Data Provenance**
```sql
-- Track data source
INSERT INTO raw_ingest (source_name, source_url, payload)
VALUES ('wikidata', 'https://...', '{"name": "..."}');

-- Link to canonical data
INSERT INTO players (..., source) VALUES (..., 'wikidata_Q12345');
```

## 💾 Installation

### Option 1: MySQL Workbench (Recommended)

1. Open MySQL Workbench
2. Connect to your MySQL server
3. File → Run SQL Script
4. Select and run each file in `migrations/` folder in order
5. Run view, procedure, and trigger files
6. Run seed files

### Option 2: Command Line

```bash
# Windows PowerShell
mysql -u root -p < "database\migrations\001_create_database.sql"
mysql -u root -p < "database\migrations\002_create_tables.sql"
mysql -u root -p < "database\migrations\003_create_indexes.sql"
mysql -u root -p < "database\seeds\001_seed_reference_data.sql"

# Linux/Mac
mysql -u root -p < database/migrations/001_create_database.sql
mysql -u root -p < database/migrations/002_create_tables.sql
# ... etc
```

### Option 3: Automated Script

Create `setup.bat` (Windows) or `setup.sh` (Linux/Mac):

```bash
#!/bin/bash
for file in migrations/*.sql; do
  mysql -u root -p transfermarkt_replica < "$file"
done
for file in views/*.sql; do
  mysql -u root -p transfermarkt_replica < "$file"
done
# ... etc
```

## 📖 Usage Examples

### Query Player Profile
```sql
-- By ID
SELECT * FROM vw_player_profiles WHERE id = 1;

-- By slug (SEO URL)
SELECT * FROM vw_player_profiles WHERE canonical_slug = 'cristiano-ronaldo';

-- Using stored procedure (includes career history)
CALL sp_get_player_profile(1, NULL);
```

### Search Players
```sql
-- Full-text search
CALL sp_search_players('Messi', NULL, NULL, NULL, NULL, FALSE, 10, 0);

-- Filter by position and nationality
SELECT * FROM vw_player_profiles
WHERE position = 'Striker'
  AND primary_nationality = 'BRA'
ORDER BY latest_market_value DESC
LIMIT 20;
```

### Transfer Activity
```sql
-- Recent transfers
SELECT * FROM vw_transfer_activity
WHERE transfer_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY transfer_date DESC;

-- Most expensive transfers this season
SELECT * FROM vw_transfer_activity
WHERE season_name = '2024/25'
  AND fee_amount IS NOT NULL
ORDER BY fee_amount DESC
LIMIT 10;
```

### Market Value Trends
```sql
-- Player value history
SELECT * FROM vw_market_value_trends
WHERE player_id = 1
ORDER BY as_of_date DESC;

-- Biggest value increases
SELECT player_name, value_change_percent, market_value
FROM vw_market_value_trends
WHERE value_change_percent > 20
ORDER BY value_change_percent DESC;
```

### Club Squad
```sql
-- Current squad
CALL sp_get_club_squad(1, NULL, NULL);

-- Or via view
SELECT * FROM vw_current_squads
WHERE club_id = 1
ORDER BY position_category, shirt_number;
```

📚 **More examples**: See [queries/sample_queries.sql](./queries/sample_queries.sql)

## ⚡ Performance Optimization

### Query Optimization Tips

1. **Use Indexes Wisely**
   ```sql
   -- Check index usage
   EXPLAIN SELECT * FROM players WHERE full_name LIKE '%Ronaldo%';
   
   -- Add index if needed
   CREATE INDEX ix_name ON players(full_name);
   ```

2. **Leverage Covering Indexes**
   ```sql
   -- Index includes all needed columns
   CREATE INDEX ix_covering ON players(id, full_name, birth_date, primary_position_id);
   ```

3. **Use Prepared Statements**
   ```sql
   PREPARE stmt FROM 'SELECT * FROM players WHERE id = ?';
   SET @id = 1;
   EXECUTE stmt USING @id;
   ```

4. **Partition Pruning**
   ```sql
   -- Query specific partition
   SELECT * FROM matches PARTITION (p2024)
   WHERE match_date BETWEEN '2024-01-01' AND '2024-12-31';
   ```

5. **Analyze Tables Regularly**
   ```sql
   ANALYZE TABLE players, clubs, transfers;
   ```

### Configuration Tuning

Edit `my.cnf` or `my.ini`:

```ini
[mysqld]
# InnoDB buffer pool (set to 70-80% of available RAM)
innodb_buffer_pool_size = 2G

# Log file size
innodb_log_file_size = 512M

# Query cache (if using MySQL 5.7)
query_cache_size = 64M

# Connection limits
max_connections = 200
```

## 💾 Backup and Recovery

### Full Backup (mysqldump)

```bash
# Windows PowerShell
mysqldump -u root -p transfermarkt_replica > "backup_$(Get-Date -Format 'yyyyMMdd').sql"

# Linux/Mac
mysqldump -u root -p transfermarkt_replica > backup_$(date +%Y%m%d).sql
```

### Restore from Backup

```bash
mysql -u root -p transfermarkt_replica < backup_20241024.sql
```

### Point-in-Time Recovery

1. Enable binary logging in `my.cnf`:
   ```ini
   log-bin = mysql-bin
   expire_logs_days = 7
   ```

2. Restore base backup + apply bin logs:
   ```bash
   mysql -u root -p transfermarkt_replica < base_backup.sql
   mysqlbinlog mysql-bin.000001 | mysql -u root -p transfermarkt_replica
   ```

### Automated Backups

Create scheduled task (Windows) or cron job (Linux):

```bash
# Daily backup at 2 AM
0 2 * * * /usr/bin/mysqldump -u backup_user -p'password' transfermarkt_replica > /backups/tm_$(date +\%Y\%m\%d).sql
```

## 🔄 Data Ingestion

### ETL Pipeline Overview

1. **Extract**: Scrape/fetch from sources (Wikidata, FBref, APIs)
2. **Load Raw**: Store in `raw_ingest` table
3. **Transform**: Parse and map to canonical schema
4. **Upsert**: Insert or update using stored procedures
5. **Audit**: Log changes in `audit_log`

### Example: Ingest Player Data

```sql
-- 1. Store raw data
INSERT INTO raw_ingest (source_name, source_url, payload, entity_type)
VALUES (
  'wikidata',
  'https://www.wikidata.org/wiki/Q123456',
  '{"name": "Lionel Messi", "birthDate": "1987-06-24", ...}',
  'player'
);

-- 2. Parse and upsert
CALL sp_upsert_player(
  'wikidata_Q123456',           -- external_id
  'Lionel Andrés Messi',        -- full_name
  'Lionel Messi',               -- known_as
  '1987-06-24',                 -- birth_date
  'Rosario, Argentina',         -- birth_place
  JSON_ARRAY('ARG'),            -- nationality
  170,                          -- height_cm
  72,                           -- weight_kg
  'Left',                       -- preferred_foot
  'RW',                         -- position_code
  'lionel-messi',               -- slug
  'wikidata_Q123456',           -- source
  @player_id,                   -- OUT: returned player_id
  @action                       -- OUT: 'INSERT' or 'UPDATE'
);

-- 3. Add market value
CALL sp_upsert_market_value(
  @player_id,
  CURDATE(),
  50000000.00,
  'EUR',
  'transfermarkt',
  NULL
);

-- 4. Mark raw data as processed
UPDATE raw_ingest SET processed = TRUE WHERE id = LAST_INSERT_ID();
```

### Deduplication Strategy

```sql
-- Find potential duplicates
SELECT full_name, birth_date, COUNT(*) as count
FROM players
GROUP BY full_name, birth_date
HAVING count > 1;

-- Merge duplicates (manual review recommended)
START TRANSACTION;
UPDATE transfers SET player_id = @keep_id WHERE player_id = @remove_id;
UPDATE contracts SET player_id = @keep_id WHERE player_id = @remove_id;
UPDATE market_values SET player_id = @keep_id WHERE player_id = @remove_id;
INSERT INTO audit_log (...) VALUES (...);
DELETE FROM players WHERE id = @remove_id;
COMMIT;
```

## 🔌 API Integration

### Connection String Examples

**Node.js (mysql2)**
```javascript
const mysql = require('mysql2/promise');

const pool = mysql.createPool({
  host: 'localhost',
  user: 'tm_app',
  password: 'password',
  database: 'transfermarkt_replica',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});

// Query example
const [rows] = await pool.query(
  'SELECT * FROM vw_player_profiles WHERE id = ?',
  [playerId]
);
```

**Python (PyMySQL)**
```python
import pymysql

connection = pymysql.connect(
    host='localhost',
    user='tm_app',
    password='password',
    database='transfermarkt_replica',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

with connection.cursor() as cursor:
    cursor.execute("SELECT * FROM vw_player_profiles WHERE id = %s", (player_id,))
    result = cursor.fetchone()
```

**FastAPI Example**
```python
from fastapi import FastAPI
from databases import Database

DATABASE_URL = "mysql://tm_app:password@localhost/transfermarkt_replica"
database = Database(DATABASE_URL)

app = FastAPI()

@app.on_event("startup")
async def startup():
    await database.connect()

@app.get("/players/{player_id}")
async def get_player(player_id: int):
    query = "SELECT * FROM vw_player_profiles WHERE id = :id"
    return await database.fetch_one(query=query, values={"id": player_id})
```

## 🔧 Troubleshooting

### Common Issues

**Issue**: "Table doesn't exist"
```sql
-- Check if database is selected
SELECT DATABASE();  -- Should return 'transfermarkt_replica'

-- If not, switch to it
USE transfermarkt_replica;
```

**Issue**: "Duplicate entry" error
```sql
-- Check unique constraints
SHOW INDEX FROM players WHERE Non_unique = 0;

-- Use ON DUPLICATE KEY UPDATE
INSERT INTO market_values (...) VALUES (...)
ON DUPLICATE KEY UPDATE market_value = VALUES(market_value);
```

**Issue**: Slow queries
```sql
-- Check execution plan
EXPLAIN SELECT * FROM vw_player_profiles WHERE full_name LIKE '%Messi%';

-- Add missing index
CREATE INDEX ix_name ON players(full_name);

-- Analyze table statistics
ANALYZE TABLE players;
```

**Issue**: "Lost connection to MySQL server"
```sql
-- Increase timeout in my.cnf
[mysqld]
wait_timeout = 28800
interactive_timeout = 28800
max_allowed_packet = 64M
```

### Performance Debugging

```sql
-- Show running queries
SHOW PROCESSLIST;

-- Kill long-running query
KILL QUERY <process_id>;

-- Check table sizes
SELECT 
  TABLE_NAME,
  ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024 / 1024, 2) AS size_mb
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'transfermarkt_replica'
ORDER BY (DATA_LENGTH + INDEX_LENGTH) DESC;

-- Check index usage
SELECT * FROM sys.schema_unused_indexes WHERE object_schema = 'transfermarkt_replica';
```

## 📁 File Structure

```
database/
├── 00_SETUP_INSTRUCTIONS.md      # Quick start guide
├── README.md                       # This file
├── ER_DIAGRAM.md                   # Entity relationship documentation
│
├── migrations/                     # Schema definition (run in order)
│   ├── 001_create_database.sql
│   ├── 002_create_tables.sql
│   ├── 003_create_indexes.sql
│   └── 004_create_partitions.sql
│
├── views/                          # Database views
│   ├── 001_player_profile_view.sql
│   ├── 002_club_profile_view.sql
│   ├── 003_transfer_activity_view.sql
│   ├── 004_market_value_trends_view.sql
│   ├── 005_current_squads_view.sql
│   └── 006_top_players_by_value_view.sql
│
├── stored_procedures/              # Reusable procedures
│   ├── 001_sp_get_player_profile.sql
│   ├── 002_sp_search_players.sql
│   ├── 003_sp_upsert_player.sql
│   ├── 004_sp_upsert_market_value.sql
│   ├── 005_sp_get_club_squad.sql
│   └── 006_sp_calculate_player_season_stats.sql
│
├── triggers/                       # Automated actions
│   ├── 001_trg_players_slug.sql
│   ├── 002_trg_clubs_slug.sql
│   ├── 003_trg_audit_player_updates.sql
│   ├── 004_trg_calculate_minutes.sql
│   └── 005_trg_validate_transfers.sql
│
├── seeds/                          # Initial data
│   ├── 001_seed_reference_data.sql  # Countries, positions, competitions
│   └── 002_seed_sample_data.sql     # Sample players/clubs for testing
│
└── queries/                        # Example queries
    └── sample_queries.sql          # 40+ example queries
```

## 🤝 Contributing

This is a learning/reference project. Suggested improvements:

- Additional views for analytics
- More stored procedures for complex operations
- Extended sample data
- Performance benchmarks
- Migration to PostgreSQL version
- Docker compose setup

## 📄 License

This database schema is provided as-is for educational and development purposes. When using real football data, ensure compliance with data provider terms of service and applicable laws.

## 🙏 Acknowledgments

- Inspired by Transfermarkt.com
- Uses public data sources: Wikidata, FBref, Football-Data.org
- Built with MySQL best practices

## 📞 Support

- Review `00_SETUP_INSTRUCTIONS.md` for setup help
- Check `ER_DIAGRAM.md` for schema understanding
- See `queries/sample_queries.sql` for usage examples
- Open an issue for bugs or questions

---

**Built with ❤️ for football fans and database learners**
