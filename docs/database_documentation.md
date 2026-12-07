# Database Documentation — CASE 12

This document describes the entities required by the Cinema Ticket Booking System. Exact column names, data types, keys, constraints, and implemented relationships must be documented from the actual SQL schema.

| Table | Purpose |
|---|---|
| cinemas | Cinema locations |
| halls | Halls belonging to cinemas |
| seats | Individual seats in halls |
| movies | Movie catalogue |
| genres | Available movie genres |
| movie_genres | Movie-to-genre relationship |
| sessions | Scheduled screenings |
| customers | Customer information |
| bookings | Customer reservations |
| tickets | Issued admission records |
| ticket_types | Ticket categories |
| payments | Payment records |
| discounts | Discount definitions |
| employees | Cinema employees |

## Main processes
1. Cinemas contain halls.
2. Halls contain seats.
3. Movies can have multiple genres through movie_genres.
4. Sessions schedule movies in halls.
5. Customers make bookings for sessions and seats.
6. Tickets represent admission records.
7. Payments record financial transactions.
8. Discounts and ticket types support pricing rules.

> This is a conceptual overview based on the CASE 12 specification. The final physical schema must be checked against the completed PostgreSQL DDL.
