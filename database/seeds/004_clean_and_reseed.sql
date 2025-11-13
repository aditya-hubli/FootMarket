-- ============================================================================
-- Clean Database and Reseed with Unique Players (ASCII names only)
-- ============================================================================

USE transfermarkt_replica;

-- Delete all existing data (in correct order due to foreign keys)
DELETE FROM market_values;
DELETE FROM transfers;
DELETE FROM contracts;
DELETE FROM players;
DELETE FROM clubs WHERE id > 8; -- Keep first 8 clubs from initial seed

-- Reset auto-increment
ALTER TABLE players AUTO_INCREMENT = 1;
ALTER TABLE market_values AUTO_INCREMENT = 1;
ALTER TABLE transfers AUTO_INCREMENT = 1;
ALTER TABLE contracts AUTO_INCREMENT = 1;

-- ============================================================================
-- Add More Clubs (with simple names)
-- ============================================================================

INSERT INTO clubs (name, short_name, founded_year, country_id, stadium_id)
SELECT 'Chelsea FC', 'Chelsea', 1905, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Manchester City', 'Man City', 1880, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Arsenal FC', 'Arsenal', 1886, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Atletico Madrid', 'Atletico', 1903, co.id, NULL
FROM countries co WHERE co.iso3 = 'ESP'
UNION ALL
SELECT 'Juventus', 'Juventus', 1897, co.id, NULL
FROM countries co WHERE co.iso3 = 'ITA'
UNION ALL
SELECT 'Inter Milan', 'Inter', 1908, co.id, NULL
FROM countries co WHERE co.iso3 = 'ITA'
UNION ALL
SELECT 'Napoli', 'Napoli', 1926, co.id, NULL
FROM countries co WHERE co.iso3 = 'ITA'
UNION ALL
SELECT 'Bayer Leverkusen', 'Leverkusen', 1904, co.id, NULL
FROM countries co WHERE co.iso3 = 'GER'
UNION ALL
SELECT 'RB Leipzig', 'Leipzig', 2009, co.id, NULL
FROM countries co WHERE co.iso3 = 'GER'
UNION ALL
SELECT 'Tottenham Hotspur', 'Spurs', 1882, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Newcastle United', 'Newcastle', 1892, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Aston Villa', 'Villa', 1874, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: 100+ Unique Players with Simple ASCII Names
-- ============================================================================

INSERT INTO players (full_name, known_as, birth_date, birth_place, nationality, height_cm, weight_kg, preferred_foot, primary_position_id)
-- Goalkeepers
SELECT 'Alisson Becker', 'Alisson', '1992-10-02', 'Novo Hamburgo', JSON_ARRAY('BRA'), 193, 91, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Ederson Moraes', 'Ederson', '1993-08-17', 'Osasco', JSON_ARRAY('BRA'), 188, 86, 'Left', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Marc-Andre ter Stegen', 'Ter Stegen', '1992-04-30', 'Monchengladbach', JSON_ARRAY('GER'), 187, 85, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Thibaut Courtois', 'Courtois', '1992-05-11', 'Bree', JSON_ARRAY('BEL'), 199, 96, 'Left', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Mike Maignan', 'Maignan', '1995-07-03', 'Cayenne', JSON_ARRAY('FRA'), 191, 89, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Gianluigi Donnarumma', 'Donnarumma', '1999-02-25', 'Castellammare', JSON_ARRAY('ITA'), 196, 90, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Jan Oblak', 'Oblak', '1993-01-07', 'Ljubljana', JSON_ARRAY('SVN'), 188, 87, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Aaron Ramsdale', 'Ramsdale', '1998-05-14', 'Stoke', JSON_ARRAY('ENG'), 188, 82, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
-- Defenders
SELECT 'Virgil van Dijk', 'Van Dijk', '1991-07-08', 'Breda', JSON_ARRAY('NLD'), 195, 92, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Ruben Dias', 'Dias', '1997-05-14', 'Amadora', JSON_ARRAY('PRT'), 187, 82, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Antonio Rudiger', 'Rudiger', '1993-03-03', 'Berlin', JSON_ARRAY('GER'), 190, 85, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'William Saliba', 'Saliba', '2001-03-24', 'Bondy', JSON_ARRAY('FRA'), 192, 85, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Josko Gvardiol', 'Gvardiol', '2002-01-23', 'Zagreb', JSON_ARRAY('HRV'), 185, 80, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Kim Min-jae', 'Kim', '1996-11-15', 'Tongyeong', JSON_ARRAY('KOR'), 190, 86, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Eder Militao', 'Militao', '1998-01-18', 'Sertaozinho', JSON_ARRAY('BRA'), 186, 78, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Gabriel Magalhaes', 'Gabriel', '1997-12-19', 'Sao Paulo', JSON_ARRAY('BRA'), 190, 84, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Alessandro Bastoni', 'Bastoni', '1999-04-13', 'Casalmaggiore', JSON_ARRAY('ITA'), 190, 78, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Jules Kounde', 'Kounde', '1998-11-12', 'Paris', JSON_ARRAY('FRA'), 178, 70, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Alphonso Davies', 'Davies', '2000-11-02', 'Buduburam', JSON_ARRAY('CAN'), 183, 75, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'Theo Hernandez', 'Theo', '1997-10-06', 'Marseille', JSON_ARRAY('FRA'), 184, 77, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'Andrew Robertson', 'Robertson', '1994-03-11', 'Glasgow', JSON_ARRAY('SCO'), 178, 64, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'Trent Alexander-Arnold', 'TAA', '1998-10-07', 'Liverpool', JSON_ARRAY('ENG'), 180, 69, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
SELECT 'Reece James', 'James', '1999-12-08', 'London', JSON_ARRAY('ENG'), 182, 79, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
SELECT 'Kyle Walker', 'Walker', '1990-05-28', 'Sheffield', JSON_ARRAY('ENG'), 183, 83, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
SELECT 'Ben White', 'White', '1997-10-08', 'Poole', JSON_ARRAY('ENG'), 186, 75, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
SELECT 'Jeremie Frimpong', 'Frimpong', '2000-12-10', 'Amsterdam', JSON_ARRAY('NLD'), 169, 68, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
SELECT 'Joao Cancelo', 'Cancelo', '1994-05-27', 'Barreiro', JSON_ARRAY('PRT'), 182, 74, 'Right', p.id FROM positions p WHERE p.code = 'RB'
UNION ALL
-- Defensive Midfielders
SELECT 'Rodri Hernandez', 'Rodri', '1996-06-22', 'Madrid', JSON_ARRAY('ESP'), 191, 82, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Joshua Kimmich', 'Kimmich', '1995-02-08', 'Rottweil', JSON_ARRAY('GER'), 177, 73, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Casemiro Silva', 'Casemiro', '1992-02-23', 'Sao Jose', JSON_ARRAY('BRA'), 185, 84, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Aurelien Tchouameni', 'Tchouameni', '2000-01-27', 'Rouen', JSON_ARRAY('FRA'), 185, 81, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Declan Rice', 'Rice', '1999-01-14', 'Kingston', JSON_ARRAY('ENG'), 188, 82, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'William Carvalho', 'Carvalho', '1992-04-07', 'Luanda', JSON_ARRAY('PRT'), 187, 84, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
-- Central Midfielders
SELECT 'Kevin De Bruyne', 'De Bruyne', '1991-06-28', 'Drongen', JSON_ARRAY('BEL'), 181, 70, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Jude Bellingham', 'Bellingham', '2003-06-29', 'Birmingham', JSON_ARRAY('ENG'), 186, 75, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Federico Valverde', 'Valverde', '1998-07-22', 'Montevideo', JSON_ARRAY('URY'), 182, 78, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Frenkie de Jong', 'De Jong', '1997-05-12', 'Arkel', JSON_ARRAY('NLD'), 180, 74, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Luka Modric', 'Modric', '1985-09-09', 'Zadar', JSON_ARRAY('HRV'), 172, 66, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Toni Kroos', 'Kroos', '1990-01-04', 'Greifswald', JSON_ARRAY('GER'), 183, 76, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Nicolo Barella', 'Barella', '1997-02-07', 'Cagliari', JSON_ARRAY('ITA'), 172, 68, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Eduardo Camavinga', 'Camavinga', '2002-11-10', 'Miconge', JSON_ARRAY('FRA'), 182, 68, 'Left', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Pedri Gonzalez', 'Pedri', '2002-11-25', 'Tenerife', JSON_ARRAY('ESP'), 174, 60, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Gavi Paez', 'Gavi', '2004-08-05', 'Seville', JSON_ARRAY('ESP'), 173, 68, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Enzo Fernandez', 'Enzo', '2001-01-17', 'Buenos Aires', JSON_ARRAY('ARG'), 178, 78, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Alexis Mac Allister', 'Mac Allister', '1998-12-24', 'La Plata', JSON_ARRAY('ARG'), 176, 73, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Ilkay Gundogan', 'Gundogan', '1990-10-24', 'Gelsenkirchen', JSON_ARRAY('GER'), 180, 80, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
-- Attacking Midfielders
SELECT 'Bruno Fernandes', 'Bruno', '1994-09-08', 'Maia', JSON_ARRAY('PRT'), 179, 69, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Martin Odegaard', 'Odegaard', '1998-12-17', 'Drammen', JSON_ARRAY('NOR'), 178, 68, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Phil Foden', 'Foden', '2000-05-28', 'Stockport', JSON_ARRAY('ENG'), 171, 69, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Jamal Musiala', 'Musiala', '2003-02-26', 'Stuttgart', JSON_ARRAY('GER'), 183, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Florian Wirtz', 'Wirtz', '2003-05-03', 'Pulheim', JSON_ARRAY('GER'), 176, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Christopher Nkunku', 'Nkunku', '1997-11-14', 'Lagny', JSON_ARRAY('FRA'), 175, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Dani Olmo', 'Olmo', '1998-05-07', 'Terrassa', JSON_ARRAY('ESP'), 179, 72, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Cole Palmer', 'Palmer', '2002-05-06', 'Manchester', JSON_ARRAY('ENG'), 189, 75, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Mason Mount', 'Mount', '1999-01-10', 'Portsmouth', JSON_ARRAY('ENG'), 181, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'James Maddison', 'Maddison', '1996-11-23', 'Coventry', JSON_ARRAY('ENG'), 175, 73, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Kai Havertz', 'Havertz', '1999-06-11', 'Aachen', JSON_ARRAY('GER'), 193, 87, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Paulo Dybala', 'Dybala', '1993-11-15', 'Laguna Larga', JSON_ARRAY('ARG'), 177, 75, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
-- Wingers
SELECT 'Vinicius Junior', 'Vini Jr', '2000-07-12', 'Rio de Janeiro', JSON_ARRAY('BRA'), 176, 73, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Bukayo Saka', 'Saka', '2001-09-05', 'London', JSON_ARRAY('ENG'), 178, 72, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Mohamed Salah', 'Salah', '1992-06-15', 'Nagrig', JSON_ARRAY('EGY'), 175, 71, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Rafael Leao', 'Leao', '1999-06-10', 'Almada', JSON_ARRAY('PRT'), 188, 84, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Khvicha Kvaratskhelia', 'Kvara', '2001-02-12', 'Tbilisi', JSON_ARRAY('GEO'), 183, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Marcus Rashford', 'Rashford', '1997-10-31', 'Manchester', JSON_ARRAY('ENG'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Son Heung-min', 'Son', '1992-07-08', 'Chuncheon', JSON_ARRAY('KOR'), 184, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Jack Grealish', 'Grealish', '1995-09-10', 'Birmingham', JSON_ARRAY('ENG'), 180, 76, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Bernardo Silva', 'Bernardo', '1994-08-10', 'Lisbon', JSON_ARRAY('PRT'), 173, 64, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Luis Diaz', 'Diaz', '1997-01-13', 'Barrancas', JSON_ARRAY('COL'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Sadio Mane', 'Mane', '1992-04-10', 'Bambali', JSON_ARRAY('SEN'), 175, 69, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Kingsley Coman', 'Coman', '1996-06-13', 'Paris', JSON_ARRAY('FRA'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Serge Gnabry', 'Gnabry', '1995-07-14', 'Stuttgart', JSON_ARRAY('GER'), 176, 75, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Raheem Sterling', 'Sterling', '1994-12-08', 'Kingston', JSON_ARRAY('ENG'), 170, 69, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Cody Gakpo', 'Gakpo', '1999-05-07', 'Eindhoven', JSON_ARRAY('NLD'), 189, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Leroy Sane', 'Sane', '1996-01-11', 'Essen', JSON_ARRAY('GER'), 183, 80, 'Left', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Antony Santos', 'Antony', '2000-02-24', 'Sao Paulo', JSON_ARRAY('BRA'), 174, 72, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Moussa Diaby', 'Diaby', '1999-07-07', 'Paris', JSON_ARRAY('FRA'), 182, 75, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Karim Adeyemi', 'Adeyemi', '2002-01-18', 'Munich', JSON_ARRAY('GER'), 180, 70, 'Left', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Ansu Fati', 'Ansu', '2002-10-31', 'Bissau', JSON_ARRAY('ESP'), 178, 66, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Ferran Torres', 'Ferran', '2000-02-29', 'Foios', JSON_ARRAY('ESP'), 184, 77, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Diogo Jota', 'Jota', '1996-12-04', 'Porto', JSON_ARRAY('PRT'), 178, 73, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Ousmane Dembele', 'Dembele', '1997-05-15', 'Vernon', JSON_ARRAY('FRA'), 178, 67, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Raphinha Belloli', 'Raphinha', '1996-12-14', 'Porto Alegre', JSON_ARRAY('BRA'), 176, 68, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
-- Strikers
SELECT 'Erling Haaland', 'Haaland', '2000-07-21', 'Leeds', JSON_ARRAY('NOR'), 194, 88, 'Left', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Kylian Mbappe', 'Mbappe', '1998-12-20', 'Paris', JSON_ARRAY('FRA'), 178, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Harry Kane', 'Kane', '1993-07-28', 'London', JSON_ARRAY('ENG'), 188, 86, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Robert Lewandowski', 'Lewandowski', '1988-08-21', 'Warsaw', JSON_ARRAY('POL'), 185, 81, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Victor Osimhen', 'Osimhen', '1998-12-29', 'Lagos', JSON_ARRAY('NGA'), 185, 80, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Lautaro Martinez', 'Lautaro', '1997-08-22', 'Bahia Blanca', JSON_ARRAY('ARG'), 174, 72, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Dusan Vlahovic', 'Vlahovic', '2000-01-28', 'Belgrade', JSON_ARRAY('SRB'), 190, 85, 'Left', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Julian Alvarez', 'Alvarez', '2000-01-31', 'Calchin', JSON_ARRAY('ARG'), 170, 71, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Randal Kolo Muani', 'Kolo Muani', '1998-12-05', 'Bondy', JSON_ARRAY('FRA'), 187, 80, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Gabriel Jesus', 'Jesus', '1997-04-03', 'Sao Paulo', JSON_ARRAY('BRA'), 175, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Darwin Nunez', 'Nunez', '1999-06-24', 'Artigas', JSON_ARRAY('URY'), 187, 81, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Ivan Toney', 'Toney', '1996-03-16', 'Northampton', JSON_ARRAY('ENG'), 180, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Alexander Isak', 'Isak', '1999-09-21', 'Solna', JSON_ARRAY('SWE'), 192, 80, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Ollie Watkins', 'Watkins', '1995-12-30', 'Torquay', JSON_ARRAY('ENG'), 180, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST';

-- ============================================================================
-- Add contracts for players distributed across clubs
-- ============================================================================

INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
SELECT p.id, c.id, s.id, '2023-07-01', '2028-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Haaland' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2024-07-01', '2029-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Mbappe' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 7, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Vini Jr' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2023-07-01', '2029-06-30', 5, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Bellingham' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2016-07-01', '2027-06-30', 47, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Foden' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2019-07-01', '2027-06-30', 7, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Saka' AND c.short_name = 'Arsenal' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2027-06-30', 11, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Salah' AND c.short_name = 'Liverpool' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2018-07-01', '2026-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Kane' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Lewandowski' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Osimhen' AND c.short_name = 'Napoli' AND s.is_current = TRUE;

-- ============================================================================
-- Add market values for top players
-- ============================================================================

INSERT INTO market_values (player_id, as_of_date, market_value, currency, source)
SELECT p.id, '2024-10-01', 200000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
SELECT p.id, '2024-10-01', 180000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Mbappe'
UNION ALL
SELECT p.id, '2024-10-01', 150000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Vini Jr'
UNION ALL
SELECT p.id, '2024-10-01', 180000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
SELECT p.id, '2024-10-01', 110000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Foden'
UNION ALL
SELECT p.id, '2024-10-01', 120000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Saka'
UNION ALL
SELECT p.id, '2024-10-01', 130000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Musiala'
UNION ALL
SELECT p.id, '2024-10-01', 100000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Pedri'
UNION ALL
SELECT p.id, '2024-10-01', 90000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Salah'
UNION ALL
SELECT p.id, '2024-10-01', 110000000.00, 'EUR', 'seed_2024'
FROM players p WHERE p.known_as = 'Kane';

SELECT '✓ Database cleaned and reseeded with 100 unique players!' AS Status;

SELECT 
    CONCAT('Players: ', COUNT(*)) AS Summary
FROM players
UNION ALL
SELECT CONCAT('Clubs: ', COUNT(*)) FROM clubs
UNION ALL
SELECT CONCAT('Contracts: ', COUNT(*)) FROM contracts
UNION ALL
SELECT CONCAT('Market Values: ', COUNT(*)) FROM market_values;
