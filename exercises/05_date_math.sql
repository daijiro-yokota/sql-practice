USE sql_practice;

-- ================================================================
-- Exercise 05: Date Math & Filtering
-- ================================================================
-- Functions covered: DATE(), HOUR(), DAYNAME(), DATEDIFF(),
--                    DATE_SUB(), INTERVAL, date range filtering
--
-- Tables: play_sessions
-- Check solutions/05_date_math.sql when done.
-- ================================================================


-- Q1: Filter by month
-- Show all sessions from May 2025 only.



-- Q2: Sessions per day
-- How many sessions happened each day?
-- Show session_date and session_count, ordered by session_date ASC.



-- Q3: Peak hour
-- What is the total watch time grouped by hour of day?
-- Show hour_of_day (0–23) and total_duration, ordered by hour_of_day.
-- Hint: HOUR(pt)



-- Q4: Rolling 30-day window
-- Show all sessions that occurred in the 30 days before 2025-06-01
-- (i.e., from 2025-05-02 up to and not including 2025-06-01).
-- Hint: DATE_SUB('2025-06-01', INTERVAL 30 DAY)



-- Q5: Days ago
-- For each session, how many days before 2025-06-02 did it happen?
-- Show session_id, pt, and days_ago, ordered by days_ago ASC.
-- Hint: DATEDIFF(later_date, earlier_date)



-- Q6: Average duration by day of week
-- What is the average session duration for each day of the week?
-- Show day_of_week (name), avg_duration, ordered by DAYOFWEEK() value
-- so it goes Sun → Sat.


