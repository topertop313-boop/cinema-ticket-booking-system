-- CASE 12 analytical and practice queries
-- Run after schema and sample data.

-- 1. List all upcoming sessions with movie, cinema, and hall.
SELECT s.session_id, m.title, c.name AS cinema, h.hall_name,
       s.start_time, s.base_price
FROM sessions s
JOIN movies m ON m.movie_id = s.movie_id
JOIN halls h ON h.hall_id = s.hall_id
JOIN cinemas c ON c.cinema_id = h.cinema_id
WHERE s.status = 'scheduled'
ORDER BY s.start_time;

-- 2. Tickets sold and revenue by movie (box office).
SELECT m.movie_id, m.title,
       COUNT(t.ticket_id) AS tickets_sold,
       COALESCE(SUM(t.price), 0) AS box_office_revenue
FROM movies m
LEFT JOIN sessions s ON s.movie_id = m.movie_id
LEFT JOIN tickets t ON t.session_id = s.session_id
                  AND t.status IN ('valid', 'used')
GROUP BY m.movie_id, m.title
ORDER BY box_office_revenue DESC;

-- 3. Hall occupancy percentage per session.
SELECT s.session_id, c.name AS cinema, h.hall_name, m.title,
       COUNT(se.seat_id) FILTER (WHERE se.is_active) AS total_active_seats,
       COUNT(t.ticket_id) FILTER (WHERE t.status IN ('valid', 'used')) AS sold_seats,
       ROUND(
         100.0 * COUNT(t.ticket_id) FILTER (WHERE t.status IN ('valid', 'used'))
         / NULLIF(COUNT(se.seat_id) FILTER (WHERE se.is_active), 0), 2
       ) AS occupancy_percent
FROM sessions s
JOIN halls h ON h.hall_id = s.hall_id
JOIN cinemas c ON c.cinema_id = h.cinema_id
JOIN movies m ON m.movie_id = s.movie_id
JOIN seats se ON se.hall_id = h.hall_id
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.seat_id = se.seat_id
                   AND t.status IN ('valid', 'used')
GROUP BY s.session_id, c.name, h.hall_name, m.title
ORDER BY occupancy_percent DESC;

-- 4. Most popular session start hours.
SELECT EXTRACT(HOUR FROM s.start_time)::INTEGER AS session_hour,
       COUNT(t.ticket_id) AS tickets_sold
FROM sessions s
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.status IN ('valid', 'used')
GROUP BY session_hour
ORDER BY tickets_sold DESC, session_hour;

-- 5. Revenue by cinema.
SELECT c.cinema_id, c.name,
       COALESCE(SUM(t.price), 0) AS revenue
FROM cinemas c
LEFT JOIN halls h ON h.cinema_id = c.cinema_id
LEFT JOIN sessions s ON s.hall_id = h.hall_id
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.status IN ('valid', 'used')
GROUP BY c.cinema_id, c.name
ORDER BY revenue DESC;

-- 6. Movie genres.
SELECT m.title, STRING_AGG(g.name, ', ' ORDER BY g.name) AS genres
FROM movies m
LEFT JOIN movie_genres mg ON mg.movie_id = m.movie_id
LEFT JOIN genres g ON g.genre_id = mg.genre_id
GROUP BY m.movie_id, m.title
ORDER BY m.title;

-- 7. Customer booking history.
SELECT cu.customer_id, cu.first_name, cu.last_name,
       b.booking_id, b.booking_time, b.status, m.title, s.start_time
FROM customers cu
JOIN bookings b ON b.customer_id = cu.customer_id
JOIN sessions s ON s.session_id = b.session_id
JOIN movies m ON m.movie_id = s.movie_id
ORDER BY cu.customer_id, b.booking_time DESC;

-- 8. Window function: rank movies by box-office revenue.
WITH movie_revenue AS (
    SELECT m.movie_id, m.title, COALESCE(SUM(t.price), 0) AS revenue
    FROM movies m
    LEFT JOIN sessions s ON s.movie_id = m.movie_id
    LEFT JOIN tickets t ON t.session_id = s.session_id
                       AND t.status IN ('valid', 'used')
    GROUP BY m.movie_id, m.title
)
SELECT movie_id, title, revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank,
       SUM(revenue) OVER () AS total_revenue
FROM movie_revenue
ORDER BY revenue_rank, title;

-- 9. Payment summary by method.
SELECT payment_method, payment_status,
       COUNT(*) AS payment_count, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method, payment_status
ORDER BY total_amount DESC;

-- 10. Sessions with more than one ticket sold.
SELECT s.session_id, m.title, s.start_time, COUNT(t.ticket_id) AS tickets_sold
FROM sessions s
JOIN movies m ON m.movie_id = s.movie_id
JOIN tickets t ON t.session_id = s.session_id
WHERE t.status IN ('valid', 'used')
GROUP BY s.session_id, m.title, s.start_time
HAVING COUNT(t.ticket_id) > 1
ORDER BY tickets_sold DESC;
