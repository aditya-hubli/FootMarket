-- ============================================================================
-- Sample Data for Minimal Schema (Without Trigger Conflicts)
-- ============================================================================

USE transfermarkt_replica;

SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;

-- Insert Clubs
INSERT INTO clubs (name, short_name, founded_year, country_id, canonical_slug) VALUES
('Manchester United', 'Man Utd', 1878, 1, 'manchester-united'),
('FC Barcelona', 'Barcelona', 1899, 2, 'fc-barcelona'),
('Real Madrid', 'Real Madrid', 1902, 2, 'real-madrid'),
('Bayern Munich', 'Bayern', 1900, 3, 'bayern-munich'),
('AC Milan', 'Milan', 1899, 4, 'ac-milan'),
('Juventus', 'Juventus', 1897, 4, 'juventus'),
('Paris Saint-Germain', 'PSG', 1970, 5, 'paris-saint-germain'),
('Liverpool FC', 'Liverpool', 1892, 1, 'liverpool-fc'),
('Chelsea FC', 'Chelsea', 1905, 1, 'chelsea-fc'),
('Manchester City', 'Man City', 1880, 1, 'manchester-city');

-- Insert Players with minimal schema
INSERT INTO players (full_name, birth_date, nationality_id, primary_position_id, canonical_slug) VALUES
-- Manchester United players
('Bruno Fernandes', '1994-09-08', 6, 12, 'bruno-fernandes'),
('Marcus Rashford', '1997-10-31', 1, 14, 'marcus-rashford'),
('Casemiro', '1992-02-23', 9, 8, 'casemiro'),
('Harry Maguire', '1993-03-05', 1, 4, 'harry-maguire'),

-- Barcelona players
('Robert Lewandowski', '1988-08-21', 6, 16, 'robert-lewandowski'),
('Pedri', '2002-11-25', 2, 9, 'pedri'),
('Gavi', '2004-08-05', 2, 9, 'gavi'),
('Jules Kounde', '1998-11-12', 5, 4, 'jules-kounde'),

-- Real Madrid players
('Vinicius Junior', '2000-07-12', 9, 14, 'vinicius-junior'),
('Jude Bellingham', '2003-06-29', 1, 12, 'jude-bellingham'),
('Toni Kroos', '1990-01-04', 3, 9, 'toni-kroos'),
('Antonio Rudiger', '1993-03-03', 3, 4, 'antonio-rudiger'),

-- Bayern Munich players
('Harry Kane', '1993-07-28', 1, 16, 'harry-kane'),
('Jamal Musiala', '2003-02-26', 3, 12, 'jamal-musiala'),
('Joshua Kimmich', '1995-02-08', 3, 8, 'joshua-kimmich'),
('Matthijs de Ligt', '1999-08-12', 7, 4, 'matthijs-de-ligt'),

-- AC Milan players
('Rafael Leao', '1999-06-10', 6, 14, 'rafael-leao'),
('Theo Hernandez', '1997-10-06', 5, 5, 'theo-hernandez'),
('Mike Maignan', '1995-07-03', 5, 1, 'mike-maignan'),

-- Paris Saint-Germain players
('Kylian Mbappe', '1998-12-20', 5, 16, 'kylian-mbappe'),
('Achraf Hakimi', '1998-11-04', 2, 2, 'achraf-hakimi'),
('Marquinhos', '1994-05-14', 9, 4, 'marquinhos'),

-- Liverpool players
('Mohamed Salah', '1992-06-15', 2, 13, 'mohamed-salah'),
('Virgil van Dijk', '1991-07-08', 7, 4, 'virgil-van-dijk'),
('Trent Alexander-Arnold', '1998-10-07', 1, 2, 'trent-alexander-arnold'),

-- Free agents (no club currently)
('Cristiano Ronaldo', '1985-02-05', 6, 16, 'cristiano-ronaldo'),
('Lionel Messi', '1987-06-24', 10, 13, 'lionel-messi');

-- Add some sample transfers (these will automatically create contracts via trigger)
INSERT INTO transfers (player_id, from_club_id, to_club_id, transfer_date, season_id, fee_amount, fee_currency, fee_type, transfer_type)
VALUES
-- Bruno to Man Utd
((SELECT id FROM players WHERE canonical_slug = 'bruno-fernandes'), NULL, (SELECT id FROM clubs WHERE short_name = 'Man Utd'), '2023-07-01', 2, 65000000, 'EUR', 'fixed', 'permanent'),
-- Rashford to Man Utd
((SELECT id FROM players WHERE canonical_slug = 'marcus-rashford'), NULL, (SELECT id FROM clubs WHERE short_name = 'Man Utd'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Casemiro to Man Utd
((SELECT id FROM players WHERE canonical_slug = 'casemiro'), NULL, (SELECT id FROM clubs WHERE short_name = 'Man Utd'), '2023-08-15', 2, 70000000, 'EUR', 'fixed', 'permanent'),
-- Maguire to Man Utd
((SELECT id FROM players WHERE canonical_slug = 'harry-maguire'), NULL, (SELECT id FROM clubs WHERE short_name = 'Man Utd'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),

-- Lewandowski to Barcelona
((SELECT id FROM players WHERE canonical_slug = 'robert-lewandowski'), NULL, (SELECT id FROM clubs WHERE short_name = 'Barcelona'), '2023-07-01', 2, 45000000, 'EUR', 'fixed', 'permanent'),
-- Pedri to Barcelona
((SELECT id FROM players WHERE canonical_slug = 'pedri'), NULL, (SELECT id FROM clubs WHERE short_name = 'Barcelona'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Gavi to Barcelona
((SELECT id FROM players WHERE canonical_slug = 'gavi'), NULL, (SELECT id FROM clubs WHERE short_name = 'Barcelona'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Kounde to Barcelona
((SELECT id FROM players WHERE canonical_slug = 'jules-kounde'), NULL, (SELECT id FROM clubs WHERE short_name = 'Barcelona'), '2023-07-20', 2, 50000000, 'EUR', 'fixed', 'permanent'),

-- Vinicius to Real Madrid
((SELECT id FROM players WHERE canonical_slug = 'vinicius-junior'), NULL, (SELECT id FROM clubs WHERE short_name = 'Real Madrid'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Bellingham to Real Madrid
((SELECT id FROM players WHERE canonical_slug = 'jude-bellingham'), NULL, (SELECT id FROM clubs WHERE short_name = 'Real Madrid'), '2023-07-01', 2, 103000000, 'EUR', 'fixed', 'permanent'),
-- Kroos to Real Madrid
((SELECT id FROM players WHERE canonical_slug = 'toni-kroos'), NULL, (SELECT id FROM clubs WHERE short_name = 'Real Madrid'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Rudiger to Real Madrid
((SELECT id FROM players WHERE canonical_slug = 'antonio-rudiger'), NULL, (SELECT id FROM clubs WHERE short_name = 'Real Madrid'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),

-- Kane to Bayern
((SELECT id FROM players WHERE canonical_slug = 'harry-kane'), NULL, (SELECT id FROM clubs WHERE short_name = 'Bayern'), '2023-08-01', 2, 100000000, 'EUR', 'fixed', 'permanent'),
-- Musiala to Bayern
((SELECT id FROM players WHERE canonical_slug = 'jamal-musiala'), NULL, (SELECT id FROM clubs WHERE short_name = 'Bayern'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Kimmich to Bayern
((SELECT id FROM players WHERE canonical_slug = 'joshua-kimmich'), NULL, (SELECT id FROM clubs WHERE short_name = 'Bayern'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- De Ligt to Bayern
((SELECT id FROM players WHERE canonical_slug = 'matthijs-de-ligt'), NULL, (SELECT id FROM clubs WHERE short_name = 'Bayern'), '2023-07-01', 2, 67000000, 'EUR', 'fixed', 'permanent'),

-- Leao to Milan
((SELECT id FROM players WHERE canonical_slug = 'rafael-leao'), NULL, (SELECT id FROM clubs WHERE short_name = 'Milan'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Hernandez to Milan
((SELECT id FROM players WHERE canonical_slug = 'theo-hernandez'), NULL, (SELECT id FROM clubs WHERE short_name = 'Milan'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Maignan to Milan
((SELECT id FROM players WHERE canonical_slug = 'mike-maignan'), NULL, (SELECT id FROM clubs WHERE short_name = 'Milan'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),

-- Mbappe to PSG
((SELECT id FROM players WHERE canonical_slug = 'kylian-mbappe'), NULL, (SELECT id FROM clubs WHERE short_name = 'PSG'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Hakimi to PSG
((SELECT id FROM players WHERE canonical_slug = 'achraf-hakimi'), NULL, (SELECT id FROM clubs WHERE short_name = 'PSG'), '2023-07-01', 2, 60000000, 'EUR', 'fixed', 'permanent'),
-- Marquinhos to PSG
((SELECT id FROM players WHERE canonical_slug = 'marquinhos'), NULL, (SELECT id FROM clubs WHERE short_name = 'PSG'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),

-- Salah to Liverpool
((SELECT id FROM players WHERE canonical_slug = 'mohamed-salah'), NULL, (SELECT id FROM clubs WHERE short_name = 'Liverpool'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Van Dijk to Liverpool
((SELECT id FROM players WHERE canonical_slug = 'virgil-van-dijk'), NULL, (SELECT id FROM clubs WHERE short_name = 'Liverpool'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent'),
-- Trent to Liverpool
((SELECT id FROM players WHERE canonical_slug = 'trent-alexander-arnold'), NULL, (SELECT id FROM clubs WHERE short_name = 'Liverpool'), '2023-07-01', 2, 0, 'EUR', 'free', 'permanent');

-- Link clubs to competitions
INSERT INTO club_competitions (club_id, competition_id, season_id, entry_date)
SELECT c.id, comp.id, 2, '2024-08-01'
FROM clubs c
CROSS JOIN competitions comp
WHERE (c.short_name IN ('Man Utd', 'Man City', 'Liverpool', 'Chelsea') AND comp.short_name = 'EPL')
   OR (c.short_name IN ('Barcelona', 'Real Madrid') AND comp.short_name = 'La Liga')
   OR (c.short_name IN ('Bayern') AND comp.short_name = 'Bundesliga')
   OR (c.short_name IN ('Milan', 'Juventus') AND comp.short_name = 'Serie A')
   OR (c.short_name = 'PSG' AND comp.short_name = 'Ligue 1');

-- Add UCL participation
INSERT INTO club_competitions (club_id, competition_id, season_id, entry_date)
SELECT c.id, comp.id, 2, '2024-09-01'
FROM clubs c
CROSS JOIN competitions comp
WHERE c.short_name IN ('Real Madrid', 'Barcelona', 'Bayern', 'Man City', 'PSG', 'Liverpool')
  AND comp.short_name = 'UCL';

-- Add some player statistics
INSERT INTO player_statistics (player_id, season_id, competition_id, club_id, appearances, goals, assists, yellow_cards, red_cards, minutes_played)
VALUES
-- Salah stats
((SELECT id FROM players WHERE canonical_slug = 'mohamed-salah'), 2, 1, (SELECT id FROM clubs WHERE short_name = 'Liverpool'), 25, 18, 10, 2, 0, 2100),
-- Kane stats
((SELECT id FROM players WHERE canonical_slug = 'harry-kane'), 2, 3, (SELECT id FROM clubs WHERE short_name = 'Bayern'), 20, 22, 8, 1, 0, 1800),
-- Mbappe stats
((SELECT id FROM players WHERE canonical_slug = 'kylian-mbappe'), 2, 5, (SELECT id FROM clubs WHERE short_name = 'PSG'), 22, 25, 12, 3, 0, 1950);

SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET SQL_MODE=@OLD_SQL_MODE;

SELECT 'Sample data inserted successfully!' AS Status;

-- Show counts
SELECT 'Clubs' AS TableName, COUNT(*) AS RecordCount FROM clubs
UNION ALL
SELECT 'Players', COUNT(*) FROM players
UNION ALL
SELECT 'Contracts', COUNT(*) FROM contracts
UNION ALL
SELECT 'Transfers', COUNT(*) FROM transfers
UNION ALL
SELECT 'Club Competitions', COUNT(*) FROM club_competitions
UNION ALL
SELECT 'Player Statistics', COUNT(*) FROM player_statistics;
