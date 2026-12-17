-- ============================================================
-- Project: HarvestGuard
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Group: [INSERT YOUR GROUP]
-- Phase: IV - Tables, Data Loading and Validation
-- Script: 06_clean.sql
-- Purpose: Create a cleaned staging copy by trimming whitespace.
--
-- IMPORTANT:
-- This is a reproducible rebuild script for a NEW/EMPTY schema.
-- STG_HG_PRODUCTION_CLEAN already exists in the current project PDB.
-- Do not execute the CREATE TABLE statement again in the current PDB.
--
-- We do not remove duplicate rows here because no source-approved
-- unique row key was established for the full raw survey record.
-- We also do not convert uncertain loss columns s2q46-s2q50.
-- ============================================================

-- 1. Create the cleaned staging table.
CREATE TABLE STG_HG_PRODUCTION_CLEAN AS
SELECT
    TRIM("Segment_ID") AS "Segment_ID",
    TRIM("s1q1") AS "s1q1",
    TRIM("s1q2") AS "s1q2",
    TRIM("s1q3") AS "s1q3",
    TRIM("s1q4") AS "s1q4",
    TRIM("s1q6") AS "s1q6",
    TRIM("s1q7") AS "s1q7",
    TRIM("s1q8") AS "s1q8",
    TRIM("s1q9") AS "s1q9",
    TRIM("s1q14") AS "s1q14",
    TRIM("s2q1") AS "s2q1",
    TRIM("s2q2") AS "s2q2",
    TRIM("s2q3") AS "s2q3",
    TRIM("s2q4") AS "s2q4",
    TRIM("s2q4_o") AS "s2q4_o",
    TRIM("CropCategory") AS "CropCategory",
    TRIM("s2q5") AS "s2q5",
    TRIM("s2q6") AS "s2q6",
    TRIM("s2q7") AS "s2q7",
    TRIM("s2q8") AS "s2q8",
    TRIM("s2q9") AS "s2q9",
    TRIM("s2q10") AS "s2q10",
    TRIM("s2q10_o") AS "s2q10_o",
    TRIM("s2q11") AS "s2q11",
    TRIM("s2q12") AS "s2q12",
    TRIM("s2q13_1") AS "s2q13_1",
    TRIM("s2q13_2") AS "s2q13_2",
    TRIM("s2q14") AS "s2q14",
    TRIM("s2q15") AS "s2q15",
    TRIM("s2q16_1") AS "s2q16_1",
    TRIM("s2q16_2") AS "s2q16_2",
    TRIM("s2q17") AS "s2q17",
    TRIM("s2q18") AS "s2q18",
    TRIM("s2q19_1") AS "s2q19_1",
    TRIM("s2q19_2") AS "s2q19_2",
    TRIM("s2q19_3") AS "s2q19_3",
    TRIM("s2q20_1") AS "s2q20_1",
    TRIM("s2q20_2") AS "s2q20_2",
    TRIM("s2q21") AS "s2q21",
    TRIM("s2q22") AS "s2q22",
    TRIM("s2q23") AS "s2q23",
    TRIM("s2q24_a") AS "s2q24_a",
    TRIM("s2q24_b") AS "s2q24_b",
    TRIM("s2q24_c") AS "s2q24_c",
    TRIM("s2q25") AS "s2q25",
    TRIM("s2q25_1") AS "s2q25_1",
    TRIM("s2q25_2") AS "s2q25_2",
    TRIM("s2q25_3") AS "s2q25_3",
    TRIM("s2q26") AS "s2q26",
    TRIM("s2q27") AS "s2q27",
    TRIM("s2q28") AS "s2q28",
    TRIM("s2q29") AS "s2q29",
    TRIM("s2q30") AS "s2q30",
    TRIM("s2q31") AS "s2q31",
    TRIM("s2q32") AS "s2q32",
    TRIM("s2q33") AS "s2q33",
    TRIM("s2q34") AS "s2q34",
    TRIM("s2q35") AS "s2q35",
    TRIM("s2q36") AS "s2q36",
    TRIM("s2q37") AS "s2q37",
    TRIM("s2q38") AS "s2q38",
    TRIM("s2q39") AS "s2q39",
    TRIM("s2q40") AS "s2q40",
    TRIM("s2q41") AS "s2q41",
    TRIM("s2q42") AS "s2q42",
    TRIM("s2q43") AS "s2q43",
    TRIM("s2q44") AS "s2q44",
    TRIM("s2q45") AS "s2q45",
    TRIM("s2q46") AS "s2q46",
    TRIM("s2q47") AS "s2q47",
    TRIM("s2q48") AS "s2q48",
    TRIM("s2q49") AS "s2q49",
    TRIM("s2q50") AS "s2q50",
    TRIM("s3q1") AS "s3q1",
    TRIM("s3q3") AS "s3q3",
    TRIM("s3q7") AS "s3q7",
    TRIM("s3q9") AS "s3q9",
    TRIM("s3q16") AS "s3q16",
    TRIM("s3q17") AS "s3q17",
    TRIM("s3q18") AS "s3q18",
    TRIM("s3q19") AS "s3q19",
    TRIM("s4q1") AS "s4q1",
    TRIM("s4q2") AS "s4q2",
    TRIM("s4q3") AS "s4q3",
    TRIM("s4q4") AS "s4q4",
    TRIM("s4q6") AS "s4q6",
    TRIM("s4q8") AS "s4q8",
    TRIM("s4q9") AS "s4q9",
    TRIM("s4q10_1") AS "s4q10_1",
    TRIM("s4q11_1") AS "s4q11_1",
    TRIM("s4q12_1") AS "s4q12_1",
    TRIM("s4q14") AS "s4q14",
    TRIM("s4q15") AS "s4q15",
    TRIM("s5q12") AS "s5q12",
    TRIM("plot_weight") AS "plot_weight"
FROM STG_HG_PRODUCTION;

-- 2. Compare raw and cleaned staging row counts.
SELECT 'RAW' AS STAGE, COUNT(*) AS ROW_COUNT
FROM STG_HG_PRODUCTION
UNION ALL
SELECT 'CLEAN' AS STAGE, COUNT(*) AS ROW_COUNT
FROM STG_HG_PRODUCTION_CLEAN;

-- 3. Check whether leading/trailing spaces remain in key source fields.
SELECT COUNT(*) AS ROWS_WITH_SURROUNDING_SPACES
FROM STG_HG_PRODUCTION_CLEAN
WHERE "s1q4" <> TRIM("s1q4")
   OR "s1q6" <> TRIM("s1q6")
   OR "s2q1" <> TRIM("s2q1")
   OR "s2q4" <> TRIM("s2q4");

-- 4. Count populated values in selected fields after cleaning.
SELECT
    COUNT("s1q4") AS "S1Q4_NON_NULL",
    COUNT("s1q6") AS "S1Q6_NON_NULL",
    COUNT("s2q1") AS "S2Q1_NON_NULL",
    COUNT("s2q2") AS "S2Q2_NON_NULL",
    COUNT("s2q4") AS "S2Q4_NON_NULL",
    COUNT("s5q12") AS "S5Q12_NON_NULL"
FROM STG_HG_PRODUCTION_CLEAN;

-- 5. Review interview-date values before conversion.
-- The malformed value '2//02/2024' was handled as NULL during
-- date conversion in the final PLOT load, rather than guessed.
SELECT "s5q12", COUNT(*) AS OCCURRENCES
FROM STG_HG_PRODUCTION_CLEAN
WHERE "s5q12" IS NOT NULL
GROUP BY "s5q12"
ORDER BY "s5q12";

-- 6. Review candidate loss columns without loading them.
-- Their exact meaning and units require the original questionnaire.
SELECT
    COUNT(*) AS TOTAL_ROWS,
    COUNT("s2q46") AS S2Q46_POPULATED,
    COUNT("s2q47") AS S2Q47_POPULATED,
    COUNT("s2q48") AS S2Q48_POPULATED,
    COUNT("s2q49") AS S2Q49_POPULATED,
    COUNT("s2q50") AS S2Q50_POPULATED
FROM STG_HG_PRODUCTION_CLEAN;
