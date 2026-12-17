-- ============================================================
-- Project: HarvestGuard
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Phase: IV - Tables, Data Loading and Validation
-- Script: 04_views.sql
-- Purpose: Create and test the three required project views.
--
-- Run after 01_create_tables.sql, 02_constraints.sql,
-- and 03_indexes.sql in a NEW/empty schema.
-- ============================================================

-- 1. Reporting view: farmer and plot details
CREATE OR REPLACE VIEW VW_FARMER_PLOT_REPORT AS
SELECT
    F.FARMER_ID,
    F.FARMER_NO,
    F.GENDER,
    F.AGE,
    P.PLOT_ID,
    P.PLOT_NO,
    P.AREA_SQM,
    P.INTERVIEW_DATE
FROM FARMER F
JOIN PLOT P
    ON F.FARMER_ID = P.FARMER_ID;

-- Test the reporting view
SELECT *
FROM VW_FARMER_PLOT_REPORT
FETCH FIRST 10 ROWS ONLY;


-- 2. Summary view: number of plots and total area per farmer
CREATE OR REPLACE VIEW VW_FARMER_PLOT_SUMMARY AS
SELECT
    FARMER_ID,
    COUNT(PLOT_ID) AS TOTAL_PLOTS,
    SUM(AREA_SQM) AS TOTAL_AREA_SQM
FROM PLOT
GROUP BY FARMER_ID;

-- Test the summary view
SELECT *
FROM VW_FARMER_PLOT_SUMMARY
FETCH FIRST 10 ROWS ONLY;


-- 3. Protected view: crop details are read-only through this view
CREATE OR REPLACE VIEW VW_CROP_READ_ONLY AS
SELECT
    CROP_ID,
    CROP_NAME,
    CATEGORY_ID
FROM CROP
WITH READ ONLY;

-- Test the protected view
SELECT *
FROM VW_CROP_READ_ONLY
FETCH FIRST 10 ROWS ONLY;

-- Optional demonstration (uncomment only when demonstrating):
-- This update should be rejected by Oracle with ORA-42399
-- because the view is WITH READ ONLY.
-- UPDATE VW_CROP_READ_ONLY
-- SET CROP_NAME = 'Test Crop'
-- WHERE CROP_ID = -1;
