--STEP 1: DW - create star schema tables
.read 01_table_creation.sql

--STEP 2: DW- load data from csv files into tables
.read 02_load_schema.sql
