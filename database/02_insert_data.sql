-- CASE 12 sample dataset
-- Run after 01_create_tables.sql.

INSERT INTO cinemas (name, address, city, phone, email) VALUES
('CineMax Dostyk', 'Dostyk Avenue ೆಯಲ್ಲಿ 100', 'Almaty', '+7-727-111-1111', 'dostyk@cinemax.example'),
('CineMax Mega', 'Rozybakiev Street 247A', 'Almaty', '+7-727-222-2222', 'mega@cinemax.example'),
('Cinema Astana', 'Kabanbay Batyr Avenue 21', 'Astana', '+7-717-333-3333', 'astana@cinema.example');

INSERT INTO halls (cinema_id, hall_name, capacity) VALUES
(1, 'Hall 1', 8), (1, 'Hall 2', 8), (2, 'Hall 1', 8), (3, 'Hall 1', 8);

INSERT INTO seats (hall_id, row_number, seat_number, seat_type) 
SELECT h.hall_id, r.row_no, s.seat_no,
       CASE WHEN r.row_no = 1 AND s.seat_no IN (1,2) THEN 'vip' ELSE 'standard' END
FROM halls h
CROSS JOIN generate_series(1,4) AS r(row_no)
CROSS JOIN generate_series(1,2) AS s(seat_no);

INSERT INTO movies (title, original_title, duration_minutes, age_rating, release_date, language, description) VALUES
('The Last Galaxy', 'The Last Galaxy', 125, '12+', '2025-03-14', 'English', 'Science-fiction adventure.'),
('City of Dreams', 'City of Dreams', 110, '16+', '2024-11-02', 'Kazakh', 'Drama about life in a large city.'),
('The Hidden Island', 'The Hidden Island', 98, '6+', '2025-06-20', 'Russian', 'Family adventure.');

INSERT INTO genres (name) VALUES
('Science Fiction'), ('Adventure'), ('Drama'), ('Family');

INSERT INTO movie_genres (movie_id, genre_id) VALUES
(1,1), (1,2), (2,3), (3,2), (3,4);

INSERT INTO employees (cinema_id, first_name, last_name, position, email, hire_date) VALUES
(1, 'Aruzhan', 'Sadykova', 'Manager', 'aruzhan.sadykova@example.com', '2023-05-10'),
(1, 'Dias', 'Nurgali', 'Cashier', 'dias.nurgali@example.com', '2024-01-15'),
(2, 'Madina', 'Omarova', 'Administrator', 'madina.omarova@example.com', '2022-09-01'),
(3, 'Alikhan', 'Serik', 'Cashier', 'alikhan.serik@example.com', '2024-03-12');

INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Ayan', 'Bekov', 'ayan.bekov@example.com', '+7-700-000-0001'),
('Dana', 'Kim', 'dana.kim@example.com', '+7-700-000-0002'),
('Miras', 'Aliyev', 'miras.aliyev@example.com', '+7-700-000-0003'),
('Amina', 'Sultan', 'amina.sultan@example.com', '+7-700-000-0004'),
('Timur', 'Lee', 'timur.lee@example.com', '+7-700-000-0005');

INSERT INTO discounts (name, discount_percent, valid_from, valid_to) VALUES
('Student discount', 15, '2025-01-01', '2030-12-31'),
('Weekend promotion', 10, '2025-01-01', '2030-12-31');

INSERT INTO ticket_types (type_name, description, price_multiplier) VALUES
('Adult', 'Standard adult ticket', 1.00),
('Child', 'Child ticket', 0.70),
('VIP', 'VIP seat ticket', 1.50),
('Student', 'Student ticket', 0.85);

INSERT INTO sessions (movie_id, hall_id, employee_id, start_time, end_time, base_price, status) VALUES
(1, 1, 1, '2026-12-10 12:00', '2026-12-10 14:05', 2500, 'scheduled'),
(1, 1, 2, '2026-12-10 16:00', '2026-12-10 18:05', 2800, 'scheduled'),
(2, 2, 1, '2026-12-10 14:00', '2026-12-10 15:50', 2200, 'scheduled'),
(3, 3, 3, '2026-12-10 12:00', '2026-12-10 13:38', 2000, 'scheduled'),
(1, 4, 4, '2026-12-11 19:00', '2026-12-11 21:05', 2600, 'scheduled');

INSERT INTO bookings (customer_id, session_id, discount_id, status, expires_at) VALUES
(1, 1, 1, 'confirmed', '2026-12-10 11:30'),
(2, 1, NULL, 'confirmed', '2026-12-10 11:30'),
(3, 2, 2, 'confirmed', '2026-12-10 15:30'),
(4, 3, 1, 'confirmed', '2026-12-10 13:30'),
(5, 4, NULL, 'confirmed', '2026-12-10 11:30');

INSERT INTO tickets (booking_id, session_id, hall_id, seat_id, ticket_type_id, price, status) VALUES
(1, 1, 1, 1, 4, 2125, 'valid'),
(1, 1, 1, 2, 3, 3750, 'valid'),
(2, 1, 1, 3, 1, 2500, 'valid'),
(3, 2, 1, 4, 1, 2520, 'valid'),
(3, 2, 1, 5, 2, 1764, 'valid'),
(4, 3, 2, 9, 4, 1870, 'valid'),
(4, 3, 2, 10, 1, 2200, 'valid'),
(5, 4, 3, 17, 2, 1400, 'valid'),
(5, 4, 3, 18, 1, 2000, 'valid');

INSERT INTO payments (booking_id, customer_id, amount, payment_method, payment_status, transaction_reference, paid_at) VALUES
(1, 1, 5875, 'card', 'paid', 'TXN-CIN-0001', '2026-12-10 10:15'),
(2, 2, 2500, 'cash', 'paid', 'TXN-CIN-0002', '2026-12-10 10:20'),
(3, 3, 4284, 'online', 'paid', 'TXN-CIN-0003', '2026-12-10 15:00'),
(4, 4, 4070, 'card', 'paid', 'TXN-CIN-0004', '2026-12-10 13:10'),
(5, 5, 3400, 'online', 'paid', 'TXN-CIN-0005', '2026-12-10 11:00');
