-- =====================================================================
-- Roshn Saudi League (RSL) - PostgreSQL schema
-- Based on: RSL_Relational_Model_1NF_2NF_3NF.pdf (3NF)
-- =====================================================================

DROP SCHEMA IF EXISTS rsl CASCADE;
CREATE SCHEMA rsl;
SET search_path TO rsl;

-- ---------------------------------------------------------------------
-- 1) Lookup / base tables
-- ---------------------------------------------------------------------
CREATE TABLE nationality (
    nationality_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_name   VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE city (
    city_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    region  VARCHAR(100),
    UNIQUE (name, region)
);

CREATE TABLE season (
    season_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR(50) NOT NULL UNIQUE,          -- e.g. '2025/2026'
    start_date DATE NOT NULL,
    end_date   DATE NOT NULL,
    CHECK (end_date > start_date)
);

CREATE TABLE stadium (
    stadium_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR(150) NOT NULL,
    capacity   INT CHECK (capacity > 0),
    city_id    INT NOT NULL REFERENCES city(city_id)
);

CREATE TABLE club (
    club_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(150) NOT NULL UNIQUE,
    short_name    VARCHAR(30),
    founded_year  SMALLINT CHECK (founded_year BETWEEN 1800 AND 2100),
    city_id       INT NOT NULL REFERENCES city(city_id),
    stadium_id    INT REFERENCES stadium(stadium_id)   -- home stadium
);

-- ---------------------------------------------------------------------
-- 2) People
-- ---------------------------------------------------------------------
CREATE TABLE player (
    player_id      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name     VARCHAR(100) NOT NULL,
    last_name      VARCHAR(100) NOT NULL,
    birth_date     DATE NOT NULL,
    position       VARCHAR(30),
    height_cm      SMALLINT CHECK (height_cm BETWEEN 120 AND 230),
    nationality_id INT NOT NULL REFERENCES nationality(nationality_id)
);

CREATE TABLE staff (
    staff_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name     VARCHAR(100) NOT NULL,
    last_name      VARCHAR(100) NOT NULL,
    birth_date     DATE,
    nationality_id INT NOT NULL REFERENCES nationality(nationality_id)
);

CREATE TABLE referee (
    referee_id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name     VARCHAR(100) NOT NULL,
    last_name      VARCHAR(100) NOT NULL,
    nationality_id INT NOT NULL REFERENCES nationality(nationality_id)
);

-- ---------------------------------------------------------------------
-- 3) Competitions
-- ---------------------------------------------------------------------
CREATE TABLE competition (
    competition_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name           VARCHAR(150) NOT NULL UNIQUE,
    format         VARCHAR(50),
    scope          VARCHAR(50),
    organizer      VARCHAR(150)
);

CREATE TABLE competition_edition (
    edition_id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    num_clubs      SMALLINT CHECK (num_clubs > 0),
    prize_money    NUMERIC(15,2) CHECK (prize_money >= 0),
    competition_id INT NOT NULL REFERENCES competition(competition_id),
    season_id      INT NOT NULL REFERENCES season(season_id),
    UNIQUE (competition_id, season_id),
    CHECK (end_date >= start_date)
);

-- Weak entity: PK = owner key + partial key
CREATE TABLE competition_round (
    edition_id INT NOT NULL REFERENCES competition_edition(edition_id) ON DELETE CASCADE,
    number     SMALLINT NOT NULL CHECK (number > 0),
    name       VARCHAR(100),
    start_date DATE,
    end_date   DATE,
    PRIMARY KEY (edition_id, number),
    CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);

CREATE TABLE award_type (
    award_type_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name           VARCHAR(150) NOT NULL,
    category       VARCHAR(50),
    competition_id INT REFERENCES competition(competition_id)
);

-- ---------------------------------------------------------------------
-- 4) Contracts & transfers
-- ---------------------------------------------------------------------
CREATE TABLE contract (
    contract_id    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shirt_number   SMALLINT CHECK (shirt_number BETWEEN 1 AND 99),
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    salary         NUMERIC(14,2) NOT NULL CHECK (salary >= 0),   -- per year
    contract_type  VARCHAR(30),
    signing_bonus  NUMERIC(14,2) CHECK (signing_bonus >= 0),
    release_clause NUMERIC(14,2) CHECK (release_clause >= 0),
    currency       CHAR(3) NOT NULL DEFAULT 'SAR',
    club_id        INT NOT NULL REFERENCES club(club_id),
    player_id      INT NOT NULL REFERENCES player(player_id),
    CHECK (end_date > start_date)
);

-- Weak entity: PK = contract_id + transfer_date
CREATE TABLE transfer (
    contract_id   INT NOT NULL REFERENCES contract(contract_id) ON DELETE CASCADE,
    transfer_date DATE NOT NULL,
    fee           NUMERIC(14,2) CHECK (fee >= 0),
    transfer_type VARCHAR(30) NOT NULL
                  CHECK (transfer_type IN ('permanent','loan','free','loan_with_option')),
    currency      CHAR(3) NOT NULL DEFAULT 'SAR',
    add_ons       NUMERIC(14,2) CHECK (add_ons >= 0),
    loan_end_date DATE,
    from_club_id  INT REFERENCES club(club_id),    -- NULL = free agent
    PRIMARY KEY (contract_id, transfer_date),
    CHECK (loan_end_date IS NULL OR loan_end_date > transfer_date)
);

CREATE TABLE staff_contract (
    staff_contract_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role              VARCHAR(50) NOT NULL,
    start_date        DATE NOT NULL,
    end_date          DATE NOT NULL,
    salary            NUMERIC(14,2) NOT NULL CHECK (salary >= 0),
    currency          CHAR(3) NOT NULL DEFAULT 'SAR',
    release_clause    NUMERIC(14,2) CHECK (release_clause >= 0),
    club_id           INT NOT NULL REFERENCES club(club_id),
    staff_id          INT NOT NULL REFERENCES staff(staff_id),
    CHECK (end_date > start_date)
);

-- ---------------------------------------------------------------------
-- 5) Matches (aggregation MATCH)
-- ---------------------------------------------------------------------
CREATE TABLE matches (
    match_id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    kickoff         TIMESTAMP NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'scheduled'
                    CHECK (status IN ('scheduled','live','finished','postponed','cancelled')),
    attendance      INT CHECK (attendance >= 0),
    original_date   DATE,
    postpone_reason VARCHAR(255),
    home_goals      SMALLINT CHECK (home_goals >= 0),
    away_goals      SMALLINT CHECK (away_goals >= 0),
    home_pen_goals  SMALLINT CHECK (home_pen_goals >= 0),
    away_pen_goals  SMALLINT CHECK (away_pen_goals >= 0),
    home_club_id    INT NOT NULL REFERENCES club(club_id),
    away_club_id    INT NOT NULL REFERENCES club(club_id),
    stadium_id      INT REFERENCES stadium(stadium_id),
    referee_id      INT REFERENCES referee(referee_id),
    edition_id      INT NOT NULL,
    round_number    SMALLINT NOT NULL,
    FOREIGN KEY (edition_id, round_number)
        REFERENCES competition_round(edition_id, number),
    CHECK (home_club_id <> away_club_id),
    -- shootout is either fully filled or fully empty
    CHECK ((home_pen_goals IS NULL) = (away_pen_goals IS NULL))
);

CREATE TABLE match_event (
    event_id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_type        VARCHAR(30) NOT NULL,         -- goal, yellow_card, red_card, sub ...
    minute            SMALLINT NOT NULL CHECK (minute BETWEEN 0 AND 150),
    match_id          INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    player_id         INT NOT NULL REFERENCES player(player_id),
    related_player_id INT REFERENCES player(player_id),   -- assist / player replaced
    CHECK (related_player_id IS NULL OR related_player_id <> player_id)
);

-- ---------------------------------------------------------------------
-- 6) M:N relationships
-- ---------------------------------------------------------------------
CREATE TABLE lines_up (
    match_id        INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    player_id       INT NOT NULL REFERENCES player(player_id),
    position_played VARCHAR(30),
    is_starter      BOOLEAN NOT NULL,
    minute_in       SMALLINT CHECK (minute_in >= 0),
    minute_out      SMALLINT CHECK (minute_out >= 0),
    club_id         INT NOT NULL REFERENCES club(club_id),
    PRIMARY KEY (match_id, player_id),
    CHECK (minute_out IS NULL OR minute_in IS NULL OR minute_out > minute_in)
);

CREATE TABLE club_entry (
    club_id     INT NOT NULL REFERENCES club(club_id),
    edition_id  INT NOT NULL REFERENCES competition_edition(edition_id) ON DELETE CASCADE,
    entry_stage VARCHAR(50),
    PRIMARY KEY (club_id, edition_id)
);

CREATE TABLE club_achievement (
    club_id       INT NOT NULL REFERENCES club(club_id),
    edition_id    INT NOT NULL REFERENCES competition_edition(edition_id) ON DELETE CASCADE,
    achievement   VARCHAR(100) NOT NULL,           -- Champion, Runner-up ...
    awarded_date  DATE,
    PRIMARY KEY (club_id, edition_id)
);

CREATE TABLE award (
    award_id      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    award_date    DATE NOT NULL,                   -- "date" in the model
    award_type_id INT NOT NULL REFERENCES award_type(award_type_id),
    edition_id    INT REFERENCES competition_edition(edition_id),
    match_id      INT REFERENCES matches(match_id),
    player_id     INT REFERENCES player(player_id),
    staff_id      INT REFERENCES staff(staff_id),
    CHECK (num_nonnulls(player_id, staff_id) >= 1)  -- awarded to someone
);

-- ---------------------------------------------------------------------
-- 7) Indexes on foreign keys (PostgreSQL does not create them automatically)
-- ---------------------------------------------------------------------
CREATE INDEX idx_stadium_city        ON stadium(city_id);
CREATE INDEX idx_club_city           ON club(city_id);
CREATE INDEX idx_player_nat          ON player(nationality_id);
CREATE INDEX idx_contract_player     ON contract(player_id);
CREATE INDEX idx_contract_club       ON contract(club_id);
CREATE INDEX idx_staffc_staff        ON staff_contract(staff_id);
CREATE INDEX idx_staffc_club         ON staff_contract(club_id);
CREATE INDEX idx_transfer_from       ON transfer(from_club_id);
CREATE INDEX idx_matches_home        ON matches(home_club_id);
CREATE INDEX idx_matches_away        ON matches(away_club_id);
CREATE INDEX idx_matches_round       ON matches(edition_id, round_number);
CREATE INDEX idx_matches_kickoff     ON matches(kickoff);
CREATE INDEX idx_event_match         ON match_event(match_id);
CREATE INDEX idx_event_player        ON match_event(player_id);
CREATE INDEX idx_lineup_player       ON lines_up(player_id);
CREATE INDEX idx_award_player        ON award(player_id);

-- ---------------------------------------------------------------------
-- 8) Views for derived attributes (not stored in the tables)
-- ---------------------------------------------------------------------

-- player.age
CREATE VIEW v_player_age AS
SELECT player_id,
       first_name,
       last_name,
       DATE_PART('year', AGE(CURRENT_DATE, birth_date))::INT AS age
FROM player;

-- club.payroll = sum of salaries of currently active player contracts
CREATE VIEW v_club_payroll AS
SELECT c.club_id,
       c.name,
       COALESCE(SUM(k.salary), 0) AS payroll
FROM club c
LEFT JOIN contract k
       ON k.club_id = c.club_id
      AND CURRENT_DATE BETWEEN k.start_date AND k.end_date
GROUP BY c.club_id, c.name;

-- club.titles_count = number of championships
-- (adjust the achievement value to the one you actually store)
CREATE VIEW v_club_titles AS
SELECT c.club_id,
       c.name,
       COUNT(a.edition_id) AS titles_count
FROM club c
LEFT JOIN club_achievement a
       ON a.club_id = c.club_id
      AND a.achievement ILIKE 'champion%'
GROUP BY c.club_id, c.name;

-- contract.total_value = salary over the contract length + signing bonus
CREATE VIEW v_contract_total_value AS
SELECT contract_id,
       player_id,
       club_id,
       ROUND(salary * (end_date - start_date) / 365.25
             + COALESCE(signing_bonus, 0), 2) AS total_value
FROM contract;

-- transfer.total_cost = fee + add-ons
CREATE VIEW v_transfer_total_cost AS
SELECT contract_id,
       transfer_date,
       COALESCE(fee, 0) + COALESCE(add_ons, 0) AS total_cost
FROM transfer;

-- competition_edition.num_rounds
CREATE VIEW v_edition_num_rounds AS
SELECT e.edition_id,
       COUNT(r.number) AS num_rounds
FROM competition_edition e
LEFT JOIN competition_round r ON r.edition_id = e.edition_id
GROUP BY e.edition_id;
