# IMDB Database — MySQL

A simple MySQL database project modelled after IMDB. It covers movies, artists, genres, reviews, and media using proper relational design with primary keys, foreign keys, and many-to-many relationships.

---

## Database Name
`IMDB`

---

## Tables

| Table | Description |
|---|---|
| `Users` | People who write reviews |
| `Movies` | Core movie records |
| `Media` | Videos and images linked to a movie |
| `Genres` | Genre categories |
| `Movie_Genres` | Links movies to multiple genres |
| `Reviews` | User reviews for movies |
| `Artists` | Actors, directors, and crew |
| `Skills` | Skills an artist can have |
| `Artist_Skills` | Links artists to multiple skills |
| `Movie_Cast` | Links artists to movies with their role(s) |

---

## Features

- A movie can have multiple media files (Video or Image)
- A movie can belong to multiple genres
- A movie can have multiple reviews, each tied to a user
- An artist can have multiple skills
- An artist can perform multiple roles in a single film

---

## How to Run

1. Open **MySQL Workbench**
2. Go to **File → Open SQL Script** and select `imdb_database.sql`
3. Press **Ctrl + Shift + Enter** to execute the full script
4. Refresh the Schemas panel — the `IMDB` database will appear with all tables and data

---

## Sample Data Included

- 5 movies (Inception, The Dark Knight, Interstellar, Parasite, 3 Idiots)
- 8 artists
- 4 users and 11 reviews
- 8 genres, 7 skills, and 12 media entries

---

## Requirements

- MySQL 8.0+
- MySQL Workbench (or any MySQL client)
