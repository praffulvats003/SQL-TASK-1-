CREATE DATABASE IF NOT EXISTS IMDB;
USE IMDB;

CREATE TABLE Users (
    user_id     INT            AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)    NOT NULL UNIQUE,
    email       VARCHAR(100)   NOT NULL UNIQUE,
    joined_on   DATE           NOT NULL
);

CREATE TABLE Movies (
    movie_id     INT            AUTO_INCREMENT PRIMARY KEY,
    title        VARCHAR(150)   NOT NULL,
    release_year YEAR           NOT NULL,
    duration_min INT,                          -- runtime in minutes
    language     VARCHAR(50)    DEFAULT 'English'
);

CREATE TABLE Media (
    media_id    INT            AUTO_INCREMENT PRIMARY KEY,
    movie_id    INT            NOT NULL,
    media_type  ENUM('Video','Image') NOT NULL,
    url         VARCHAR(255)   NOT NULL,
    description VARCHAR(150),
    CONSTRAINT fk_media_movie FOREIGN KEY (movie_id)
        REFERENCES Movies(movie_id) ON DELETE CASCADE
);

CREATE TABLE Genres (
    genre_id   INT           AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50)   NOT NULL UNIQUE
);

CREATE TABLE Movie_Genres (
    movie_id  INT NOT NULL,
    genre_id  INT NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    CONSTRAINT fk_mg_movie  FOREIGN KEY (movie_id) REFERENCES Movies(movie_id) ON DELETE CASCADE,
    CONSTRAINT fk_mg_genre  FOREIGN KEY (genre_id) REFERENCES Genres(genre_id) ON DELETE CASCADE
);

CREATE TABLE Reviews (
    review_id    INT            AUTO_INCREMENT PRIMARY KEY,
    movie_id     INT            NOT NULL,
    user_id      INT            NOT NULL,
    rating       TINYINT        NOT NULL CHECK (rating BETWEEN 1 AND 10),
    review_text  TEXT,
    reviewed_on  DATETIME       DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rev_movie FOREIGN KEY (movie_id) REFERENCES Movies(movie_id) ON DELETE CASCADE,
    CONSTRAINT fk_rev_user  FOREIGN KEY (user_id)  REFERENCES Users(user_id)   ON DELETE CASCADE
);

CREATE TABLE Artists (
    artist_id   INT            AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100)   NOT NULL,
    birth_date  DATE,
    nationality VARCHAR(60)
);

CREATE TABLE Skills (
    skill_id   INT           AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(80)   NOT NULL UNIQUE
);

CREATE TABLE Artist_Skills (
    artist_id INT NOT NULL,
    skill_id  INT NOT NULL,
    PRIMARY KEY (artist_id, skill_id),
    CONSTRAINT fk_as_artist FOREIGN KEY (artist_id) REFERENCES Artists(artist_id) ON DELETE CASCADE,
    CONSTRAINT fk_as_skill  FOREIGN KEY (skill_id)  REFERENCES Skills(skill_id)   ON DELETE CASCADE
);

CREATE TABLE Movie_Cast (
    cast_id    INT            AUTO_INCREMENT PRIMARY KEY,
    movie_id   INT            NOT NULL,
    artist_id  INT            NOT NULL,
    role_name  VARCHAR(100)   NOT NULL,          -- e.g. 'Director', 'Actor – Tony Stark'
    CONSTRAINT fk_mc_movie  FOREIGN KEY (movie_id)  REFERENCES Movies(movie_id)  ON DELETE CASCADE,
    CONSTRAINT fk_mc_artist FOREIGN KEY (artist_id) REFERENCES Artists(artist_id) ON DELETE CASCADE,
    UNIQUE KEY uq_movie_artist_role (movie_id, artist_id, role_name)
);

INSERT INTO Users (username, email, joined_on) VALUES
('alice_wonder',  'alice@mail.com',   '2022-01-15'),
('bob_cinephile', 'bob@mail.com',     '2021-06-20'),
('carol_reviews', 'carol@mail.com',   '2023-03-10'),
('dave_watches',  'dave@mail.com',    '2020-11-05');

INSERT INTO Movies (title, release_year, duration_min, language) VALUES
('Inception',          2010, 148, 'English'),
('The Dark Knight',    2008, 152, 'English'),
('Interstellar',       2014, 169, 'English'),
('Parasite',           2019, 132, 'Korean'),
('3 Idiots',           2009, 170, 'Hindi');

INSERT INTO Media (movie_id, media_type, url, description) VALUES
(1, 'Video', 'https://media.imdb.com/inception/trailer.mp4',      'Official Trailer'),
(1, 'Image', 'https://media.imdb.com/inception/poster.jpg',       'Movie Poster'),
(1, 'Image', 'https://media.imdb.com/inception/behind_scenes.jpg','Behind the Scenes'),
(2, 'Video', 'https://media.imdb.com/darkknight/trailer.mp4',     'Official Trailer'),
(2, 'Image', 'https://media.imdb.com/darkknight/poster.jpg',      'Movie Poster'),
(3, 'Video', 'https://media.imdb.com/interstellar/trailer.mp4',   'Official Trailer'),
(3, 'Video', 'https://media.imdb.com/interstellar/clip1.mp4',     'Clip – Docking Scene'),
(3, 'Image', 'https://media.imdb.com/interstellar/poster.jpg',    'Movie Poster'),
(4, 'Video', 'https://media.imdb.com/parasite/trailer.mp4',       'Official Trailer'),
(4, 'Image', 'https://media.imdb.com/parasite/poster.jpg',        'Movie Poster'),
(5, 'Video', 'https://media.imdb.com/3idiots/trailer.mp4',        'Official Trailer'),
(5, 'Image', 'https://media.imdb.com/3idiots/poster.jpg',         'Movie Poster');

INSERT INTO Genres (genre_name) VALUES
('Action'), ('Thriller'), ('Sci-Fi'), ('Drama'),
('Comedy'), ('Crime'), ('Mystery'), ('Romance');

INSERT INTO Movie_Genres (movie_id, genre_id) VALUES
(1, 2), (1, 3), (1, 4),   -- Inception: Thriller, Sci-Fi, Drama
(2, 1), (2, 2), (2, 6),   -- The Dark Knight: Action, Thriller, Crime
(3, 3), (3, 4),            -- Interstellar: Sci-Fi, Drama
(4, 4), (4, 6), (4, 7),   -- Parasite: Drama, Crime, Mystery
(5, 4), (5, 5);            -- 3 Idiots: Drama, Comedy

INSERT INTO Reviews (movie_id, user_id, rating, review_text, reviewed_on) VALUES
(1, 1, 9,  'Mind-bending masterpiece!',                 '2023-01-10 10:00:00'),
(1, 2, 8,  'Great concept but slightly confusing.',     '2023-02-14 15:30:00'),
(1, 3, 10, 'Best film I have ever seen.',               '2023-03-01 09:45:00'),
(2, 1, 10, 'Ledger as Joker is unforgettable.',         '2022-11-05 20:00:00'),
(2, 4, 9,  'A superhero film that transcends the genre.','2023-04-22 18:15:00'),
(3, 2, 9,  'Visually stunning and emotionally rich.',   '2023-05-18 11:00:00'),
(3, 3, 8,  'Third act drags a bit, still brilliant.',   '2023-06-30 16:00:00'),
(4, 1, 10, 'Bong Joon-ho deserved every Oscar.',        '2022-09-12 14:20:00'),
(4, 4, 9,  'Social commentary wrapped in suspense.',    '2023-07-07 09:00:00'),
(5, 2, 9,  'Hilarious yet deeply motivating.',          '2023-08-20 21:00:00'),
(5, 3, 10, 'A film every student must watch.',          '2023-09-01 13:00:00');

INSERT INTO Artists (full_name, birth_date, nationality) VALUES
('Christopher Nolan',  '1970-07-30', 'British-American'),
('Leonardo DiCaprio',  '1974-11-11', 'American'),
('Christian Bale',     '1974-01-30', 'British'),
('Heath Ledger',       '1979-04-04', 'Australian'),
('Matthew McConaughey','1969-11-04', 'American'),
('Bong Joon-ho',       '1969-09-14', 'South Korean'),
('Aamir Khan',         '1965-03-14', 'Indian'),
('Ken Watanabe',       '1959-10-21', 'Japanese');

INSERT INTO Skills (skill_name) VALUES
('Acting'), ('Directing'), ('Screenplay Writing'),
('Producing'), ('Stunts'), ('Voice Acting'), ('Cinematography');

INSERT INTO Artist_Skills (artist_id, skill_id) VALUES
(1, 2), (1, 3), (1, 4),   -- Nolan: Directing, Screenplay, Producing
(2, 1), (2, 5),            -- DiCaprio: Acting, Stunts
(3, 1), (3, 5),            -- Bale: Acting, Stunts
(4, 1), (4, 6),            -- Ledger: Acting, Voice Acting
(5, 1),                    -- McConaughey: Acting
(6, 2), (6, 3), (6, 4),   -- Bong: Directing, Screenplay, Producing
(7, 1), (7, 4),            -- Aamir Khan: Acting, Producing
(8, 1), (8, 6);            -- Watanabe: Acting, Voice Acting

INSERT INTO Movie_Cast (movie_id, artist_id, role_name) VALUES
(1, 1, 'Director'),
(1, 1, 'Screenplay Writer'),      -- Nolan has 2 roles in Inception
(1, 2, 'Actor – Cobb'),
(1, 8, 'Actor – Saito'),

-- The Dark Knight (movie 2)
(2, 1, 'Director'),
(2, 1, 'Screenplay Writer'),      -- Nolan has 2 roles in The Dark Knight
(2, 3, 'Actor – Bruce Wayne'),
(2, 4, 'Actor – Joker'),

-- Interstellar (movie 3)
(3, 1, 'Director'),
(3, 1, 'Screenplay Writer'),      -- Nolan has 2 roles in Interstellar
(3, 5, 'Actor – Cooper'),

-- Parasite (movie 4)
(4, 6, 'Director'),
(4, 6, 'Screenplay Writer'),      -- Bong has 2 roles in Parasite

-- 3 Idiots (movie 5)
(5, 7, 'Actor – Rancho'),
(5, 7, 'Producer');               -- Aamir Khan has 2 roles in 3 Idiots
SELECT m.title, md.media_type, md.url
FROM Movies m
JOIN Media md ON m.movie_id = md.movie_id
ORDER BY m.title, md.media_type;

SELECT m.title, g.genre_name
FROM Movies m
JOIN Movie_Genres mg ON m.movie_id = mg.movie_id
JOIN Genres g        ON mg.genre_id = g.genre_id
ORDER BY m.title;

SELECT m.title, u.username, r.rating, r.review_text, r.reviewed_on
FROM Reviews r
JOIN Movies m ON r.movie_id = m.movie_id
JOIN Users  u ON r.user_id  = u.user_id
ORDER BY m.title, r.reviewed_on;

SELECT a.full_name, s.skill_name
FROM Artists a
JOIN Artist_Skills ask ON a.artist_id = ask.artist_id
JOIN Skills s          ON ask.skill_id = s.skill_id
ORDER BY a.full_name;

SELECT m.title, a.full_name, GROUP_CONCAT(mc.role_name ORDER BY mc.role_name SEPARATOR ' | ') AS roles
FROM Movie_Cast mc
JOIN Movies  m ON mc.movie_id  = m.movie_id
JOIN Artists a ON mc.artist_id = a.artist_id
GROUP BY m.title, a.full_name
HAVING COUNT(mc.role_name) > 1
ORDER BY m.title;
