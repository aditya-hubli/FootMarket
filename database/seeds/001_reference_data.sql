-- ============================================================================
-- Seed Data for Minimal Schema
-- ============================================================================

USE footmarket;

-- Insert Countries
INSERT INTO countries (id, name, iso2) VALUES
(1, 'England', 'GB'),
(2, 'Spain', 'ES'),
(3, 'Germany', 'DE'),
(4, 'Italy', 'IT'),
(5, 'France', 'FR'),
(6, 'Portugal', 'PT'),
(7, 'Netherlands', 'NL'),
(8, 'Belgium', 'BE'),
(9, 'Brazil', 'BR'),
(10, 'Argentina', 'AR'),
(11, 'India', 'IN');

-- Insert Positions
INSERT INTO positions (id, code, name, category) VALUES
(1, 'GK', 'Goalkeeper', 'Goalkeeper'),
(2, 'RB', 'Right-Back', 'Defender'),
(3, 'RWB', 'Right Wing-Back', 'Defender'),
(4, 'CB', 'Centre-Back', 'Defender'),
(5, 'LB', 'Left-Back', 'Defender'),
(6, 'LWB', 'Left Wing-Back', 'Defender'),
(7, 'SW', 'Sweeper', 'Defender'),
(8, 'DM', 'Defensive Midfield', 'Midfielder'),
(9, 'CM', 'Central Midfield', 'Midfielder'),
(10, 'RM', 'Right Midfield', 'Midfielder'),
(11, 'LM', 'Left Midfield', 'Midfielder'),
(12, 'AM', 'Attacking Midfield', 'Midfielder'),
(13, 'RW', 'Right Winger', 'Attacker'),
(14, 'LW', 'Left Winger', 'Attacker'),
(15, 'CF', 'Centre-Forward', 'Attacker'),
(16, 'ST', 'Striker', 'Attacker'),
(17, 'SS', 'Second Striker', 'Attacker');

-- Insert Seasons
INSERT INTO seasons (id, name, start_date, end_date) VALUES
(1, '2023/24', '2023-08-01', '2024-05-31'),
(2, '2024/25', '2024-08-01', '2025-05-31'),
(3, '2025/26', '2025-08-01', '2026-05-31');

-- Insert Competitions
INSERT INTO competitions (id, name, short_name, country_id, type, tier) VALUES
(1, 'Premier League', 'EPL', 1, 'league', 1),
(2, 'La Liga', 'La Liga', 2, 'league', 1),
(3, 'Bundesliga', 'Bundesliga', 3, 'league', 1),
(4, 'Serie A', 'Serie A', 4, 'league', 1),
(5, 'Ligue 1', 'Ligue 1', 5, 'league', 1),
(6, 'UEFA Champions League', 'UCL', NULL, 'international', 1),
(7, 'Indian Super League', 'ISL', 11, 'league', 1);

-- Insert admin user (password: admin123)
-- Hash generated with: bcrypt.hashSync('admin123', 10)
INSERT INTO users (email, password_hash, full_name, role, is_active) VALUES
('admin@footmarket.com', '$2b$10$70l1H0Ey3WOA0e7l0LAYUemAKImXok38y13hjEpS1n/hWAKHNk8sa', 'Admin User', 'admin', TRUE)
ON DUPLICATE KEY UPDATE 
    password_hash = VALUES(password_hash),
    full_name = VALUES(full_name),
    role = VALUES(role),
    is_active = VALUES(is_active);

SELECT 'Seed data inserted successfully!' AS Status;

-- Show counts
SELECT 'Countries' AS TableName, COUNT(*) AS RecordCount FROM countries
UNION ALL
SELECT 'Positions', COUNT(*) FROM positions
UNION ALL
SELECT 'Seasons', COUNT(*) FROM seasons
UNION ALL
SELECT 'Competitions', COUNT(*) FROM competitions
UNION ALL
SELECT 'Users', COUNT(*) FROM users;
