-- CASE 12: execution guide for pgAdmin 4
-- Execute these files separately in the Query Tool, in this order:
-- 1. database/01_create_tables.sql
-- 2. database/02_insert_data.sql
-- 3. database/03_views.sql
-- 4. queries/01_basic_queries.sql through queries/06_business_analysis.sql
--
-- This file is a guide, not a psql \\i script, because pgAdmin Query Tool
-- does not execute psql meta-commands.
SELECT 'Run schema, sample data, reporting views, then query files in order.' AS instruction;
