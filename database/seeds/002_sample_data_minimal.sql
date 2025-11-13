-- ============================================================================
-- Sample Data for Minimal Schema
-- ============================================================================

USE transfermarkt_replica;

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

-- Create current contracts for players
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, is_active)
SELECT p.id, c.id, 2, '2023-07-01', '2026-06-30', TRUE
FROM players p
CROSS JOIN clubs c
WHERE (p.canonical_slug = 'bruno-fernandes' AND c.short_name = 'Man Utd')
   OR (p.canonical_slug = 'marcus-rashford' AND c.short_name = 'Man Utd')
   OR (p.canonical_slug = 'casemiro' AND c.short_name = 'Man Utd')
   OR (p.canonical_slug = 'harry-maguire' AND c.short_name = 'Man Utd')
   OR (p.canonical_slug = 'robert-lewandowski' AND c.short_name = 'Barcelona')
   OR (p.canonical_slug = 'pedri' AND c.short_name = 'Barcelona')
   OR (p.canonical_slug = 'gavi' AND c.short_name = 'Barcelona')
   OR (p.canonical_slug = 'jules-kounde' AND c.short_name = 'Barcelona')
   OR (p.canonical_slug = 'vinicius-junior' AND c.short_name = 'Real Madrid')
   OR (p.canonical_slug = 'jude-bellingham' AND c.short_name = 'Real Madrid')
   OR (p.canonical_slug = 'toni-kroos' AND c.short_name = 'Real Madrid')
   OR (p.canonical_slug = 'antonio-rudiger' AND c.short_name = 'Real Madrid')
   OR (p.canonical_slug = 'harry-kane' AND c.short_name = 'Bayern')
   OR (p.canonical_slug = 'jamal-musiala' AND c.short_name = 'Bayern')
   OR (p.canonical_slug = 'joshua-kimmich' AND c.short_name = 'Bayern')
   OR (p.canonical_slug = 'matthijs-de-ligt' AND c.short_name = 'Bayern')
   OR (p.canonical_slug = 'rafael-leao' AND c.short_name = 'Milan')
   OR (p.canonical_slug = 'theo-hernandez' AND c.short_name = 'Milan')
   OR (p.canonical_slug = 'mike-maignan' AND c.short_name = 'Milan')
   OR (p.canonical_slug = 'kylian-mbappe' AND c.short_name = 'PSG')
   OR (p.canonical_slug = 'achraf-hakimi' AND c.short_name = 'PSG')
   OR (p.canonical_slug = 'marquinhos' AND c.short_name = 'PSG')
   OR (p.canonical_slug = 'mohamed-salah' AND c.short_name = 'Liverpool')
   OR (p.canonical_slug = 'virgil-van-dijk' AND c.short_name = 'Liverpool')
   OR (p.canonical_slug = 'trent-alexander-arnold' AND c.short_name = 'Liverpool');

-- Add some sample transfers
INSERT INTO transfers (player_id, from_club_id, to_club_id, transfer_date, season_id, fee_amount, fee_currency, fee_type, transfer_type)
SELECT p.id, NULL, c.id, '2023-08-01', 2, 70000000, 'EUR', 'fixed', 'permanent'
FROM players p, clubs c
WHERE p.canonical_slug = 'harry-kane' AND c.short_name = 'Bayern';

INSERT INTO transfers (player_id, from_club_id, to_club_id, transfer_date, season_id, fee_amount, fee_currency, fee_type, transfer_type)
SELECT p.id, 
       (SELECT id FROM clubs WHERE short_name = 'Dortmund' LIMIT 1), 
       (SELECT id FROM clubs WHERE short_name = 'Real Madrid' LIMIT 1), 
       '2023-07-01', 2, 103000000, 'EUR', 'fixed', 'permanent'
FROM players p
WHERE p.canonical_slug = 'jude-bellingham';

-- Link clubs to competitions
INSERT INTO club_competitions (club_id, competition_id, season_id, entry_date)
SELECT c.id, comp.id, 2, '2024-08-01'
FROM clubs c
CROSS JOIN competitions comp
WHERE (c.short_name IN ('Man Utd', 'Man City', 'Liverpool', 'Chelsea') AND comp.short_name = 'EPL')
   OR (c.short_name IN ('Barcelona', 'Real Madrid') AND comp.short_name = 'La Liga')
   OR (c.short_name IN ('Bayern', 'Dortmund') AND comp.short_name = 'Bundesliga')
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
