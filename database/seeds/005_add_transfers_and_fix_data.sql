-- ============================================================================
-- Add Real Transfers and Fix Player Contracts
-- ============================================================================

USE transfermarkt_replica;

-- ============================================================================
-- Fix Contracts - Assign players to clubs
-- ============================================================================

-- Delete existing contracts and rebuild properly
DELETE FROM contracts;

INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
-- Manchester City players
SELECT p.id, c.id, s.id, '2023-07-01', '2028-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Haaland' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2016-07-01', '2027-06-30', 47, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Foden' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 16, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Rodri' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2017-07-01', '2027-06-30', 31, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Ederson' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 2, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Walker' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 17, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'De Bruyne' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2028-06-30', 24, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Gvardiol' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
-- Real Madrid players
SELECT p.id, c.id, s.id, '2024-07-01', '2029-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Mbappe' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 7, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Vini Jr' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2029-06-30', 5, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Bellingham' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 15, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Valverde' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2018-07-01', '2026-06-30', 1, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Courtois' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 3, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Militao' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2028-06-30', 22, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Rudiger' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
-- Barcelona players
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 8, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Pedri' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2026-06-30', 6, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Gavi' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2026-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Lewandowski' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2026-06-30', 1, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Ter Stegen' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2026-06-30', 23, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Kounde' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2028-06-30', 19, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Yamal' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
-- Bayern Munich players
SELECT p.id, c.id, s.id, '2023-07-01', '2027-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Kane' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 42, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Musiala' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 6, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Kimmich' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 10, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Sane' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 19, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Davies' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
-- Liverpool players
SELECT p.id, c.id, s.id, '2020-07-01', '2027-06-30', 11, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Salah' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2018-07-01', '2027-06-30', 1, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Alisson' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2018-07-01', '2025-06-30', 4, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Van Dijk' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2017-07-01', '2026-06-30', 66, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'TAA' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2028-06-30', 23, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Diaz' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
-- Arsenal players
SELECT p.id, c.id, s.id, '2019-07-01', '2027-06-30', 7, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Saka' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2028-06-30', 8, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Odegaard' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 12, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Saliba' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 41, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Rice' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Jesus' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
-- AC Milan players
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 10, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Leao' AND c.short_name = 'Milan' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2026-06-30', 16, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Maignan' AND c.short_name = 'Milan' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2027-06-30', 19, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Theo' AND c.short_name = 'Milan' AND s.is_current = TRUE
UNION ALL
-- PSG players
SELECT p.id, c.id, s.id, '2021-07-01', '2026-06-30', 99, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Donnarumma' AND c.short_name = 'PSG' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2028-06-30', 23, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Kolo Muani' AND c.short_name = 'PSG' AND s.is_current = TRUE
UNION ALL
-- Napoli players
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 9, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Osimhen' AND c.short_name = 'Napoli' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2027-06-30', 77, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Kvara' AND c.short_name = 'Napoli' AND s.is_current = TRUE
UNION ALL
-- Atletico Madrid
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 13, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Oblak' AND c.short_name = 'Atletico' AND s.is_current = TRUE
UNION ALL
-- Chelsea
SELECT p.id, c.id, s.id, '2023-07-01', '2031-06-30', 20, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Palmer' AND c.short_name = 'Chelsea' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2031-06-30', 8, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Enzo' AND c.short_name = 'Chelsea' AND s.is_current = TRUE
UNION ALL
-- Bayer Leverkusen
SELECT p.id, c.id, s.id, '2020-07-01', '2027-06-30', 10, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Wirtz' AND c.short_name = 'Leverkusen' AND s.is_current = TRUE
UNION ALL
-- Man United
SELECT p.id, c.id, s.id, '2020-07-01', '2027-06-30', 8, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Bruno' AND c.short_name = 'Man Utd' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2022-07-01', '2026-06-30', 18, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Casemiro' AND c.short_name = 'Man Utd' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2016-07-01', '2026-06-30', 10, TRUE FROM players p, clubs c, seasons s WHERE p.known_as = 'Rashford' AND c.short_name = 'Man Utd' AND s.is_current = TRUE;

-- Add Lamine Yamal (was missing)
INSERT INTO players (full_name, known_as, birth_date, birth_place, nationality, height_cm, weight_kg, preferred_foot, primary_position_id)
SELECT 'Lamine Yamal', 'Yamal', '2007-07-13', 'Esplugues de Llobregat', JSON_ARRAY('ESP'), 178, 68, 'Left', p.id FROM positions p WHERE p.code = 'RW';

-- ============================================================================
-- Add Real Transfers with proper data
-- ============================================================================

DELETE FROM transfers;

INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_currency, transfer_type, contract_start, contract_end, is_verified)
-- Mbappe to Real Madrid (biggest transfer)
SELECT p.id, psg.id, rm.id, s.id, '2024-07-01', 0, 'EUR', 'free', '2024-07-01', '2029-06-30', TRUE
FROM players p, clubs psg, clubs rm, seasons s
WHERE p.known_as = 'Mbappe' AND psg.short_name = 'PSG' AND rm.short_name = 'Real Madrid' AND s.name = '2024/25'
UNION ALL
-- Bellingham to Real Madrid
SELECT p.id, dor.id, rm.id, s.id, '2023-07-01', 103000000, 'EUR', 'transfer', '2023-07-01', '2029-06-30', TRUE
FROM players p, clubs dor, clubs rm, seasons s
WHERE p.known_as = 'Bellingham' AND dor.short_name = 'Dortmund' AND rm.short_name = 'Real Madrid' AND s.name = '2023/24'
UNION ALL
-- Kane to Bayern
SELECT p.id, tot.id, bay.id, s.id, '2023-08-12', 100000000, 'EUR', 'transfer', '2023-08-12', '2027-06-30', TRUE
FROM players p, clubs tot, clubs bay, seasons s
WHERE p.known_as = 'Kane' AND tot.short_name = 'Spurs' AND bay.short_name = 'Bayern' AND s.name = '2023/24'
UNION ALL
-- Rice to Arsenal
SELECT p.id, whu.id, ars.id, s.id, '2023-07-15', 116000000, 'EUR', 'transfer', '2023-07-15', '2027-06-30', TRUE
FROM players p, clubs whu, clubs ars, seasons s
WHERE p.known_as = 'Rice' AND whu.name LIKE '%West Ham%' AND ars.short_name = 'Arsenal' AND s.name = '2023/24'
UNION ALL
-- Gvardiol to Man City
SELECT p.id, lei.id, mci.id, s.id, '2023-08-05', 90000000, 'EUR', 'transfer', '2023-08-05', '2028-06-30', TRUE
FROM players p, clubs lei, clubs mci, seasons s
WHERE p.known_as = 'Gvardiol' AND lei.short_name = 'Leipzig' AND mci.short_name = 'Man City' AND s.name = '2023/24'
UNION ALL
-- Enzo to Chelsea
SELECT p.id, ben.id, che.id, s.id, '2023-01-31', 121000000, 'EUR', 'transfer', '2023-01-31', '2031-06-30', TRUE
FROM players p, clubs ben, clubs che, seasons s
WHERE p.known_as = 'Enzo' AND ben.short_name = 'Benfica' AND che.short_name = 'Chelsea' AND s.name = '2022/23'
UNION ALL
-- Palmer to Chelsea
SELECT p.id, mci.id, che.id, s.id, '2023-09-01', 47000000, 'EUR', 'transfer', '2023-09-01', '2031-06-30', TRUE
FROM players p, clubs mci, clubs che, seasons s
WHERE p.known_as = 'Palmer' AND mci.short_name = 'Man City' AND che.short_name = 'Chelsea' AND s.name = '2023/24'
UNION ALL
-- Havertz to Arsenal
SELECT p.id, che.id, ars.id, s.id, '2023-07-01', 75000000, 'EUR', 'transfer', '2023-07-01', '2028-06-30', TRUE
FROM players p, clubs che, clubs ars, seasons s
WHERE p.known_as = 'Havertz' AND che.short_name = 'Chelsea' AND ars.short_name = 'Arsenal' AND s.name = '2023/24'
UNION ALL
-- Kolo Muani to PSG
SELECT p.id, fra.id, psg.id, s.id, '2023-09-01', 95000000, 'EUR', 'transfer', '2023-09-01', '2028-06-30', TRUE
FROM players p, clubs fra, clubs psg, seasons s
WHERE p.known_as = 'Kolo Muani' AND fra.name LIKE '%Frankfurt%' AND psg.short_name = 'PSG' AND s.name = '2023/24'
UNION ALL
-- Casemiro to Man Utd
SELECT p.id, rm.id, mu.id, s.id, '2022-08-22', 70000000, 'EUR', 'transfer', '2022-08-22', '2026-06-30', TRUE
FROM players p, clubs rm, clubs mu, seasons s
WHERE p.known_as = 'Casemiro' AND rm.short_name = 'Real Madrid' AND mu.short_name = 'Man Utd' AND s.name = '2022/23';

SELECT '✓ Contracts and transfers updated successfully!' AS Status;

SELECT 
    CONCAT('Total Contracts: ', COUNT(*)) AS Summary
FROM contracts
UNION ALL
SELECT CONCAT('Active Contracts: ', COUNT(*)) FROM contracts WHERE is_active = TRUE
UNION ALL
SELECT CONCAT('Total Transfers: ', COUNT(*)) FROM transfers;
