# Cinema Ticket Booking System — CASE 12

**Database coursework project built with PostgreSQL and pgAdmin 4.**

The system models a multi-cinema network and supports movie scheduling, seat selection, reservations, ticket sales, discounts, and payment tracking.

## Business functions
- Create and manage cinema screening schedules.
- Select seats and create customer bookings.
- Issue tickets for specific sessions and seats.
- Store ticket categories and price multipliers.
- Apply discount records to bookings.
- Record customer payments.

## Analytical reports
1. Movie box-office revenue.
2. Hall occupancy percentage.
3. Most popular screening start times.
4. Revenue by cinema and customer booking history.

## Database schema
The project contains the 14 required tables:

`cinemas`, `halls`, `seats`, `movies`, `genres`, `movie_genres`, `sessions`, `customers`, `bookings`, `tickets`, `ticket_types`, `payments`, `discounts`, `employees`.

## Repository structure
```
├── database/
│   ├── 01_create_tables.sql
│   └── 02_insert_data.sql
├── queries/
│   └── 01_business_and_analytical_queries.sql
├── docs/
├── presentation/
├── results/
├── run_all.sql
└── README.md
```

## Setup in pgAdmin 4
1. Create a PostgreSQL database named `cinema_ticket_booking`.
2. Open **Tools → Query Tool** for that database.
3. Open and execute `database/01_create_tables.sql`.
4. Execute `database/02_insert_data.sql`.
5. Execute `queries/01_business_and_analytical_queries.sql` to view the sample reports.

Run each file separately in the order above. The `run_all.sql` file is an execution guide; pgAdmin Query Tool does not run psql meta-commands such as `\\i`.

## Technology
- PostgreSQL 18
- pgAdmin 4
- SQL

## Notes
The repository includes a clean reference implementation and sample dataset based on the CASE 12 brief. It is a new prepared implementation, not an export of a previously existing local database. Query outputs and screenshots should be added after running the scripts in pgAdmin 4.
