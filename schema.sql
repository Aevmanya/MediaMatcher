-- PostgreSQL schema for MediaMatcher.
-- database.py also creates these tables automatically at application startup.

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    phone TEXT,
    password TEXT NOT NULL,
    languages TEXT,
    start_year INTEGER,
    end_year INTEGER,
    genres TEXT,
    favourite_movies TEXT
);

CREATE TABLE IF NOT EXISTS favourites (
    favourite_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    movie_id BIGINT NOT NULL,
    movie_title TEXT NOT NULL,
    UNIQUE (user_id, movie_id)
);
