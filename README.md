# Roshn Saudi League (RSL) Database System

A university database project that models the Roshn Saudi League, the top-tier professional football competition in Saudi Arabia, in one central PostgreSQL database. It covers the full path from requirements to a loaded database: requirements, Chen ER diagram, relational mapping with normalization, the PostgreSQL schema, and data for the 2025/26 season.

![RSL ER diagram](docs/RSL_ERD.png)

## What is inside

| Path | Content |
|---|---|
| `docs/RSL_Requirements.pdf` | System requirements: league format, schedule rules, contracts, transfers, honours and reports |
| `docs/RSL_ERD.pdf` | Chen ER diagram with weak entities and the MATCH aggregation |
| `docs/RSL_Relational_Model.pdf` | ER-to-relational mapping, normalized step by step (1NF, 2NF, 3NF) |
| `docs/RSL_Schema_Diagram.pdf` | Diagram of the implemented PostgreSQL schema |
| `docs/DATA_SOURCES.md` | Data sources, what is real and what is synthetic, and notes on the terms of the sources |
| `sql/rsl_schema.sql` | Core schema (21 tables), constraints, indexes and views for derived attributes |
| `sql/rsl_data_2025_26.sql` | 2025/26 season data: clubs, stadiums, referees, fixtures, results, awards |
| `sql/rsl_synthetic_squads.sql` | Squads, contracts, transfers and coaches |
| `sql/rsl_synthetic_matchdata.sql` | Line-ups and match events |
| `sql/rsl_lookup_tables.sql` | Lookup tables (region, organizer, event type, currency, player position) and extra checks |
| `sql/rsl_award_category.sql` | Lookup table for award categories |
| `sql/run_all.sql` | Runs all of the above in the right order |

![Database schema](docs/RSL_Schema_Diagram.png)

## Design summary

1. **Requirements** describe the league, the schedule and the business rules.
2. **ER model (Chen notation)** with strong and weak entities, composite, derived and multivalued attributes, and an aggregation for the match.
3. **Relational model** with 21 tables, normalized to 3NF. Every determinant is a key, and independent multivalued facts (club entry and club honours) are kept in separate tables.
4. **Implementation** in PostgreSQL, in a schema named `rsl`, with primary and foreign keys, `CHECK` constraints and indexes. Derived attributes (age, payroll, titles, contract value, transfer cost, number of rounds) are views and are never stored.

## Getting started

Requirements: PostgreSQL 13 or later.

```bash
createdb rsl
psql -d rsl -f sql/run_all.sql      # run from the repository root
```

Everything lives in the `rsl` schema, so in pgAdmin or psql start with:

```sql
SET search_path TO rsl;
```

The build is repeatable: `rsl_schema.sql` drops and recreates the `rsl` schema.

### Example queries

League table of the 2025/26 season:

```sql
WITH results AS (
    SELECT home_club_id AS club_id, home_goals AS gf, away_goals AS ga FROM matches WHERE status = 'finished'
    UNION ALL
    SELECT away_club_id, away_goals, home_goals FROM matches WHERE status = 'finished'
)
SELECT c.name AS club, COUNT(*) AS played,
       SUM((gf > ga)::int) AS won, SUM((gf = ga)::int) AS drawn, SUM((gf < ga)::int) AS lost,
       SUM(gf) AS goals_for, SUM(ga) AS goals_against, SUM(gf - ga) AS goal_diff,
       SUM(CASE WHEN gf > ga THEN 3 WHEN gf = ga THEN 1 ELSE 0 END) AS points
FROM results r JOIN club c USING (club_id)
GROUP BY c.name
ORDER BY points DESC, goal_diff DESC, goals_for DESC;
```

Top scorers:

```sql
SELECT p.first_name, p.last_name, COUNT(*) AS goals
FROM match_event e JOIN player p USING (player_id)
WHERE e.event_type = 'goal'
GROUP BY p.player_id, p.first_name, p.last_name
ORDER BY goals DESC
LIMIT 10;
```

Club payroll (derived, never stored):

```sql
SELECT name, payroll FROM v_club_payroll ORDER BY payroll DESC;
```

## About the data

The database contains one season (2025/26): 18 clubs, 306 matches in 34 rounds, 494 players, 72 referees, 9,447 line-up rows and 4,795 match events.

- **Real data:** fixtures, dates, results, referees, venues, attendance, standings and awards, collected from FBref and Wikipedia. The final league table and the total of 921 goals match the real season.
- **Partly real:** head coaches and their appointment dates, and the squads, shirt numbers and transfers of Al-Ahli, Al-Hilal, Al-Nassr and Al-Ittihad.
- **Synthetic:** all other players (fictional names, birth dates, heights), contract terms and salaries, the transfers of the other clubs, and every line-up and match event. They are random but consistent with the real scores, the real top-scorer totals and the real hat-tricks. Each data file states in its header which parts are real and which are synthetic.

Salaries, payrolls and player statistics outside the real totals should therefore not be treated as real figures.

This is an educational, non-commercial project. Sources, attribution and notes on their terms of use are in [`docs/DATA_SOURCES.md`](docs/DATA_SOURCES.md). Facts from Wikipedia are credited there (Wikipedia text is licensed under CC BY-SA 4.0), and FBref (Sports Reference) is credited as the source of the match facts.

## Team

- Karim Mohamed Abd El Mohsen
- Mohamed Khaled Mohamed
- Abdullah Mamdouh Abdullah
- Yousif Mohamed Samir
- Shady Wael Medhat

Supervised by Dr.Sabry , Modern Academy For Engineering And Technology.
