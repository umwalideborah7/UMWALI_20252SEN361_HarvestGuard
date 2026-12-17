-- ============================================================
-- Project: HarvestGuard
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Group: [INSERT YOUR GROUP]
-- Phase: IV - Tables, Data Loading and Validation
-- Script: 08_constraint_tests.sql
-- Database: MON_20252SEN361_DEBORAH_HG_DB
--
-- Purpose:
-- Document constraint tests performed against the HarvestGuard
-- tables. Each invalid operation was tested and rejected by Oracle.
--
-- SAFETY:
-- The statements below are examples for evidence/documentation.
-- They are commented out so this file can be opened or run without
-- changing the populated project database.
-- Replace the example values only if you intentionally repeat a
-- test in a controlled test schema.
-- ============================================================

-- TEST 1: CHECK constraint - plot area must be greater than zero.
-- Example test:
-- INSERT INTO PLOT (PLOT_ID, FARMER_ID, PLOT_NO, AREA_SQM)
-- VALUES (-900001, 273, 'TEST_ZERO_AREA', 0);
-- Expected result: ORA-02290 (CK_PLOT_AREA).
-- Actual result recorded: rejected by CK_PLOT_AREA.

-- TEST 2: CHECK constraint - farmer age must be between 1 and 120
-- when an age is supplied.
-- Example test:
-- INSERT INTO FARMER
-- (FARMER_ID, SEGMENT_ID, SEGMENT_FARMER_NO, FARMER_NO,
--  FARMER_TYPE_ID, STRATUM_ID, GENDER, AGE)
-- VALUES (-900002, 1, 'TEST', 'TEST_AGE', 1, 1, 'Male', 150);
-- Expected result: ORA-02290 (CK_FARMER_AGE).
-- Actual result recorded: rejected by CK_FARMER_AGE.

-- TEST 3: UNIQUE constraint - crop name must be unique.
-- Example test:
-- INSERT INTO CROP (CROP_ID, CROP_NAME, CATEGORY_ID)
-- SELECT -900003, CROP_NAME, CATEGORY_ID
-- FROM CROP
-- WHERE ROWNUM = 1;
-- Expected result: ORA-00001 (UQ_CROP_NAME).
-- Actual result recorded: rejected as a duplicate crop name.

-- TEST 4: FOREIGN KEY constraint - crop category must exist.
-- Example test:
-- INSERT INTO CROP (CROP_ID, CROP_NAME, CATEGORY_ID)
-- VALUES (-900004, 'TEST_INVALID_CATEGORY', -999);
-- Expected result: ORA-02291 (foreign key to CROP_CATEGORY).
-- Actual result recorded: rejected because the parent category
-- did not exist.

-- TEST 5: NOT NULL constraint - crop name is required.
-- Example test:
-- INSERT INTO CROP (CROP_ID, CROP_NAME, CATEGORY_ID)
-- VALUES (-900005, NULL, 1);
-- Expected result: ORA-01400 (cannot insert NULL into CROP_NAME).
-- Actual result recorded: rejected because CROP_NAME is mandatory.

-- 6. Query constraint status after testing.
-- Expected: project constraints are ENABLED and VALIDATED.
SELECT CONSTRAINT_TYPE,
       STATUS,
       VALIDATED,
       COUNT(*) AS CONSTRAINT_COUNT
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'CROP', 'CROP_CATEGORY', 'PROVINCE', 'DISTRICT',
    'SEGMENT', 'FARMER_TYPE', 'STRATUM', 'FARMER',
    'FARMER_CROP', 'LOSS_RECORD', 'LOSS_STAGE',
    'PLOT', 'PLOT_CROP', 'STORAGE_FACILITY'
)
GROUP BY CONSTRAINT_TYPE, STATUS, VALIDATED
ORDER BY CONSTRAINT_TYPE, STATUS, VALIDATED;

-- 7. Important test conclusion:
-- Invalid values were rejected by the relevant CHECK, UNIQUE,
-- FOREIGN KEY and NOT NULL constraints. No invalid test records
-- were retained in the production tables.
