-- =========================
-- Practice Tables
-- =========================

DROP TABLE IF EXISTS play_sessions;
DROP TABLE IF EXISTS subreddit_lookup;

CREATE TABLE play_sessions (
  pt TIMESTAMP,
  session_id VARCHAR(50),
  user_id VARCHAR(50),
  post_author_id VARCHAR(50),
  subreddit_id VARCHAR(50),
  country VARCHAR(10),
  duration_sec INT
);

CREATE TABLE subreddit_lookup (
  subreddit_id VARCHAR(50),
  subreddit_name VARCHAR(100)
);

-- =========================
-- Sample Data
-- =========================

INSERT INTO subreddit_lookup VALUES
('45sfgb3', 'funny'),
('gj48sh3', 'technology'),
('gdhdh4', 'news');

INSERT INTO play_sessions VALUES
('2025-06-01 06:33:54', 's1', 'u1', 'author_a', '45sfgb3', 'US', 3600),
('2025-06-01 07:33:54', 's2', 'u2', 'author_b', '45sfgb3', 'UK', 7200),
('2025-06-01 08:33:54', 's3', 'u3', 'author_c', '45sfgb3', 'US', 1800),

('2025-06-01 09:33:54', 's4', 'u4', 'author_d', '45sfgb3', 'CA', 5400),
('2025-06-01 10:33:54', 's5', 'u5', 'author_e', '45sfgb3', 'US', 3000),
('2025-06-01 11:33:54', 's6', 'u6', 'author_f', '45sfgb3', 'JP', 2400),

('2025-06-01 12:00:00', 's7', 'u1', 'author_x', 'gj48sh3', 'US', 6000),
('2025-06-01 13:00:00', 's8', 'u2', 'author_y', 'gj48sh3', 'FR', 7200),
('2025-06-01 14:00:00', 's9', 'u3', 'author_z', 'gj48sh3', 'US', 3600),

('2025-05-20 10:00:00', 's10', 'u1', 'author_a', '45sfgb3', 'US', 100),
('2025-05-21 10:00:00', 's11', 'u1', 'author_a', '45sfgb3', 'UK', 900),
('2025-05-22 10:00:00', 's12', 'u2', 'author_b', '45sfgb3', 'US', 800),
('2025-05-23 10:00:00', 's13', 'u2', 'author_b', '45sfgb3', 'CA', 200),
('2025-05-24 10:00:00', 's14', 'u3', 'author_c', '45sfgb3', 'US', 1000),
('2025-05-25 10:00:00', 's15', 'u4', 'author_d', '45sfgb3', 'JP', 1000);

-- =========================
-- Question 1 Practice
-- Top 5 post authors per subreddit
-- on 2025-06-01
-- =========================

WITH author_views AS (
  SELECT
    l.subreddit_name,
    p.post_author_id,
    SUM(p.duration_sec) / 3600.0 AS duration_hours
  FROM play_sessions p
  JOIN subreddit_lookup l
    ON p.subreddit_id = l.subreddit_id
  WHERE DATE(p.pt) = '2025-06-01'
  GROUP BY
    l.subreddit_name,
    p.post_author_id
),

ranked AS (
  SELECT
    subreddit_name,
    post_author_id,
    duration_hours,
    ROW_NUMBER() OVER (
      PARTITION BY subreddit_name
      ORDER BY duration_hours DESC, post_author_id ASC
    ) AS subreddit_author_rank
  FROM author_views
)

SELECT
  subreddit_name,
  post_author_id,
  duration_hours,
  subreddit_author_rank
FROM ranked
WHERE subreddit_author_rank <= 5
ORDER BY subreddit_name, subreddit_author_rank;


-- =========================
-- Question 2 Practice
-- Classify users as US / Not US
-- based on viewing duration
-- =========================

WITH user_views AS (
  SELECT
    user_id,
    SUM(duration_sec) AS total_duration,
    SUM(CASE WHEN country <> 'US' THEN duration_sec ELSE 0 END) AS non_us_duration
  FROM play_sessions
  WHERE pt >= '2025-06-01' - INTERVAL 30 DAY
    AND pt < '2025-06-01' + INTERVAL 1 DAY
  GROUP BY user_id
),

classified AS (
  SELECT
    user_id,
    CASE
      WHEN non_us_duration * 1.0 / total_duration >= 0.5 THEN 'Not US'
      ELSE 'US'
    END AS user_location
  FROM user_views
)

SELECT
  user_location,
  COUNT(*) AS user_count
FROM classified
GROUP BY user_location;
