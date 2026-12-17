-- HarvestGuard | Phase IV | Script 09_cascade_tests.sql
-- Student: Umwali Deborah
-- Student ID: [INSERT YOUR STUDENT ID] | Group: [INSERT YOUR GROUP]
-- Database: MON_20252SEN361_DEBORAH_HG_DB
--
-- Documents referential-action tests performed on separate TEST
-- tables, not on the HarvestGuard production tables.
--
-- Recorded results:
-- 1. CASCADE: child row 102 was deleted when parent 2 was deleted.
-- 2. SET NULL: child row 202 remained with PARENT_ID = NULL after
--    parent 3 was deleted.
-- 3. NO ACTION: deleting parent 1 was rejected with ORA-02292
--    because a child row still referenced it.
--
-- IMPORTANT: This is an evidence/review script. Do not repeat the
-- original DELETE tests unless the isolated TEST tables are reset.

-- 1. Inspect the referential actions on the test foreign keys.
SELECT TABLE_NAME, CONSTRAINT_NAME, DELETE_RULE, STATUS
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'TEST_PARENT',
    'TEST_CHILD_CASCADE',
    'TEST_CHILD_SETNULL',
    'TEST_CHILD_NOACTION'
)
AND CONSTRAINT_TYPE = 'R'
ORDER BY TABLE_NAME;

-- 2. Review remaining test child-row counts.
SELECT 'CASCADE' AS TEST_TYPE, COUNT(*) AS REMAINING_CHILD_ROWS
FROM TEST_CHILD_CASCADE
UNION ALL
SELECT 'SET NULL', COUNT(*) FROM TEST_CHILD_SETNULL
UNION ALL
SELECT 'NO ACTION', COUNT(*) FROM TEST_CHILD_NOACTION;

-- 3. Review SET NULL evidence (if the test row has not been reset).
SELECT *
FROM TEST_CHILD_SETNULL
WHERE CHILD_ID = 202;

-- 4. Review CASCADE evidence (if the test row has not been reset).
-- The query should return no row for child 102.
SELECT *
FROM TEST_CHILD_CASCADE
WHERE CHILD_ID = 102;

-- 5. NO ACTION evidence:
-- The attempted deletion of parent 1 failed with ORA-02292.
-- It is not repeated here to avoid changing the test data.

-- Conclusion:
-- ON DELETE CASCADE removes dependent child rows.
-- ON DELETE SET NULL keeps child rows and clears their FK value.
-- NO ACTION prevents deleting a referenced parent row.
-- Production HarvestGuard foreign keys remain NO ACTION.
