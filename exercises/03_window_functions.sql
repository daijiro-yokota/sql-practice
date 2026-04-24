USE sql_practice;

-- ================================================================
-- Exercise 03: Window Functions
-- ================================================================
-- Functions covered: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD,
--                    SUM OVER (running totals), SUM OVER (partitioned)
--
-- Tables: play_sessions
-- Check solutions/03_window_functions.sql when done.
-- ================================================================


-- Q1: ROW_NUMBER
-- Rank each session within each country by duration_sec DESC.
-- Show session_id, user_id, country, duration_sec, rank_in_country.



-- Q2: RANK vs DENSE_RANK vs ROW_NUMBER
-- First, compute each user's total watch time.
-- Then show all three ranking functions side by side, ordered by
-- total_duration DESC.
-- Notice what happens when two users have the same total.
-- Hint: aggregate in a CTE first.



-- Q3: LAG
-- For each user, show each session alongside the duration of
-- their previous session (ordered by pt).
-- Show user_id, pt, duration_sec, prev_duration.
-- Rows with no previous session should show NULL.



-- Q4: LEAD
-- For each user, show each session alongside the subreddit_id of
-- their next session (ordered by pt).
-- Show user_id, pt, subreddit_id, next_subreddit.



-- Q5: Running total
-- For each user, show a running cumulative sum of duration_sec
-- ordered by pt (earliest to latest).
-- Show user_id, pt, duration_sec, running_total.



-- Q6: Share of total
-- For each session, show what percentage of that user's total
-- watch time it represents.
-- Show user_id, session_id, duration_sec, pct_of_user_total (1 decimal).
-- Hint: SUM(...) OVER (PARTITION BY user_id) gives the user's total
--       without collapsing rows.


