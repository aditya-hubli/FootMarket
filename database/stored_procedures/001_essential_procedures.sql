-- ============================================================================
-- Essential Stored Procedures
-- ============================================================================

USE transfermarkt_replica;

DELIMITER $$

-- Procedure 1: Add New Player with Validation
CREATE PROCEDURE sp_add_player(
    IN p_full_name VARCHAR(255),
    IN p_birth_date DATE,
    IN p_nationality_id INT UNSIGNED,
    IN p_position_id INT UNSIGNED,
    IN p_canonical_slug VARCHAR(255),
    OUT p_player_id BIGINT UNSIGNED,
    OUT p_error_message VARCHAR(255)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_error_message = 'Error: Failed to create player';
        SET p_player_id = NULL;
        ROLLBACK;
    END;
    
    START TRANSACTION;
    
    -- Validate nationality exists
    IF NOT EXISTS (SELECT 1 FROM countries WHERE id = p_nationality_id) THEN
        SET p_error_message = 'Error: Invalid nationality';
        SET p_player_id = NULL;
        ROLLBACK;
    ELSE
        -- Validate position exists
        IF NOT EXISTS (SELECT 1 FROM positions WHERE id = p_position_id) THEN
            SET p_error_message = 'Error: Invalid position';
            SET p_player_id = NULL;
            ROLLBACK;
        ELSE
            -- Check if slug already exists
            IF EXISTS (SELECT 1 FROM players WHERE canonical_slug = p_canonical_slug) THEN
                SET p_error_message = 'Error: Player slug already exists';
                SET p_player_id = NULL;
                ROLLBACK;
            ELSE
                -- Insert player
                INSERT INTO players (full_name, birth_date, nationality_id, primary_position_id, canonical_slug)
                VALUES (p_full_name, p_birth_date, p_nationality_id, p_position_id, p_canonical_slug);
                
                SET p_player_id = LAST_INSERT_ID();
                SET p_error_message = NULL;
                COMMIT;
            END IF;
        END IF;
    END IF;
END$$

-- Procedure 2: Record Transfer with Auto-Contract Management
CREATE PROCEDURE sp_record_transfer(
    IN p_player_id BIGINT UNSIGNED,
    IN p_from_club_id BIGINT UNSIGNED,
    IN p_to_club_id BIGINT UNSIGNED,
    IN p_season_id BIGINT UNSIGNED,
    IN p_transfer_date DATE,
    IN p_fee_amount DECIMAL(12,2),
    IN p_fee_type VARCHAR(20),
    OUT p_transfer_id BIGINT UNSIGNED,
    OUT p_error_message VARCHAR(255)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_error_message = 'Error: Failed to record transfer';
        SET p_transfer_id = NULL;
        ROLLBACK;
    END;
    
    START TRANSACTION;
    
    -- Validate player exists
    IF NOT EXISTS (SELECT 1 FROM players WHERE id = p_player_id) THEN
        SET p_error_message = 'Error: Player not found';
        SET p_transfer_id = NULL;
        ROLLBACK;
    ELSE
        -- Validate destination club exists
        IF NOT EXISTS (SELECT 1 FROM clubs WHERE id = p_to_club_id) THEN
            SET p_error_message = 'Error: Destination club not found';
            SET p_transfer_id = NULL;
            ROLLBACK;
        ELSE
            -- Validate season exists
            IF NOT EXISTS (SELECT 1 FROM seasons WHERE id = p_season_id) THEN
                SET p_error_message = 'Error: Season not found';
                SET p_transfer_id = NULL;
                ROLLBACK;
            ELSE
                -- Insert transfer (trigger will handle contract updates)
                INSERT INTO transfers (
                    player_id, from_club_id, to_club_id, season_id, 
                    transfer_date, fee_amount, fee_type
                )
                VALUES (
                    p_player_id, p_from_club_id, p_to_club_id, p_season_id,
                    p_transfer_date, p_fee_amount, p_fee_type
                );
                
                SET p_transfer_id = LAST_INSERT_ID();
                SET p_error_message = NULL;
                COMMIT;
            END IF;
        END IF;
    END IF;
END$$

-- Procedure 3: Get Club Squad with Statistics
CREATE PROCEDURE sp_get_club_squad(
    IN p_club_id BIGINT UNSIGNED
)
BEGIN
    SELECT 
        p.id as player_id,
        p.full_name,
        p.canonical_slug,
        fn_calculate_player_age(p.birth_date) as age,
        pos.code as position,
        pos.category as position_category,
        c.shirt_number,
        c.start_date as joined_date,
        COALESCE(SUM(ps.appearances), 0) as total_appearances,
        COALESCE(SUM(ps.goals), 0) as total_goals,
        COALESCE(SUM(ps.assists), 0) as total_assists,
        co.name as nationality,
        co.iso2 as nationality_code
    FROM contracts c
    JOIN players p ON c.player_id = p.id
    JOIN positions pos ON p.primary_position_id = pos.id
    JOIN countries co ON p.nationality_id = co.id
    LEFT JOIN player_statistics ps ON ps.player_id = p.id AND ps.club_id = c.club_id
    WHERE c.club_id = p_club_id 
      AND c.is_active = TRUE
    GROUP BY 
        p.id, p.full_name, p.canonical_slug, p.birth_date, 
        pos.code, pos.category, c.shirt_number, c.start_date,
        co.name, co.iso2
    ORDER BY pos.category, p.full_name;
END$$

DELIMITER ;

SELECT 'Essential stored procedures created successfully!' AS Status;
