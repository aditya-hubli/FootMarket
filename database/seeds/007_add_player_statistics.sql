-- ============================================================================
-- Add Player Performance Statistics
-- ============================================================================

USE transfermarkt_replica;

-- Create player_statistics table if it doesn't exist
CREATE TABLE IF NOT EXISTS player_statistics (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    player_id BIGINT UNSIGNED NOT NULL,
    season_id BIGINT UNSIGNED NOT NULL,
    competition_id BIGINT UNSIGNED DEFAULT NULL,
    
    -- General stats
    appearances INT DEFAULT 0,
    minutes_played INT DEFAULT 0,
    
    -- Attacking stats
    goals INT DEFAULT 0,
    assists INT DEFAULT 0,
    penalties_scored INT DEFAULT 0,
    penalties_missed INT DEFAULT 0,
    shots_total INT DEFAULT 0,
    shots_on_target INT DEFAULT 0,
    chances_created INT DEFAULT 0,
    dribbles_attempted INT DEFAULT 0,
    dribbles_successful INT DEFAULT 0,
    
    -- Defensive stats
    tackles_total INT DEFAULT 0,
    tackles_won INT DEFAULT 0,
    interceptions INT DEFAULT 0,
    clearances INT DEFAULT 0,
    blocks INT DEFAULT 0,
    duels_total INT DEFAULT 0,
    duels_won INT DEFAULT 0,
    aerials_won INT DEFAULT 0,
    
    -- Goalkeeper stats
    saves INT DEFAULT 0,
    saves_inside_box INT DEFAULT 0,
    penalties_saved INT DEFAULT 0,
    punches INT DEFAULT 0,
    catches INT DEFAULT 0,
    clean_sheets INT DEFAULT 0,
    goals_conceded INT DEFAULT 0,
    
    -- Discipline
    yellow_cards INT DEFAULT 0,
    red_cards INT DEFAULT 0,
    fouls_committed INT DEFAULT 0,
    fouls_won INT DEFAULT 0,
    
    -- Passing
    passes_total INT DEFAULT 0,
    passes_completed INT DEFAULT 0,
    key_passes INT DEFAULT 0,
    crosses_total INT DEFAULT 0,
    crosses_accurate INT DEFAULT 0,
    
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES seasons(id) ON DELETE CASCADE,
    FOREIGN KEY (competition_id) REFERENCES competitions(id) ON DELETE SET NULL,
    UNIQUE KEY ux_player_season_comp (player_id, season_id, competition_id),
    KEY ix_player_stats (player_id, season_id)
) ENGINE=InnoDB
COMMENT='Player performance statistics by season';

-- Add statistics for attackers/forwards
INSERT INTO player_statistics (player_id, season_id, appearances, minutes_played, goals, assists, penalties_scored, shots_total, shots_on_target, chances_created, dribbles_attempted, dribbles_successful, tackles_total, tackles_won, duels_total, duels_won, yellow_cards, red_cards, passes_total, passes_completed, key_passes)
SELECT p.id, s.id, 38, 3240, 36, 12, 8, 145, 89, 45, 120, 78, 15, 10, 150, 95, 3, 0, 890, 765, 42
FROM players p, seasons s WHERE p.known_as = 'Haaland' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 2850, 28, 8, 5, 125, 78, 38, 95, 62, 12, 8, 130, 82, 2, 0, 780, 665, 35
FROM players p, seasons s WHERE p.known_as = 'Kane' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 34, 2890, 26, 10, 4, 118, 72, 52, 145, 98, 18, 12, 165, 102, 4, 0, 1020, 875, 48
FROM players p, seasons s WHERE p.known_as = 'Mbappe' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 36, 3050, 24, 15, 2, 102, 65, 68, 168, 115, 22, 15, 180, 118, 5, 0, 1150, 985, 62
FROM players p, seasons s WHERE p.known_as = 'Vini Jr' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 32, 2680, 22, 7, 6, 95, 58, 42, 88, 56, 14, 9, 125, 78, 3, 0, 720, 615, 38
FROM players p, seasons s WHERE p.known_as = 'Osimhen' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 2950, 21, 9, 3, 108, 68, 48, 125, 85, 16, 11, 145, 92, 4, 0, 850, 725, 45
FROM players p, seasons s WHERE p.known_as = 'Salah' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2780, 18, 12, 2, 92, 55, 58, 135, 92, 19, 13, 158, 98, 3, 0, 950, 815, 52
FROM players p, seasons s WHERE p.known_as = 'Leao' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 31, 2450, 16, 8, 1, 85, 52, 45, 118, 78, 15, 10, 138, 85, 4, 0, 780, 665, 42
FROM players p, seasons s WHERE p.known_as = 'Rashford' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 30, 2380, 15, 11, 0, 78, 48, 52, 145, 102, 18, 12, 162, 105, 2, 0, 890, 765, 48
FROM players p, seasons s WHERE p.known_as = 'Kvara' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 28, 2120, 14, 8, 2, 68, 42, 38, 98, 65, 12, 8, 125, 78, 3, 0, 680, 585, 35
FROM players p, seasons s WHERE p.known_as = 'Son' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 29, 2250, 13, 10, 1, 72, 45, 45, 108, 72, 14, 9, 135, 85, 2, 0, 750, 645, 42
FROM players p, seasons s WHERE p.known_as = 'Saka' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 25, 1850, 12, 7, 0, 62, 38, 35, 88, 58, 10, 6, 105, 65, 3, 0, 620, 535, 32
FROM players p, seasons s WHERE p.known_as = 'Yamal' AND s.is_current = TRUE;

-- Add statistics for midfielders
INSERT INTO player_statistics (player_id, season_id, appearances, minutes_played, goals, assists, shots_total, shots_on_target, chances_created, dribbles_attempted, dribbles_successful, tackles_total, tackles_won, interceptions, duels_total, duels_won, yellow_cards, passes_total, passes_completed, key_passes)
SELECT p.id, s.id, 36, 3100, 19, 14, 88, 52, 78, 125, 88, 28, 20, 15, 185, 125, 6, 1850, 1645, 72
FROM players p, seasons s WHERE p.known_as = 'Bellingham' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 34, 2920, 12, 16, 68, 42, 85, 145, 105, 32, 24, 18, 195, 135, 5, 2150, 1950, 82
FROM players p, seasons s WHERE p.known_as = 'Foden' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 32, 2780, 10, 18, 52, 32, 92, 138, 98, 35, 26, 20, 188, 128, 4, 2380, 2145, 88
FROM players p, seasons s WHERE p.known_as = 'De Bruyne' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 3050, 8, 12, 45, 28, 68, 115, 82, 38, 28, 22, 175, 118, 7, 2250, 2035, 65
FROM players p, seasons s WHERE p.known_as = 'Bruno' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2850, 7, 10, 38, 22, 58, 105, 75, 32, 24, 18, 165, 108, 5, 2080, 1885, 58
FROM players p, seasons s WHERE p.known_as = 'Odegaard' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 31, 2680, 6, 9, 35, 20, 52, 98, 68, 28, 20, 15, 152, 98, 4, 1920, 1745, 52
FROM players p, seasons s WHERE p.known_as = 'Musiala' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 30, 2520, 5, 8, 32, 18, 48, 88, 62, 25, 18, 14, 145, 92, 3, 1785, 1625, 48
FROM players p, seasons s WHERE p.known_as = 'Pedri' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 28, 2350, 4, 7, 28, 15, 42, 75, 52, 22, 16, 12, 135, 85, 4, 1650, 1505, 42
FROM players p, seasons s WHERE p.known_as = 'Gavi' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 29, 2450, 3, 6, 22, 12, 38, 68, 48, 20, 14, 10, 128, 78, 3, 1580, 1445, 38
FROM players p, seasons s WHERE p.known_as = 'Wirtz' AND s.is_current = TRUE;

-- Add statistics for defensive midfielders
INSERT INTO player_statistics (player_id, season_id, appearances, minutes_played, goals, assists, tackles_total, tackles_won, interceptions, clearances, blocks, duels_total, duels_won, aerials_won, yellow_cards, red_cards, passes_total, passes_completed, fouls_committed)
SELECT p.id, s.id, 37, 3180, 5, 9, 88, 68, 72, 45, 22, 245, 168, 55, 8, 0, 2850, 2625, 42
FROM players p, seasons s WHERE p.known_as = 'Rodri' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 3020, 3, 7, 82, 64, 68, 42, 20, 235, 162, 52, 7, 0, 2680, 2475, 38
FROM players p, seasons s WHERE p.known_as = 'Rice' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2850, 2, 6, 78, 60, 65, 38, 18, 225, 155, 48, 9, 1, 2520, 2325, 45
FROM players p, seasons s WHERE p.known_as = 'Casemiro' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 34, 2920, 4, 8, 75, 58, 62, 35, 16, 218, 148, 45, 6, 0, 2450, 2265, 35
FROM players p, seasons s WHERE p.known_as = 'Tchouameni' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 36, 3080, 3, 11, 72, 56, 58, 32, 15, 205, 142, 42, 5, 0, 2680, 2485, 32
FROM players p, seasons s WHERE p.known_as = 'Kimmich' AND s.is_current = TRUE;

-- Add statistics for defenders
INSERT INTO player_statistics (player_id, season_id, appearances, minutes_played, goals, assists, tackles_total, tackles_won, interceptions, clearances, blocks, duels_total, duels_won, aerials_won, yellow_cards, red_cards, passes_total, passes_completed, fouls_committed)
SELECT p.id, s.id, 35, 3150, 4, 2, 68, 52, 82, 145, 38, 195, 138, 88, 4, 0, 1850, 1685, 28
FROM players p, seasons s WHERE p.known_as = 'Van Dijk' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 36, 3200, 3, 3, 72, 56, 78, 138, 35, 188, 132, 82, 5, 0, 1920, 1755, 32
FROM players p, seasons s WHERE p.known_as = 'Rudiger' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 34, 3050, 2, 2, 70, 54, 75, 132, 32, 182, 128, 78, 6, 0, 1780, 1625, 30
FROM players p, seasons s WHERE p.known_as = 'Dias' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2920, 2, 1, 75, 58, 80, 128, 30, 175, 122, 75, 4, 0, 1650, 1505, 28
FROM players p, seasons s WHERE p.known_as = 'Saliba' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 32, 2850, 1, 3, 72, 56, 76, 125, 28, 168, 118, 72, 5, 0, 1720, 1575, 26
FROM players p, seasons s WHERE p.known_as = 'Gvardiol' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 3100, 3, 8, 65, 50, 68, 95, 22, 158, 112, 45, 4, 0, 2150, 1980, 24
FROM players p, seasons s WHERE p.known_as = 'TAA' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 28, 2450, 2, 6, 58, 45, 62, 88, 20, 145, 102, 38, 6, 1, 1850, 1705, 28
FROM players p, seasons s WHERE p.known_as = 'James' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2880, 1, 9, 62, 48, 65, 72, 18, 152, 108, 35, 5, 0, 1920, 1765, 22
FROM players p, seasons s WHERE p.known_as = 'Davies' AND s.is_current = TRUE;

-- Add statistics for goalkeepers
INSERT INTO player_statistics (player_id, season_id, appearances, minutes_played, goals, assists, saves, saves_inside_box, penalties_saved, punches, catches, clean_sheets, goals_conceded, yellow_cards, passes_total, passes_completed)
SELECT p.id, s.id, 38, 3420, 0, 1, 128, 92, 3, 18, 85, 22, 28, 1, 1250, 1085
FROM players p, seasons s WHERE p.known_as = 'Alisson' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 37, 3330, 0, 2, 115, 82, 2, 15, 78, 20, 32, 0, 1420, 1265
FROM players p, seasons s WHERE p.known_as = 'Ederson' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 35, 3150, 0, 0, 125, 88, 4, 20, 82, 18, 35, 2, 1180, 1025
FROM players p, seasons s WHERE p.known_as = 'Courtois' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 36, 3240, 0, 1, 118, 85, 2, 17, 80, 19, 33, 1, 1320, 1155
FROM players p, seasons s WHERE p.known_as = 'Ter Stegen' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 34, 3060, 0, 0, 122, 87, 3, 19, 76, 17, 38, 1, 1095, 945
FROM players p, seasons s WHERE p.known_as = 'Maignan' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 33, 2970, 0, 1, 110, 78, 1, 16, 72, 16, 40, 2, 1150, 995
FROM players p, seasons s WHERE p.known_as = 'Donnarumma' AND s.is_current = TRUE
UNION ALL
SELECT p.id, s.id, 32, 2880, 0, 0, 108, 76, 2, 15, 68, 15, 42, 1, 980, 845
FROM players p, seasons s WHERE p.known_as = 'Oblak' AND s.is_current = TRUE;

SELECT '✓ Player statistics added successfully!' AS Status;

SELECT 
    CONCAT('Total Statistics Records: ', COUNT(*)) AS Summary
FROM player_statistics
UNION ALL
SELECT CONCAT('Attackers with stats: ', COUNT(DISTINCT player_id)) 
FROM player_statistics WHERE goals >= 10
UNION ALL
SELECT CONCAT('Goalkeepers with stats: ', COUNT(DISTINCT player_id)) 
FROM player_statistics WHERE saves > 0;
