-- =====================================================================
-- RSL: award_category lookup table (PostgreSQL, schema "rsl")
-- Matches Schema_Diagram: award_type.award_category_id -> award_category.
-- Run AFTER rsl_lookup_tables.sql. One transaction: all or nothing.
-- =====================================================================

BEGIN;
SET search_path = rsl;

CREATE TABLE award_category (
    award_category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name     VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO award_category (category_name)
SELECT DISTINCT category FROM award_type WHERE category IS NOT NULL ORDER BY 1;

ALTER TABLE award_type
    ADD COLUMN award_category_id INT REFERENCES award_category (award_category_id);

UPDATE award_type t
SET    award_category_id = c.award_category_id
FROM   award_category c
WHERE  c.category_name = t.category;

-- every award type must have a category
ALTER TABLE award_type ALTER COLUMN award_category_id SET NOT NULL;
ALTER TABLE award_type DROP COLUMN category;

CREATE INDEX idx_award_type_category ON award_type (award_category_id);

COMMIT;
