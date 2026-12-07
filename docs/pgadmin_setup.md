# Running the project in pgAdmin 4

## Create the database
Create a database named `cinema_ticket_booking` in pgAdmin 4.

## Execute scripts in order
1. Open the database and choose **Tools → Query Tool**.
2. Open `database/01_create_tables.sql` and execute it.
3. Open `database/02_insert_data.sql` and execute it.
4. Open `queries/01_business_and_analytical_queries.sql` and execute individual queries to inspect the reports.

## Important
- Run the table-creation script only once on a new/empty database.
- The sample-data script is intended to be run once after creating the tables.
- The sample records are illustrative coursework data.
- If you need a clean restart, create a fresh empty database and repeat the steps.
