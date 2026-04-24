USE sql_practice;

-- Q1
SELECT *
FROM play_sessions
WHERE pt >= '2025-05-01'
  AND pt  < '2025-06-01';

-- Q2
SELECT DATE(pt) AS session_date, COUNT(*) AS session_count
FROM play_sessions
GROUP BY DATE(pt)
ORDER BY session_date ASC;

-- Q3
SELECT HOUR(pt) AS hour_of_day, SUM(duration_sec) AS total_duration
FROM play_sessions
GROUP BY HOUR(pt)
ORDER BY hour_of_day;

-- Q4
SELECT *
FROM play_sessions
WHERE pt >= DATE_SUB('2025-06-01', INTERVAL 30 DAY)
  AND pt  < '2025-06-01';

-- Q5
SELECT
  session_id,
  pt,
  DATEDIFF('2025-06-02', DATE(pt)) AS days_ago
FROM play_sessions
ORDER BY days_ago ASC;

-- Q6
SELECT
  DAYNAME(pt)    AS day_of_week,
  DAYOFWEEK(pt)  AS dow_num,
  AVG(duration_sec) AS avg_duration
FROM play_sessions
GROUP BY DAYNAME(pt), DAYOFWEEK(pt)
ORDER BY dow_num;
