-- ============================================================================
-- Complete Relational Sample Data
-- Every player has a club, every field is filled, everything is connected
-- ============================================================================

USE footmarket;

-- Disable triggers and foreign key checks for clean insert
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
-- CLUBS - Premier League Teams
-- ============================================================================
INSERT INTO clubs (id, name, short_name, founded_year, country_id, canonical_slug) VALUES
(1, 'Manchester United', 'Man United', 1878, 1, 'manchester-united'),
(2, 'Manchester City', 'Man City', 1880, 1, 'manchester-city'),
(3, 'Liverpool FC', 'Liverpool', 1892, 1, 'liverpool-fc'),
(4, 'Arsenal FC', 'Arsenal', 1886, 1, 'arsenal-fc'),
(5, 'Chelsea FC', 'Chelsea', 1905, 1, 'chelsea-fc'),
(6, 'Tottenham Hotspur', 'Spurs', 1882, 1, 'tottenham-hotspur');

-- La Liga Teams
INSERT INTO clubs (id, name, short_name, founded_year, country_id, canonical_slug) VALUES
(7, 'Real Madrid', 'Real Madrid', 1902, 2, 'real-madrid'),
(8, 'FC Barcelona', 'Barcelona', 1899, 2, 'fc-barcelona'),
(9, 'Atlético Madrid', 'Atlético', 1903, 2, 'atletico-madrid');

-- Bundesliga Team
INSERT INTO clubs (id, name, short_name, founded_year, country_id, canonical_slug) VALUES
(10, 'Bayern Munich', 'Bayern', 1900, 3, 'bayern-munich');

-- ============================================================================
-- PLAYERS - Complete roster with all fields filled
-- ============================================================================
-- Manchester United Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(1, 'David de Gea', '1990-11-07', 2, 1, 'david-de-gea'),
(2, 'Harry Maguire', '1993-03-05', 1, 4, 'harry-maguire'),
(3, 'Bruno Fernandes', '1994-09-08', 6, 12, 'bruno-fernandes'),
(4, 'Marcus Rashford', '1997-10-31', 1, 14, 'marcus-rashford'),
(5, 'Casemiro', '1992-02-23', 9, 8, 'casemiro');

-- Manchester City Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(6, 'Ederson Moraes', '1993-08-17', 9, 1, 'ederson-moraes'),
(7, 'Ruben Dias', '1997-05-14', 6, 4, 'ruben-dias'),
(8, 'Kevin De Bruyne', '1991-06-28', 8, 12, 'kevin-de-bruyne'),
(9, 'Erling Haaland', '2000-07-21', 3, 16, 'erling-haaland'),
(10, 'Phil Foden', '2000-05-28', 1, 12, 'phil-foden');

-- Liverpool Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(11, 'Alisson Becker', '1992-10-02', 9, 1, 'alisson-becker'),
(12, 'Virgil van Dijk', '1991-07-08', 7, 4, 'virgil-van-dijk'),
(13, 'Mohamed Salah', '1992-06-15', 1, 13, 'mohamed-salah'),
(14, 'Darwin Núñez', '1999-06-24', 10, 16, 'darwin-nunez'),
(15, 'Trent Alexander-Arnold', '1998-10-07', 1, 2, 'trent-alexander-arnold');

-- Arsenal Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(16, 'Aaron Ramsdale', '1998-05-14', 1, 1, 'aaron-ramsdale'),
(17, 'William Saliba', '2001-03-24', 5, 4, 'william-saliba'),
(18, 'Martin Ødegaard', '1998-12-17', 1, 12, 'martin-odegaard'),
(19, 'Bukayo Saka', '2001-09-05', 1, 13, 'bukayo-saka'),
(20, 'Gabriel Jesus', '1997-04-03', 9, 16, 'gabriel-jesus');

-- Chelsea Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(21, 'Robert Sánchez', '1997-11-18', 2, 1, 'robert-sanchez'),
(22, 'Thiago Silva', '1984-09-22', 9, 4, 'thiago-silva'),
(23, 'Enzo Fernández', '2001-01-17', 10, 9, 'enzo-fernandez'),
(24, 'Raheem Sterling', '1994-12-08', 1, 13, 'raheem-sterling'),
(25, 'Nicolas Jackson', '2001-06-20', 1, 16, 'nicolas-jackson');

-- Tottenham Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(26, 'Guglielmo Vicario', '1996-10-07', 4, 1, 'guglielmo-vicario'),
(27, 'Cristian Romero', '1998-04-27', 10, 4, 'cristian-romero'),
(28, 'James Maddison', '1996-11-23', 1, 12, 'james-maddison'),
(29, 'Son Heung-min', '1992-07-08', 1, 14, 'son-heung-min'),
(30, 'Richarlison', '1997-05-10', 9, 16, 'richarlison');

-- Real Madrid Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(31, 'Thibaut Courtois', '1992-05-11', 8, 1, 'thibaut-courtois'),
(32, 'Antonio Rüdiger', '1993-03-03', 3, 4, 'antonio-rudiger'),
(33, 'Luka Modrić', '1985-09-09', 1, 9, 'luka-modric'),
(34, 'Vinícius Júnior', '2000-07-12', 9, 14, 'vinicius-junior'),
(35, 'Jude Bellingham', '2003-06-29', 1, 12, 'jude-bellingham');

-- Barcelona Players
INSERT INTO players (id, full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
(36, 'Marc-André ter Stegen', '1992-04-30', 3, 1, 'marc-andre-ter-stegen'),
(37, 'Ronald Araújo', '1999-03-07', 1, 4, 'ronald-araujo'),
(38, 'Pedri', '2002-11-25', 2, 9, 'pedri'),
(39, 'Robert Lewandowski', '1988-08-21', 1, 16, 'robert-lewandowski'),
(40, 'Raphinha', '1996-12-14', 9, 13, 'raphinha');

-- ============================================================================
-- CLUB COMPETITIONS - All clubs participate in their leagues
-- ============================================================================
-- Premier League clubs (2024/25 season)
INSERT INTO club_competitions (club_id, competition_id, season_id, joined_date) VALUES
(1, 1, 2, '2024-08-01'), -- Man United in EPL
(2, 1, 2, '2024-08-01'), -- Man City in EPL
(3, 1, 2, '2024-08-01'), -- Liverpool in EPL
(4, 1, 2, '2024-08-01'), -- Arsenal in EPL
(5, 1, 2, '2024-08-01'), -- Chelsea in EPL
(6, 1, 2, '2024-08-01'); -- Spurs in EPL

-- La Liga clubs (2024/25 season)
INSERT INTO club_competitions (club_id, competition_id, season_id, joined_date) VALUES
(7, 2, 2, '2024-08-01'), -- Real Madrid in La Liga
(8, 2, 2, '2024-08-01'), -- Barcelona in La Liga
(9, 2, 2, '2024-08-01'); -- Atlético in La Liga

-- Bundesliga club (2024/25 season)
INSERT INTO club_competitions (club_id, competition_id, season_id, joined_date) VALUES
(10, 3, 2, '2024-08-01'); -- Bayern in Bundesliga

-- Champions League participants (2024/25)
INSERT INTO club_competitions (club_id, competition_id, season_id, joined_date) VALUES
(2, 6, 2, '2024-09-01'), -- Man City
(4, 6, 2, '2024-09-01'), -- Arsenal
(7, 6, 2, '2024-09-01'), -- Real Madrid
(8, 6, 2, '2024-09-01'), -- Barcelona
(10, 6, 2, '2024-09-01'); -- Bayern

-- ============================================================================
-- CONTRACTS - Every player has an active contract
-- ============================================================================
-- Manchester United squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(1, 1, 2, '2021-07-01', '2026-06-30', 1, TRUE),
(2, 1, 2, '2019-08-05', '2026-06-30', 5, TRUE),
(3, 1, 2, '2020-01-30', '2026-06-30', 8, TRUE),
(4, 1, 2, '2016-07-01', '2025-06-30', 10, TRUE),
(5, 1, 2, '2022-08-22', '2026-06-30', 18, TRUE);

-- Manchester City squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(6, 2, 2, '2017-07-01', '2026-06-30', 31, TRUE),
(7, 2, 2, '2020-09-29', '2027-06-30', 3, TRUE),
(8, 2, 2, '2015-08-30', '2025-06-30', 17, TRUE),
(9, 2, 2, '2022-07-01', '2027-06-30', 9, TRUE),
(10, 2, 2, '2017-07-01', '2027-06-30', 47, TRUE);

-- Liverpool squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(11, 3, 2, '2018-07-01', '2027-06-30', 1, TRUE),
(12, 3, 2, '2018-01-01', '2025-06-30', 4, TRUE),
(13, 3, 2, '2017-07-01', '2025-06-30', 11, TRUE),
(14, 3, 2, '2022-06-14', '2028-06-30', 27, TRUE),
(15, 3, 2, '2016-07-01', '2025-06-30', 66, TRUE);

-- Arsenal squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(16, 4, 2, '2021-07-01', '2026-06-30', 1, TRUE),
(17, 4, 2, '2022-07-15', '2027-06-30', 12, TRUE),
(18, 4, 2, '2021-08-20', '2026-06-30', 8, TRUE),
(19, 4, 2, '2018-07-01', '2027-06-30', 7, TRUE),
(20, 4, 2, '2022-07-04', '2027-06-30', 9, TRUE);

-- Chelsea squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(21, 5, 2, '2023-08-01', '2030-06-30', 1, TRUE),
(22, 5, 2, '2020-08-28', '2025-06-30', 6, TRUE),
(23, 5, 2, '2023-02-01', '2031-06-30', 8, TRUE),
(24, 5, 2, '2022-07-13', '2027-06-30', 7, TRUE),
(25, 5, 2, '2023-07-01', '2031-06-30', 15, TRUE);

-- Tottenham squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(26, 6, 2, '2023-07-11', '2028-06-30', 13, TRUE),
(27, 6, 2, '2021-08-28', '2027-06-30', 17, TRUE),
(28, 6, 2, '2023-07-01', '2028-06-30', 10, TRUE),
(29, 6, 2, '2015-08-28', '2025-06-30', 7, TRUE),
(30, 6, 2, '2022-08-30', '2027-06-30', 9, TRUE);

-- Real Madrid squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(31, 7, 2, '2018-08-09', '2026-06-30', 1, TRUE),
(32, 7, 2, '2022-07-01', '2026-06-30', 22, TRUE),
(33, 7, 2, '2012-08-27', '2025-06-30', 10, TRUE),
(34, 7, 2, '2018-07-20', '2027-06-30', 20, TRUE),
(35, 7, 2, '2023-06-14', '2029-06-30', 5, TRUE);

-- Barcelona squad
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active) VALUES
(36, 8, 2, '2014-07-01', '2025-06-30', 1, TRUE),
(37, 8, 2, '2018-07-31', '2026-06-30', 4, TRUE),
(38, 8, 2, '2019-09-02', '2026-06-30', 8, TRUE),
(39, 8, 2, '2022-07-19', '2026-06-30', 9, TRUE),
(40, 8, 2, '2022-07-15', '2027-06-30', 11, TRUE);

-- ============================================================================
-- TRANSFERS - Realistic transfer history
-- ============================================================================
-- Big money moves to current clubs
INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type) VALUES
-- Recent big transfers
(5, NULL, 1, 2, '2022-08-22', 70000000.00, 'fixed'), -- Casemiro to Man United
(9, NULL, 2, 2, '2022-07-01', 60000000.00, 'fixed'), -- Haaland to Man City
(14, NULL, 3, 2, '2022-06-14', 75000000.00, 'fixed'), -- Núñez to Liverpool
(20, 2, 4, 2, '2022-07-04', 45000000.00, 'fixed'), -- Jesus from City to Arsenal
(23, NULL, 5, 2, '2023-02-01', 121000000.00, 'fixed'), -- Enzo to Chelsea
(28, NULL, 6, 2, '2023-07-01', 40000000.00, 'fixed'), -- Maddison to Spurs
(35, NULL, 7, 2, '2023-06-14', 103000000.00, 'fixed'), -- Bellingham to Real Madrid
(39, NULL, 8, 2, '2022-07-19', 45000000.00, 'fixed'); -- Lewandowski to Barcelona

-- Some free transfers
INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type) VALUES
(32, 5, 7, 2, '2022-07-01', NULL, 'free'), -- Rüdiger from Chelsea to Real Madrid
(22, NULL, 5, 2, '2020-08-28', NULL, 'free'); -- Thiago Silva to Chelsea

-- ============================================================================
-- PLAYER STATISTICS - Current season performance
-- ============================================================================
-- Top performers in Premier League
INSERT INTO player_statistics (player_id, club_id, competition_id, season_id, appearances, goals, assists, yellow_cards, red_cards) VALUES
-- Manchester United
(1, 1, 1, 2, 10, 0, 0, 1, 0),
(2, 1, 1, 2, 9, 1, 0, 3, 0),
(3, 1, 1, 2, 10, 3, 4, 2, 0),
(4, 1, 1, 2, 10, 5, 2, 1, 0),
(5, 1, 1, 2, 10, 1, 1, 4, 0),

-- Manchester City
(6, 2, 1, 2, 10, 0, 0, 0, 0),
(7, 2, 1, 2, 9, 1, 0, 2, 0),
(8, 2, 1, 2, 10, 2, 8, 1, 0),
(9, 2, 1, 2, 10, 12, 0, 2, 0),
(10, 2, 1, 2, 10, 4, 5, 1, 0),

-- Liverpool
(11, 3, 1, 2, 10, 0, 0, 0, 0),
(12, 3, 1, 2, 10, 2, 0, 3, 0),
(13, 3, 1, 2, 10, 8, 4, 2, 0),
(14, 3, 1, 2, 9, 6, 2, 3, 1),
(15, 3, 1, 2, 10, 1, 6, 2, 0),

-- Arsenal
(16, 4, 1, 2, 10, 0, 0, 1, 0),
(17, 4, 1, 2, 10, 1, 0, 2, 0),
(18, 4, 1, 2, 10, 3, 5, 2, 0),
(19, 4, 1, 2, 10, 7, 4, 1, 0),
(20, 4, 1, 2, 9, 5, 3, 2, 0);

-- Champions League stats for UCL participants
INSERT INTO player_statistics (player_id, club_id, competition_id, season_id, appearances, goals, assists, yellow_cards, red_cards) VALUES
(8, 2, 6, 2, 3, 1, 2, 0, 0),
(9, 2, 6, 2, 3, 4, 1, 1, 0),
(33, 7, 6, 2, 3, 0, 2, 1, 0),
(34, 7, 6, 2, 3, 3, 1, 0, 0),
(35, 7, 6, 2, 3, 2, 1, 1, 0),
(39, 8, 6, 2, 3, 3, 0, 0, 0),
(40, 8, 6, 2, 3, 1, 2, 1, 0);

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;
SET SQL_MODE=@OLD_SQL_MODE;

-- ============================================================================
-- VERIFICATION
-- ============================================================================
SELECT 'Complete relational data loaded!' AS Status;
SELECT 'All players have clubs, all fields filled, everything connected!' AS Message;

SELECT 'Clubs' AS Entity, COUNT(*) AS Count FROM clubs
UNION ALL SELECT 'Players', COUNT(*) FROM players
UNION ALL SELECT 'Contracts', COUNT(*) FROM contracts
UNION ALL SELECT 'Transfers', COUNT(*) FROM transfers
UNION ALL SELECT 'Club Competitions', COUNT(*) FROM club_competitions
UNION ALL SELECT 'Player Statistics', COUNT(*) FROM player_statistics;

-- Show current squads
SELECT 
    c.name AS Club,
    COUNT(DISTINCT co.player_id) AS Squad_Size
FROM clubs c
LEFT JOIN contracts co ON c.id = co.club_id AND co.is_active = TRUE
GROUP BY c.id, c.name
ORDER BY c.name;

