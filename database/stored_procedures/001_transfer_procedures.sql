-- ============================================================================
-- Stored Procedures for Relational Operations
-- Handles transfers and contract updates properly
-- ============================================================================

USE footmarket;

-- Drop existing procedures if they exist
DROP PROCEDURE IF EXISTS sp_record_transfer;
DROP PROCEDURE IF EXISTS sp_get_player_current_club;

DELIMITER $$

-- Procedure to handle transfers with automatic contract management
-- VALIDATES that player is actually at from_club before allowing transfer
CREATE PROCEDURE sp_record_transfer(
    IN p_player_id BIGINT UNSIGNED,
    IN p_from_club_id BIGINT UNSIGNED,
    IN p_to_club_id BIGINT UNSIGNED,
    IN p_season_id BIGINT UNSIGNED,
    IN p_transfer_date DATE,
    IN p_fee_amount DECIMAL(12,2),
    IN p_fee_type ENUM('fixed','free','loan','undisclosed'),
    IN p_shirt_number SMALLINT,
    IN p_contract_end_date DATE
)
BEGIN
    DECLARE v_actual_club_id BIGINT UNSIGNED;
    DECLARE v_actual_club_name VARCHAR(255);
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- VALIDATION: Get player's ACTUAL current club
    SELECT club_id, c.name INTO v_actual_club_id, v_actual_club_name
    FROM contracts ct
    JOIN clubs c ON ct.club_id = c.id
    WHERE ct.player_id = p_player_id 
      AND ct.is_active = TRUE
    LIMIT 1;
    
    -- VALIDATION: Check if from_club_id matches actual current club
    IF p_from_club_id IS NOT NULL AND v_actual_club_id IS NOT NULL AND p_from_club_id != v_actual_club_id THEN
        SET @error_msg = CONCAT('LOGIC ERROR: Player is not at this club! Currently at: ', v_actual_club_name);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = @error_msg;
    END IF;
    
    -- Step 1: Deactivate old contracts for this player
    UPDATE contracts 
    SET is_active = FALSE 
    WHERE player_id = p_player_id 
      AND is_active = TRUE;
    
    -- Step 2: Record the transfer (use actual club, not what user selected)
    INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type)
    VALUES (p_player_id, v_actual_club_id, p_to_club_id, p_season_id, p_transfer_date, p_fee_amount, p_fee_type);
    
    -- Step 3: Create new contract at destination club
    INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
    VALUES (p_player_id, p_to_club_id, p_season_id, p_transfer_date, p_contract_end_date, p_shirt_number, TRUE);
    
    COMMIT;
    
    -- Return success message with updated club info
    SELECT 
        'Transfer successful!' AS Status,
        p.full_name AS Player,
        c_from.name AS From_Club,
        c_to.name AS To_Club,
        p_fee_amount AS Fee,
        p_transfer_date AS Date
    FROM players p
    LEFT JOIN clubs c_from ON v_actual_club_id = c_from.id
    JOIN clubs c_to ON p_to_club_id = c_to.id
    WHERE p.id = p_player_id;
END$$

-- Procedure to get a player's current club
CREATE PROCEDURE sp_get_player_current_club(
    IN p_player_id BIGINT UNSIGNED
)
BEGIN
    SELECT 
        p.id AS player_id,
        p.full_name AS player_name,
        c.id AS club_id,
        c.name AS club_name,
        co.shirt_number,
        co.start_date AS joined_date,
        co.end_date AS contract_expires
    FROM players p
    LEFT JOIN contracts co ON p.id = co.player_id AND co.is_active = TRUE
    LEFT JOIN clubs c ON co.club_id = c.id
    WHERE p.id = p_player_id;
END$$

DELIMITER ;

SELECT 'Transfer procedures created successfully!' AS Status;
