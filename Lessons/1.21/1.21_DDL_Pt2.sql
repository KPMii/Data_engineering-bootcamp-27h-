SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS jobs_mart;

DROP DATABASE jobs_mart;

SELECT *
FROM information_schema.schemata;

CREATE DATABASE jobs_mart;

USE jobs_mart;

CREATE SCHEMA staging; 

DROP SCHEMA staging;

SELECT * FROM information_schema.schemata;


SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

DROP TABLE staging.preferred_roles;

-- DML (Data Modify Langunge)

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer');

CREATE TABLE staging.preferred_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES 
    (5, 'Cloud Ops Engineer');

    SELECT * FROM staging.preferred_roles;

ALTER TABLE staging.preferred_roles
DROP COLUMN preferred_role;

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

ALTER TABLE staging.preferred_roles
DROP COLUMN salary_year_avg;

UPDATE staging.preferred_roles
SET preferred_role = true
WHERE role_id = 1 OR role_id = 2 OR role_id = 5;

UPDATE staging.preferred_roles
SET preferred_role = NULL
WHERE role_id = 5;

UPDATE staging.preferred_roles
SET preferred_role = true
WHERE role_id = 3 OR role_id = 4 OR role_id = 5;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 3 OR role_id = 4 OR role_id = 5;

ALTER TABLE staging.preferred_roles
RENAME COLUMN preferred_role TO priority_roles;

ALTER TABLE staging.preferred_roles
ALTER COLUMN priority_roles TYPE INTEGER;

SELECT * FROM staging.preferred_roles;

UPDATE staging.preferred_roles
SET priority_roles = 1
WHERE role_id = 3 OR role_id = 4;