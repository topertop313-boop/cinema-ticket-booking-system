-- CASE 12: Cinema Ticket Booking System
-- PostgreSQL 18 compatible
-- Run this file first in pgAdmin Query Tool.

CREATE TABLE cinemas (
    cinema_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address VARCHAR(250) NOT NULL,
    city VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(150) UNIQUE
);

CREATE TABLE halls (
    hall_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cinema_id BIGINT NOT NULL REFERENCES cinemas(cinema_id) ON DELETE CASCADE,
    hall_name VARCHAR(80) NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    UNIQUE (cinema_id, hall_name),
    UNIQUE (hall_id, cinema_id)
);

CREATE TABLE seats (
    seat_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hall_id BIGINT NOT NULL REFERENCES halls(hall_id) ON DELETE CASCADE,
    row_number INTEGER NOT NULL CHECK (row_number > 0),
    seat_number INTEGER NOT NULL CHECK (seat_number > 0),
    seat_type VARCHAR(30) NOT NULL DEFAULT 'standard'
        CHECK (seat_type IN ('standard', 'vip', 'accessible', 'love')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (hall_id, row_number, seat_number),
    UNIQUE (hall_id, seat_id)
);

CREATE TABLE movies (
    movie_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    original_title VARCHAR(200),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    age_rating VARCHAR(10),
    release_date DATE,
    language VARCHAR(60),
    description TEXT
);

CREATE TABLE genres (
    genre_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE movie_genres (
    movie_id BIGINT NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
    genre_id BIGINT NOT NULL REFERENCES genres(genre_id) ON DELETE CASCADE,
    PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE employees (
    employee_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cinema_id BIGINT NOT NULL REFERENCES cinemas(cinema_id),
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    position VARCHAR(80) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE sessions (
    session_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    movie_id BIGINT NOT NULL REFERENCES movies(movie_id),
    hall_id BIGINT NOT NULL REFERENCES halls(hall_id),
    employee_id BIGINT REFERENCES employees(employee_id) ON DELETE SET NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    base_price NUMERIC(10,2) NOT NULL CHECK (base_price >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'scheduled'
        CHECK (status IN ('scheduled', 'cancelled', 'completed')),
    CHECK (end_time > start_time),
    UNIQUE (session_id, hall_id)
);

CREATE TABLE customers (
    customer_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE discounts (
    discount_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    discount_percent NUMERIC(5,2) NOT NULL
        CHECK (discount_percent > 0 AND discount_percent <= 100),
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CHECK (valid_to >= valid_from)
);

CREATE TABLE ticket_types (
    ticket_type_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    price_multiplier NUMERIC(5,2) NOT NULL DEFAULT 1.00
        CHECK (price_multiplier > 0)
);

CREATE TABLE bookings (
    booking_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    session_id BIGINT NOT NULL REFERENCES sessions(session_id),
    discount_id BIGINT REFERENCES discounts(discount_id) ON DELETE SET NULL,
    booking_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'confirmed', 'cancelled', 'expired')),
    expires_at TIMESTAMP,
    UNIQUE (booking_id, session_id)
);

CREATE TABLE tickets (
    ticket_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id BIGINT REFERENCES bookings(booking_id) ON DELETE SET NULL,
    session_id BIGINT NOT NULL,
    hall_id BIGINT NOT NULL,
    seat_id BIGINT NOT NULL,
    ticket_type_id BIGINT NOT NULL REFERENCES ticket_types(ticket_type_id),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    sold_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'valid'
        CHECK (status IN ('valid', 'used', 'refunded', 'cancelled')),
    FOREIGN KEY (session_id, hall_id) REFERENCES sessions(session_id, hall_id),
    FOREIGN KEY (hall_id, seat_id) REFERENCES seats(hall_id, seat_id),
    UNIQUE (session_id, seat_id)
);

CREATE TABLE payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id BIGINT REFERENCES bookings(booking_id) ON DELETE SET NULL,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_method VARCHAR(30) NOT NULL
        CHECK (payment_method IN ('cash', 'card', 'online', 'gift_card')),
    payment_status VARCHAR(20) NOT NULL DEFAULT 'paid'
        CHECK (payment_status IN ('pending', 'paid', 'failed', 'refunded')),
    transaction_reference VARCHAR(120) UNIQUE,
    paid_at TIMESTAMP
);

CREATE INDEX idx_halls_cinema ON halls(cinema_id);
CREATE INDEX idx_seats_hall ON seats(hall_id);
CREATE INDEX idx_sessions_movie ON sessions(movie_id);
CREATE INDEX idx_sessions_hall_start ON sessions(hall_id, start_time);
CREATE INDEX idx_bookings_customer ON bookings(customer_id);
CREATE INDEX idx_bookings_session ON bookings(session_id);
CREATE INDEX idx_tickets_session ON tickets(session_id);
CREATE INDEX idx_payments_customer ON payments(customer_id);
