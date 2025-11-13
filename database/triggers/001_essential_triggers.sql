-- ============================================================================
-- Essential Database Triggers
-- Ensures relational integrity when transfers occur
-- ============================================================================

USE footmarket;

-- Drop existing triggers


DELIMITER $$

-- Trigger 1: Auto-deactivate old contracts when new one is created
-- This ensures only ONE active contract per player at any time
CREATE TRIGGER trg_contracts_deactivate_old
BEFORE INSERT ON contracts
FOR EACH ROW
BEGIN
    -- Deactivate all existing active contracts for this player
    UPDATE contracts 
    SET is_active = FALSE 
    WHERE player_id = NEW.player_id 
      AND is_active = TRUE;
    
    -- Set the new contract as active
    SET NEW.is_active = TRUE;
END$$

-- NOTE: Transfer contract management is handled by sp_record_transfer stored procedure
-- NOT by triggers, to avoid conflicts and maintain validation logic

-- Trigger 3: Update timestamps on record modification
CREATE TRIGGER trg_clubs_update_timestamp
BEFORE UPDATE ON clubs
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END$$

CREATE TRIGGER trg_players_update_timestamp
BEFORE UPDATE ON players
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END$$

CREATE TRIGGER trg_contracts_update_timestamp
BEFORE UPDATE ON contracts
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END$$

DELIMITER ;

SELECT 'Essential triggers created successfully!' AS Status;
