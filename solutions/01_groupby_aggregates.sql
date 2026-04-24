USE sql_practice;

-- Q1
SELECT COUNT(*) AS total_sessions
FROM play_sessions;

-- Q2
SELECT user_id, SUM(duration_sec) AS total_duration
FROM play_sessions
GROUP BY user_id
ORDER BY total_duration DESC;

-- Q3
SELECT country, COUNT(*) AS session_count
FROM play_sessions
GROUP BY country
ORDER BY session_count DESC;

-- Q4
SELECT subreddit_id, AVG(duration_sec) AS avg_duration
FROM play_sessions
GROUP BY subreddit_id
ORDER BY avg_duration DESC;

-- Q5
SELECT user_id, SUM(duration_sec) AS total_duration
FROM play_sessions
GROUP BY user_id
HAVING total_duration > 5000
ORDER BY total_duration DESC;

-- Q6
SELECT subreddit_id, SUM(duration_sec) AS total_duration
FROM play_sessions
WHERE duration_sec > 1000
GROUP BY subreddit_id
ORDER BY total_duration DESC;
