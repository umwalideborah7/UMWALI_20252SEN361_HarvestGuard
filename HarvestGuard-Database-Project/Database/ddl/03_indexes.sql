-- HarvestGuard
-- Phase IV - Script 03: Indexes
-- Student Name: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID]
-- Group: [INSERT GROUP]
-- Project: HarvestGuard
-- Database: MON_20252SEN361_DEBORAH_HG_DB
--
-- Creates the 13 manually-created non-unique indexes confirmed in Oracle.
-- Primary-key and UNIQUE-constraint indexes are intentionally excluded:
-- Oracle creates those automatically when the constraints are created.
--
-- Run after 01_create_tables.sql and 02_constraints.sql in a NEW schema.
-- Do not run this script in the already-populated project schema because
-- these indexes already exist there.

CREATE INDEX IDX_CROP_CATEGORY_ID
    ON CROP (CATEGORY_ID);

CREATE INDEX IDX_FARMER_SEGMENT_ID
    ON FARMER (SEGMENT_ID);

CREATE INDEX IDX_FARMER_STRATUM_ID
    ON FARMER (STRATUM_ID);

CREATE INDEX IDX_FARMER_TYPE_ID
    ON FARMER (FARMER_TYPE_ID);

CREATE INDEX IDX_FC_CROP_ID
    ON FARMER_CROP (CROP_ID);

CREATE INDEX IDX_FC_FARMER_CROP
    ON FARMER_CROP (FARMER_ID, CROP_ID);

CREATE INDEX IDX_FC_FARMER_ID
    ON FARMER_CROP (FARMER_ID);

CREATE INDEX IDX_FC_STORAGE_ID
    ON FARMER_CROP (STORAGE_FACILITY_ID);

CREATE INDEX IDX_LOSS_STAGE_ID
    ON LOSS_RECORD (LOSS_STAGE_ID);

CREATE INDEX IDX_PC_CROP_ID
    ON PLOT_CROP (CROP_ID);

CREATE INDEX IDX_PLOT_FARMER_DATE
    ON PLOT (FARMER_ID, INTERVIEW_DATE);

CREATE INDEX IDX_PLOT_FARMER_ID
    ON PLOT (FARMER_ID);

CREATE INDEX IDX_PLOT_INTERVIEW_DATE
    ON PLOT (INTERVIEW_DATE);

-- Verification: expected 13 indexes above should be VALID after creation.
SELECT INDEX_NAME, TABLE_NAME, UNIQUENESS, STATUS
FROM USER_INDEXES
WHERE INDEX_NAME IN (
    'IDX_CROP_CATEGORY_ID',
    'IDX_FARMER_SEGMENT_ID',
    'IDX_FARMER_STRATUM_ID',
    'IDX_FARMER_TYPE_ID',
    'IDX_FC_CROP_ID',
    'IDX_FC_FARMER_CROP',
    'IDX_FC_FARMER_ID',
    'IDX_FC_STORAGE_ID',
    'IDX_LOSS_STAGE_ID',
    'IDX_PC_CROP_ID',
    'IDX_PLOT_FARMER_DATE',
    'IDX_PLOT_FARMER_ID',
    'IDX_PLOT_INTERVIEW_DATE'
)
ORDER BY TABLE_NAME, INDEX_NAME;
