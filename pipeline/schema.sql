-- raw stories exactly as they come from the API (one row per HN story)
CREATE TABLE IF NOT EXISTS raw_stories (
    id            TEXT PRIMARY KEY,
    title         TEXT,
    url           TEXT,
    points        INTEGER DEFAULT 0,
    num_comments  INTEGER DEFAULT 0,
    author        TEXT,
    created_at    INTEGER,
    story_date    TEXT,
    fetched_at    TEXT
);

CREATE INDEX IF NOT EXISTS idx_raw_stories_date ON raw_stories (story_date);

-- which keywords each story mentions
CREATE TABLE IF NOT EXISTS story_keywords (
    story_id  TEXT NOT NULL REFERENCES raw_stories (id) ON DELETE CASCADE,
    keyword   TEXT NOT NULL,
    PRIMARY KEY (story_id, keyword)
);

CREATE INDEX IF NOT EXISTS idx_story_keywords_keyword ON story_keywords (keyword);

-- daily rollup the API reads from
CREATE TABLE IF NOT EXISTS daily_mentions (
    day           TEXT NOT NULL,
    keyword       TEXT NOT NULL,
    mentions      INTEGER NOT NULL,
    total_points  INTEGER NOT NULL,
    PRIMARY KEY (day, keyword)
);

-- simple log so I can see when the pipeline ran and if it had problems
CREATE TABLE IF NOT EXISTS pipeline_runs (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    run_day          TEXT NOT NULL,
    started_at       TEXT NOT NULL,
    finished_at      TEXT,
    stories_fetched  INTEGER DEFAULT 0,
    status           TEXT,
    message          TEXT
);
