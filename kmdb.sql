-- In this assignment, you'll be building the domain model, database 
-- structure, and data for "KMDB" (the Kellogg Movie Database).
-- The end product will be a report that prints the movies and the 
-- top-billed cast for each movie in the database.

-- Requirements/assumptions
--
-- - The database will have three movies in it to start – the three films
--   that make up Christopher Nolan's Batman trilogy.
-- - Movie data includes the movie title, year released, MPAA rating,
--   and studio.
-- - There are many studios, and each studio produces many movies, but
--   a movie belongs to a single studio.
-- - An actor can be in multiple movies.
-- - An actor is represented by an agent.
-- - Everything you need to do in this assignment is marked with TODO!
-- * Note rubric explanation for appropriate use of external resources.

-- User stories
--
-- - [x] As a guest, I want to see a list of movies with the title, year released,
--   MPAA rating, and studio information.
-- - [x] As a guest, I want to see the movies which a single studio has produced.
-- - As a guest, I want to see each movie's cast including each actor's
--   name and the name of the character they portray.
-- - As a guest, I want to see the movies which a single actor has acted in.
-- - [x] As an agent, I want to assign myself as representing an actor.
-- - As an agent, I want to see only the list of actors I represent.
-- * Note: The "guest" user role represents the experience prior to logging-in
--   to an app and typically does not have a corresponding database table.

-- Deliverables
-- 
-- There are five deliverables for this assignment, all delivered as part of
-- this repository and submitted via GitHub and Canvas:
--
-- - An ERD (entity relationship diagram) illustrating the entities and
--   relationships in this data model.
-- - Implementation of the ERD via CREATE TABLE statements for each
--   model/table. Include DROP TABLE IF EXISTS statements for each
--   table, so that each run of this script starts with a blank database.
-- - Insertion of initial sample data into tables.
-- - Selection of data, so that something similar to the sample "report"
--   below can be achieved.

-- Rubric
--
-- 1. Domain model / ERD - 6 points
-- - Draw an ERD (entity relationship diagram) with and add it as a file
--   named "erd" (any image file extension type is acceptable).
-- - Think about how the domain model needs to reflect the
--   "real world" entities and the relationships with each other. 
--   Hint #1: It's not just a single table that contains everything in the 
--   expected output. There are multiple real world entities and
--   relationships including at least one many-to-many relationship.
--   Hint #2: Do NOT name one of your models/tables “cast” or “casts”; this 
--   is a reserved word in sqlite and will break your database! Instead, 
--   think of a better word to describe this concept; i.e. the relationship 
--   between an actor and the movie in which they act.
-- 2. Execution of the domain model (CREATE TABLE) - 4 points
-- - Follow best practices for table and column names
-- - Use correct data column types (i.e. TEXT/INTEGER)
-- - Use of the `model_id` naming convention for foreign key columns
-- 3. Insertion of data (INSERT statements) - 4 points
-- - Insert data into all the tables you've created.
-- 4. Modification of existing data (UPDATE statements) - 2 points
-- - Assign an agent as the representative of a single actor.
-- 5. "The report" (SELECT statements) - 4 points
-- - Write 3 `SELECT` statements to produce (a) list of movies with their studio,
--   (b) list of cast for each movie, and (c) list of actors the "agent" (i.e. user)
--   is assigned to represent. See the "TODO" sections below and the sample output.
--   You will need to read data from multiple tables in each `SELECT` statement.
--   Formatting does not matter.
-- 6. Using external resources for help with the assignment (including colleagues, AI, internet search, etc):
-- - Engineers look to colleagues and the internet all the time when building software.
--   You are welcome to do the same. However, the solution you submit must utilize
--   the skills and strategies covered in class. Alternate solutions which do not demonstrate
--   an understanding of the approaches used in class will receive significant deductions.
--   Any concern should be raised with faculty prior to assignment due date.

-- Submission
-- 
-- - "Use this template" to create a brand-new "hw1" repository in your
--   personal GitHub account, e.g. https://github.com/<USERNAME>/hw1
-- - Do the assignment, committing and syncing often
-- - When done, commit and sync a final time, before submitting the GitHub
--   URL for the finished "hw1" repository as the "Website URL" for the 
--   Homework 1 assignment in Canvas

-- Successful sample output is as shown:

-- Turns column mode on but headers off
.mode column
.headers off

-- Drop existing tables, so you'll start fresh each time this script is run.
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS characters;
DROP TABLE IF EXISTS movie_character;
DROP TABLE IF EXISTS actors;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS studios;

-- Create new tables, according to your domain model
CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    year_release INTEGER,
    mpaa_rating TEXT,
    studio_id INTEGER
);
--[ ] How do we resolve the many to many relationship of characters and movies?
CREATE TABLE characters (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    character_name TEXT,
    actor_id INTEGER
);

--Junction table of movie and characters, creates 2 one-to-many relatioships
CREATE TABLE movie_character (
    movie_id INTEGER NOT NULL,
    character_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, character_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (character_id) REFERENCES characters(id)
);

CREATE TABLE actors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    agent_id INTEGER,
    actor_name TEXT    
);

CREATE TABLE agents (
    id INTEGER PRIMARY KEY AUTOINCREMENT
);

CREATE TABLE studios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    studio_name TEXT
);

-- Insert data into your database that reflects the sample data shown above
-- Use hard-coded foreign key IDs when necessary
INSERT INTO movies (
    title,
    year_release,
    mpaa_rating,
    studio_id
)
VALUES ('Batman Begins', 2005, 'PG-13', 1),
('The Dark Knight', 2008,'PG-13', 1),
('The Dark Knight Rises', 2012, 'PG-13', 1);

INSERT INTO studios (
    studio_name
)
VALUES ('Warner Bros.');

--Insert actors
INSERT INTO actors (actor_name)
VALUES
  ('Christian Bale'),
  ('Michael Caine'),
  ('Liam Neeson'),
  ('Katie Holmes'),
  ('Gary Oldman'),
  ('Heath Ledger'),
  ('Aaron Eckhart'),
  ('Maggie Gyllenhaal'),
  ('Tom Hardy'),
  ('Joseph Gordon-Levitt'),
  ('Anne Hathaway');

--Insert characters for each actor
INSERT INTO characters (character_name, actor_id) VALUES
('Bruce Wayne', 1),
('Alfred', 2),
('Ra''s Al Ghul', 3),
('Rachel Dawes', 4),
('Commissioner Gordon', 5),
('Joker', 6),
('Harvey Dent', 7),
('Rachel Dawes', 8),
('Bane', 9),
('John Blake', 10),
('Selina Kyle', 11);


--Link movies and characters
INSERT INTO movie_character (movie_id, character_id) VALUES
-- Batman Begins
(1, 1),  -- Bruce Wayne
(1, 2),  -- Alfred
(1, 3),  -- Ra's Al Ghul
(1, 4),  -- Rachel Dawes (Holmes)
(1, 5),  -- Commissioner Gordon

-- The Dark Knight
(2, 1),  -- Bruce Wayne
(2, 6),  -- Joker
(2, 7),  -- Harvey Dent
(2, 2),  -- Alfred
(2, 8),  -- Rachel Dawes (Gyllenhaal)

-- The Dark Knight Rises
(3, 1),  -- Bruce Wayne
(3, 5),  -- Commissioner Gordon
(3, 9),  -- Bane
(3, 10), -- John Blake
(3, 11); -- Selina Kyle

INSERT INTO agents DEFAULT VALUES;

UPDATE actors 
SET agent_id = 1
WHERE actor_name = 'Joseph Gordon-Levitt';

-- Prints a header for the movies output
.print "Movies"
.print "======"
.print ""

-- ***TODO!***
-- The SQL statement for the movies output goes here.
SELECT 
    movies.title, 
    movies.year_release,
    movies.mpaa_rating,
    studios.studio_name
FROM movies
JOIN studios
ON movies.studio_id = studios.id;

-- Example output:
-- Movies
-- ======
-- Batman Begins          2005           PG-13  Warner Bros.
-- The Dark Knight        2008           PG-13  Warner Bros.
-- The Dark Knight Rises  2012           PG-13  Warner Bros.

-- Prints a header for the cast output
.print ""
.print "Top Cast"
.print "========"
.print ""

-- ***TODO!***
-- The SQL statement for the cast output goes here.
SELECT 
    movies.title,
    actors.actor_name,
    characters.character_name
FROM movies
JOIN movie_character
ON movies.id = movie_character.movie_id
JOIN characters
ON movie_character.character_id = characters.id
JOIN actors
ON characters.actor_id = actors.id;

-- Example output:
-- Top Cast
-- ========
-- Batman Begins          Christian Bale        Bruce Wayne
-- Batman Begins          Michael Caine         Alfred
-- Batman Begins          Liam Neeson           Ra's Al Ghul
-- Batman Begins          Katie Holmes          Rachel Dawes
-- Batman Begins          Gary Oldman           Commissioner Gordon
-- The Dark Knight        Christian Bale        Bruce Wayne
-- The Dark Knight        Heath Ledger          Joker
-- The Dark Knight        Aaron Eckhart         Harvey Dent
-- The Dark Knight        Michael Caine         Alfred
-- The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
-- The Dark Knight Rises  Christian Bale        Bruce Wayne
-- The Dark Knight Rises  Gary Oldman           Commissioner Gordon
-- The Dark Knight Rises  Tom Hardy             Bane
-- The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
-- The Dark Knight Rises  Anne Hathaway         Selina Kyle

-- Prints a header for the agent's list of represented actors
.print ""
.print "Represented by agent"
.print "===================="


-- ***TODO!***
-- The SQL statement for the represented actor(s) output goes here.
SELECT 
actors.actor_name 
FROM actors
WHERE agent_id = 1;
-- Example output:
-- Represented by agent
-- ====================
-- Christian Bale
