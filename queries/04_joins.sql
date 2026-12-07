-- JOIN queries

-- 1. Sessions with movie, hall, and cinema details.
SELECT s.session_id, m.title, c.name AS cinema_name,
       h.hall_name, s.start_time, s.end_time
FROM sessions s
INNER JOIN movies m ON m.movie_id = s.movie_id
INNER JOIN halls h ON h.hall_id = s.hall_id
INNER JOIN cinemas c ON c.cinema_id = h.cinema_id
ORDER BY s.start_time;

-- 2. Movies and their genres.
SELECT m.title, g.name AS genre
FROM movies m
LEFT JOIN movie_genres mg ON mg.movie_id = m.movie_id
LEFT JOIN genres g ON g.genre_id = mg.genre_id
ORDER BY m.title, g.name;

-- 3. Bookings with customer and session information.
SELECT b.booking_id, cu.first_name, cu.last_name,
       m.title, s.start_time, b.status
FROM bookings b
JOIN customers cu ON cu.customer_id = b.customer_id
JOIN sessions s ON s.session_id = b.session_id
JOIN movies m ON m.movie_id = s.movie_id
ORDER BY b.booking_time DESC;

-- 4. Tickets with their type and seat.
SELECT t.ticket_id, m.title, h.hall_name,
       se.row_number, se.seat_number, tt.type_name, t.price
FROM tickets t
JOIN sessions s ON s.session_id = t.session_id
JOIN movies m ON m.movie_id = s.movie_id
JOIN halls h ON h.hall_id = t.hall_id
JOIN seats se ON se.seat_id = t.seat_id AND se.hall_id = t.hall_id
JOIN ticket_types tt ON tt.ticket_type_id = t.ticket_type_id
ORDER BY t.ticket_id;
