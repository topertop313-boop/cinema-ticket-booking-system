# Cinema Ticket Booking System — CASE 12

PostgreSQL database project for a multi-cinema network, prepared for pgAdmin 4.

## What the system covers
- Cinema locations, halls, and seats.
- Movies, genres, and screening sessions.
- Customers, bookings, and ticket sales.
- Ticket types, discounts, and payments.
- Employees and operational reporting.

## Required analytical reports
1. Movie box-office revenue.
2. Hall occupancy percentage.
3. Most popular screening start times.

## Database
The project implements the 14 required tables: `cinemas`, `halls`, `seats`, `movies`, `genres`, `movie_genres`, `sessions`, `customers`, `bookings`, `tickets`, `ticket_types`, `payments`, `discounts`, and `employees`.

## Repository structure
```
database/
  01_create_tables.sql
  02_insert_data.sql
  03_views.sql
queries/
  01_basic_queries.sql
  02_filtering.sql
  03_aggregation.sql
  04_joins.sql
  05_case_update_delete.sql
  06_business_analysis.sql
docs/
  database_documentation.md
  erd.dot
  pgadmin_setup.md
  project_brief.md
presentation/
  index.html
run_all.sql
README.md
```

## Run in pgAdmin 4
1. Create an empty database named `cinema_ticket_booking`.
2. Open **Tools → Query Tool**.
3. Execute `database/01_create_tables.sql`.
4. Execute `database/02_insert_data.sql`.
5. Execute `database/03_views.sql`.
6. Run the SQL files in `queries/` as needed.

Execute the scripts separately and in this order. `run_all.sql` is an execution note, not a batch runner for pgAdmin Query Tool.

## Presentation
Open the [interactive project presentation](presentation/index.html) in the repository. A PowerPoint version is also available as a separate presentation file.

## Technology
- PostgreSQL
- pgAdmin 4
- SQL

## Note
This is a new reference implementation based on the CASE 12 specification, with illustrative sample records. The SQL has not been executed against your local PostgreSQL instance yet; run the scripts in pgAdmin and verify the results there.
