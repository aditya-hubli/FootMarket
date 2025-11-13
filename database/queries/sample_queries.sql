-- ============================================================================
-- Sample Queries - Common Use Cases
-- ============================================================================
-- Collection of useful queries for the Transfermarkt Replica database
-- ============================================================================

USE transfermarkt_replica;

-- ============================================================================
-- PLAYER QUERIES
-- ============================================================================

-- 1. Get complete player profile by ID
SELECT * FROM vw_player_profiles WHERE id = 1;

-- 2. Get complete player profile by slug
SELECT * FROM vw_player_profiles WHERE canonical_slug = 'bob-smith';

-- 3. Search players by name (fulltext)
SELECT * FROM vw_player_profiles
WHERE MATCH(full_name, known_as) AGAINST('Smith' IN NATURAL LANGUAGE MODE)
ORDER BY latest_market_value DESC
LIMIT 10;

-- 4. Get top 20 most valuable players
SELECT * FROM vw_top_players_by_value LIMIT 20;

-- 5. Get all players by position
SELECT * FROM vw_player_profiles
WHERE position = 'Striker'
  AND is_retired = FALSE
ORDER BY latest_market_value DESC;

-- 6. Get players by nationality
SELECT * FROM vw_player_profiles
WHERE primary_nationality = 'BRA'
ORDER BY latest_market_value DESC
LIMIT 20;

-- 7. Get young talents (under 23, high market value)
SELECT * FROM vw_player_profiles
WHERE age < 23
  AND is_retired = FALSE
  AND latest_market_value > 10000000
ORDER BY latest_market_value DESC;

-- 8. Get player career history
CALL sp_get_player_profile(1, NULL);

-- 9. Search players with filters
CALL sp_search_players('Carlos', NULL, 'ESP', 20, 30, FALSE, 20, 0);

-- ============================================================================
-- CLUB QUERIES
-- ============================================================================

-- 10. Get club profile with squad
SELECT * FROM vw_club_profiles WHERE id = 1;

-- 11. Get current squad for a club
SELECT * FROM vw_current_squads
WHERE club_id = 1
ORDER BY position_category, shirt_number;

-- 12. Get club squad by slug
CALL sp_get_club_squad(NULL, 'man-utd', NULL);

-- 13. Get total squad value by club
SELECT 
    club_name,
    COUNT(*) AS squad_size,
    SUM(market_value) AS total_value,
    AVG(market_value) AS avg_value,
    MAX(market_value) AS max_value
FROM vw_current_squads
GROUP BY club_id, club_name
ORDER BY total_value DESC;

-- 14. Get clubs by country
SELECT * FROM vw_club_profiles
WHERE country = 'Spain'
  AND is_active = TRUE
ORDER BY total_squad_value DESC;

-- ============================================================================
-- TRANSFER QUERIES
-- ============================================================================

-- 15. Get recent transfers (last 30 days)
SELECT * FROM vw_transfer_activity
WHERE transfer_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY transfer_date DESC;

-- 16. Get most expensive transfers in a season
SELECT * FROM vw_transfer_activity
WHERE season_name = '2024/25'
  AND fee_amount IS NOT NULL
ORDER BY fee_amount DESC
LIMIT 20;

-- 17. Get all transfers for a specific player
SELECT * FROM vw_transfer_activity
WHERE player_id = 1
ORDER BY transfer_date DESC;

-- 18. Get transfers by club (incoming)
SELECT * FROM vw_transfer_activity
WHERE to_club_id = 1
  AND season_name = '2024/25'
ORDER BY transfer_date DESC;

-- 19. Get transfers by club (outgoing)
SELECT * FROM vw_transfer_activity
WHERE from_club_id = 1
  AND season_name = '2024/25'
ORDER BY transfer_date DESC;

-- 20. Get free transfers
SELECT * FROM vw_transfer_activity
WHERE transfer_type = 'free'
  AND season_name = '2024/25'
ORDER BY transfer_date DESC;

-- 21. Get loan deals
SELECT * FROM vw_transfer_activity
WHERE transfer_type = 'loan'
  AND season_name = '2024/25'
ORDER BY transfer_date DESC;

-- ============================================================================
-- MARKET VALUE QUERIES
-- ============================================================================

-- 22. Get market value history for a player
SELECT * FROM vw_market_value_trends
WHERE player_id = 1
ORDER BY as_of_date DESC;

-- 23. Get biggest market value increases (last 6 months)
SELECT 
    player_name,
    previous_value,
    market_value AS current_value,
    value_change,
    value_change_percent,
    as_of_date
FROM vw_market_value_trends
WHERE as_of_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
  AND value_change_percent > 0
ORDER BY value_change_percent DESC
LIMIT 20;

-- 24. Get biggest market value decreases
SELECT 
    player_name,
    previous_value,
    market_value AS current_value,
    value_change,
    value_change_percent,
    as_of_date
FROM vw_market_value_trends
WHERE as_of_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
  AND value_change_percent < 0
ORDER BY value_change_percent ASC
LIMIT 20;

-- 25. Get average market value by position
SELECT 
    pos.name AS position,
    COUNT(DISTINCT p.id) AS player_count,
    AVG(mv.market_value) AS avg_value,
    MAX(mv.market_value) AS max_value
FROM players p
JOIN positions pos ON pos.id = p.primary_position_id
JOIN (
    SELECT player_id, market_value
    FROM market_values mv1
    WHERE as_of_date = (
        SELECT MAX(as_of_date) FROM market_values mv2 
        WHERE mv2.player_id = mv1.player_id
    )
) mv ON mv.player_id = p.id
WHERE p.is_retired = FALSE
GROUP BY pos.id, pos.name
ORDER BY avg_value DESC;

-- ============================================================================
-- STATISTICS QUERIES
-- ============================================================================

-- 26. Get top scorers by season
SELECT 
    p.full_name AS player,
    c.name AS club,
    SUM(pss.goals) AS total_goals,
    SUM(pss.appearances) AS appearances
FROM player_season_stats pss
JOIN players p ON p.id = pss.player_id
JOIN clubs c ON c.id = pss.club_id
JOIN seasons s ON s.id = pss.season_id
WHERE s.name = '2024/25'
GROUP BY p.id, p.full_name, c.name
ORDER BY total_goals DESC
LIMIT 20;

-- 27. Get top assist providers by season
SELECT 
    p.full_name AS player,
    c.name AS club,
    SUM(pss.assists) AS total_assists,
    SUM(pss.appearances) AS appearances
FROM player_season_stats pss
JOIN players p ON p.id = pss.player_id
JOIN clubs c ON c.id = pss.club_id
JOIN seasons s ON s.id = pss.season_id
WHERE s.name = '2024/25'
GROUP BY p.id, p.full_name, c.name
ORDER BY total_assists DESC
LIMIT 20;

-- 28. Get player's goal contribution rate
SELECT 
    p.full_name,
    SUM(pss.goals) AS total_goals,
    SUM(pss.assists) AS total_assists,
    SUM(pss.goals + pss.assists) AS goal_contributions,
    SUM(pss.appearances) AS appearances,
    ROUND(SUM(pss.goals + pss.assists) / NULLIF(SUM(pss.appearances), 0), 2) AS contribution_per_game
FROM player_season_stats pss
JOIN players p ON p.id = pss.player_id
JOIN seasons s ON s.id = pss.season_id
WHERE s.is_current = TRUE
GROUP BY p.id, p.full_name
HAVING appearances > 5
ORDER BY contribution_per_game DESC
LIMIT 20;

-- ============================================================================
-- ANALYTICAL QUERIES
-- ============================================================================

-- 29. Get club spending by season
SELECT 
    c.name AS club,
    s.name AS season,
    COUNT(*) AS transfers_in,
    SUM(CASE WHEN t.fee_amount IS NOT NULL THEN t.fee_amount ELSE 0 END) AS total_spent
FROM transfers t
JOIN clubs c ON c.id = t.to_club_id
JOIN seasons s ON s.id = t.season_id
WHERE t.transfer_type IN ('transfer')
  AND s.name = '2024/25'
GROUP BY c.id, c.name, s.name
ORDER BY total_spent DESC
LIMIT 20;

-- 30. Get club revenue from transfers by season
SELECT 
    c.name AS club,
    s.name AS season,
    COUNT(*) AS transfers_out,
    SUM(CASE WHEN t.fee_amount IS NOT NULL THEN t.fee_amount ELSE 0 END) AS total_revenue
FROM transfers t
JOIN clubs c ON c.id = t.from_club_id
JOIN seasons s ON s.id = t.season_id
WHERE t.transfer_type IN ('transfer')
  AND s.name = '2024/25'
GROUP BY c.id, c.name, s.name
ORDER BY total_revenue DESC
LIMIT 20;

-- 31. Get transfer balance (spending vs revenue)
WITH club_spending AS (
    SELECT 
        t.to_club_id AS club_id,
        SUM(CASE WHEN t.fee_amount IS NOT NULL THEN t.fee_amount ELSE 0 END) AS spent
    FROM transfers t
    JOIN seasons s ON s.id = t.season_id
    WHERE s.name = '2024/25' AND t.transfer_type = 'transfer'
    GROUP BY t.to_club_id
),
club_revenue AS (
    SELECT 
        t.from_club_id AS club_id,
        SUM(CASE WHEN t.fee_amount IS NOT NULL THEN t.fee_amount ELSE 0 END) AS earned
    FROM transfers t
    JOIN seasons s ON s.id = t.season_id
    WHERE s.name = '2024/25' AND t.transfer_type = 'transfer'
    GROUP BY t.from_club_id
)
SELECT 
    c.name AS club,
    COALESCE(cs.spent, 0) AS total_spent,
    COALESCE(cr.earned, 0) AS total_earned,
    COALESCE(cr.earned, 0) - COALESCE(cs.spent, 0) AS net_balance
FROM clubs c
LEFT JOIN club_spending cs ON cs.club_id = c.id
LEFT JOIN club_revenue cr ON cr.club_id = c.id
WHERE cs.spent IS NOT NULL OR cr.earned IS NOT NULL
ORDER BY net_balance DESC;

-- 32. Get nationality distribution in a league
SELECT 
    co.name AS nationality,
    COUNT(DISTINCT p.id) AS player_count
FROM contracts ct
JOIN players p ON p.id = ct.player_id
JOIN clubs c ON c.id = ct.club_id
JOIN countries co ON co.iso3 = p.primary_nationality
JOIN competitions comp ON comp.country_id = c.country_id
WHERE ct.is_active = TRUE
  AND comp.name = 'Premier League'
GROUP BY co.name
ORDER BY player_count DESC;

-- 33. Get average age by club
SELECT 
    c.name AS club,
    COUNT(*) AS squad_size,
    ROUND(AVG(TIMESTAMPDIFF(YEAR, p.birth_date, CURDATE())), 1) AS avg_age,
    MIN(TIMESTAMPDIFF(YEAR, p.birth_date, CURDATE())) AS youngest,
    MAX(TIMESTAMPDIFF(YEAR, p.birth_date, CURDATE())) AS oldest
FROM contracts ct
JOIN clubs c ON c.id = ct.club_id
JOIN players p ON p.id = ct.player_id
WHERE ct.is_active = TRUE
  AND (ct.end_date IS NULL OR ct.end_date >= CURDATE())
GROUP BY c.id, c.name
ORDER BY avg_age ASC;

-- ============================================================================
-- ADMIN / DATA QUALITY QUERIES
-- ============================================================================

-- 34. Find players without market values
SELECT p.id, p.full_name, p.birth_date
FROM players p
LEFT JOIN market_values mv ON mv.player_id = p.id
WHERE mv.id IS NULL
  AND p.is_retired = FALSE
LIMIT 20;

-- 35. Find duplicate player names (potential merges)
SELECT 
    full_name,
    birth_date,
    COUNT(*) AS count,
    GROUP_CONCAT(id) AS player_ids
FROM players
GROUP BY full_name, birth_date
HAVING count > 1;

-- 36. Get audit log for a specific player
SELECT *
FROM audit_log
WHERE entity_type = 'players'
  AND entity_id = '1'
ORDER BY created_at DESC
LIMIT 20;

-- 37. Get data quality issues summary
SELECT 
    issue_type,
    severity,
    status,
    COUNT(*) AS count
FROM data_quality_issues
GROUP BY issue_type, severity, status
ORDER BY severity DESC, count DESC;

-- 38. Get unprocessed raw ingest records
SELECT 
    source_name,
    entity_type,
    COUNT(*) AS pending_count
FROM raw_ingest
WHERE processed = FALSE
GROUP BY source_name, entity_type
ORDER BY pending_count DESC;

-- ============================================================================
-- PERFORMANCE / MONITORING QUERIES
-- ============================================================================

-- 39. Get table sizes
SELECT 
    TABLE_NAME,
    TABLE_ROWS,
    ROUND(DATA_LENGTH / 1024 / 1024, 2) AS data_size_mb,
    ROUND(INDEX_LENGTH / 1024 / 1024, 2) AS index_size_mb,
    ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024 / 1024, 2) AS total_size_mb
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'transfermarkt_replica'
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY (DATA_LENGTH + INDEX_LENGTH) DESC;

-- 40. Get index usage statistics
SELECT 
    TABLE_NAME,
    INDEX_NAME,
    CARDINALITY,
    INDEX_TYPE
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'transfermarkt_replica'
  AND INDEX_NAME != 'PRIMARY'
ORDER BY TABLE_NAME, CARDINALITY DESC;
