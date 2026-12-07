-- Basic SELECT queries

-- 1. Show all cinemas.
SELECT * FROM cinemas ORDER BY city, name;

-- 2. Show all movies ordered by title.
SELECT movie_id, title, duration_minutes, age_rating, release_date
FROM movies
ORDER BY title;

-- 3. Show customers.
SELECT customer_id, first_name, last_name, email, phone
FROM customers
ORDER BY last_name, first_name;

-- 4. Show all active seats in each hall.
SELECT hall_id, seat_id, row_number, seat_number, seat_type
FROM seats
WHERE is_active = TRUE
ORDER BY hall_id, row_number, seat_number;
