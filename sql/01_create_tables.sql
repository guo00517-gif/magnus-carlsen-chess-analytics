-- ================================================
-- Magnus Carlsen Chess Analytics
-- 01_create_tables.sql
-- Create raw data schema
-- ================================================

CREATE TABLE raw_games (
    opponent_color VARCHAR(10),
    opponent_name VARCHAR(100),
    opponent_rating NUMERIC,
    player_color VARCHAR(10),
    player_name VARCHAR(100),
    player_rating NUMERIC,
    result VARCHAR(10),
    result_raw VARCHAR(10),
    year INTEGER,
    game_date DATE,
    format VARCHAR(20),
    moves TEXT
);