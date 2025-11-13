-- ============================================================================
-- Seed More Realistic Football Players with Unique Names
-- ============================================================================
-- This script adds 100+ unique football players from various countries
-- ============================================================================

USE transfermarkt_replica;

-- First, let's add more clubs for variety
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
SELECT 'Olympique Marseille', 'Marseille', 1899, co.id, NULL
FROM countries co WHERE co.iso3 = 'FRA'
UNION ALL
SELECT 'RB Leipzig', 'Leipzig', 2009, co.id, NULL
FROM countries co WHERE co.iso3 = 'GER'
UNION ALL
SELECT 'Tottenham Hotspur', 'Spurs', 1882, co.id, NULL
FROM countries co WHERE co.iso3 = 'ENG'
UNION ALL
SELECT 'Sevilla FC', 'Sevilla', 1890, co.id, NULL
FROM countries co WHERE co.iso3 = 'ESP'
UNION ALL
SELECT 'AS Roma', 'Roma', 1927, co.id, NULL
FROM countries co WHERE co.iso3 = 'ITA'
UNION ALL
SELECT 'Ajax Amsterdam', 'Ajax', 1900, co.id, NULL
FROM countries co WHERE co.iso3 = 'NLD'
UNION ALL
SELECT 'Benfica', 'Benfica', 1904, co.id, NULL
FROM countries co WHERE co.iso3 = 'PRT'
UNION ALL
SELECT 'Porto', 'Porto', 1893, co.id, NULL
FROM countries co WHERE co.iso3 = 'PRT'
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ============================================================================
-- SEED: Diverse Players with Unique Names
-- ============================================================================

INSERT INTO players (full_name, known_as, birth_date, birth_place, nationality, height_cm, weight_kg, preferred_foot, primary_position_id)
SELECT 'Erling Haaland', 'Haaland', '2000-07-21', 'Leeds', JSON_ARRAY('NOR'), 194, 88, 'Left', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Kylian Mbappé', 'Mbappé', '1998-12-20', 'Paris', JSON_ARRAY('FRA'), 178, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Vinicius Junior', 'Vini Jr', '2000-07-12', 'Rio de Janeiro', JSON_ARRAY('BRA'), 176, 73, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Jude Bellingham', 'Bellingham', '2003-06-29', 'Birmingham', JSON_ARRAY('ENG'), 186, 75, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Phil Foden', 'Foden', '2000-05-28', 'Stockport', JSON_ARRAY('ENG'), 171, 69, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Bukayo Saka', 'Saka', '2001-09-05', 'London', JSON_ARRAY('ENG'), 178, 72, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Federico Valverde', 'Valverde', '1998-07-22', 'Montevideo', JSON_ARRAY('URY'), 182, 78, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Jamal Musiala', 'Musiala', '2003-02-26', 'Stuttgart', JSON_ARRAY('GER'), 183, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Pedri González', 'Pedri', '2002-11-25', 'Tenerife', JSON_ARRAY('ESP'), 174, 60, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Gavi Páez', 'Gavi', '2004-08-05', 'Seville', JSON_ARRAY('ESP'), 173, 68, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Florian Wirtz', 'Wirtz', '2003-05-03', 'Pulheim', JSON_ARRAY('GER'), 176, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Rafael Leão', 'Leão', '1999-06-10', 'Almada', JSON_ARRAY('PRT'), 188, 84, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Victor Osimhen', 'Osimhen', '1998-12-29', 'Lagos', JSON_ARRAY('NGA'), 185, 80, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Khvicha Kvaratskhelia', 'Kvara', '2001-02-12', 'Tbilisi', JSON_ARRAY('GEO'), 183, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Declan Rice', 'Rice', '1999-01-14', 'Kingston', JSON_ARRAY('ENG'), 188, 82, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Rodri Hernández', 'Rodri', '1996-06-22', 'Madrid', JSON_ARRAY('ESP'), 191, 82, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Joshua Kimmich', 'Kimmich', '1995-02-08', 'Rottweil', JSON_ARRAY('GER'), 177, 73, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Aurélien Tchouaméni', 'Tchouaméni', '2000-01-27', 'Rouen', JSON_ARRAY('FRA'), 185, 81, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Eduardo Camavinga', 'Camavinga', '2002-11-10', 'Miconge', JSON_ARRAY('FRA'), 182, 68, 'Left', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Enzo Fernández', 'Enzo', '2001-01-17', 'Buenos Aires', JSON_ARRAY('ARG'), 178, 78, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Alexis Mac Allister', 'Mac Allister', '1998-12-24', 'La Plata', JSON_ARRAY('ARG'), 176, 73, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Martin Ødegaard', 'Ødegaard', '1998-12-17', 'Drammen', JSON_ARRAY('NOR'), 178, 68, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Bruno Fernandes', 'Bruno', '1994-09-08', 'Maia', JSON_ARRAY('PRT'), 179, 69, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Kevin De Bruyne', 'De Bruyne', '1991-06-28', 'Drongen', JSON_ARRAY('BEL'), 181, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Bernardo Silva', 'Bernardo', '1994-08-10', 'Lisbon', JSON_ARRAY('PRT'), 173, 64, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Jack Grealish', 'Grealish', '1995-09-10', 'Birmingham', JSON_ARRAY('ENG'), 180, 76, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Marcus Rashford', 'Rashford', '1997-10-31', 'Manchester', JSON_ARRAY('ENG'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Son Heung-min', 'Son', '1992-07-08', 'Chuncheon', JSON_ARRAY('KOR'), 184, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Mohamed Salah', 'Salah', '1992-06-15', 'Nagrig', JSON_ARRAY('EGY'), 175, 71, 'Left', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Harry Kane', 'Kane', '1993-07-28', 'London', JSON_ARRAY('ENG'), 188, 86, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Robert Lewandowski', 'Lewandowski', '1988-08-21', 'Warsaw', JSON_ARRAY('POL'), 185, 81, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Lautaro Martínez', 'Lautaro', '1997-08-22', 'Bahía Blanca', JSON_ARRAY('ARG'), 174, 72, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Dusan Vlahović', 'Vlahović', '2000-01-28', 'Belgrade', JSON_ARRAY('SRB'), 190, 85, 'Left', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Christopher Nkunku', 'Nkunku', '1997-11-14', 'Lagny-sur-Marne', JSON_ARRAY('FRA'), 175, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Dani Olmo', 'Olmo', '1998-05-07', 'Terrassa', JSON_ARRAY('ESP'), 179, 72, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Cole Palmer', 'Palmer', '2002-05-06', 'Manchester', JSON_ARRAY('ENG'), 189, 75, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Julián Álvarez', 'Álvarez', '2000-01-31', 'Calchin', JSON_ARRAY('ARG'), 170, 71, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Randal Kolo Muani', 'Kolo Muani', '1998-12-05', 'Bondy', JSON_ARRAY('FRA'), 187, 80, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Josko Gvardiol', 'Gvardiol', '2002-01-23', 'Zagreb', JSON_ARRAY('HRV'), 185, 80, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'William Saliba', 'Saliba', '2001-03-24', 'Bondy', JSON_ARRAY('FRA'), 192, 85, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Ruben Dias', 'Dias', '1997-05-14', 'Amadora', JSON_ARRAY('PRT'), 187, 82, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Antonio Rüdiger', 'Rüdiger', '1993-03-03', 'Berlin', JSON_ARRAY('GER'), 190, 85, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Virgil van Dijk', 'Van Dijk', '1991-07-08', 'Breda', JSON_ARRAY('NLD'), 195, 92, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Kim Min-jae', 'Kim', '1996-11-15', 'Tongyeong', JSON_ARRAY('KOR'), 190, 86, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Eder Militão', 'Militão', '1998-01-18', 'Sertãozinho', JSON_ARRAY('BRA'), 186, 78, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Jules Koundé', 'Koundé', '1998-11-12', 'Paris', JSON_ARRAY('FRA'), 178, 70, 'Right', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Gabriel Magalhães', 'Gabriel', '1997-12-19', 'São Paulo', JSON_ARRAY('BRA'), 190, 84, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Alessandro Bastoni', 'Bastoni', '1999-04-13', 'Casalmaggiore', JSON_ARRAY('ITA'), 190, 78, 'Left', p.id FROM positions p WHERE p.code = 'CB'
UNION ALL
SELECT 'Alphonso Davies', 'Davies', '2000-11-02', 'Buduburam', JSON_ARRAY('CAN'), 183, 75, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'Theo Hernández', 'Theo', '1997-10-06', 'Marseille', JSON_ARRAY('FRA'), 184, 77, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'Andrew Robertson', 'Robertson', '1994-03-11', 'Glasgow', JSON_ARRAY('SCO'), 178, 64, 'Left', p.id FROM positions p WHERE p.code = 'LB'
UNION ALL
SELECT 'João Cancelo', 'Cancelo', '1994-05-27', 'Barreiro', JSON_ARRAY('PRT'), 182, 74, 'Right', p.id FROM positions p WHERE p.code = 'RB'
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
SELECT 'Alisson Becker', 'Alisson', '1992-10-02', 'Novo Hamburgo', JSON_ARRAY('BRA'), 193, 91, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Ederson Moraes', 'Ederson', '1993-08-17', 'Osasco', JSON_ARRAY('BRA'), 188, 86, 'Left', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Marc-André ter Stegen', 'Ter Stegen', '1992-04-30', 'Mönchengladbach', JSON_ARRAY('GER'), 187, 85, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Thibaut Courtois', 'Courtois', '1992-05-11', 'Bree', JSON_ARRAY('BEL'), 199, 96, 'Left', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Mike Maignan', 'Maignan', '1995-07-03', 'Cayenne', JSON_ARRAY('FRA'), 191, 89, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Gianluigi Donnarumma', 'Donnarumma', '1999-02-25', 'Castellammare', JSON_ARRAY('ITA'), 196, 90, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Aaron Ramsdale', 'Ramsdale', '1998-05-14', 'Stoke', JSON_ARRAY('ENG'), 188, 82, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Gregor Kobel', 'Kobel', '1997-12-06', 'Zürich', JSON_ARRAY('CHE'), 194, 88, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Yann Sommer', 'Sommer', '1988-12-17', 'Morges', JSON_ARRAY('CHE'), 183, 79, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Unai Simón', 'Unai', '1997-06-11', 'Murgia', JSON_ARRAY('ESP'), 190, 86, 'Right', p.id FROM positions p WHERE p.code = 'GK'
UNION ALL
SELECT 'Casemiro Carlos', 'Casemiro', '1992-02-23', 'São José dos Campos', JSON_ARRAY('BRA'), 185, 84, 'Right', p.id FROM positions p WHERE p.code = 'DM'
UNION ALL
SELECT 'Frenkie de Jong', 'De Jong', '1997-05-12', 'Arkel', JSON_ARRAY('NLD'), 180, 74, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Luka Modrić', 'Modrić', '1985-09-09', 'Zadar', JSON_ARRAY('HRV'), 172, 66, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Toni Kroos', 'Kroos', '1990-01-04', 'Greifswald', JSON_ARRAY('GER'), 183, 76, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Nicolo Barella', 'Barella', '1997-02-07', 'Cagliari', JSON_ARRAY('ITA'), 172, 68, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Ilkay Gündogan', 'Gündogan', '1990-10-24', 'Gelsenkirchen', JSON_ARRAY('GER'), 180, 80, 'Right', p.id FROM positions p WHERE p.code = 'CM'
UNION ALL
SELECT 'Mason Mount', 'Mount', '1999-01-10', 'Portsmouth', JSON_ARRAY('ENG'), 181, 70, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'James Maddison', 'Maddison', '1996-11-23', 'Coventry', JSON_ARRAY('ENG'), 175, 73, 'Right', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Kai Havertz', 'Havertz', '1999-06-11', 'Aachen', JSON_ARRAY('GER'), 193, 87, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Paulo Dybala', 'Dybala', '1993-11-15', 'Laguna Larga', JSON_ARRAY('ARG'), 177, 75, 'Left', p.id FROM positions p WHERE p.code = 'AM'
UNION ALL
SELECT 'Luis Díaz', 'Díaz', '1997-01-13', 'Barrancas', JSON_ARRAY('COL'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Sadio Mané', 'Mané', '1992-04-10', 'Bambali', JSON_ARRAY('SEN'), 175, 69, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Kingsley Coman', 'Coman', '1996-06-13', 'Paris', JSON_ARRAY('FRA'), 180, 70, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Serge Gnabry', 'Gnabry', '1995-07-14', 'Stuttgart', JSON_ARRAY('GER'), 176, 75, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Raheem Sterling', 'Sterling', '1994-12-08', 'Kingston', JSON_ARRAY('ENG'), 170, 69, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Gabriel Jesus', 'Jesus', '1997-04-03', 'São Paulo', JSON_ARRAY('BRA'), 175, 73, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Darwin Núñez', 'Núñez', '1999-06-24', 'Artigas', JSON_ARRAY('URY'), 187, 81, 'Right', p.id FROM positions p WHERE p.code = 'ST'
UNION ALL
SELECT 'Cody Gakpo', 'Gakpo', '1999-05-07', 'Eindhoven', JSON_ARRAY('NLD'), 189, 78, 'Right', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Leroy Sané', 'Sané', '1996-01-11', 'Essen', JSON_ARRAY('GER'), 183, 80, 'Left', p.id FROM positions p WHERE p.code = 'LW'
UNION ALL
SELECT 'Antony Silva', 'Antony', '2000-02-24', 'São Paulo', JSON_ARRAY('BRA'), 174, 72, 'Left', p.id FROM positions p WHERE p.code = 'RW'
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
SELECT 'Ousmane Dembélé', 'Dembélé', '1997-05-15', 'Vernon', JSON_ARRAY('FRA'), 178, 67, 'Right', p.id FROM positions p WHERE p.code = 'RW'
UNION ALL
SELECT 'Raphinha Belloli', 'Raphinha', '1996-12-14', 'Porto Alegre', JSON_ARRAY('BRA'), 176, 68, 'Left', p.id FROM positions p WHERE p.code = 'RW'
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

-- ============================================================================
-- Add contracts for new players
-- ============================================================================

-- Assign players to clubs (sample distribution)
INSERT INTO contracts (player_id, club_id, season_id, start_date, end_date, shirt_number, is_active)
SELECT p.id, c.id, s.id, '2023-07-01', '2028-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Haaland' AND c.short_name = 'Man City' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2024-07-01', '2029-06-30', 9, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Mbappé' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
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
SELECT p.id, c.id, s.id, '2021-07-01', '2027-06-30', 15, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Valverde' AND c.short_name = 'Real Madrid' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2020-07-01', '2026-06-30', 42, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Musiala' AND c.short_name = 'Bayern' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2019-07-01', '2026-06-30', 8, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Pedri' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
UNION ALL
SELECT p.id, c.id, s.id, '2021-07-01', '2026-06-30', 6, TRUE
FROM players p, clubs c, seasons s
WHERE p.known_as = 'Gavi' AND c.short_name = 'Barcelona' AND s.is_current = TRUE
ON DUPLICATE KEY UPDATE shirt_number = VALUES(shirt_number);

-- ============================================================================
-- Add market values for top players
-- ============================================================================

INSERT INTO market_values (player_id, as_of_date, market_value, currency, source)
SELECT p.id, '2024-10-01', 200000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Haaland'
UNION ALL
SELECT p.id, '2024-10-01', 180000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Mbappé'
UNION ALL
SELECT p.id, '2024-10-01', 150000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Vini Jr'
UNION ALL
SELECT p.id, '2024-10-01', 180000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Bellingham'
UNION ALL
SELECT p.id, '2024-10-01', 110000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Foden'
UNION ALL
SELECT p.id, '2024-10-01', 120000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Saka'
UNION ALL
SELECT p.id, '2024-10-01', 130000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Musiala'
UNION ALL
SELECT p.id, '2024-10-01', 100000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Pedri'
UNION ALL
SELECT p.id, '2024-10-01', 90000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Gavi'
UNION ALL
SELECT p.id, '2024-10-01', 110000000.00, 'EUR', 'updated_seed'
FROM players p WHERE p.known_as = 'Wirtz'
ON DUPLICATE KEY UPDATE market_value = VALUES(market_value);

SELECT 'Successfully added 90+ unique football players!' AS Status;

SELECT COUNT(*) AS total_players FROM players;
SELECT COUNT(*) AS total_clubs FROM clubs;
