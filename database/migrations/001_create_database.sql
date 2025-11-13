-- ============================================================================
-- Transfermarkt Replica Database - Initial Database Creation
-- ============================================================================
-- Version: 1.0
-- Date: 2024-10-24
-- Description: Creates the main database with proper character set and collation
-- ============================================================================

-- Drop database if exists (CAUTION: Use only in development)
-- Uncomment the next line only if you want to start fresh
-- DROP DATABASE IF EXISTS transfermarkt_replica;

-- Create the main database
CREATE DATABASE IF NOT EXISTS transfermarkt_replica

-- Select the database
USE transfermarkt_replica;

-- Display success message
SELECT 'Database transfermarkt_replica created successfully!' AS Status;

-- Show database configuration
SELECT 
    SCHEMA_NAME,
    DEFAULT_CHARACTER_SET_NAME,
    DEFAULT_COLLATION_NAME
FROM information_schema.SCHEMATA
WHERE SCHEMA_NAME = 'transfermarkt_replica';
