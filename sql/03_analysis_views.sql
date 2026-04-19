-- ================================================
-- Magnus Carlsen Chess Analytics
-- 03_analysis_views.sql
-- Aggregated analysis views
-- ================================================

-- Win rate by format
CREATE VIEW vw_winrate_by_format AS
SELECT
    format,
    COUNT(*) AS total_games,
    SUM(win_flag) AS wins,
    ROUND(100.0 * SUM(win_flag) / COUNT(*), 1) AS win_rate_pct
FROM chess_analysis
WHERE result != 'Draw'
GROUP BY format
ORDER BY total_games DESC;

-- Win rate by opponent tier
CREATE VIEW vw_winrate_by_opponent_tier AS
SELECT
    opponent_tier,
    COUNT(*) AS total_games,
    SUM(win_flag) AS wins,
    ROUND(100.0 * SUM(win_flag) / COUNT(*), 1) AS win_rate_pct
FROM chess_analysis
WHERE result != 'Draw'
GROUP BY opponent_tier
ORDER BY win_rate_pct DESC;

-- Win rate by color
CREATE VIEW vw_winrate_by_color AS
SELECT
    player_color,
    COUNT(*) AS total_games,
    SUM(win_flag) AS wins,
    ROUND(100.0 * SUM(win_flag) / COUNT(*), 1) AS win_rate_pct
FROM chess_analysis
WHERE result != 'Draw'
GROUP BY player_color;

-- Performance by year
CREATE VIEW vw_performance_by_year AS
SELECT
    year,
    COUNT(*) AS total_games,
    SUM(win_flag) AS wins,
    ROUND(100.0 * SUM(win_flag) / COUNT(*), 1) AS win_rate_pct,
    ROUND(AVG(player_rating), 0) AS avg_rating
FROM chess_analysis
WHERE result != 'Draw'
GROUP BY year
ORDER BY year;

-- Top opponents faced
CREATE VIEW vw_top_opponents AS
SELECT
    opponent_name,
    COUNT(*) AS games_played,
    ROUND(AVG(opponent_rating), 0) AS avg_opponent_rating,
    ROUND(100.0 * SUM(win_flag) / NULLIF(COUNT(CASE WHEN result != 'Draw' THEN 1 END), 0), 1) AS win_rate_pct
FROM chess_analysis
GROUP BY opponent_name
HAVING COUNT(*) >= 10
ORDER BY games_played DESC;

