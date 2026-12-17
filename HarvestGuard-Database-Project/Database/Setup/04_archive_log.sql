
/*
Student Name: Umwali Deborah
Project Name: HarvestGuard
Database: Oracle 21c
Purpose: Enable and verify Archive Logging

NOTE:
ARCHIVELOG mode is configured at the CDB level,
not separately for one PDB.
This configuration requires SYSDBA privileges
and a database restart.
*/

-- Connect as SYSDBA before running these commands.

-- Verify archive logging mode
SELECT LOG_MODE
FROM V$DATABASE;

-- Display archive logging information
ARCHIVE LOG LIST;

-- Verify archive destination
SELECT DEST_NAME,
       STATUS,
       DESTINATION,
       ERROR
FROM V$ARCHIVE_DEST
WHERE STATUS <> 'INACTIVE';
