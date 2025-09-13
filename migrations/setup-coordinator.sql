DROP SCHEMA IF EXISTS aa CASCADE;
DROP SCHEMA IF EXISTS bb CASCADE;

CREATE SCHEMA aa;
CREATE SCHEMA bb;

-- Setup FDW for aa database
CREATE EXTENSION IF NOT EXISTS postgres_fdw;

DROP SERVER IF EXISTS aa_server CASCADE;
CREATE SERVER aa_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'localhost', port '5432', dbname 'aa');

DROP USER MAPPING IF EXISTS FOR CURRENT_USER SERVER aa_server;
CREATE USER MAPPING FOR CURRENT_USER
SERVER aa_server
OPTIONS (user 'postgres', password 'postgres');

IMPORT FOREIGN SCHEMA public
FROM SERVER aa_server
INTO aa;

-- Setup FDW for bb database
DROP SERVER IF EXISTS bb_server CASCADE;
CREATE SERVER bb_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'localhost', port '5432', dbname 'bb');

DROP USER MAPPING IF EXISTS FOR CURRENT_USER SERVER bb_server;
CREATE USER MAPPING FOR CURRENT_USER
SERVER bb_server
OPTIONS (user 'postgres', password 'postgres');

IMPORT FOREIGN SCHEMA public
FROM SERVER bb_server
INTO bb;