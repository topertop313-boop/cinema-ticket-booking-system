-- Filtering and sorting queries

-- 1. Movies longer than 100 minutes.
SELECT title, duration_minutes
FROM movies
WHERE duration_minutes > 100
ORDER BY duration_minutes DESC;

-- 2. Scheduled sessions on or after a selected date.
SELECT session_id, movie_id, hall_id, start_time, base_price
FROM sessions
WHERE status = 'scheduled'
  AND start_time >= TIMESTAMP '2026-12-10 00:00:00'
ORDER BY start_time;

-- 3. Customers whose email uses the example.com domain.
SELECT customer_id, first_name, last_name, email
FROM customers
WHERE email LIKE '%@example.com'
ORDER BY last_name;

-- 4. Discounts currently marked active.
SELECT name, discount_percent, valid_from, valid_to
FROM discounts
WHERE is_active = TRUE
ORDER BY discount_percent DESC;
