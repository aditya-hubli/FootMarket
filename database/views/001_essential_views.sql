-- ============================================================================
-- Essential Database Views for Frontend
-- These power the club detail pages, competition pages, and squad listings
-- ============================================================================

USE footmarket;

-- View 1: Player Profiles (for player listing and detail pages)
-- FIXED: Added computed fields that frontend expects (age, primary_nationality, primary_position)
CREATE OR REPLACE VIEW vw_player_profiles AS
SELECT 
    p.id,
    p.full_name,
    p.birth_date,
    p.canonical_slug,
    p.primary_position_id,
    p.nationality_id,
    p.preferred_foot,
    p.height_cm,
    p.weight_kg,
    -- Computed age from birth_date
    TIMESTAMPDIFF(YEAR, p.birth_date, CURDATE()) as age,
    -- Nationality fields (frontend expects "primary_nationality")
    c.name as nationality,
    c.name as primary_nationality,
    c.iso2 as nationality_code,
    -- Position fields (frontend expects "primary_position")
    pos.code as position_code,
    pos.name as position_name,
    pos.name as primary_position,
    pos.category as position_category,
    -- Current club from active contract
    co.club_id as current_club_id,
    cl.name as current_club,
    cl.name as current_club_name,
    co.shirt_number,
    -- Stats
    (SELECT COUNT(*) FROM transfers WHERE player_id = p.id) as total_transfers,
    p.created_at,
    p.updated_at
FROM players p
JOIN countries c ON p.nationality_id = c.id
JOIN positions pos ON p.primary_position_id = pos.id
LEFT JOIN contracts co ON p.id = co.player_id AND co.is_active = TRUE
LEFT JOIN clubs cl ON co.club_id = cl.id;

-- View 2: Club Profiles (for club listing and detail pages)
CREATE OR REPLACE VIEW vw_club_profiles AS
SELECT 
    cl.id,
    cl.name,
    cl.short_name,
    cl.founded_year,
    cl.canonical_slug,
    c.name as country,
    c.iso2 as country_code,
    comp.name as league_name,
    -- Squad size
    (SELECT COUNT(DISTINCT player_id) FROM contracts WHERE club_id = cl.id AND is_active = TRUE) as squad_size,
    -- Total transfers
    (SELECT COUNT(*) FROM transfers WHERE from_club_id = cl.id OR to_club_id = cl.id) as total_transfers,
    cl.created_at,
    cl.updated_at
FROM clubs cl
JOIN countries c ON cl.country_id = c.id
LEFT JOIN club_competitions cc ON cl.id = cc.club_id AND cc.season_id = 1
LEFT JOIN competitions comp ON cc.competition_id = comp.id;

-- View 3: Transfer Activity (for transfers page)
CREATE OR REPLACE VIEW vw_transfer_activity AS
SELECT 
    t.id,
    t.transfer_date,
    t.fee_amount,
    t.fee_type,
    p.full_name as player_name,
    p.canonical_slug as player_slug,
    pos.code as position,
    fc.name as from_club_name,
    fc.canonical_slug as from_club_slug,
    tc.name as to_club_name,
    tc.canonical_slug as to_club_slug,
    s.name as season_name,
    t.created_at
FROM transfers t
JOIN players p ON t.player_id = p.id
JOIN positions pos ON p.primary_position_id = pos.id
LEFT JOIN clubs fc ON t.from_club_id = fc.id
JOIN clubs tc ON t.to_club_id = tc.id
JOIN seasons s ON t.season_id = s.id
ORDER BY t.transfer_date DESC;

-- View 4: Current Squads (players currently at each club)
CREATE OR REPLACE VIEW vw_current_squads AS
SELECT 
    c.id as contract_id,
    c.club_id,
    cl.name as club_name,
    c.player_id,
    p.full_name,
    p.canonical_slug as player_slug,
    p.birth_date,
    c.shirt_number,
    pos.code as position_code,
    pos.name as position_name,
    pos.category as position_category,
    c.start_date as joined_date,
    c.end_date as contract_expires
FROM contracts c
JOIN players p ON c.player_id = p.id
JOIN clubs cl ON c.club_id = cl.id
JOIN positions pos ON p.primary_position_id = pos.id
WHERE c.is_active = TRUE
ORDER BY pos.category, p.full_name;

-- View 5: Player Statistics Summary (aggregated stats per player)
CREATE OR REPLACE VIEW vw_player_statistics AS
SELECT 
    ps.player_id,
    p.full_name as player_name,
    SUM(ps.appearances) as total_appearances,
    SUM(ps.goals) as total_goals,
    SUM(ps.assists) as total_assists,
    SUM(ps.yellow_cards) as total_yellow_cards,
    SUM(ps.red_cards) as total_red_cards,
    COUNT(DISTINCT ps.competition_id) as competitions_played,
    COUNT(DISTINCT ps.season_id) as seasons_played
FROM player_statistics ps
JOIN players p ON ps.player_id = p.id
GROUP BY ps.player_id, p.full_name;

SELECT 'Essential views created successfully!' AS Status;
