-- ============================================================================
-- Seed Reference Data - Countries, Positions, Competitions
-- ============================================================================
-- Version: 1.0
-- Date: 2024-10-24
-- Description: Loads essential reference data needed for the application
-- ============================================================================

USE transfermarkt_replica;

-- ============================================================================
-- SEED: Countries (Top football nations)
-- ============================================================================

INSERT INTO countries (iso2, iso3, name, continent) VALUES
-- Europe
('GB', 'ENG', 'England', 'Europe'),
('ES', 'ESP', 'Spain', 'Europe'),
('DE', 'GER', 'Germany', 'Europe'),
('IT', 'ITA', 'Italy', 'Europe'),
('FR', 'FRA', 'France', 'Europe'),
('PT', 'POR', 'Portugal', 'Europe'),
('NL', 'NED', 'Netherlands', 'Europe'),
('BE', 'BEL', 'Belgium', 'Europe'),
('CH', 'SUI', 'Switzerland', 'Europe'),
('AT', 'AUT', 'Austria', 'Europe'),
('PL', 'POL', 'Poland', 'Europe'),
('CZ', 'CZE', 'Czech Republic', 'Europe'),
('HR', 'CRO', 'Croatia', 'Europe'),
('RS', 'SRB', 'Serbia', 'Europe'),
('UA', 'UKR', 'Ukraine', 'Europe'),
('TR', 'TUR', 'Turkey', 'Europe'),
('SE', 'SWE', 'Sweden', 'Europe'),
('NO', 'NOR', 'Norway', 'Europe'),
('DK', 'DEN', 'Denmark', 'Europe'),
('RU', 'RUS', 'Russia', 'Europe'),
('GR', 'GRE', 'Greece', 'Europe'),
('RO', 'ROU', 'Romania', 'Europe'),
('IE', 'IRL', 'Ireland', 'Europe'),
('GB', 'SCO', 'Scotland', 'Europe'),
('GB', 'WAL', 'Wales', 'Europe'),

-- South America
('AR', 'ARG', 'Argentina', 'South America'),
('BR', 'BRA', 'Brazil', 'South America'),
('UY', 'URU', 'Uruguay', 'South America'),
('CL', 'CHI', 'Chile', 'South America'),
('CO', 'COL', 'Colombia', 'South America'),
('PE', 'PER', 'Peru', 'South America'),
('EC', 'ECU', 'Ecuador', 'South America'),
('PY', 'PAR', 'Paraguay', 'South America'),
('VE', 'VEN', 'Venezuela', 'South America'),

-- North/Central America
('US', 'USA', 'United States', 'North America'),
('MX', 'MEX', 'Mexico', 'North America'),
('CA', 'CAN', 'Canada', 'North America'),
('CR', 'CRC', 'Costa Rica', 'North America'),
('JM', 'JAM', 'Jamaica', 'North America'),

-- Africa
('SN', 'SEN', 'Senegal', 'Africa'),
('NG', 'NGA', 'Nigeria', 'Africa'),
('CM', 'CMR', 'Cameroon', 'Africa'),
('GH', 'GHA', 'Ghana', 'Africa'),
('CI', 'CIV', 'Ivory Coast', 'Africa'),
('EG', 'EGY', 'Egypt', 'Africa'),
('MA', 'MAR', 'Morocco', 'Africa'),
('DZ', 'ALG', 'Algeria', 'Africa'),
('ZA', 'RSA', 'South Africa', 'Africa'),

-- Asia
('JP', 'JPN', 'Japan', 'Asia'),
('KR', 'KOR', 'South Korea', 'Asia'),
('IR', 'IRN', 'Iran', 'Asia'),
('SA', 'KSA', 'Saudi Arabia', 'Asia'),
('AU', 'AUS', 'Australia', 'Asia'),
('CN', 'CHN', 'China', 'Asia')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: Positions
-- ============================================================================

INSERT INTO positions (code, name, category, display_order) VALUES
-- Goalkeepers
('GK', 'Goalkeeper', 'Goalkeeper', 1),

-- Defenders
('RB', 'Right-Back', 'Defender', 2),
('RWB', 'Right Wing-Back', 'Defender', 3),
('CB', 'Centre-Back', 'Defender', 4),
('LB', 'Left-Back', 'Defender', 5),
('LWB', 'Left Wing-Back', 'Defender', 6),
('SW', 'Sweeper', 'Defender', 7),

-- Midfielders
('DM', 'Defensive Midfield', 'Midfielder', 10),
('CM', 'Central Midfield', 'Midfielder', 11),
('RM', 'Right Midfield', 'Midfielder', 12),
('LM', 'Left Midfield', 'Midfielder', 13),
('AM', 'Attacking Midfield', 'Midfielder', 14),

-- Attackers
('RW', 'Right Winger', 'Attacker', 20),
('LW', 'Left Winger', 'Attacker', 21),
('CF', 'Centre-Forward', 'Attacker', 22),
('ST', 'Striker', 'Attacker', 23),
('SS', 'Second Striker', 'Attacker', 24)
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: Seasons
-- ============================================================================

INSERT INTO seasons (name, start_date, end_date, is_current) VALUES
('2020/21', '2020-08-01', '2021-06-30', FALSE),
('2021/22', '2021-08-01', '2022-06-30', FALSE),
('2022/23', '2022-08-01', '2023-06-30', FALSE),
('2023/24', '2023-08-01', '2024-06-30', FALSE),
('2024/25', '2024-08-01', '2025-06-30', TRUE)
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: Major Competitions
-- ============================================================================

INSERT INTO competitions (name, short_name, country_id, type, tier, season_format) 
SELECT 'Premier League', 'PL', c.id, 'league', 1, 'YYYY/YY'
FROM countries c WHERE c.iso3 = 'ENG'
UNION ALL
SELECT 'La Liga', 'La Liga', c.id, 'league', 1, 'YYYY/YY'
FROM countries c WHERE c.iso3 = 'ESP'
UNION ALL
SELECT 'Bundesliga', 'Bundesliga', c.id, 'league', 1, 'YYYY/YY'
FROM countries c WHERE c.iso3 = 'GER'
UNION ALL
SELECT 'Serie A', 'Serie A', c.id, 'league', 1, 'YYYY/YY'
FROM countries c WHERE c.iso3 = 'ITA'
UNION ALL
SELECT 'Ligue 1', 'Ligue 1', c.id, 'league', 1, 'YYYY/YY'
FROM countries c WHERE c.iso3 = 'FRA'
UNION ALL
SELECT 'UEFA Champions League', 'UCL', NULL, 'continental', NULL, 'YYYY/YY'
UNION ALL
SELECT 'UEFA Europa League', 'UEL', NULL, 'continental', NULL, 'YYYY/YY'
UNION ALL
SELECT 'FIFA World Cup', 'WC', NULL, 'international', NULL, 'YYYY'
UNION ALL
SELECT 'UEFA European Championship', 'EURO', NULL, 'international', NULL, 'YYYY'
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: System Settings
-- ============================================================================

INSERT INTO system_settings (setting_key, setting_value, value_type, category, description, is_public) VALUES
('default_currency', 'EUR', 'string', 'general', 'Default currency for market values', TRUE),
('items_per_page', '20', 'integer', 'ui', 'Default pagination size', TRUE),
('enable_fulltext_search', 'true', 'boolean', 'search', 'Enable MySQL fulltext search', FALSE),
('max_upload_size_mb', '10', 'integer', 'media', 'Maximum media upload size in MB', FALSE),
('data_retention_days', '730', 'integer', 'data', 'Days to retain raw ingest data', FALSE)
ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value);

-- ============================================================================
-- SUCCESS MESSAGE
-- ============================================================================

SELECT 'Reference data seeded successfully!' AS Status;

SELECT 
    'Countries' AS Entity,
    COUNT(*) AS Count
FROM countries
UNION ALL
SELECT 'Positions', COUNT(*) FROM positions
UNION ALL
SELECT 'Seasons', COUNT(*) FROM seasons
UNION ALL
SELECT 'Competitions', COUNT(*) FROM competitions
UNION ALL
SELECT 'System Settings', COUNT(*) FROM system_settings;
