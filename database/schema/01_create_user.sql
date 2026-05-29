-- ============================================================
-- Create Database User for University Management System
-- Run this first before any other SQL files
-- ============================================================

-- Create the database user
CREATE USER uni_admin IDENTIFIED BY "uni_admin123"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON USERS;

-- Grant necessary privileges
GRANT CONNECT, RESOURCE TO uni_admin;
GRANT CREATE VIEW TO uni_admin;
GRANT CREATE PROCEDURE TO uni_admin;
GRANT CREATE TRIGGER TO uni_admin;
GRANT CREATE SEQUENCE TO uni_admin;
GRANT CREATE TYPE TO uni_admin;

-- Connect as the new user
-- CONNECT uni_admin/uni_admin123

-- Set server output for debugging
SET SERVEROUTPUT ON
