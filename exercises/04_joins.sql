USE sql_practice;

-- ================================================================
-- Exercise 04: JOINs
-- ================================================================
-- Functions covered: INNER JOIN, LEFT JOIN, self-join
--
-- Tables: play_sessions, subreddit_lookup
-- Check solutions/04_joins.sql when done.
-- ================================================================


-- Q1: INNER JOIN
-- Show each session with the subreddit's readable name instead of its ID.
-- Show session_id, user_id, subreddit_name, duration_sec.



-- Q2: LEFT JOIN — find the gap
-- Which subreddits have never had a session?
-- Show subreddit_name only.
-- Hint: LEFT JOIN play_sessions onto subreddit_lookup, filter where
--       there is no match.



-- Q3: Aggregate after JOIN
-- What is the total watch time per subreddit name?
-- Show subreddit_name and total_duration, ordered by total_duration DESC.



-- Q4: Self-join
-- Find pairs of users who watched the same subreddit on the same day.
-- Show user_a, user_b, subreddit_id, session_date.
-- Each pair should appear only once (avoid (u1,u2) and (u2,u1) both showing).
-- Hint: join play_sessions to itself on subreddit_id + DATE(pt),
--       and use a.user_id < b.user_id to avoid duplicates.



-- Q5: JOIN + window function
-- For each subreddit name, rank users by their total watch time.
-- Show subreddit_name, user_id, total_duration, rank_in_subreddit.
-- Hint: aggregate + join in a CTE, then window on top.


