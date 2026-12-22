-- =====================================================================
-- RSL: lookup tables + CHECK constraints (PostgreSQL, schema "rsl")
-- Run ONCE in pgAdmin Query Tool, whole file at once.
-- Everything is inside one transaction: if ANY statement fails,
-- nothing is changed (run ROLLBACK; and send me the error text).
--
-- Design choice: lookup tables use the value itself as the primary key
-- (e.g. region_name), so every existing query, view and report keeps
-- working with NO change to the current columns.
-- =====================================================================

BEGIN;
SET search_path = rsl;

-- ---------- 1) region (city.region) ----------
CREATE TABLE region (
    region_name VARCHAR(100) PRIMARY KEY
);
INSERT INTO region (region_name)
SELECT DISTINCT region FROM city WHERE region IS NOT NULL;

ALTER TABLE city
    ADD CONSTRAINT fk_city_region
    FOREIGN KEY (region) REFERENCES region (region_name) ON UPDATE CASCADE;

-- ---------- 2) organizer (competition.organizer) ----------
CREATE TABLE organizer (
    organizer_name VARCHAR(150) PRIMARY KEY
);
INSERT INTO organizer (organizer_name)
SELECT DISTINCT organizer FROM competition WHERE organizer IS NOT NULL;

ALTER TABLE competition
    ADD CONSTRAINT fk_competition_organizer
    FOREIGN KEY (organizer) REFERENCES organizer (organizer_name) ON UPDATE CASCADE;

-- ---------- 3) event_type (match_event.event_type) ----------
CREATE TABLE event_type (
    event_type_name VARCHAR(30) PRIMARY KEY
);
INSERT INTO event_type (event_type_name)
VALUES ('goal'), ('yellow_card'), ('red_card'), ('substitution')
ON CONFLICT DO NOTHING;
INSERT INTO event_type (event_type_name)
SELECT DISTINCT event_type FROM match_event WHERE event_type IS NOT NULL
ON CONFLICT DO NOTHING;

ALTER TABLE match_event
    ADD CONSTRAINT fk_match_event_type
    FOREIGN KEY (event_type) REFERENCES event_type (event_type_name) ON UPDATE CASCADE;

-- ---------- 4) currency (contract / transfer / staff_contract) ----------
CREATE TABLE currency (
    currency_code CHAR(3) PRIMARY KEY,
    currency_name VARCHAR(50)
);
INSERT INTO currency (currency_code, currency_name)
VALUES ('SAR', 'Saudi riyal'), ('USD', 'US dollar'), ('EUR', 'Euro')
ON CONFLICT DO NOTHING;
INSERT INTO currency (currency_code)
SELECT c FROM (
    SELECT currency AS c FROM contract
    UNION SELECT currency FROM transfer
    UNION SELECT currency FROM staff_contract
) x
WHERE c IS NOT NULL
ON CONFLICT DO NOTHING;

ALTER TABLE contract
    ADD CONSTRAINT fk_contract_currency
    FOREIGN KEY (currency) REFERENCES currency (currency_code);
ALTER TABLE transfer
    ADD CONSTRAINT fk_transfer_currency
    FOREIGN KEY (currency) REFERENCES currency (currency_code);
ALTER TABLE staff_contract
    ADD CONSTRAINT fk_staff_contract_currency
    FOREIGN KEY (currency) REFERENCES currency (currency_code);

-- ---------- 5) player_position (player.position) ----------
CREATE TABLE player_position (
    position_name VARCHAR(30) PRIMARY KEY,
    position_code CHAR(2) NOT NULL UNIQUE
);
INSERT INTO player_position (position_name, position_code)
VALUES ('Goalkeeper', 'GK'), ('Defender', 'DF'), ('Midfielder', 'MF'), ('Forward', 'FW');

ALTER TABLE player
    ADD CONSTRAINT fk_player_position
    FOREIGN KEY (position) REFERENCES player_position (position_name) ON UPDATE CASCADE;

-- ---------- 6) CHECK constraints for short fixed lists ----------
ALTER TABLE matches
    ADD CONSTRAINT chk_matches_status
    CHECK (status IN ('scheduled', 'live', 'finished', 'postponed'));

-- contract_type was 'Loan'/'Permanent' (capitalised) while transfer_type is lowercase.
-- Make both lowercase so they match each other and the requirements.
UPDATE contract SET contract_type = lower(contract_type);
ALTER TABLE contract
    ADD CONSTRAINT chk_contract_type
    CHECK (contract_type IN ('permanent', 'loan'));

ALTER TABLE transfer
    ADD CONSTRAINT chk_transfer_type
    CHECK (transfer_type IN ('permanent', 'loan', 'free'));

-- competition.format / scope: use the values written in the requirements
-- (the descriptive text such as "Double round-robin league (18 clubs, 34 rounds)"
--  is replaced; the club/round counts are calculated, never stored).
UPDATE competition SET format = 'league'   WHERE format LIKE 'Double round-robin%';
UPDATE competition SET scope  = 'national' WHERE scope  LIKE 'Domestic%';
ALTER TABLE competition
    ADD CONSTRAINT chk_competition_format
    CHECK (format IN ('league', 'knockout cup', 'group stage + knockout'));
ALTER TABLE competition
    ADD CONSTRAINT chk_competition_scope
    CHECK (scope IN ('national', 'continental', 'international'));

COMMIT;

-- =====================================================================
-- OPTIONAL (run separately AFTER the block above succeeded):
-- protect lines_up.position_played with the same position list.
-- First look at the values:
--     SELECT DISTINCT position_played FROM rsl.lines_up;
-- ONLY if they are all Goalkeeper / Defender / Midfielder / Forward, run:
--     ALTER TABLE rsl.lines_up
--         ADD CONSTRAINT fk_lines_up_position
--         FOREIGN KEY (position_played) REFERENCES rsl.player_position (position_name)
--         ON UPDATE CASCADE;
-- =====================================================================
