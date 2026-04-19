# Magnus Carlsen Chess Analytics
End-to-end chess analytics pipeline using PostgreSQL and Power BI 
to analyze 16,000+ Magnus Carlsen games across formats, opponents, 
and a 10-year rating trajectory.

## Tools
- PostgreSQL — data storage and transformation
- SQL — ETL pipeline and analysis views
- Power BI — dashboard and DAX measures
- PGAdmin4 — database management

## Data Pipeline
Kaggle CSV → PostgreSQL (raw_games) → SQL Transformation → Analysis Views → Power BI Dashboard

## SQL Structure
- `01_create_tables.sql` — Raw data schema
- `02_clean_transform.sql` — Cleaning and feature engineering
- `03_analysis_views.sql` — Five aggregated analysis views

## Dashboard Pages
1. Overview — Win rate, total games, result distribution
2. Opponent Analysis — Performance vs opponent strength tiers
3. Rating Trends — Rating and win rate over time
4. Format Deep Dive — Blitz vs Rapid vs Classical breakdown

## Key Findings
- Magnus wins 76.2% of Blitz games and 73.4% of Rapid games
- Win rate drops to 48.9% vs players rated 0-100 higher, jumps to 79.2% vs much weaker opponents
- Plays slightly better as White (77.5-80.8%) vs Black (72.3-75.5%)
- Best full year was 2017 at 84.8% win rate
- Most active year was 2020 with 4,949 games — pandemic lockdown effect
- Most played opponent is RebeccaHarris with 1,213 games

## Data Source
Kaggle — Magnus Carlsen Games (Chess.com + Lichess) by Dhrubang Talukdar

## Status
In Progress