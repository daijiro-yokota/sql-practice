USE sql_practice;

DROP TABLE IF EXISTS play_sessions;
DROP TABLE IF EXISTS subreddit_lookup;

CREATE TABLE play_sessions (
  pt             TIMESTAMP,
  session_id     VARCHAR(50),
  user_id        VARCHAR(50),
  post_author_id VARCHAR(50),
  subreddit_id   VARCHAR(50),
  country        VARCHAR(10),
  duration_sec   INT
);

CREATE TABLE subreddit_lookup (
  subreddit_id   VARCHAR(50),
  subreddit_name VARCHAR(100)
);

INSERT INTO subreddit_lookup VALUES
  ('45sfgb3', 'funny'),
  ('gj48sh3', 'technology'),
  ('gdhdh4',  'news');

INSERT INTO play_sessions VALUES
  ('2025-06-01 06:33:54', 's1',  'u1', 'author_a', '45sfgb3', 'US', 3600),
  ('2025-06-01 07:33:54', 's2',  'u2', 'author_b', '45sfgb3', 'UK', 7200),
  ('2025-06-01 08:33:54', 's3',  'u3', 'author_c', '45sfgb3', 'US', 1800),
  ('2025-06-01 09:33:54', 's4',  'u4', 'author_d', '45sfgb3', 'CA', 5400),
  ('2025-06-01 10:33:54', 's5',  'u5', 'author_e', '45sfgb3', 'US', 3000),
  ('2025-06-01 11:33:54', 's6',  'u6', 'author_f', '45sfgb3', 'JP', 2400),
  ('2025-06-01 12:00:00', 's7',  'u1', 'author_x', 'gj48sh3', 'US', 6000),
  ('2025-06-01 13:00:00', 's8',  'u2', 'author_y', 'gj48sh3', 'FR', 7200),
  ('2025-06-01 14:00:00', 's9',  'u3', 'author_z', 'gj48sh3', 'US', 3600),
  ('2025-05-20 10:00:00', 's10', 'u1', 'author_a', '45sfgb3', 'US',  100),
  ('2025-05-21 10:00:00', 's11', 'u1', 'author_a', '45sfgb3', 'UK',  900),
  ('2025-05-22 10:00:00', 's12', 'u2', 'author_b', '45sfgb3', 'US',  800),
  ('2025-05-23 10:00:00', 's13', 'u2', 'author_b', '45sfgb3', 'CA',  200),
  ('2025-05-24 10:00:00', 's14', 'u3', 'author_c', '45sfgb3', 'US', 1000),
  ('2025-05-25 10:00:00', 's15', 'u4', 'author_d', '45sfgb3', 'JP', 1000);
