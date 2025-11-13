const mysql = require('mysql2/promise');

async function assignClubsToCompetitions() {
  const connection = await mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'Adi1Mjay$',
    database: 'footmarket'
  });

  console.log('\n🏆 Assigning all clubs to competitions...\n');

  try {
    // Get all clubs
    const [clubs] = await connection.query('SELECT id, name, country_id FROM clubs');
    console.log(`Found ${clubs.length} clubs`);

    // Get all competitions
    const [competitions] = await connection.query('SELECT id, name, country_id FROM competitions');
    console.log(`Found ${competitions.length} competitions`);

    // Check which clubs are NOT in any competition
    const [clubsWithoutComp] = await connection.query(`
      SELECT c.id, c.name, c.country_id
      FROM clubs c
      WHERE NOT EXISTS (
        SELECT 1 FROM club_competitions cc 
        WHERE cc.club_id = c.id AND cc.season_id = 1
      )
    `);

    console.log(`\n${clubsWithoutComp.length} clubs need to be assigned to competitions\n`);

    if (clubsWithoutComp.length === 0) {
      console.log('✅ All clubs are already assigned to competitions!');
      await connection.end();
      return;
    }

    let assigned = 0;

    for (const club of clubsWithoutComp) {
      // Try to find a competition in the same country
      let comp = competitions.find(c => c.country_id === club.country_id);
      
      // If no competition in same country, pick a random one
      if (!comp && competitions.length > 0) {
        comp = competitions[Math.floor(Math.random() * competitions.length)];
      }

      if (comp) {
        await connection.query(
          `INSERT IGNORE INTO club_competitions (club_id, competition_id, season_id)
           VALUES (?, ?, 1)`,
          [club.id, comp.id]
        );
        console.log(`✅ ${club.name} → ${comp.name}`);
        assigned++;
      } else {
        console.log(`⚠️  ${club.name} - No competition available`);
      }
    }

    console.log(`\n✅ Assigned ${assigned} clubs to competitions`);

    // Verify
    const [finalCheck] = await connection.query(`
      SELECT COUNT(*) as count
      FROM clubs c
      WHERE NOT EXISTS (
        SELECT 1 FROM club_competitions cc 
        WHERE cc.club_id = c.id AND cc.season_id = 1
      )
    `);

    console.log(`\n📊 Clubs without competitions: ${finalCheck[0].count}`);

  } finally {
    await connection.end();
  }
}

assignClubsToCompetitions().catch(console.error);
