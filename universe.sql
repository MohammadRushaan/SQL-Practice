CREATE DATABASE universe;
\c universe

-- 1. Create Tables
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_type VARCHAR(30) NOT NULL,
  age_in_millions_of_years INT,
  description TEXT,
  is_spherical BOOLEAN NOT NULL
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  age_in_millions_of_years INT,
  temperature_kelvin NUMERIC,
  is_main_sequence BOOLEAN NOT NULL
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  has_life BOOLEAN NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  distance_from_earth INT,
  description TEXT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  radius_km NUMERIC,
  is_spherical BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE comet (
  comet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  star_id INT REFERENCES star(star_id),
  orbital_period_years INT NOT NULL,
  is_active BOOLEAN NOT NULL
);

-- 2. Insert Data (6+ galaxies)
INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, description, is_spherical) VALUES
  ('Milky Way', 'Spiral', 13600, 'Home galaxy containing the Solar System', FALSE),
  ('Andromeda', 'Spiral', 10000, 'Nearest major spiral galaxy to the Milky Way', FALSE),
  ('Triangulum', 'Spiral', 12000, 'Third-largest member of the Local Group', FALSE),
  ('Whirlpool', 'Spiral', 400, 'Interacting grand-design spiral galaxy', FALSE),
  ('Sombrero', 'Elliptical', 13250, 'Bright nucleus with a prominent dust lane', TRUE),
  ('Messier 87', 'Elliptical', 13240, 'Supergiant elliptical galaxy in Virgo cluster', TRUE);

-- 3. Insert Data (6+ stars)
INSERT INTO star (name, galaxy_id, age_in_millions_of_years, temperature_kelvin, is_main_sequence) VALUES
  ('Sun', 1, 4600, 5778, TRUE),
  ('Proxima Centauri', 1, 4850, 3042, TRUE),
  ('Sirius', 1, 242, 9940, TRUE),
  ('Betelgeuse', 1, 10, 3500, FALSE),
  ('Alpheratz', 2, 60, 13800, TRUE),
  ('Vega', 1, 455, 9602, TRUE);

-- 4. Insert Data (12+ planets)
INSERT INTO planet (name, star_id, has_life, is_spherical, distance_from_earth, description) VALUES
  ('Mercury', 1, FALSE, TRUE, 77, 'Smallest and innermost planet in the Solar System'),
  ('Venus', 1, FALSE, TRUE, 41, 'Dense carbon dioxide atmosphere with extreme heat'),
  ('Earth', 1, TRUE, TRUE, 0, 'Only known planet supporting life'),
  ('Mars', 1, FALSE, TRUE, 78, 'Iron oxide dust gives it a reddish appearance'),
  ('Jupiter', 1, FALSE, TRUE, 628, 'Largest planet, a gas giant with a Great Red Spot'),
  ('Saturn', 1, FALSE, TRUE, 1275, 'Gas giant famous for its extensive ring system'),
  ('Uranus', 1, FALSE, TRUE, 2724, 'Ice giant tilted on its side'),
  ('Neptune', 1, FALSE, TRUE, 4351, 'Outermost ice giant with supersonic winds'),
  ('Proxima b', 2, FALSE, TRUE, 40000000, 'Exoplanet orbiting within the habitable zone'),
  ('Proxima d', 2, FALSE, TRUE, 40000000, 'Sub-Earth exoplanet very close to its star'),
  ('Sirius b I', 3, FALSE, TRUE, 81000000, 'Hypothetical rocky body in the Sirius system'),
  ('Vega b', 6, FALSE, TRUE, 236000000, 'Hypothetical hot gas giant around Vega');

-- 5. Insert Data (20+ moons)
INSERT INTO moon (name, planet_id, radius_km, is_spherical, description) VALUES
  ('Moon', 3, 1737.4, TRUE, 'Earth''s only natural satellite'),
  ('Phobos', 4, 11.3, FALSE, 'Larger and closer of Mars''s two moons'),
  ('Deimos', 4, 6.2, FALSE, 'Smaller outer moon of Mars'),
  ('Io', 5, 1821.6, TRUE, 'Most volcanically active body in the Solar System'),
  ('Europa', 5, 1560.8, TRUE, 'Icy moon with a likely subsurface ocean'),
  ('Ganymede', 5, 2634.1, TRUE, 'Largest moon in the Solar System'),
  ('Callisto', 5, 2410.3, TRUE, 'Heavily cratered outer Galilean moon'),
  ('Titan', 6, 2574.7, TRUE, 'Only moon with a dense atmosphere'),
  ('Enceladus', 6, 252.1, TRUE, 'Icy moon with water-ice geysers'),
  ('Mimas', 6, 198.2, TRUE, 'Features the massive Herschel crater'),
  ('Tethys', 6, 531.1, TRUE, 'Mid-sized icy moon of Saturn'),
  ('Dione', 6, 561.4, TRUE, 'Dense icy moon with bright ice cliffs'),
  ('Rhea', 6, 763.8, TRUE, 'Second-largest moon of Saturn'),
  ('Iapetus', 6, 734.5, TRUE, 'Known for its two-tone coloration'),
  ('Miranda', 7, 235.8, TRUE, 'Extreme terrain with towering cliffs'),
  ('Ariel', 7, 578.9, TRUE, 'Brightest moon of Uranus'),
  ('Umbriel', 7, 584.7, TRUE, 'Darkest of the major Uranian moons'),
  ('Titania', 7, 788.4, TRUE, 'Largest moon of Uranus'),
  ('Oberon', 7, 761.4, TRUE, 'Outermost major moon of Uranus'),
  ('Triton', 8, 1353.4, TRUE, 'Largest moon of Neptune with a retrograde orbit');

-- 6. Insert Data (3+ comets)
INSERT INTO comet (name, star_id, orbital_period_years, is_active) VALUES
  ('Halley', 1, 75, TRUE),
  ('Hale-Bopp', 1, 2533, TRUE),
  ('Encke', 1, 3, TRUE);