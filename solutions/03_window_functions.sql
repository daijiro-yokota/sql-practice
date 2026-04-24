USE sql_practice;

-- Q1
SELECT
  session_id,
  user_id,
  country,
  duration_sec,
  ROW_NUMBER() OVER (
    PARTITION BY country
    ORDER BY duration_sec DESC
  ) AS rank_in_country
FROM play_sessions;

-- Q2
WITH user_totals AS (
  SELECT user_id, SUM(duration_sec) AS total_duration
  FROM play_sessions
  GROUP BY user_id
)
SELECT
  user_id,
  total_duration,
  ROW_NUMBER()   OVER (ORDER BY total_duration DESC) AS row_num,
  RANK()         OVER (ORDER BY total_duration DESC) AS rnk,
  DENSE_RANK()   OVER (ORDER BY total_duration DESC) AS dense_rnk
FROM user_totals
ORDER BY total_duration DESC;

-- Q3
SELECT
  user_id,
  pt,
  duration_sec,
  LAG(duration_sec) OVER (PARTITION BY user_id ORDER BY pt) AS prev_duration
FROM play_sessions
ORDER BY user_id, pt;

-- Q4
SELECT
  user_id,
  pt,
  subreddit_id,
  LEAD(subreddit_id) OVER (PARTITION BY user_id ORDER BY pt) AS next_subreddit
FROM play_sessions
ORDER BY user_id, pt;

-- Q5
SELECT
  user_id,
  pt,
  duration_sec,
  SUM(duration_sec) OVER (
    PARTITION BY user_id
    ORDER BY pt
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
  ) AS running_total
FROM play_sessions
ORDER BY user_id, pt;

-- Q6
SELECT
  user_id,
  session_id,
  duration_sec,
  ROUND(
    duration_sec * 100.0 / SUM(duration_sec) OVER (PARTITION BY user_id),
    1
  ) AS pct_of_user_total
FROM play_sessions
ORDER BY user_id, pt;
