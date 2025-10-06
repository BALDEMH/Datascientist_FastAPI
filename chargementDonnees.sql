CREATE TABLE movies (
	movieId INTEGER PRIMARY KEY,
	title TEXT NOT NULL,
	genres TEXT
);

CREATE TABLE ratings (
	userId INTEGER,
	movieId INTEGER,
	rating REAL CHECK(rating >= 0.5 AND rating <= 5.0),
	timestamp INTEGER,
	PRIMARY KEY (userId, movieId),
	FOREIGN KEY (movieId) REFERENCES movies(movieId)
);

CREATE TABLE Tags (
	userId INTEGER,
	movieId INTEGER,
	tag TEXT,
	timestamp INTEGER,
	PRIMARY KEY (userId, movieId, tag),
	FOREIGN KEY (movieId) REFERENCES movies(movieId)
);

CREATE TABLE links (
	movieId INTEGER PRIMARY KEY,
	imdbId TEXT,
	tmdbId INTEGER,
	FOREIGN KEY (movieId) REFERENCES movies(movieId)
);
--------------------------------------------------------------------------------
COPY movies (movieId, title, genres)
FROM 'D:/udemy/Python_API_ProjetComplet/Datascientist_FastAPI/data/movies.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM MOVIES LIMIT 10;
SELECT COUNT(*) FROM MOVIES;
--------------------------------------------------------------------------------
COPY ratings (userId, movieId, rating, timestamp)
FROM 'D:/udemy/Python_API_ProjetComplet/Datascientist_FastAPI/data/ratings.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM ratings LIMIT 10;
SELECT COUNT(*) FROM ratings;
--------------------------------------------------------------------------------
COPY links (movieId, imdbId, tmdbId)
FROM 'D:/udemy/Python_API_ProjetComplet/Datascientist_FastAPI/data/links.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM links LIMIT 10;
SELECT COUNT(*) FROM links;
--------------------------------------------------------------------------------
COPY tags (userId,movieId,tag,timestamp)
FROM 'D:/udemy/Python_API_ProjetComplet/Datascientist_FastAPI/data/tags.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM tags LIMIT 10;
SELECT COUNT(*) FROM tags;
--------------------------------------------------------------------------------