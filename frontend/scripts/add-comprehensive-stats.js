const mysql = require('mysql2/promise');

const dbConfig = {
  host: 'localhost',
  user: 'root',
  password: 'Adi1Mjay$',
  database: 'footmarket',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
};

async function addStatisticsColumns() {
  const connection = await mysql.createConnection(dbConfig);
  
  try {
    console.log('Adding comprehensive statistics columns...');
    
    // Add columns one by one to handle existing columns gracefully
    const columnsToAdd = [
      'minutes_played INT DEFAULT 0',
      'saves INT DEFAULT NULL',
      'clean_sheets INT DEFAULT NULL',
      'goals_conceded INT DEFAULT NULL',
      'penalties_saved INT DEFAULT NULL',
      'dribbles_successful INT DEFAULT NULL',
      'dribbles INT DEFAULT NULL',
      'chances_created INT DEFAULT NULL',
      'tackles_won INT DEFAULT NULL',
      'tackles INT DEFAULT NULL',
      'duels_won INT DEFAULT NULL',
      'aerials_won INT DEFAULT NULL',
      'interceptions INT DEFAULT NULL',
      'clearances INT DEFAULT NULL',
      'passes_completed INT DEFAULT NULL',
      'passes_total INT DEFAULT NULL',
      'key_passes INT DEFAULT NULL'
    ];
    
    for (const column of columnsToAdd) {
      const columnName = column.split(' ')[0];
      try {
        await connection.execute(`ALTER TABLE player_statistics ADD COLUMN ${column}`);
        console.log(`✓ Added column: ${columnName}`);
      } catch (err) {
        if (err.code === 'ER_DUP_FIELDNAME') {
          console.log(`  Column ${columnName} already exists, skipping...`);
        } else {
          throw err;
        }
      }
    }
    
    console.log('✓ Successfully processed all statistics columns');
    
    // Now populate with realistic data for all players
    console.log('\nPopulating statistics for all players...');
    
    // Get all players with their positions
    const [players] = await connection.execute(`
      SELECT p.id, pos.name as position_name
      FROM players p
      JOIN positions pos ON p.primary_position_id = pos.id
    `);
    
    // Get all active seasons (last 3 seasons)
    const [seasons] = await connection.execute(`
      SELECT id, name, start_date 
      FROM seasons 
      ORDER BY start_date DESC 
      LIMIT 3
    `);
    
    // Get all competitions
    const [competitions] = await connection.execute(`
      SELECT id, name FROM competitions
    `);
    
    // Get all clubs
    const [clubs] = await connection.execute(`
      SELECT id, name FROM clubs
    `);
    
    let statsInserted = 0;
    
    for (const player of players) {
      const isGoalkeeper = player.position_name === 'Goalkeeper';
      const isDefender = ['Centre-Back', 'Left-Back', 'Right-Back'].includes(player.position_name);
      const isMidfielder = ['Central Midfield', 'Defensive Midfield', 'Attacking Midfield', 'Left Midfield', 'Right Midfield'].includes(player.position_name);
      const isAttacker = ['Centre-Forward', 'Left Winger', 'Right Winger', 'Second Striker'].includes(player.position_name);
      
      // Each player gets stats for 1-2 random seasons
      const numSeasons = Math.floor(Math.random() * 2) + 1;
      const playerSeasons = seasons.slice(0, numSeasons);
      
      for (const season of playerSeasons) {
        // Each player gets stats for 1-2 competitions per season
        const numComps = Math.floor(Math.random() * 2) + 1;
        const playerComps = competitions.slice(0, numComps);
        
        for (const comp of playerComps) {
          // Random club for this stat record
          const club = clubs[Math.floor(Math.random() * clubs.length)];
          
          // Base stats that everyone gets
          const appearances = Math.floor(Math.random() * 35) + 5; // 5-40 appearances
          const minutesPlayed = Math.floor(appearances * (60 + Math.random() * 30)); // 60-90 mins avg per game
          const yellowCards = Math.floor(Math.random() * 8);
          const redCards = Math.random() < 0.1 ? 1 : 0; // 10% chance of 1 red card
          
          let stats = {
            player_id: player.id,
            club_id: club.id,
            competition_id: comp.id,
            season_id: season.id,
            appearances,
            minutes_played: minutesPlayed,
            yellow_cards: yellowCards,
            red_cards: redCards
          };
          
          if (isGoalkeeper) {
            // Goalkeeper-specific stats
            stats.goals = 0;
            stats.assists = Math.floor(Math.random() * 2); // 0-1 assists
            stats.saves = Math.floor(appearances * (3 + Math.random() * 5)); // 3-8 saves per game
            stats.clean_sheets = Math.floor(appearances * (0.2 + Math.random() * 0.3)); // 20-50% clean sheet rate
            stats.goals_conceded = Math.floor(appearances * (0.5 + Math.random() * 1.5)); // 0.5-2 goals conceded per game
            stats.penalties_saved = Math.floor(Math.random() * 3); // 0-2 penalties saved
            stats.passes_completed = Math.floor(appearances * (15 + Math.random() * 15)); // 15-30 passes per game
            stats.passes_total = Math.floor(stats.passes_completed * 1.15); // ~85% accuracy
          } else if (isDefender) {
            // Defender stats
            stats.goals = Math.floor(Math.random() * 5); // 0-4 goals
            stats.assists = Math.floor(Math.random() * 6); // 0-5 assists
            stats.tackles_won = Math.floor(appearances * (2 + Math.random() * 3)); // 2-5 per game
            stats.tackles = Math.floor(stats.tackles_won * 1.3); // ~77% success rate
            stats.duels_won = Math.floor(appearances * (4 + Math.random() * 4)); // 4-8 per game
            stats.aerials_won = Math.floor(appearances * (2 + Math.random() * 4)); // 2-6 per game
            stats.interceptions = Math.floor(appearances * (1 + Math.random() * 3)); // 1-4 per game
            stats.clearances = Math.floor(appearances * (2 + Math.random() * 5)); // 2-7 per game
            stats.passes_completed = Math.floor(appearances * (30 + Math.random() * 30)); // 30-60 passes per game
            stats.passes_total = Math.floor(stats.passes_completed * 1.12); // ~89% accuracy
            stats.key_passes = Math.floor(Math.random() * appearances * 0.3); // 0-0.3 per game
          } else if (isMidfielder) {
            // Midfielder stats
            stats.goals = Math.floor(Math.random() * 12); // 0-11 goals
            stats.assists = Math.floor(Math.random() * 15); // 0-14 assists
            stats.chances_created = Math.floor(appearances * (0.5 + Math.random() * 2)); // 0.5-2.5 per game
            stats.key_passes = Math.floor(appearances * (0.5 + Math.random() * 2)); // 0.5-2.5 per game
            stats.dribbles_successful = Math.floor(appearances * (0.5 + Math.random() * 2.5)); // 0.5-3 per game
            stats.dribbles = Math.floor(stats.dribbles_successful * 1.5); // ~67% success rate
            stats.tackles_won = Math.floor(appearances * (1 + Math.random() * 2)); // 1-3 per game
            stats.tackles = Math.floor(stats.tackles_won * 1.3); // ~77% success
            stats.duels_won = Math.floor(appearances * (3 + Math.random() * 4)); // 3-7 per game
            stats.interceptions = Math.floor(appearances * (0.5 + Math.random() * 2)); // 0.5-2.5 per game
            stats.passes_completed = Math.floor(appearances * (40 + Math.random() * 40)); // 40-80 passes per game
            stats.passes_total = Math.floor(stats.passes_completed * 1.15); // ~87% accuracy
          } else if (isAttacker) {
            // Attacker stats
            stats.goals = Math.floor(Math.random() * 25) + 2; // 2-26 goals
            stats.assists = Math.floor(Math.random() * 15); // 0-14 assists
            stats.chances_created = Math.floor(appearances * (0.8 + Math.random() * 2)); // 0.8-2.8 per game
            stats.key_passes = Math.floor(appearances * (0.5 + Math.random() * 1.5)); // 0.5-2 per game
            stats.dribbles_successful = Math.floor(appearances * (1 + Math.random() * 3)); // 1-4 per game
            stats.dribbles = Math.floor(stats.dribbles_successful * 1.6); // ~63% success rate
            stats.duels_won = Math.floor(appearances * (2 + Math.random() * 4)); // 2-6 per game
            stats.aerials_won = Math.floor(appearances * (0.5 + Math.random() * 2)); // 0.5-2.5 per game
            stats.passes_completed = Math.floor(appearances * (20 + Math.random() * 25)); // 20-45 passes per game
            stats.passes_total = Math.floor(stats.passes_completed * 1.2); // ~83% accuracy
          }
          
          // Build INSERT query
          const columns = Object.keys(stats).join(', ');
          const placeholders = Object.keys(stats).map(() => '?').join(', ');
          const values = Object.values(stats);
          
          try {
            await connection.execute(
              `INSERT INTO player_statistics (${columns}) VALUES (${placeholders})
               ON DUPLICATE KEY UPDATE ${Object.keys(stats).filter(k => !['player_id', 'club_id', 'competition_id', 'season_id'].includes(k)).map(k => `${k} = VALUES(${k})`).join(', ')}`,
              values
            );
            statsInserted++;
          } catch (err) {
            // Ignore duplicate key errors
            if (!err.message.includes('Duplicate entry')) {
              console.error(`Error inserting stats for player ${player.id}:`, err.message);
            }
          }
        }
      }
    }
    
    console.log(`\n✓ Successfully populated ${statsInserted} statistics records`);
    console.log('✓ All players now have comprehensive performance statistics!');
    
  } catch (error) {
    console.error('Error:', error);
    throw error;
  } finally {
    await connection.end();
  }
}

addStatisticsColumns()
  .then(() => {
    console.log('\n✓ Script completed successfully!');
    process.exit(0);
  })
  .catch((error) => {
    console.error('\n✗ Script failed:', error);
    process.exit(1);
  });
