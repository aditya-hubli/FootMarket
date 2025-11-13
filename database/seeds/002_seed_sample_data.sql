-- ============================================================================
-- Seed Sample Data - Players, Clubs, Transfers (For Testing)
-- ============================================================================
-- Version: 1.0
-- Date: 2024-10-24
-- Description: Loads sample players and clubs for development and testing
-- WARNING: This is sample data only. Replace with real data from ETL pipeline.
-- ============================================================================

USE transfermarkt_replica;

-- ============================================================================
-- SEED: Sample Stadiums
-- ============================================================================

INSERT INTO stadiums (name, city, country_id, capacity, built_year, surface) 
SELECT 'Old Trafford', 'Manchester', c.id, 74310, 1910, 'Grass'
FROM countries c WHERE c.iso3 = 'ENG'
UNION ALL
SELECT 'Camp Nou', 'Barcelona', c.id, 99354, 1957, 'Grass'
FROM countries c WHERE c.iso3 = 'ESP'
UNION ALL
SELECT 'Allianz Arena', 'Munich', c.id, 75000, 2005, 'Grass'
FROM countries c WHERE c.iso3 = 'GER'
UNION ALL
SELECT 'San Siro', 'Milan', c.id, 75923, 1926, 'Grass'
FROM countries c WHERE c.iso3 = 'ITA'
UNION ALL
SELECT 'Parc des Princes', 'Paris', c.id, 47929, 1972, 'Grass'
FROM countries c WHERE c.iso3 = 'FRA'
UNION ALL
SELECT 'Santiago Bernabéu', 'Madrid', c.id, 81044, 1947, 'Grass'
FROM countries c WHERE c.iso3 = 'ESP'
UNION ALL
SELECT 'Anfield', 'Liverpool', c.id, 53394, 1884, 'Grass'
FROM countries c WHERE c.iso3 = 'ENG'
UNION ALL
SELECT 'Signal Iduna Park', 'Dortmund', c.id, 81365, 1974, 'Grass'
FROM countries c WHERE c.iso3 = 'GER'
ON DUPLICATE KEY UPDATE capacity = VALUES(capacity);

-- ============================================================================
-- SEED: Sample Clubs
-- ============================================================================

INSERT INTO clubs (name, short_name, founded_year, country_id, stadium_id)
SELECT 'Manchester United', 'Man Utd', 1878, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'ENG' AND s.name = 'Old Trafford'
UNION ALL
SELECT 'FC Barcelona', 'Barcelona', 1899, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'ESP' AND s.name = 'Camp Nou'
UNION ALL
SELECT 'Bayern Munich', 'Bayern', 1900, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'GER' AND s.name = 'Allianz Arena'
UNION ALL
SELECT 'AC Milan', 'Milan', 1899, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'ITA' AND s.name = 'San Siro'
UNION ALL
SELECT 'Paris Saint-Germain', 'PSG', 1970, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'FRA' AND s.name = 'Parc des Princes'
UNION ALL
SELECT 'Real Madrid', 'Real Madrid', 1902, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'ESP' AND s.name = 'Santiago Bernabéu'
UNION ALL
SELECT 'Liverpool FC', 'Liverpool', 1892, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'ENG' AND s.name = 'Anfield'
UNION ALL
SELECT 'Borussia Dortmund', 'Dortmund', 1909, co.id, s.id
FROM countries co
CROSS JOIN stadiums s
WHERE co.iso3 = 'GER' AND s.name = 'Signal Iduna Park'
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: Sample Players
-- ============================================================================

-- Note: These are fictitious examples for testing. Replace with real data.

INSERT INTO players (
    full_name, known_as, birth_date, birth_place, 
    nationality, height_cm, weight_kg, preferred_foot,
    primary_position_id
)
SELECT 
    'Robert Smith', 'Bob Smith', '1995-05-15', 'London',
    JSON_ARRAY('ENG'), 185, 80, 'Right', p.id
FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 
    'Carlos Rodriguez', 'Carlos', '1998-03-22', 'Madrid',
    JSON_ARRAY('ESP'), 178, 72, 'Left', p.id
FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 
    'Thomas Müller Example', 'Tommy', '1996-08-10', 'Munich',
    JSON_ARRAY('GER'), 186, 75, 'Right', p.id
FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 
    'Marco Bianchi', 'Marco', '1997-12-03', 'Milan',
    JSON_ARRAY('ITA'), 182, 76, 'Right', p.id
FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 
    'Jean Dubois', 'Jean', '1999-01-18', 'Paris',
    JSON_ARRAY('FRA'), 180, 73, 'Right', p.id
FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 
    'David Silva Example', 'David', '1994-11-25', 'Barcelona',
    JSON_ARRAY('ESP'), 170, 67, 'Left', p.id
FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 
    'John Goalkeeper', 'Johnny', '1992-07-08', 'Manchester',
    JSON_ARRAY('ENG'), 193, 88, 'Right', p.id
FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 
    'Lucas Santos', 'Lucas', '2000-04-15', 'São Paulo',
    JSON_ARRAY('BRA'), 175, 70, 'Right', p.id
FROM positions p WHERE p.code = 'RW'
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

-- ============================================================================
-- SEED: Sample Contracts (current squads)
-- ============================================================================

INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
SELECT p.id, c.id, s.id, '2024-07-01', '2027-06-30', 9, TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Bob Smith' 
  AND c.short_name = 'Man Utd'
  AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2024-07-01', '2026-06-30', 10, TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Carlos' 
  AND c.short_name = 'Barcelona'
  AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2026-06-30', 25, TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Tommy' 
  AND c.short_name = 'Bayern'
  AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2024-01-01', '2025-06-30', 8, TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Marco' 
  AND c.short_name = 'Milan'
  AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2024-07-01', '2028-06-30', 4, TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Jean' 
  AND c.short_name = 'PSG'
  AND s.is_current = TRUE
ON DUPLICATE KEY UPDATE is_active = VALUES(is_active);

-- ============================================================================
-- SEED: Sample Transfers
-- ============================================================================

INSERT INTO transfers (
    player_id, from_club_id, to_club_id, season_id,
    transfer_date, fee_amount, fee_currency, transfer_type,
    contract_start, contract_end, is_verified
)
SELECT 
    p.id, NULL, c.id, s.id,
    '2024-07-01', 50000000.00, 'EUR', 'transfer',
    '2024-07-01', '2027-06-30', TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Bob Smith' 
  AND c.short_name = 'Man Utd'
  AND s.name = '2024/25'
UNION ALL
SELECT 
    p.id, NULL, c.id, s.id,
    '2024-07-15', 35000000.00, 'EUR', 'transfer',
    '2024-07-15', '2026-06-30', TRUE
FROM players p
CROSS JOIN clubs c
CROSS JOIN seasons s
WHERE p.known_as = 'Carlos' 
  AND c.short_name = 'Barcelona'
  AND s.name = '2024/25'
ON DUPLICATE KEY UPDATE transfer_date = VALUES(transfer_date);

-- ============================================================================
-- SEED: Sample Market Values
-- ============================================================================

INSERT INTO market_values (player_id, as_of_date, market_value, currency, source)
SELECT p.id, '2024-01-01', 55000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Bob Smith'
UNION ALL
SELECT p.id, '2024-06-01', 58000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Bob Smith'
UNION ALL
SELECT p.id, '2024-10-01', 60000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Bob Smith'
UNION ALL
SELECT p.id, '2024-01-01', 40000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Carlos'
UNION ALL
SELECT p.id, '2024-06-01', 38000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Carlos'
UNION ALL
SELECT p.id, '2024-10-01', 42000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Carlos'
UNION ALL
SELECT p.id, '2024-01-01', 70000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Tommy'
UNION ALL
SELECT p.id, '2024-10-01', 75000000.00, 'EUR', 'sample_seed'
FROM players p WHERE p.known_as = 'Tommy'
ON DUPLICATE KEY UPDATE market_value = VALUES(market_value);

-- ============================================================================
-- SEED: Sample Admin User (Password: admin123 - CHANGE IN PRODUCTION!)
-- ============================================================================

-- Password hash for 'admin123' using bcrypt (cost=10)
-- In production, generate proper hashed passwords
INSERT INTO users (email, password_hash, role, full_name, is_active, email_verified)
VALUES 
('admin@transfermarkt.local', '$2y$10$N9qo8uLOickgx2ZMRZoMye/fwVpH7fC9J0bIZmP8nE/LKJ8RqOV0S', 'admin', 'System Administrator', TRUE, TRUE),
('editor@transfermarkt.local', '$2y$10$N9qo8uLOickgx2ZMRZoMye/fwVpH7fC9J0bIZmP8nE/LKJ8RqOV0S', 'editor', 'Data Editor', TRUE, TRUE)
ON DUPLICATE KEY UPDATE email = VALUES(email);

-- ============================================================================
-- SUCCESS MESSAGE
-- ============================================================================

SELECT 'Sample data seeded successfully!' AS Status;

SELECT 
    'Stadiums' AS Entity,
    COUNT(*) AS Count
FROM stadiums
UNION ALL
SELECT 'Clubs', COUNT(*) FROM clubs
UNION ALL
SELECT 'Players', COUNT(*) FROM players
UNION ALL
SELECT 'Contracts', COUNT(*) FROM contracts
UNION ALL
SELECT 'Transfers', COUNT(*) FROM transfers
UNION ALL
SELECT 'Market Values', COUNT(*) FROM market_values
UNION ALL
SELECT 'Users', COUNT(*) FROM users;

-- Display sample player profiles
SELECT * FROM vw_player_profiles LIMIT 5;
