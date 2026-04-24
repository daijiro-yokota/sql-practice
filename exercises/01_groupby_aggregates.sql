USE sql_practice;

-- ================================================================
-- Exercise 01: GROUP BY & Aggregates
-- ================================================================
-- Tables: play_sessions, subreddit_lookup
-- Check solutions/01_groupby_aggregates.sql when done.
-- ================================================================


-- Q1: How many total sessions are there?
-- Expected: 15



-- Q2: What is the total duration (in seconds) watched per user?
-- Order by total_duration DESC



-- Q3: How many sessions came from each country?
-- Order by session_count DESC



-- Q4: What is the average session duration per subreddit_id?
-- Order by avg_duration DESC



-- Q5: Which users watched more than 5000 seconds total?
-- Show user_id and total_duration, ordered by total_duration DESC
-- Hint: use HAVING



-- Q6: What is the total duration per subreddit_id, but only for sessions
--     longer than 1000 seconds?
-- Hint: filter with WHERE before grouping, not HAVING


