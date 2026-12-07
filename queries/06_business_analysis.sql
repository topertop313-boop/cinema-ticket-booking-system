-- Required CASE 12 business and analytical reports

-- 1. Box-office revenue by movie.
SELECT * FROM v_movie_box_office
ORDER BY box_office_revenue DESC;

-- 2. Hall occupancy percentage by session.
SELECT * FROM v_session_occupancy
ORDER BY occupancy_percent DESC, session_id;

-- 3. Most popular session start times.
SELECT TO_CHAR(s.start_time, 'HH24:00') AS start_hour,
       COUNT(t.ticket_id) AS tickets_sold
FROM sessions s
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.status IN ('valid', 'used')
GROUP BY EXTRACT(HOUR FROM s.start_time), TO_CHAR(s.start_time, 'HH24:00')
ORDER BY tickets_sold DESC, start_hour;

-- 4. Rank movies by revenue using a window function.
WITH revenue AS (
    SELECT m.movie_id, m.title, COALESCE(SUM(t.price), 0) AS total_revenue
    FROM movies m
    LEFT JOIN sessions s ON s.movie_id = m.movie_id
    LEFT JOIN tickets t ON t.session_id = s.session_id
                       AND t.status IN ('valid', 'used')
    GROUP BY m.movie_id, m.title
)
SELECT movie_id, title, total_revenue,
       DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
       ROUND(100.0 * total_revenue / NULLIF(SUM(total_revenue) OVER (), 0), 2) AS revenue_share_percent
FROM revenue
ORDER BY revenue_rank, title;

-- 5. Revenue by cinema.
SELECT c.name AS cinema_name, COALESCE(SUM(t.price), 0) AS revenue
FROM cinemas c
LEFT JOIN halls h ON h.cinema_id = c.cinema_id
LEFT JOIN sessions s ON s.hall_id = h.hall_id
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.status IN ('valid', 'used')
GROUP BY c.cinema_id, c.name
ORDER BY revenue DESC;
