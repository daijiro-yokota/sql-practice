USE sql_practice;

-- ================================================================
-- Exercise 02: Query Layering (Aggregates → CTEs → Window Functions)
-- ================================================================
-- Core rule: you cannot use an aggregate function (SUM, COUNT, AVG)
-- inside a window function clause in the same SELECT.
-- Aggregate first in a CTE, then window on top.
--
-- Tables: play_sessions, subreddit_lookup
-- Check solutions/02_query_layering.sql when done.
-- ================================================================


-- Q1: Which subreddit_id had the highest total watch time?
-- Show subreddit_id and total_duration.
-- Hint: aggregate in a CTE, then SELECT from it.



-- Q2: Rank post authors within each subreddit by total watch time.
-- Show post_author_id, subreddit_id, total_duration, and ranking.
-- Hint: aggregate in CTE 1, apply ROW_NUMBER() in the outer SELECT.



-- Q3: Label each subreddit_id as 'high' (avg duration >= 3000 sec)
--     or 'low', then count how many sessions fall into each label.
-- Show engagement_level and session_count.
-- Hint: you need two CTEs — one to compute the label, one to join it back.



-- Q4: For each user, what percentage of their total watch time
--     was spent on subreddit '45sfgb3'?
-- Show user_id and pct_on_funny (rounded to 1 decimal).
-- Hint: compute each user's total in one CTE, their time on '45sfgb3'
--       in another, then divide.


