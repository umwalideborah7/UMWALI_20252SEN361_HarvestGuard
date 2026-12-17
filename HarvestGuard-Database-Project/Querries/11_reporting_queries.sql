/*
===============================================================================
HarvestGuard - Phase IV
Script: 11_reporting_queries.sql
Purpose: Useful SELECT queries for the queries/ submission folder.

Student: Umwali Deborah
Student ID: [FILL IN YOUR STUDENT ID]
Group: [FILL IN YOUR GROUP]
Project: HarvestGuard

Run while connected to MON_20252SEN361_DEBORAH_HG_DB as HG_DEBORAH_ADMIN.
All statements are SELECT queries; they do not modify project data.
===============================================================================
*/

-- QUERY 1: Count farmers by province and district.
SELECT
    pr.PROVINCE_NAME,
    d.DISTRICT_NAME,
    COUNT(f.FARMER_ID) AS FARMER_COUNT
FROM PROVINCE pr
JOIN DISTRICT d ON d.PROVINCE_ID = pr.PROVINCE_ID
JOIN SEGMENT s ON s.DISTRICT_ID = d.DISTRICT_ID
JOIN FARMER f ON f.SEGMENT_ID = s.SEGMENT_ID
GROUP BY pr.PROVINCE_NAME, d.DISTRICT_NAME
ORDER BY pr.PROVINCE_NAME, d.DISTRICT_NAME;


-- QUERY 2: Count farmers by farmer type.
SELECT
    ft.LABEL AS FARMER_TYPE,
    COUNT(f.FARMER_ID) AS FARMER_COUNT
FROM FARMER_TYPE ft
LEFT JOIN FARMER f ON f.FARMER_TYPE_ID = ft.FARMER_TYPE_ID
GROUP BY ft.LABEL
ORDER BY FARMER_COUNT DESC;


-- QUERY 3: Count farmers by stratum.
SELECT
    st.LABEL AS STRATUM,
    COUNT(f.FARMER_ID) AS FARMER_COUNT
FROM STRATUM st
LEFT JOIN FARMER f ON f.STRATUM_ID = st.STRATUM_ID
GROUP BY st.LABEL
ORDER BY FARMER_COUNT DESC;


-- QUERY 4: Number of crops in each crop category.
SELECT
    cc.CATEGORY_NAME,
    COUNT(c.CROP_ID) AS CROP_COUNT
FROM CROP_CATEGORY cc
LEFT JOIN CROP c ON c.CATEGORY_ID = cc.CATEGORY_ID
GROUP BY cc.CATEGORY_NAME
ORDER BY CROP_COUNT DESC;


-- QUERY 5: List crops and their categories.
SELECT
    c.CROP_ID,
    c.CROP_NAME,
    cc.CATEGORY_NAME
FROM CROP c
JOIN CROP_CATEGORY cc ON cc.CATEGORY_ID = c.CATEGORY_ID
ORDER BY cc.CATEGORY_NAME, c.CROP_NAME;


-- QUERY 6: Count plots per farmer.
SELECT
    f.FARMER_ID,
    f.FARMER_NO,
    COUNT(p.PLOT_ID) AS PLOT_COUNT
FROM FARMER f
LEFT JOIN PLOT p ON p.FARMER_ID = f.FARMER_ID
GROUP BY f.FARMER_ID, f.FARMER_NO
ORDER BY PLOT_COUNT DESC, f.FARMER_ID;


-- QUERY 7: Count plot-crop records by crop.
SELECT
    c.CROP_NAME,
    COUNT(pc.PLOT_ID) AS PLOT_CROP_RECORDS
FROM CROP c
LEFT JOIN PLOT_CROP pc ON pc.CROP_ID = c.CROP_ID
GROUP BY c.CROP_NAME
ORDER BY PLOT_CROP_RECORDS DESC, c.CROP_NAME;


-- QUERY 8: Farmer-crop records by crop.
SELECT
    c.CROP_NAME,
    COUNT(fc.FARMER_CROP_ID) AS FARMER_CROP_RECORDS
FROM CROP c
LEFT JOIN FARMER_CROP fc ON fc.CROP_ID = c.CROP_ID
GROUP BY c.CROP_NAME
ORDER BY FARMER_CROP_RECORDS DESC, c.CROP_NAME;


-- QUERY 9: Harvest and reported-loss totals where values are available.
-- NULL values are excluded from SUM; they are not treated as confirmed zero.
SELECT
    c.CROP_NAME,
    COUNT(fc.FARMER_CROP_ID) AS FARMER_CROP_RECORDS,
    COUNT(fc.TOTAL_HARVEST_KG) AS RECORDS_WITH_HARVEST_VALUE,
    SUM(fc.TOTAL_HARVEST_KG) AS TOTAL_HARVEST_KG,
    COUNT(fc.REPORTED_TOTAL_LOST_KG) AS RECORDS_WITH_REPORTED_LOSS,
    SUM(fc.REPORTED_TOTAL_LOST_KG) AS REPORTED_TOTAL_LOST_KG
FROM CROP c
LEFT JOIN FARMER_CROP fc ON fc.CROP_ID = c.CROP_ID
GROUP BY c.CROP_NAME
ORDER BY c.CROP_NAME;


-- QUERY 10: Loss records by post-harvest stage.
-- This currently returns the five stages with zero records because the
-- source questionnaire mapping for loss quantities is not confirmed.
SELECT
    ls.DESCRIPTION AS LOSS_STAGE,
    COUNT(lr.FARMER_CROP_ID) AS LOSS_RECORD_COUNT,
    SUM(lr.LOST_KG) AS TOTAL_LOST_KG
FROM LOSS_STAGE ls
LEFT JOIN LOSS_RECORD lr ON lr.LOSS_STAGE_ID = ls.LOSS_STAGE_ID
GROUP BY ls.DESCRIPTION
ORDER BY ls.DESCRIPTION;


-- QUERY 11: Use the detailed farmer-plot reporting view.
SELECT *
FROM VW_FARMER_PLOT_REPORT
FETCH FIRST 20 ROWS ONLY;


-- QUERY 12: Use the farmer-plot summary view.
SELECT *
FROM VW_FARMER_PLOT_SUMMARY
FETCH FIRST 20 ROWS ONLY;


-- QUERY 13: Use the protected crop view.
SELECT *
FROM VW_CROP_READ_ONLY
FETCH FIRST 20 ROWS ONLY;


/*
End of reporting queries.

Note:
- Queries 1-8 report counts from the loaded reference and transaction tables.
- Query 9 reports only harvest/loss values that are actually populated.
- Query 10 documents the current loss-stage coverage; LOSS_RECORD is empty
  until its source mapping can be verified.
- Do not describe missing or NULL measurements as zero production or zero loss.
===============================================================================
*/
