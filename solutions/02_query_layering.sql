USE sql_practice;

-- Q1
WITH subreddit_totals AS (
  SELECT subreddit_id, SUM(duration_sec) AS total_duration
  FROM play_sessions
  GROUP BY subreddit_id
)
SELECT subreddit_id, total_duration
FROM subreddit_totals
ORDER BY total_duration DESC
LIMIT 1;

-- Q2
WITH author_totals AS (
  SELECT
    post_author_id,
    subreddit_id,
    SUM(duration_sec) AS total_duration
  FROM play_sessions
  GROUP BY post_author_id, subreddit_id
)
SELECT
  post_author_id,
  subreddit_id,
  total_duration,
  ROW_NUMBER() OVER (
    PARTITION BY subreddit_id
    ORDER BY total_duration DESC
  ) AS ranking
FROM author_totals
ORDER BY subreddit_id, ranking;

-- Q3
WITH subreddit_avg AS (
  SELECT
    subreddit_id,
    CASE WHEN AVG(duration_sec) >= 3000 THEN 'high' ELSE 'low' END AS engagement_level
  FROM play_sessions
  GROUP BY subreddit_id
),
labeled AS (
  SELECT p.session_id, s.engagement_level
  FROM play_sessions p
  JOIN subreddit_avg s ON p.subreddit_id = s.subreddit_id
)
SELECT engagement_level, COUNT(*) AS session_count
FROM labeled
GROUP BY engagement_level;

-- Q4
WITH user_totals AS (
  SELECT user_id, SUM(duration_sec) AS total_duration
  FROM play_sessions
  GROUP BY user_id
),
user_on_funny AS (
  SELECT user_id, SUM(duration_sec) AS funny_duration
  FROM play_sessions
  WHERE subreddit_id = '45sfgb3'
  GROUP BY user_id
)
SELECT
  t.user_id,
  ROUND(COALESCE(f.funny_duration, 0) * 100.0 / t.total_duration, 1) AS pct_on_funny
FROM user_totals t
LEFT JOIN user_on_funny f ON t.user_id = f.user_id
ORDER BY pct_on_funny DESC;
