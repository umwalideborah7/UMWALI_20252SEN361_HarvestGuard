/*
===============================================================================
HarvestGuard - Phase IV
Script: 10_validation.sql
Purpose: Final validation of loaded production tables, referential integrity,
         duplicate records, constraints, indexes, and reporting views.

Student: Umwali Deborah
Student ID: [FILL IN YOUR STUDENT ID]
Group: [FILL IN YOUR GROUP]
Project: HarvestGuard

IMPORTANT:
- Run this script while connected to MON_20252SEN361_DEBORAH_HG_DB
  as HG_DEBORAH_ADMIN.
- This script contains SELECT statements only. It does not insert, update,
  or delete project data.
- Compare the results with the expected counts and notes in the project report.
===============================================================================
*/

-- 1. Confirm the current database user and PDB.
SELECT
    SYS_CONTEXT('USERENV', 'SESSION_USER') AS CONNECTED_USER,
    SYS_CONTEXT('USERENV', 'CON_NAME') AS CONNECTED_PDB
FROM DUAL;


-- 2. Final row counts for the eight main production tables.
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
SELECT 'STORAGE_FACILITY', COUNT(*) FROM STORAGE_FACILITY
ORDER BY TABLE_NAME;

/*
Previously confirmed expected counts:
CROP                 79
FARMER               14452
PLOT                 17506
FARMER_CROP          36469
PLOT_CROP            39319
LOSS_STAGE           5
LOSS_RECORD          0
STORAGE_FACILITY     0

LOSS_RECORD and STORAGE_FACILITY remain empty because the source mappings
could not be confirmed from the available source documentation. Do not
invent values or replace unknown values with zero.
*/


-- 3. Check for orphan records in PLOT (each plot must reference a farmer).
SELECT COUNT(*) AS PLOT_ORPHAN_COUNT
FROM PLOT p
WHERE NOT EXISTS (
    SELECT 1
    FROM FARMER f
    WHERE f.FARMER_ID = p.FARMER_ID
);


-- 4. Check for orphan records in FARMER_CROP.
SELECT COUNT(*) AS FARMER_CROP_FARMER_ORPHANS
FROM FARMER_CROP fc
WHERE NOT EXISTS (
    SELECT 1 FROM FARMER f
    WHERE f.FARMER_ID = fc.FARMER_ID
);

SELECT COUNT(*) AS FARMER_CROP_CROP_ORPHANS
FROM FARMER_CROP fc
WHERE NOT EXISTS (
    SELECT 1 FROM CROP c
    WHERE c.CROP_ID = fc.CROP_ID
);


-- 5. Check for orphan records in PLOT_CROP.
SELECT COUNT(*) AS PLOT_CROP_PLOT_ORPHANS
FROM PLOT_CROP pc
WHERE NOT EXISTS (
    SELECT 1 FROM PLOT p
    WHERE p.PLOT_ID = pc.PLOT_ID
);

SELECT COUNT(*) AS PLOT_CROP_CROP_ORPHANS
FROM PLOT_CROP pc
WHERE NOT EXISTS (
    SELECT 1 FROM CROP c
    WHERE c.CROP_ID = pc.CROP_ID
);


-- 6. Check for duplicate farmer-crop combinations.
SELECT COUNT(*) AS DUPLICATE_FARMER_CROP_GROUPS
FROM (
    SELECT FARMER_ID, CROP_ID
    FROM FARMER_CROP
    GROUP BY FARMER_ID, CROP_ID
    HAVING COUNT(*) > 1
);


-- 7. Check for duplicate plot-crop combinations.
SELECT COUNT(*) AS DUPLICATE_PLOT_CROP_GROUPS
FROM (
    SELECT PLOT_ID, CROP_ID
    FROM PLOT_CROP
    GROUP BY PLOT_ID, CROP_ID
    HAVING COUNT(*) > 1
);


-- 8. Confirm that project constraints are ENABLED and VALIDATED.
SELECT
    CONSTRAINT_TYPE,
    STATUS,
    VALIDATED,
    COUNT(*) AS TOTAL_CONSTRAINTS
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'CROP', 'CROP_CATEGORY', 'PROVINCE', 'DISTRICT', 'SEGMENT',
    'FARMER_TYPE', 'STRATUM', 'FARMER', 'FARMER_CROP',
    'LOSS_STAGE', 'LOSS_RECORD', 'PLOT', 'PLOT_CROP',
    'STORAGE_FACILITY'
)
GROUP BY CONSTRAINT_TYPE, STATUS, VALIDATED
ORDER BY CONSTRAINT_TYPE, STATUS, VALIDATED;

/*
Previously confirmed: 54 constraints were ENABLED and VALIDATED across
the main project tables checked during Phase IV.
*/


-- 9. List project indexes for documentation and verification.
SELECT
    INDEX_NAME,
    TABLE_NAME,
    UNIQUENESS,
    STATUS
FROM USER_INDEXES
WHERE TABLE_NAME IN (
    'CROP', 'CROP_CATEGORY', 'PROVINCE', 'DISTRICT', 'SEGMENT',
    'FARMER_TYPE', 'STRATUM', 'FARMER', 'FARMER_CROP',
    'LOSS_STAGE', 'LOSS_RECORD', 'PLOT', 'PLOT_CROP',
    'STORAGE_FACILITY'
)
ORDER BY TABLE_NAME, INDEX_NAME;


-- 10. Confirm that the three Phase IV reporting views exist.
SELECT VIEW_NAME
FROM USER_VIEWS
WHERE VIEW_NAME IN (
    'VW_FARMER_PLOT_REPORT',
    'VW_FARMER_PLOT_SUMMARY',
    'VW_CROP_READ_ONLY'
)
ORDER BY VIEW_NAME;


-- 11. Test the reporting views by returning a small sample.
SELECT *
FROM VW_FARMER_PLOT_REPORT
FETCH FIRST 10 ROWS ONLY;

SELECT *
FROM VW_FARMER_PLOT_SUMMARY
FETCH FIRST 10 ROWS ONLY;

SELECT *
FROM VW_CROP_READ_ONLY
FETCH FIRST 10 ROWS ONLY;


/*
===============================================================================
VALIDATION INTERPRETATION
- Expected orphan counts: 0.
- Expected duplicate combination counts: 0.
- Main table row counts should match the confirmed counts above.
- Constraints should show ENABLED and VALIDATED.
- The three reporting views should appear in USER_VIEWS and return results.
- LOSS_RECORD and STORAGE_FACILITY are intentionally empty pending verified
  source-field mappings; document this limitation in the report.

End of Script 10.
===============================================================================
*/
