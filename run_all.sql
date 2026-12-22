-- Runs the whole build in the right order.
-- From the repository root:   psql -d rsl -f sql/run_all.sql
\set ON_ERROR_STOP on

\i sql/rsl_schema.sql
\i sql/rsl_data_2025_26.sql
\i sql/rsl_synthetic_squads.sql
\i sql/rsl_synthetic_matchdata.sql
\i sql/rsl_lookup_tables.sql
\i sql/rsl_award_category.sql
