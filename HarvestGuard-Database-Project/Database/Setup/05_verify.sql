
/*
Student Name: Umwali Deborah
Project Name: HarvestGuard
Database: Oracle 21c
Purpose: Final database verification
*/

-- 1. Check PDB status
SHOW PDBS;

-- 2. Check current container
SHOW CON_NAME;

-- 3. Check administrator account
SELECT USERNAME,
       ACCOUNT_STATUS,
       DEFAULT_TABLESPACE,
       TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'HG_DEBORAH_ADMIN';

-- 4. Check administrator privileges
SELECT GRANTED_ROLE
FROM DBA_ROLE_PRIVS
WHERE GRANTEE = 'HG_DEBORAH_ADMIN';

-- 5. Check tablespaces
SELECT TABLESPACE_NAME,
       CONTENTS,
       STATUS
FROM DBA_TABLESPACES
WHERE TABLESPACE_NAME IN
('HG_DATA', 'HG_INDEX', 'HG_TEMP');

-- 6. Check permanent tablespace files
SELECT TABLESPACE_NAME,
       ROUND(BYTES/1024/1024) AS SIZE_MB,
       AUTOEXTENSIBLE,
       ROUND(MAXBYTES/1024/1024) AS MAX_SIZE_MB
FROM DBA_DATA_FILES
WHERE TABLESPACE_NAME IN ('HG_DATA', 'HG_INDEX');

-- 7. Check temporary tablespace files
SELECT TABLESPACE_NAME,
       ROUND(BYTES/1024/1024) AS SIZE_MB,
       AUTOEXTENSIBLE,
       ROUND(MAXBYTES/1024/1024) AS MAX_SIZE_MB
FROM DBA_TEMP_FILES
WHERE TABLESPACE_NAME = 'HG_TEMP';

-- 8. Check archive logging
SELECT LOG_MODE
FROM V$DATABASE;

-- 9. Check saved PDB state
SELECT CON_NAME, STATE
FROM DBA_PDB_SAVED_STATES
WHERE CON_NAME = 'MON_20252SEN361_DEBORAH_HG_DB';
