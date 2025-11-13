const mysql = require('mysql2/promise');

async function addPlayerPhysicalData() {
  const connection = await mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'Adi1Mjay$',
    database: 'footmarket'
  });

  console.log('\n🏋️ Adding physical attributes to players table...\n');

  try {
    // Check if columns already exist
    const [columns] = await connection.query(`
      SELECT COLUMN_NAME 
      FROM INFORMATION_SCHEMA.COLUMNS 
      WHERE TABLE_SCHEMA = 'footmarket' 
        AND TABLE_NAME = 'players' 
        AND COLUMN_NAME IN ('height_cm', 'weight_kg')
    `);
    
    const existingColumns = columns.map(c => c.COLUMN_NAME);
    const needsHeight = !existingColumns.includes('height_cm');
    const needsWeight = !existingColumns.includes('weight_kg');
    
    // Add the columns if they don't exist
    if (needsHeight || needsWeight) {
      console.log('Adding columns...');
      
      if (needsHeight) {
        await connection.query(`
          ALTER TABLE players
          ADD COLUMN height_cm SMALLINT UNSIGNED DEFAULT NULL COMMENT 'Height in centimeters'
        `);
      }
      
      if (needsWeight) {
        await connection.query(`
          ALTER TABLE players
          ADD COLUMN weight_kg SMALLINT UNSIGNED DEFAULT NULL COMMENT 'Weight in kilograms'
        `);
      }
      
      console.log('✅ Columns added successfully');
    } else {
      console.log('✅ Columns already exist, skipping creation');
    }

    // Get all players
    const [players] = await connection.query('SELECT id, full_name, primary_position_id FROM players');
    console.log(`\n📊 Found ${players.length} players to update\n`);

    // Function to generate realistic heights based on position
    const generateHeight = (positionId) => {
      // Goalkeepers are typically taller
      if (positionId === 1) return Math.floor(Math.random() * 10) + 185; // 185-194cm
      // Defenders tend to be tall
      if ([2, 3, 4, 5, 6, 7].includes(positionId)) return Math.floor(Math.random() * 15) + 178; // 178-192cm
      // Midfielders average height
      if ([8, 9, 10, 11, 12].includes(positionId)) return Math.floor(Math.random() * 15) + 170; // 170-184cm
      // Forwards/Strikers varied
      return Math.floor(Math.random() * 20) + 170; // 170-189cm
    };

    // Function to generate weight based on height
    const generateWeight = (height) => {
      // BMI between 21-24 for athletes
      const bmi = 21 + Math.random() * 3;
      const heightM = height / 100;
      return Math.floor(bmi * heightM * heightM);
    };

    // Update each player with random but realistic data
    for (const player of players) {
      const height = generateHeight(player.primary_position_id);
      const weight = generateWeight(height);

      await connection.query(
        `UPDATE players SET height_cm = ?, weight_kg = ? WHERE id = ?`,
        [height, weight, player.id]
      );

      console.log(`✅ ${player.full_name}: ${height}cm, ${weight}kg`);
    }

    console.log(`\n✅ Updated ${players.length} players with physical attributes`);

    // Verify
    const [sample] = await connection.query(`
      SELECT full_name, height_cm, weight_kg, primary_position_id
      FROM players
      LIMIT 10
    `);

    console.log('\n📊 Sample data:');
    sample.forEach(p => {
      console.log(`  ${p.full_name}: ${p.height_cm}cm, ${p.weight_kg}kg`);
    });

  } catch (error) {
    console.error('Error:', error);
  } finally {
    await connection.end();
  }
}

addPlayerPhysicalData().catch(console.error);
