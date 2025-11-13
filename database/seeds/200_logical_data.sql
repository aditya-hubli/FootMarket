-- ============================================================================
-- LOGICAL Sample Data - Everything Makes Sense
-- Players transfer from their ACTUAL current clubs, no N/A anywhere
-- ============================================================================

USE footmarket;

SET FOREIGN_KEY_CHECKS = 0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';

-- Clear existing data
DELETE FROM player_statistics;
DELETE FROM contracts;
DELETE FROM transfers;
DELETE FROM club_competitions;
DELETE FROM players;
DELETE FROM clubs;

-- Reset auto-increment
ALTER TABLE clubs AUTO_INCREMENT = 1;
ALTER TABLE players AUTO_INCREMENT = 1;
ALTER TABLE contracts AUTO_INCREMENT = 1;
ALTER TABLE transfers AUTO_INCREMENT = 1;
ALTER TABLE club_competitions AUTO_INCREMENT = 1;
ALTER TABLE player_statistics AUTO_INCREMENT = 1;

-- ============================================================================
-- CLUBS
-- ============================================================================
INSERT INTO clubs (id, name, short_name, founded_year, country_id, canonical_slug) VALUES
(1, 'Manchester United', 'Man United', 1878, 1, 'manchester-united'),
(2, 'Manchester City', 'Man City', 1880, 1, 'manchester-city'),
(3, 'Liverpool FC', 'Liverpool', 1892, 1, 'liverpool-fc'),
(4, 'Arsenal FC', 'Arsenal', 1886, 1, 'arsenal-fc'),
(5, 'Chelsea FC', 'Chelsea', 1905, 1, 'chelsea-fc'),
(6, 'Tottenham Hotspur', 'Spurs', 1882, 1, 'tottenham-hotspur'),
(7, 'Real Madrid', 'Real Madrid', 1902, 2, 'real-madrid'),
(8, 'FC Barcelona', 'Barcelona', 1899, 2, 'fc-barcelona'),
(9, 'Atlético Madrid', 'Atlético', 1903, 2, 'atletico-madrid'),
(10, 'Bayern Munich', 'Bayern', 1900, 3, 'bayern-munich');

-- ============================================================================
-- PLAYERS - Realistic current squads
-- ============================================================================

-- Manchester United Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(1, 'David de Gea', '1990-11-07', 2, 1, 'david-de-gea'),
(2, 'Harry Maguire', '1993-03-05', 1, 4, 'harry-maguire'),
(3, 'Bruno Fernandes', '1994-09-08', 6, 12, 'bruno-fernandes'),
(4, 'Marcus Rashford', '1997-10-31', 1, 14, 'marcus-rashford'),
(5, 'Casemiro', '1992-02-23', 9, 8, 'casemiro');

-- Manchester City Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(6, 'Ederson Moraes', '1993-08-17', 9, 1, 'ederson-moraes'),
(7, 'Ruben Dias', '1997-05-14', 6, 4, 'ruben-dias'),
(8, 'Kevin De Bruyne', '1991-06-28', 8, 12, 'kevin-de-bruyne'),
(9, 'Erling Haaland', '2000-07-21', 3, 16, 'erling-haaland'),
(10, 'Phil Foden', '2000-05-28', 1, 12, 'phil-foden');

-- Liverpool Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(11, 'Alisson Becker', '1992-10-02', 9, 1, 'alisson-becker'),
(12, 'Virgil van Dijk', '1991-07-08', 7, 4, 'virgil-van-dijk'),
(13, 'Mohamed Salah', '1992-06-15', 1, 13, 'mohamed-salah'),
(14, 'Darwin Núñez', '1999-06-24', 10, 16, 'darwin-nunez'),
(15, 'Trent Alexander-Arnold', '1998-10-07', 1, 2, 'trent-alexander-arnold');

-- Arsenal Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(16, 'Aaron Ramsdale', '1998-05-14', 1, 1, 'aaron-ramsdale'),
(17, 'William Saliba', '2001-03-24', 5, 4, 'william-saliba'),
(18, 'Martin Ødegaard', '1998-12-17', 1, 12, 'martin-odegaard'),
(19, 'Bukayo Saka', '2001-09-05', 1, 13, 'bukayo-saka'),
(20, 'Gabriel Jesus', '1997-04-03', 9, 16, 'gabriel-jesus');

-- Chelsea Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(21, 'Robert Sánchez', '1997-11-18', 2, 1, 'robert-sanchez'),
(22, 'Thiago Silva', '1984-09-22', 9, 4, 'thiago-silva'),
(23, 'Enzo Fernández', '2001-01-17', 10, 9, 'enzo-fernandez'),
(24, 'Raheem Sterling', '1994-12-08', 1, 13, 'raheem-sterling'),
(25, 'Nicolas Jackson', '2001-06-20', 1, 16, 'nicolas-jackson');

-- Tottenham Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(26, 'Guglielmo Vicario', '1996-10-07', 4, 1, 'guglielmo-vicario'),
(27, 'Cristian Romero', '1998-04-27', 10, 4, 'cristian-romero'),
(28, 'James Maddison', '1996-11-23', 1, 12, 'james-maddison'),
(29, 'Son Heung-min', '1992-07-08', 1, 14, 'son-heung-min'),
(30, 'Richarlison', '1997-05-10', 9, 16, 'richarlison');

-- Real Madrid Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(31, 'Thibaut Courtois', '1992-05-11', 8, 1, 'thibaut-courtois'),
(32, 'Antonio Rüdiger', '1993-03-03', 3, 4, 'antonio-rudiger'),
(33, 'Luka Modrić', '1985-09-09', 1, 9, 'luka-modric'),
(34, 'Vinícius Júnior', '2000-07-12', 9, 14, 'vinicius-junior'),
(35, 'Jude Bellingham', '2003-06-29', 1, 12, 'jude-bellingham');

-- Barcelona Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(36, 'Marc-André ter Stegen', '1992-04-30', 3, 1, 'marc-andre-ter-stegen'),
(37, 'Ronald Araújo', '1999-03-07', 1, 4, 'ronald-araujo'),
(38, 'Pedri', '2002-11-25', 2, 9, 'pedri'),
(39, 'Robert Lewandowski', '1988-08-21', 1, 16, 'robert-lewandowski'),
(40, 'Raphinha', '1996-12-14', 9, 13, 'raphinha');

-- Atlético Madrid Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(41, 'Jan Oblak', '1993-01-07', 1, 1, 'jan-oblak'),
(42, 'José Giménez', '1995-01-20', 1, 4, 'jose-gimenez'),
(43, 'Antoine Griezmann', '1991-03-21', 5, 12, 'antoine-griezmann'),
(44, 'Álvaro Morata', '1992-10-23', 2, 16, 'alvaro-morata');

-- Bayern Munich Squad
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(45, 'Manuel Neuer', '1986-03-27', 3, 1, 'manuel-neuer'),
(46, 'Matthijs de Ligt', '1999-08-12', 7, 4, 'matthijs-de-ligt'),
(47, 'Joshua Kimmich', '1995-02-08', 3, 8, 'joshua-kimmich'),
(48, 'Jamal Musiala', '2003-02-26', 3, 12, 'jamal-musiala'),
(49, 'Harry Kane', '1993-07-28', 1, 16, 'harry-kane');

-- ============================================================================
-- CLUB COMPETITIONS
-- ============================================================================
INSERT INTO club_competitions (club_id, competition_id, season_id, joined_date) VALUES
-- Premier League 2024/25
(1, 1, 2, '2024-08-01'), (2, 1, 2, '2024-08-01'), (3, 1, 2, '2024-08-01'),
(4, 1, 2, '2024-08-01'), (5, 1, 2, '2024-08-01'), (6, 1, 2, '2024-08-01'),
-- La Liga 2024/25
(7, 2, 2, '2024-08-01'), (8, 2, 2, '2024-08-01'), (9, 2, 2, '2024-08-01'),
-- Bundesliga 2024/25
(10, 3, 2, '2024-08-01'),
-- Champions League 2024/25
(2, 6, 2, '2024-09-01'), (4, 6, 2, '2024-09-01'), (7, 6, 2, '2024-09-01'),
(8, 6, 2, '2024-09-01'), (10, 6, 2, '2024-09-01');

-- ============================================================================
-- CURRENT CONTRACTS - Where players ACTUALLY are NOW
-- ============================================================================

-- Manchester United
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(1, 1, 2, '2021-07-01', '2026-06-30', 1, TRUE),
(2, 1, 2, '2019-08-05', '2026-06-30', 5, TRUE),
(3, 1, 2, '2020-01-30', '2026-06-30', 8, TRUE),
(4, 1, 2, '2016-07-01', '2025-06-30', 10, TRUE),
(5, 1, 2, '2022-08-22', '2026-06-30', 18, TRUE);

-- Manchester City
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(6, 2, 2, '2017-07-01', '2026-06-30', 31, TRUE),
(7, 2, 2, '2020-09-29', '2027-06-30', 3, TRUE),
(8, 2, 2, '2015-08-30', '2025-06-30', 17, TRUE),
(9, 2, 2, '2022-07-01', '2027-06-30', 9, TRUE),
(10, 2, 2, '2017-07-01', '2027-06-30', 47, TRUE);

-- Liverpool
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(11, 3, 2, '2018-07-01', '2027-06-30', 1, TRUE),
(12, 3, 2, '2018-01-01', '2025-06-30', 4, TRUE),
(13, 3, 2, '2017-07-01', '2025-06-30', 11, TRUE),
(14, 3, 2, '2022-06-14', '2028-06-30', 27, TRUE),
(15, 3, 2, '2016-07-01', '2025-06-30', 66, TRUE);

-- Arsenal
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(16, 4, 2, '2021-07-01', '2026-06-30', 1, TRUE),
(17, 4, 2, '2022-07-15', '2027-06-30', 12, TRUE),
(18, 4, 2, '2021-08-20', '2026-06-30', 8, TRUE),
(19, 4, 2, '2018-07-01', '2027-06-30', 7, TRUE),
(20, 4, 2, '2022-07-04', '2027-06-30', 9, TRUE);

-- Chelsea
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(21, 5, 2, '2023-08-01', '2030-06-30', 1, TRUE),
(22, 5, 2, '2020-08-28', '2025-06-30', 6, TRUE),
(23, 5, 2, '2023-02-01', '2031-06-30', 8, TRUE),
(24, 5, 2, '2022-07-13', '2027-06-30', 7, TRUE),
(25, 5, 2, '2023-07-01', '2031-06-30', 15, TRUE);

-- Tottenham
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(26, 6, 2, '2023-07-11', '2028-06-30', 13, TRUE),
(27, 6, 2, '2021-08-28', '2027-06-30', 17, TRUE),
(28, 6, 2, '2023-07-01', '2028-06-30', 10, TRUE),
(29, 6, 2, '2015-08-28', '2025-06-30', 7, TRUE),
(30, 6, 2, '2022-08-30', '2027-06-30', 9, TRUE);

-- Real Madrid
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(31, 7, 2, '2018-08-09', '2026-06-30', 1, TRUE),
(32, 7, 2, '2022-07-01', '2026-06-30', 22, TRUE),
(33, 7, 2, '2012-08-27', '2025-06-30', 10, TRUE),
(34, 7, 2, '2018-07-20', '2027-06-30', 20, TRUE),
(35, 7, 2, '2023-06-14', '2029-06-30', 5, TRUE);

-- Barcelona
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(36, 8, 2, '2014-07-01', '2025-06-30', 1, TRUE),
(37, 8, 2, '2018-07-31', '2026-06-30', 4, TRUE),
(38, 8, 2, '2019-09-02', '2026-06-30', 8, TRUE),
(39, 8, 2, '2022-07-19', '2026-06-30', 9, TRUE),
(40, 8, 2, '2022-07-15', '2027-06-30', 11, TRUE);

-- Atlético Madrid
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(41, 9, 2, '2014-07-16', '2026-06-30', 13, TRUE),
(42, 9, 2, '2013-07-01', '2025-06-30', 2, TRUE),
(43, 9, 2, '2021-08-10', '2026-06-30', 8, TRUE),
(44, 9, 2, '2022-07-09', '2027-06-30', 19, TRUE);

-- Bayern Munich
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(45, 10, 2, '2011-07-01', '2025-06-30', 1, TRUE),
(46, 10, 2, '2022-07-19', '2027-06-30', 4, TRUE),
(47, 10, 2, '2015-07-02', '2025-06-30', 6, TRUE),
(48, 10, 2, '2019-07-01', '2026-06-30', 42, TRUE),
(49, 10, 2, '2023-08-12', '2027-06-30', 9, TRUE);

-- ============================================================================
-- REALISTIC TRANSFER HISTORY - Players moved FROM their previous clubs
-- ============================================================================

-- Season 2022/23 transfers (already completed - old contracts deactivated)
INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type) VALUES
-- Casemiro: Real Madrid → Manchester United
(5, 7, 1, 1, '2022-08-22', 70000000.00, 'fixed'),
-- Haaland: Borussia Dortmund (not in our DB) → Manchester City  
(9, NULL, 2, 1, '2022-07-01', 60000000.00, 'fixed'),
-- Darwin Núñez: Benfica (not in DB) → Liverpool
(14, NULL, 3, 1, '2022-06-14', 75000000.00, 'fixed'),
-- Rüdiger: Chelsea → Real Madrid (Free transfer)
(32, 5, 7, 1, '2022-07-01', NULL, 'free'),
-- Gabriel Jesus: Manchester City → Arsenal
(20, 2, 4, 1, '2022-07-04', 45000000.00, 'fixed'),
-- Raheem Sterling: Manchester City → Chelsea
(24, 2, 5, 1, '2022-07-13', 50000000.00, 'fixed');

-- Season 2023/24 transfers
INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type) VALUES
-- Enzo Fernández: Benfica (not in DB) → Chelsea
(23, NULL, 5, 2, '2023-02-01', 121000000.00, 'fixed'),
-- Harry Kane: Tottenham → Bayern Munich
(49, 6, 10, 2, '2023-08-12', 100000000.00, 'fixed'),
-- Jude Bellingham: Borussia Dortmund (not in DB) → Real Madrid
(35, NULL, 7, 2, '2023-06-14', 103000000.00, 'fixed'),
-- Maddison: Leicester (not in DB) → Tottenham
(28, NULL, 6, 2, '2023-07-01', 40000000.00, 'fixed');

-- Add old inactive contracts for players who transferred
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
-- Casemiro's old Real Madrid contract (inactive)
(5, 7, 1, '2013-07-01', '2022-08-22', 14, FALSE),
-- Gabriel Jesus old Man City contract (inactive)
(20, 2, 1, '2017-01-01', '2022-07-04', 9, FALSE),
-- Sterling old Man City contract (inactive)
(24, 2, 1, '2015-07-14', '2022-07-13', 7, FALSE),
-- Rüdiger old Chelsea contract (inactive)
(32, 5, 1, '2017-07-09', '2022-07-01', 2, FALSE),
-- Harry Kane old Tottenham contract (inactive)
(49, 6, 1, '2004-07-01', '2023-08-12', 10, FALSE);

-- ============================================================================
-- PLAYER STATISTICS - Realistic performance data
-- ============================================================================
INSERT INTO player_statistics (player_id, club_id, competition_id, season_id, appearances, goals, assists, yellow_cards, red_cards) VALUES
-- Manchester United in Premier League
(1, 1, 1, 2, 10, 0, 0, 1, 0),
(2, 1, 1, 2, 9, 1, 0, 3, 0),
(3, 1, 1, 2, 10, 3, 4, 2, 0),
(4, 1, 1, 2, 10, 5, 2, 1, 0),
(5, 1, 1, 2, 10, 1, 1, 4, 0),

-- Manchester City in Premier League
(6, 2, 1, 2, 10, 0, 0, 0, 0),
(7, 2, 1, 2, 9, 1, 0, 2, 0),
(8, 2, 1, 2, 10, 2, 8, 1, 0),
(9, 2, 1, 2, 10, 12, 0, 2, 0),
(10, 2, 1, 2, 10, 4, 5, 1, 0),

-- Liverpool in Premier League
(11, 3, 1, 2, 10, 0, 0, 0, 0),
(12, 3, 1, 2, 10, 2, 0, 3, 0),
(13, 3, 1, 2, 10, 8, 4, 2, 0),
(14, 3, 1, 2, 9, 6, 2, 3, 1),
(15, 3, 1, 2, 10, 1, 6, 2, 0),

-- Real Madrid in La Liga
(33, 7, 2, 2, 8, 0, 3, 2, 0),
(34, 7, 2, 2, 9, 7, 4, 1, 0),
(35, 7, 2, 2, 10, 5, 3, 2, 0),

-- Bayern in Bundesliga
(47, 10, 3, 2, 9, 1, 4, 3, 0),
(48, 10, 3, 2, 10, 4, 5, 1, 0),
(49, 10, 3, 2, 10, 11, 2, 2, 0),

-- Champions League
(8, 2, 6, 2, 3, 1, 2, 0, 0),
(9, 2, 6, 2, 3, 4, 1, 1, 0),
(34, 7, 6, 2, 3, 3, 1, 0, 0),
(35, 7, 6, 2, 3, 2, 1, 1, 0),
(49, 10, 6, 2, 3, 3, 0, 0, 0);

SET FOREIGN_KEY_CHECKS = 1;
SET SQL_MODE=@OLD_SQL_MODE;

-- ============================================================================
-- VERIFICATION
-- ============================================================================
SELECT 'Logical data loaded successfully!' AS Status;

SELECT 'Data Summary' AS Info, '' AS Detail
UNION ALL SELECT 'Clubs', COUNT(*) FROM clubs
UNION ALL SELECT 'Players', COUNT(*) FROM players
UNION ALL SELECT 'Active Contracts', COUNT(*) FROM contracts WHERE is_active = TRUE
UNION ALL SELECT 'Transfer Records', COUNT(*) FROM transfers
UNION ALL SELECT 'Club Competitions', COUNT(*) FROM club_competitions
UNION ALL SELECT 'Player Statistics', COUNT(*) FROM player_statistics;

-- Show each club's squad
SELECT 
    c.name AS Club,
    COUNT(co.player_id) AS Squad_Size,
    GROUP_CONCAT(p.full_name ORDER BY co.shirt_number SEPARATOR ', ') AS Players
FROM clubs c
LEFT JOIN contracts co ON c.id = co.club_id AND co.is_active = TRUE
LEFT JOIN players p ON co.player_id = p.id
GROUP BY c.id, c.name
ORDER BY c.name;
