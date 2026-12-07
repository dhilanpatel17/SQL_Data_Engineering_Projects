--duckdb dw_marts.duckdb -c ".read build_marts.sql"

--STEP 1: DW - create star schema tables
.read 01_table_creation.sql

--STEP 2: DW - load data from csv files into tables
.read 02_load_schema.sql

-- STEP 3: Mart - create flat mart
.read 03_create_flat_mart.sql

-- STEP 4: Mart - create skills demand mart
.read 04_create_skills_mart.sql

-- STEP 5: Mart - create priority mart
.read 05_create_priority_mart.sql

-- STEP 6: Mart - update priority mart
.read 06_update_priority_mart.sql

-- STEP 7: Mart - create company mart

.read 07_create_company_mart.sql