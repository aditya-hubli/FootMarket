-- ============================================================================
-- Essential Database Functions
-- ============================================================================

USE transfermarkt_replica;

DELIMITER $$

-- Function 1: Get player's current club ID
CREATE FUNCTION fn_get_player_current_club(p_player_id BIGINT UNSIGNED)
RETURNS BIGINT UNSIGNED
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_club_id BIGINT UNSIGNED;
    
    SELECT club_id INTO v_club_id
    FROM contracts
    WHERE player_id = p_player_id 
      AND is_active = TRUE
    LIMIT 1;
    
    RETURN v_club_id;
END$$

-- Function 2: Calculate player age
CREATE FUNCTION fn_calculate_player_age(p_birth_date DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, p_birth_date, CURDATE());
END$$

-- Function 3: Format transfer fee
CREATE FUNCTION fn_format_transfer_fee(p_amount DECIMAL(12,2), p_type VARCHAR(20))
RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
    DECLARE v_result VARCHAR(50);
    
    IF p_type = 'free' THEN
        SET v_result = 'Free Transfer';
    ELSEIF p_type = 'loan' THEN
        SET v_result = 'Loan';
    ELSEIF p_type = 'undisclosed' THEN
        SET v_result = 'Undisclosed';
    ELSEIF p_amount IS NULL THEN
        SET v_result = 'N/A';
    ELSEIF p_amount >= 1000000 THEN
        SET v_result = CONCAT('€', FORMAT(p_amount / 1000000, 2), 'M');
    ELSEIF p_amount >= 1000 THEN
        SET v_result = CONCAT('€', FORMAT(p_amount / 1000, 0), 'K');
    ELSE
        SET v_result = CONCAT('€', FORMAT(p_amount, 0));
    END IF;
    
    RETURN v_result;
END$$

DELIMITER ;

SELECT 'Essential functions created successfully!' AS Status;
