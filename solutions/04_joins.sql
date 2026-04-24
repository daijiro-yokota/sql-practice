USE sql_practice;

-- Q1
SELECT p.session_id, p.user_id, l.subreddit_name, p.duration_sec
FROM play_sessions p
JOIN subreddit_lookup l ON p.subreddit_id = l.subreddit_id;

-- Q2
SELECT l.subreddit_name
FROM subreddit_lookup l
LEFT JOIN play_sessions p ON l.subreddit_id = p.subreddit_id
WHERE p.session_id IS NULL;

-- Q3
SELECT l.subreddit_name, SUM(p.duration_sec) AS total_duration
FROM play_sessions p
JOIN subreddit_lookup l ON p.subreddit_id = l.subreddit_id
GROUP BY l.subreddit_name
ORDER BY total_duration DESC;

-- Q4
SELECT
  a.user_id    AS user_a,
  b.user_id    AS user_b,
  a.subreddit_id,
  DATE(a.pt)   AS session_date
FROM play_sessions a
JOIN play_sessions b
  ON  a.subreddit_id = b.subreddit_id
  AND DATE(a.pt)     = DATE(b.pt)
  AND a.user_id      < b.user_id
ORDER BY session_date, a.subreddit_id, user_a, user_b;

-- Q5
WITH user_sub_totals AS (
  SELECT
    p.user_id,
    l.subreddit_name,
    SUM(p.duration_sec) AS total_duration
  FROM play_sessions p
  JOIN subreddit_lookup l ON p.subreddit_id = l.subreddit_id
  GROUP BY p.user_id, l.subreddit_name
)
SELECT
  subreddit_name,
  user_id,
  total_duration,
  RANK() OVER (
    PARTITION BY subreddit_name
    ORDER BY total_duration DESC
  ) AS rank_in_subreddit
FROM user_sub_totals
ORDER BY subreddit_name, rank_in_subreddit;
