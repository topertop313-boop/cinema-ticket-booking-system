-- CASE expressions and safe data modification examples.
-- UPDATE and DELETE statements are commented out to avoid changing the sample dataset.

-- 1. Label movies by duration.
SELECT title, duration_minutes,
       CASE
         WHEN duration_minutes >= 120 THEN 'Long'
         WHEN duration_minutes >= 90 THEN 'Medium'
         ELSE 'Short'
       END AS duration_category
FROM movies;

-- 2. Label booking status.
SELECT booking_id, status,
       CASE status
         WHEN 'confirmed' THEN 'Confirmed booking'
         WHEN 'pending' THEN 'Waiting for payment'
         WHEN 'cancelled' THEN 'Cancelled booking'
         ELSE 'Other status'
       END AS status_description
FROM bookings;

-- Example UPDATE (uncomment only when intentionally changing data):
-- UPDATE customers SET phone = '+7-700-000-0000' WHERE customer_id = 1;

-- Example DELETE (uncomment only when intentionally deleting data):
-- DELETE FROM bookings WHERE booking_id = -1;
