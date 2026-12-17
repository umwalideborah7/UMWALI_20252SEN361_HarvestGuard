
/*
Student Name: Umwali Deborah
Project Name: HarvestGuard
Database: Oracle 21c
Purpose: PDB creation and configuration record
*/

-- HarvestGuard PDB
-- PDB Name: MON_20252SEN361_DEBORAH_HG_DB

-- Verify that the PDB exists
SHOW PDBS;

-- Verify PDB status
SELECT NAME, OPEN_MODE
FROM V$PDBS
WHERE NAME = 'MON_20252SEN361_DEBORAH_HG_DB';

-- Save PDB open state
ALTER PLUGGABLE DATABASE
MON_20252SEN361_DEBORAH_HG_DB SAVE STATE;
