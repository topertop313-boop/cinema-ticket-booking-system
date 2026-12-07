-- Optional reporting views for CASE 12.
-- Run after 01_create_tables.sql and 02_insert_data.sql.

CREATE OR REPLACE VIEW v_movie_box_office AS
SELECT m.movie_id, m.title,
       COUNT(t.ticket_id) AS tickets_sold,
       COALESCE(SUM(t.price), 0)::NUMERIC(12,2) AS box_office_revenue
FROM movies m
LEFT JOIN sessions s ON s.movie_id = m.movie_id
LEFT JOIN tickets t ON t.session_id = s.session_id
                   AND t.status IN ('valid', 'used')
GROUP BY m.movie_id, m.title;

CREATE OR REPLACE VIEW v_session_occupancy AS
SELECT s.session_id, c.name AS cinema_name, h.hall_name, m.title AS movie_title,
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
GROUP BY s.session_id, c.name, h.hall_name, m.title;

-- Examples:
-- SELECT * FROM v_movie_box_office ORDER BY box_office_revenue DESC;
-- SELECT * FROM v_session_occupancy ORDER BY occupancy_percent DESC;
