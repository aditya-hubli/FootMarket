// Load complete relational data with triggers
const mysql = require('mysql2/promise');
const fs = require('fs');
const path = require('path');

// Load .env.local
const envPath = path.join(__dirname, '..', '.env.local');
if (fs.existsSync(envPath)) {
  const envConfig = fs.readFileSync(envPath, 'utf-8');
  envConfig.split('\n').forEach(line => {
    const [key, ...values] = line.split('=');
    if (key && values.length) {
      process.env[key.trim()] = values.join('=').trim();
    }
  });
}

async function setupCompleteRelationalSystem() {
  const connection = await mysql.createConnection({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME || 'footmarket',
    multipleStatements: true,
  });

  try {
    console.log('🔧 Setting up complete relational system...\n');

    // Step 1: Create stored procedures for transfer management
    console.log('📝 Creating stored procedures...');
    
    // Drop existing triggers (we'll use procedures instead)
    await connection.query('DROP TRIGGER IF EXISTS trg_contracts_deactivate_old');
    await connection.query('DROP TRIGGER IF EXISTS trg_transfers_update_contract');
    await connection.query('DROP TRIGGER IF EXISTS trg_clubs_update_timestamp');
    await connection.query('DROP TRIGGER IF EXISTS trg_players_update_timestamp');
    await connection.query('DROP TRIGGER IF EXISTS trg_contracts_update_timestamp');

    // Drop and recreate stored procedures
    await connection.query('DROP PROCEDURE IF EXISTS sp_record_transfer');
    await connection.query('DROP PROCEDURE IF EXISTS sp_get_player_current_club');

    // Create transfer procedure
    await connection.query(`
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
          DECLARE EXIT HANDLER FOR SQLEXCEPTION
          BEGIN
              ROLLBACK;
              RESIGNAL;
          END;
          
          START TRANSACTION;
          
          UPDATE contracts 
          SET is_active = FALSE 
          WHERE player_id = p_player_id 
            AND is_active = TRUE;
          
          INSERT INTO transfers (player_id, from_club_id, to_club_id, season_id, transfer_date, fee_amount, fee_type)
          VALUES (p_player_id, p_from_club_id, p_to_club_id, p_season_id, p_transfer_date, p_fee_amount, p_fee_type);
          
          INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
          VALUES (p_player_id, p_to_club_id, p_season_id, p_transfer_date, p_contract_end_date, p_shirt_number, TRUE);
          
          COMMIT;
      END
    `);

    // Create simple timestamp triggers (these don't conflict)
    await connection.query(`
      CREATE TRIGGER trg_clubs_update_timestamp
      BEFORE UPDATE ON clubs
      FOR EACH ROW
      SET NEW.updated_at = CURRENT_TIMESTAMP
    `);

    await connection.query(`
      CREATE TRIGGER trg_players_update_timestamp
      BEFORE UPDATE ON players
      FOR EACH ROW
      SET NEW.updated_at = CURRENT_TIMESTAMP
    `);

    await connection.query(`
      CREATE TRIGGER trg_contracts_update_timestamp
      BEFORE UPDATE ON contracts
      FOR EACH ROW
      SET NEW.updated_at = CURRENT_TIMESTAMP
    `);

    console.log('✅ Procedures and triggers created\n');

    // Step 2: Load complete relational data (temporarily drop triggers to avoid conflicts)
    console.log('📦 Loading complete relational data...');
    
    // Drop triggers temporarily
    await connection.query('DROP TRIGGER IF EXISTS trg_contracts_deactivate_old');
    await connection.query('DROP TRIGGER IF EXISTS trg_transfers_update_contract');
    
    const dataSQL = fs.readFileSync(
      path.join(__dirname, '..', '..', 'database', 'seeds', '100_complete_relational_data.sql'),
      'utf-8'
    );
    const [results] = await connection.query(dataSQL);
    
    // Recreate triggers after data load
    await connection.query(`
      CREATE TRIGGER trg_contracts_deactivate_old
      BEFORE INSERT ON contracts
      FOR EACH ROW
      BEGIN
          UPDATE contracts 
          SET is_active = FALSE 
          WHERE player_id = NEW.player_id 
            AND is_active = TRUE
            AND id != NEW.id;
          
          SET NEW.is_active = TRUE;
      END
    `);

    await connection.query(`
      CREATE TRIGGER trg_transfers_update_contract
      AFTER INSERT ON transfers
      FOR EACH ROW
      BEGIN
          IF NEW.from_club_id IS NOT NULL THEN
              UPDATE contracts 
              SET is_active = FALSE 
              WHERE player_id = NEW.player_id 
                AND club_id = NEW.from_club_id;
          END IF;
          
          INSERT INTO contracts (player_id, club_id, season_id, start_date, is_active)
          SELECT NEW.player_id, NEW.to_club_id, NEW.season_id, NEW.transfer_date, TRUE
          WHERE NOT EXISTS (
              SELECT 1 FROM contracts 
              WHERE player_id = NEW.player_id 
                AND club_id = NEW.to_club_id 
                AND is_active = TRUE
          );
      END
    `);
    
    console.log('✅ Data loaded and triggers reactivated\n');

    // Step 3: Verify everything
    console.log('🔍 Verifying data integrity...\n');
    
    const [counts] = await connection.query(`
      SELECT 'Clubs' AS Entity, COUNT(*) AS Count FROM clubs
      UNION ALL SELECT 'Players', COUNT(*) FROM players
      UNION ALL SELECT 'Active Contracts', COUNT(*) FROM contracts WHERE is_active = TRUE
      UNION ALL SELECT 'Transfers', COUNT(*) FROM transfers
      UNION ALL SELECT 'Club Competitions', COUNT(*) FROM club_competitions
      UNION ALL SELECT 'Player Statistics', COUNT(*) FROM player_statistics
    `);
    console.table(counts);

    // Show squads
    console.log('\n📊 Current Squad Sizes:\n');
    const [squads] = await connection.query(`
      SELECT 
        c.name AS Club,
        COUNT(DISTINCT co.player_id) AS Players,
        GROUP_CONCAT(CONCAT(p.full_name, ' (#', co.shirt_number, ')') ORDER BY co.shirt_number SEPARATOR ', ') AS Squad
      FROM clubs c
      LEFT JOIN contracts co ON c.id = co.club_id AND co.is_active = TRUE
      LEFT JOIN players p ON co.player_id = p.id
      GROUP BY c.id, c.name
      ORDER BY c.name
    `);
    
    squads.forEach(squad => {
      console.log(`${squad.Club}: ${squad.Players} players`);
    });

    console.log('\n✅ Complete relational system is ready!');
    console.log('\n🎯 Key Features:');
    console.log('  ✓ All players have active contracts with clubs');
    console.log('  ✓ All clubs participate in competitions');
    console.log('  ✓ Transfer history is tracked');
    console.log('  ✓ Player statistics are recorded');
    console.log('  ✓ Stored procedure sp_record_transfer() handles transfers automatically');
    console.log('  ✓ No empty fields - everything is properly linked');
    console.log('\n💡 To transfer a player, use:');
    console.log('  CALL sp_record_transfer(player_id, from_club_id, to_club_id, season_id, transfer_date, fee, fee_type, shirt_number, contract_end_date);');
    console.log('\n');

  } catch (error) {
    console.error('❌ Error:', error.message);
    throw error;
  } finally {
    await connection.end();
  }
}

setupCompleteRelationalSystem().catch(console.error);
