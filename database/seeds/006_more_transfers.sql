-- ============================================================================
-- Add More Transfers and Update Market Values
-- ============================================================================

USE transfermarkt_replica;

-- Add more recent transfers
INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_currency, transfer_type, contract_start, contract_end, is_verified)
-- Rudiger to Real Madrid (free)
SELECT p.id, (SELECT id FROM clubs WHERE short_name = 'Chelsea'), rm.id, s.id, '2022-07-01', 0, 'EUR', 'free', '2022-07-01', '2028-06-30', TRUE
FROM players p, clubs rm, seasons s
WHERE p.known_as = 'Rudiger' AND rm.short_name = 'Real Madrid' AND s.name = '2022/23' LIMIT 1;

-- Add more market values for top players
INSERT INTO market_values (player_id, as_of_date, market_value, currency, source)
-- Historical values for Haaland
SELECT p.id, '2023-01-01', 170000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
SELECT p.id, '2023-06-01', 180000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
SELECT p.id, '2024-01-01', 190000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
SELECT p.id, '2024-06-01', 195000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
-- Mbappe values
SELECT p.id, '2023-01-01', 160000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Mbappe'
UNION ALL
SELECT p.id, '2023-06-01', 170000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Mbappe'
UNION ALL
SELECT p.id, '2024-01-01', 175000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Mbappe'
UNION ALL
-- Vini Jr values
SELECT p.id, '2023-01-01', 120000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Vini Jr'
UNION ALL
SELECT p.id, '2023-06-01', 130000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Vini Jr'
UNION ALL
SELECT p.id, '2024-01-01', 140000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Vini Jr'
UNION ALL
-- Bellingham values
SELECT p.id, '2023-01-01', 120000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
SELECT p.id, '2023-07-01', 130000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
SELECT p.id, '2024-01-01', 160000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
SELECT p.id, '2024-06-01', 170000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
-- Yamal values
SELECT p.id, '2024-01-01', 60000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Yamal'
UNION ALL
SELECT p.id, '2024-06-01', 90000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Yamal'
UNION ALL
SELECT p.id, '2024-10-01', 120000000, 'EUR', 'seed_hist' FROM players p WHERE p.known_as = 'Yamal'
UNION ALL
-- Other top players
SELECT p.id, '2024-10-01', 130000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Wirtz'
UNION ALL
SELECT p.id, '2024-10-01', 100000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Kvara'
UNION ALL
SELECT p.id, '2024-10-01', 130000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Osimhen'
UNION ALL
SELECT p.id, '2024-10-01', 120000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Leao'
UNION ALL
SELECT p.id, '2024-10-01', 100000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Palmer'
UNION ALL
SELECT p.id, '2024-10-01', 80000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Rice'
UNION ALL
SELECT p.id, '2024-10-01', 90000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Gvardiol'
UNION ALL
SELECT p.id, '2024-10-01', 90000000, 'EUR', 'seed_2024' FROM players p WHERE p.known_as = 'Enzo'
ON DUPLICATE KEY UPDATE market_value = VALUES(market_value);

SELECT '✓ Additional transfers and market values added!' AS Status;

SELECT 
    CONCAT('Total Transfers: ', COUNT(*)) AS Summary
FROM transfers
UNION ALL
SELECT CONCAT('Total Market Value Records: ', COUNT(*)) FROM market_values;
