-- ============================================================
-- Project: HarvestGuard
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Group: [INSERT YOUR GROUP]
-- Phase: IV - Tables, Data Loading and Validation
-- Script: 07_load_tables.sql
-- Database: MON_20252SEN361_DEBORAH_HG_DB
--
-- Purpose:
-- Document and verify the final-table loading results obtained
-- from the source staging data during the project work.
--
-- IMPORTANT:
-- The original interactive SQL Developer load worksheet was not
-- saved. This script is a reconstruction/evidence script, NOT a
-- second INSERT run. Do not execute data-loading INSERTs again in
-- the already-populated project database.
--
-- The source-to-target load operations were performed in parent-
-- first order. The final row counts below were rechecked in Oracle.
-- ============================================================

-- 1. Parent/reference tables
-- CROP_CATEGORY, PROVINCE, DISTRICT, SEGMENT,
-- FARMER_TYPE, STRATUM, LOSS_STAGE

-- 2. Main entity tables
-- CROP, FARMER, PLOT

-- 3. Junction/child tables
-- FARMER_CROP, PLOT_CROP, LOSS_RECORD

-- 4. Optional relationship table
-- STORAGE_FACILITY

-- 5. Confirm actual loaded row counts.
SELECT 'CROP' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS FROM CROP
UNION ALL
SELECT 'FARMER', COUNT(*) FROM FARMER
UNION ALL
SELECT 'PLOT', COUNT(*) FROM PLOT
UNION ALL
SELECT 'FARMER_CROP', COUNT(*) FROM FARMER_CROP
UNION ALL
SELECT 'PLOT_CROP', COUNT(*) FROM PLOT_CROP
UNION ALL
SELECT 'LOSS_STAGE', COUNT(*) FROM LOSS_STAGE
UNION ALL
SELECT 'LOSS_RECORD', COUNT(*) FROM LOSS_RECORD
UNION ALL
SELECT 'STORAGE_FACILITY', COUNT(*) FROM STORAGE_FACILITY;

-- Expected counts at the time this script was prepared:
-- CROP             79
-- FARMER        14452
-- PLOT          17506
-- FARMER_CROP   36469
-- PLOT_CROP     39319
-- LOSS_STAGE        5
-- LOSS_RECORD       0
-- STORAGE_FACILITY  0

-- 6. Confirm the raw and cleaned staging tables remain available.
SELECT 'STG_HG_PRODUCTION' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS
FROM STG_HG_PRODUCTION
UNION ALL
SELECT 'STG_HG_PRODUCTION_CLEAN', COUNT(*)
FROM STG_HG_PRODUCTION_CLEAN;

-- 7. Data-loading limitations:
-- LOSS_RECORD remains empty because the original questionnaire
-- needed to verify the meaning and measurement units of candidate
-- loss fields s2q46-s2q50 was unavailable.
--
-- STORAGE_FACILITY remains empty because facility records were not
-- loaded without a verified mapping from the source questionnaire.
--
-- FARMER_CROP harvest/loss quantity fields and PLOT_CROP.HARVEST_KG
-- were not populated where the source-field mapping was uncertain.
-- These are documented limitations, not fabricated zero values.
