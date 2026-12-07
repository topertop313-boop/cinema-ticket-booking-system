-- CASE 12: execution guide for pgAdmin 4
-- Execute these files separately in the Query Tool, in this order:
-- 1. database/01_create_tables.sql
-- 2. database/02_insert_data.sql
-- 3. queries/01_business_and_analytical_queries.sql
--
-- This file is a guide, not a psql \\i script, because pgAdmin Query Tool
-- does not execute psql meta-commands.
SELECT 'Run 01_create_tables.sql, then 02_insert_data.sql, then the query file.' AS instruction;
