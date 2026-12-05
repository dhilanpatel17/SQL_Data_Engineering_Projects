--DDL steps 
USE main;
DROP DATABASE IF EXISTS jobs_mart;
CREATE DATABASE jobs_mart;
USE jobs_mart;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE TABLE IF NOT EXISTS staging.preferred_roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR
    )
