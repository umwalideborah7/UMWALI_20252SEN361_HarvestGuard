-- ============================================================
-- Project: HarvestGuard
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Group: [INSERT YOUR GROUP]
-- Phase: IV - Tables, Data Loading and Validation
-- Script: 05_staging_load.sql
-- Source: Rwa_raw_SeasonA2024_Production.csv
--
-- The source file is TAB-delimited although its extension is .csv.
-- Raw source fields are stored as VARCHAR2(4000) to avoid conversion
-- failures during the initial import.
--
-- NOTE: STG_HG_PRODUCTION already exists and contains 39,330 rows
-- in the current project PDB. Do not run CREATE TABLE again there.
-- Run the DDL below only when rebuilding the project in a fresh schema.
-- ============================================================

CREATE TABLE STG_HG_PRODUCTION (
    "Segment_ID" VARCHAR2(4000),
    "s1q1" VARCHAR2(4000),
    "s1q2" VARCHAR2(4000),
    "s1q3" VARCHAR2(4000),
    "s1q4" VARCHAR2(4000),
    "s1q6" VARCHAR2(4000),
    "s1q7" VARCHAR2(4000),
    "s1q8" VARCHAR2(4000),
    "s1q9" VARCHAR2(4000),
    "s1q14" VARCHAR2(4000),
    "s2q1" VARCHAR2(4000),
    "s2q2" VARCHAR2(4000),
    "s2q3" VARCHAR2(4000),
    "s2q4" VARCHAR2(4000),
    "s2q4_o" VARCHAR2(4000),
    "CropCategory" VARCHAR2(4000),
    "s2q5" VARCHAR2(4000),
    "s2q6" VARCHAR2(4000),
    "s2q7" VARCHAR2(4000),
    "s2q8" VARCHAR2(4000),
    "s2q9" VARCHAR2(4000),
    "s2q10" VARCHAR2(4000),
    "s2q10_o" VARCHAR2(4000),
    "s2q11" VARCHAR2(4000),
    "s2q12" VARCHAR2(4000),
    "s2q13_1" VARCHAR2(4000),
    "s2q13_2" VARCHAR2(4000),
    "s2q14" VARCHAR2(4000),
    "s2q15" VARCHAR2(4000),
    "s2q16_1" VARCHAR2(4000),
    "s2q16_2" VARCHAR2(4000),
    "s2q17" VARCHAR2(4000),
    "s2q18" VARCHAR2(4000),
    "s2q19_1" VARCHAR2(4000),
    "s2q19_2" VARCHAR2(4000),
    "s2q19_3" VARCHAR2(4000),
    "s2q20_1" VARCHAR2(4000),
    "s2q20_2" VARCHAR2(4000),
    "s2q21" VARCHAR2(4000),
    "s2q22" VARCHAR2(4000),
    "s2q23" VARCHAR2(4000),
    "s2q24_a" VARCHAR2(4000),
    "s2q24_b" VARCHAR2(4000),
    "s2q24_c" VARCHAR2(4000),
    "s2q25" VARCHAR2(4000),
    "s2q25_1" VARCHAR2(4000),
    "s2q25_2" VARCHAR2(4000),
    "s2q25_3" VARCHAR2(4000),
    "s2q26" VARCHAR2(4000),
    "s2q27" VARCHAR2(4000),
    "s2q28" VARCHAR2(4000),
    "s2q29" VARCHAR2(4000),
    "s2q30" VARCHAR2(4000),
    "s2q31" VARCHAR2(4000),
    "s2q32" VARCHAR2(4000),
    "s2q33" VARCHAR2(4000),
    "s2q34" VARCHAR2(4000),
    "s2q35" VARCHAR2(4000),
    "s2q36" VARCHAR2(4000),
    "s2q37" VARCHAR2(4000),
    "s2q38" VARCHAR2(4000),
    "s2q39" VARCHAR2(4000),
    "s2q40" VARCHAR2(4000),
    "s2q41" VARCHAR2(4000),
    "s2q42" VARCHAR2(4000),
    "s2q43" VARCHAR2(4000),
    "s2q44" VARCHAR2(4000),
    "s2q45" VARCHAR2(4000),
    "s2q46" VARCHAR2(4000),
    "s2q47" VARCHAR2(4000),
    "s2q48" VARCHAR2(4000),
    "s2q49" VARCHAR2(4000),
    "s2q50" VARCHAR2(4000),
    "s3q1" VARCHAR2(4000),
    "s3q3" VARCHAR2(4000),
    "s3q7" VARCHAR2(4000),
    "s3q9" VARCHAR2(4000),
    "s3q16" VARCHAR2(4000),
    "s3q17" VARCHAR2(4000),
    "s3q18" VARCHAR2(4000),
    "s3q19" VARCHAR2(4000),
    "s4q1" VARCHAR2(4000),
    "s4q2" VARCHAR2(4000),
    "s4q3" VARCHAR2(4000),
    "s4q4" VARCHAR2(4000),
    "s4q6" VARCHAR2(4000),
    "s4q8" VARCHAR2(4000),
    "s4q9" VARCHAR2(4000),
    "s4q10_1" VARCHAR2(4000),
    "s4q11_1" VARCHAR2(4000),
    "s4q12_1" VARCHAR2(4000),
    "s4q14" VARCHAR2(4000),
    "s4q15" VARCHAR2(4000),
    "s5q12" VARCHAR2(4000),
    "plot_weight" VARCHAR2(4000)
)
TABLESPACE HG_DATA;

-- DATA IMPORT PROCEDURE (SQL Developer):
-- 1. Right-click STG_HG_PRODUCTION and choose Import Data.
-- 2. Select Rwa_raw_SeasonA2024_Production.csv.
-- 3. Set the delimiter to TAB (not comma).
-- 4. Confirm the source columns match the staging columns.
-- 5. Keep all incoming values as text; finish the import.
-- 6. Commit the import.

-- Verify the staging load:
SELECT COUNT(*) AS STAGING_ROW_COUNT
FROM STG_HG_PRODUCTION;

-- Expected result for the current source file: 39330.
