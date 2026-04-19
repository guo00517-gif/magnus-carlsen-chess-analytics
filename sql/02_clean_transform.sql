sql-- ================================================
-- Magnus Carlsen Chess Analytics
-- 02_clean_transform.sql
-- Clean and transform raw data
-- ================================================

CREATE TABLE chess_analysis AS
SELECT
    opponent_name,
    opponent_rating,
    player_color,
    player_rating,
    result,
    year,
    game_date,
    format,
    (player_rating - opponent_rating) AS rating_advantage,
    CASE
        WHEN (opponent_rating - player_rating) > 100 THEN 'Much Stronger'
        WHEN (opponent_rating - player_rating) BETWEEN 0 AND 100 THEN 'Slightly Stronger'
        WHEN (opponent_rating - player_rating) BETWEEN -100 AND 0 THEN 'Slightly Weaker'
        ELSE 'Much Weaker'
    END AS opponent_tier,
    CASE
        WHEN result = 'Win' THEN 1
        WHEN result = 'Loss' THEN 0
        ELSE NULL
    END AS win_flag
FROM raw_games
WHERE format IN ('Blitz', 'Rapid', 'Classical')
AND opponent_rating IS NOT NULL;