-- Aggregate functions, GROUP BY, and HAVING

-- 1. Number of halls in each cinema.
SELECT c.cinema_id, c.name, COUNT(h.hall_id) AS halls_count
FROM cinemas c
LEFT JOIN halls h ON h.cinema_id = c.cinema_id
GROUP BY c.cinema_id, c.name
ORDER BY halls_count DESC;

-- 2. Average ticket price by ticket type.
SELECT tt.type_name, COUNT(t.ticket_id) AS tickets_count,
       ROUND(AVG(t.price), 2) AS average_ticket_price
FROM ticket_types tt
LEFT JOIN tickets t ON t.ticket_type_id = tt.ticket_type_id
GROUP BY tt.ticket_type_id, tt.type_name
ORDER BY average_ticket_price DESC NULLS LAST;

-- 3. Customers with more than one booking.
SELECT cu.customer_id, cu.first_name, cu.last_name,
       COUNT(b.booking_id) AS bookings_count
FROM customers cu
JOIN bookings b ON b.customer_id = cu.customer_id
GROUP BY cu.customer_id, cu.first_name, cu.last_name
HAVING COUNT(b.booking_id) > 1
ORDER BY bookings_count DESC;

-- 4. Total paid amount by payment method.
SELECT payment_method, SUM(amount) AS paid_total
FROM payments
WHERE payment_status = 'paid'
GROUP BY payment_method
ORDER BY paid_total DESC;
