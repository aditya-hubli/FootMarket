-- ============================================================================
-- Transfermarkt Replica Database - Minimal Essential Schema
-- ============================================================================
-- Version: 3.0
-- Date: 2025-11-10
-- Description: Minimal schema with only essential columns and proper FK relationships
-- Philosophy: Every table is linked, no orphaned data, no unnecessary fields
-- ============================================================================

USE footmarket;

-- ============================================================================
-- REFERENCE/LOOKUP TABLES
-- ============================================================================

-- Countries table
CREATE TABLE IF NOT EXISTS countries (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    iso2 CHAR(2) NOT NULL,
    UNIQUE KEY ux_countries_iso2 (iso2)
) ENGINE=InnoDB;

-- Positions table
CREATE TABLE IF NOT EXISTS positions (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL,
    name VARCHAR(64) NOT NULL,
    category VARCHAR(32) NOT NULL COMMENT 'Goalkeeper, Defender, Midfielder, Attacker',
    UNIQUE KEY ux_positions_code (code)
) ENGINE=InnoDB;

-- Seasons table
CREATE TABLE IF NOT EXISTS seasons (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) NOT NULL COMMENT 'e.g., 2024/25',
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    UNIQUE KEY ux_seasons_name (name)
) ENGINE=InnoDB;

-- ============================================================================
-- CORE ENTITY TABLES (Properly Linked)
-- ============================================================================

-- Competitions table - MUST belong to a country OR be international
CREATE TABLE IF NOT EXISTS competitions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    short_name VARCHAR(64) NOT NULL,
    country_id INT UNSIGNED DEFAULT NULL,
    type ENUM('league','cup','international') NOT NULL DEFAULT 'league',
    tier INT DEFAULT 1,
    FOREIGN KEY (country_id) REFERENCES countries(id) ON DELETE RESTRICT,
    KEY ix_competitions_country (country_id)
) ENGINE=InnoDB;

-- Clubs table - MUST belong to a country
CREATE TABLE IF NOT EXISTS clubs (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    short_name VARCHAR(128) DEFAULT NULL,
    founded_year SMALLINT DEFAULT NULL,
    country_id INT UNSIGNED NOT NULL,
    canonical_slug VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY ux_clubs_slug (canonical_slug),
    FOREIGN KEY (country_id) REFERENCES countries(id) ON DELETE RESTRICT,
    KEY ix_clubs_country (country_id)
) ENGINE=InnoDB;

-- Players table - MUST have a position
CREATE TABLE IF NOT EXISTS players (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_date DATE DEFAULT NULL,
    nationality_id INT UNSIGNED NOT NULL COMMENT 'Primary nationality',
    primary_position_id INT UNSIGNED NOT NULL,
    canonical_slug VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY ux_players_slug (canonical_slug),
    FOREIGN KEY (nationality_id) REFERENCES countries(id) ON DELETE RESTRICT,
    FOREIGN KEY (primary_position_id) REFERENCES positions(id) ON DELETE RESTRICT,
    KEY ix_players_nationality (nationality_id),
    KEY ix_players_position (primary_position_id)
) ENGINE=InnoDB;

-- ============================================================================
-- RELATIONSHIP TABLES (Link Everything Together)
-- ============================================================================

-- Club Competitions - Links clubs to competitions they participate in
CREATE TABLE IF NOT EXISTS club_competitions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    club_id BIGINT UNSIGNED NOT NULL,
    competition_id BIGINT UNSIGNED NOT NULL,
    season_id BIGINT UNSIGNED NOT NULL,
    joined_date DATE DEFAULT NULL,
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE,
    FOREIGN KEY (competition_id) REFERENCES competitions(id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES seasons(id) ON DELETE CASCADE,
    UNIQUE KEY ux_club_comp_season (club_id, competition_id, season_id),
    KEY ix_cc_club (club_id),
    KEY ix_cc_competition (competition_id)
) ENGINE=InnoDB;

-- Contracts - Links players to clubs (current squad)
CREATE TABLE IF NOT EXISTS contracts (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    player_id BIGINT UNSIGNED NOT NULL,
    club_id BIGINT UNSIGNED NOT NULL,
    season_id BIGINT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE DEFAULT NULL,
    shirt_number SMALLINT DEFAULT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES seasons(id) ON DELETE CASCADE,
    KEY ix_contracts_player (player_id),
    KEY ix_contracts_club (club_id),
    KEY ix_contracts_active (is_active)
) ENGINE=InnoDB;

-- Transfers - Links player movement between clubs
CREATE TABLE IF NOT EXISTS transfers (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    player_id BIGINT UNSIGNED NOT NULL,
    from_club_id BIGINT UNSIGNED DEFAULT NULL,
    to_club_id BIGINT UNSIGNED NOT NULL,
    season_id BIGINT UNSIGNED NOT NULL,
    transfer_date DATE NOT NULL,
    fee_amount DECIMAL(12,2) DEFAULT NULL,
    fee_type ENUM('fixed','free','loan','undisclosed') DEFAULT 'fixed',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    FOREIGN KEY (from_club_id) REFERENCES clubs(id) ON DELETE SET NULL,
    FOREIGN KEY (to_club_id) REFERENCES clubs(id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES seasons(id) ON DELETE CASCADE,
    KEY ix_transfers_player (player_id),
    KEY ix_transfers_from (from_club_id),
    KEY ix_transfers_to (to_club_id),
    KEY ix_transfers_season (season_id),
    KEY ix_transfers_date (transfer_date)
) ENGINE=InnoDB;

-- Player Statistics - Links players to their performance in competitions
CREATE TABLE IF NOT EXISTS player_statistics (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    player_id BIGINT UNSIGNED NOT NULL,
    club_id BIGINT UNSIGNED NOT NULL,
    competition_id BIGINT UNSIGNED NOT NULL,
    season_id BIGINT UNSIGNED NOT NULL,
    appearances INT DEFAULT 0,
    goals INT DEFAULT 0,
    assists INT DEFAULT 0,
    yellow_cards INT DEFAULT 0,
    red_cards INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES players(id) ON DELETE CASCADE,
    FOREIGN KEY (club_id) REFERENCES clubs(id) ON DELETE CASCADE,
    FOREIGN KEY (competition_id) REFERENCES competitions(id) ON DELETE CASCADE,
    FOREIGN KEY (season_id) REFERENCES seasons(id) ON DELETE CASCADE,
    UNIQUE KEY ux_player_stats (player_id, club_id, competition_id, season_id),
    KEY ix_ps_player (player_id),
    KEY ix_ps_club (club_id),
    KEY ix_ps_competition (competition_id)
) ENGINE=InnoDB;

-- ============================================================================
-- AUTHENTICATION
-- ============================================================================

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role ENUM('admin','editor') DEFAULT 'editor',
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY ux_users_email (email)
) ENGINE=InnoDB;
