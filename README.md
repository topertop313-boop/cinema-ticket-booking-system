# Cinema Ticket Booking System (CASE 12)

A PostgreSQL database project for a multi-cinema network. The system covers cinemas, halls, seats, movies, genres, screening sessions, customers, bookings, tickets, ticket types, payments, discounts, and employees.

## Business functions
- Create and manage screening schedules.
- Select seats and reserve them.
- Sell tickets and record payments.
- Apply discounts.

## Analytical reports
- Movie box-office revenue.
- Hall occupancy percentage.
- Most popular screening times.

## Required tables
`cinemas`, `halls`, `seats`, `movies`, `genres`, `movie_genres`, `sessions`, `customers`, `bookings`, `tickets`, `ticket_types`, `payments`, `discounts`, `employees`.

## Project structure
```
cinema-ticket-booking-system/
├── README.md
├── run_all.sql
├── docs/
├── database/
├── queries/
├── results/
└── presentation/
```

## Technology
- PostgreSQL
- pgAdmin 4
- SQL

## Status
This repository currently contains the project overview and documentation scaffold. The actual schema, inserts, queries, ER diagram, and query outputs must be added from the completed CASE 12 database. They have not yet been exported, so this README does not claim that those SQL files are already present.
