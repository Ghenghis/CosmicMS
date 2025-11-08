-- ============================================================================
-- Database Verification Queries for ModMenu Testing
-- ============================================================================
-- Run these after completing a test registration to verify data integrity
-- Replace 'testuser001' and 'TestChar001' with your test account/character

-- ============================================================================
-- TEST 1: Account Verification
-- ============================================================================

-- Check account was created with correct structure
SELECT 
    id,
    name,
    password,
    createdat,
    birthday,
    email,
    nxCredit,
    nxPrepaid,
    maplePoints,
    LENGTH(password) as password_hash_length,
    CASE 
        WHEN LENGTH(password) = 60 THEN '✓ PASS - bcrypt hash'
        ELSE '✗ FAIL - password not properly hashed'
    END as password_check
FROM accounts
WHERE name = 'testuser001';

-- Expected Results:
-- - 1 row returned
-- - password_hash_length = 60
-- - password_check = '✓ PASS - bcrypt hash'
-- - nxCredit and nxPrepaid should be split from input NX amount
-- - createdat should be recent timestamp

-- ============================================================================
-- TEST 2: Character Verification
-- ============================================================================

-- Check character was created with correct stats
SELECT 
    c.id,
    c.accountid,
    c.name,
    c.level,
    c.exp,
    c.job,
    c.str,
    c.dex,
    c.luk,
    c.`int`,
    c.hp,
    c.mp,
    c.maxhp,
    c.maxmp,
    c.meso,
    c.map,
    c.gender,
    CASE 
        WHEN c.level BETWEEN 1 AND 200 THEN '✓ PASS'
        ELSE '✗ FAIL - invalid level'
    END as level_check,
    CASE 
        WHEN c.meso BETWEEN 0 AND 999999999 THEN '✓ PASS'
        ELSE '✗ FAIL - invalid mesos'
    END as mesos_check
FROM characters c
WHERE c.name = 'TestChar001';

-- Expected Results:
-- - 1 row returned
-- - level matches input
-- - job matches selected class
-- - stats (str, dex, luk, int) distributed correctly
-- - meso matches input
-- - map = 100000000 (starting map)

-- ============================================================================
-- TEST 3: Stats Calculation Verification
-- ============================================================================

-- Verify auto-stats were calculated correctly based on job
SELECT 
    c.name,
    c.level,
    c.job,
    c.str,
    c.dex,
    c.luk,
    c.`int`,
    (c.str + c.dex + c.luk + c.`int`) as total_stats,
    (4 * 4 + (c.level - 1) * 5) as expected_total,
    CASE 
        WHEN c.job IN (100, 110, 111, 112, 120, 121, 122, 130, 131, 132) THEN 'Warrior (STR primary)'
        WHEN c.job IN (200, 210, 211, 212, 220, 221, 222, 230, 231, 232) THEN 'Magician (INT primary)'
        WHEN c.job IN (300, 310, 311, 312, 320, 321, 322) THEN 'Archer (DEX primary)'
        WHEN c.job IN (400, 410, 411, 412, 420, 421, 422) THEN 'Thief (LUK primary)'
        WHEN c.job IN (500, 510, 511, 512) THEN 'Pirate (STR primary)'
        ELSE 'Beginner'
    END as job_type
FROM characters c
WHERE c.name = 'TestChar001';

-- Expected Results:
-- - total_stats should equal expected_total
-- - Primary stat should be highest if auto-stats enabled

-- ============================================================================
-- TEST 4: Skills Verification
-- ============================================================================

-- Check all allocated skills were inserted
SELECT 
    s.skillid,
    s.skilllevel,
    s.masterlevel,
    s.characterid,
    CASE 
        WHEN s.skilllevel > 0 AND s.skilllevel <= s.masterlevel THEN '✓ PASS'
        ELSE '✗ FAIL - invalid skill level'
    END as skill_check
FROM skills s
WHERE s.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
)
ORDER BY s.skillid;

-- Expected Results:
-- - Number of rows matches skills allocated in UI
-- - All skill levels > 0
-- - All skill levels <= masterlevel

-- Count total skill points used
SELECT 
    SUM(s.skilllevel) as total_sp_used,
    COUNT(*) as skills_allocated
FROM skills s
WHERE s.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
);

-- Expected Results:
-- - total_sp_used should match UI allocation
-- - skills_allocated should match number of skills with levels > 0

-- ============================================================================
-- TEST 5: Equipment/Inventory Verification
-- ============================================================================

-- Check all equipment items were inserted
SELECT 
    ii.inventoryitemid,
    ii.itemid,
    ii.inventorytype,
    ii.position,
    ii.quantity,
    ii.owner,
    ii.expiration,
    CASE 
        WHEN ii.inventorytype = 1 THEN 'Equipment'
        WHEN ii.inventorytype = 2 THEN 'Use'
        WHEN ii.inventorytype = 3 THEN 'Setup'
        WHEN ii.inventorytype = 4 THEN 'ETC'
        WHEN ii.inventorytype = 5 THEN 'Cash'
        ELSE 'Unknown'
    END as inventory_type_name,
    CASE 
        WHEN ii.quantity BETWEEN 1 AND 9999 THEN '✓ PASS'
        ELSE '✗ FAIL - invalid quantity'
    END as quantity_check
FROM inventoryitems ii
WHERE ii.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
)
ORDER BY ii.position;

-- Expected Results:
-- - Number of rows matches selected equipment count
-- - inventorytype matches item prefix (1xxx = equipment, 2xxx = use, etc)
-- - positions are sequential starting from 1
-- - quantities match UI input
-- - expiration = -1 (no expiration)

-- ============================================================================
-- TEST 6: Equipment Stats Verification
-- ============================================================================

-- Check equipment stats table for equipment items only
SELECT 
    e.inventoryitemid,
    ii.itemid,
    e.upgradeslots,
    e.level,
    e.str,
    e.dex,
    e.`int`,
    e.luk,
    e.hp,
    e.mp,
    e.watk,
    e.matk,
    e.wdef,
    e.mdef,
    e.acc,
    e.avoid,
    e.hands,
    e.speed,
    e.jump
FROM inventoryequipment e
JOIN inventoryitems ii ON e.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
)
ORDER BY ii.itemid;

-- Expected Results:
-- - Only rows for equipment items (inventorytype = 1)
-- - Stats can be 0 (default) for basic items
-- - No orphaned records (all have matching inventoryitems)

-- Count equipment vs total items
SELECT 
    COUNT(CASE WHEN ii.inventorytype = 1 THEN 1 END) as equipment_count,
    COUNT(*) as total_items,
    (SELECT COUNT(*) FROM inventoryequipment e 
     JOIN inventoryitems ii2 ON e.inventoryitemid = ii2.inventoryitemid 
     WHERE ii2.characterid = ii.characterid) as equipment_stats_count,
    CASE 
        WHEN COUNT(CASE WHEN ii.inventorytype = 1 THEN 1 END) = 
             (SELECT COUNT(*) FROM inventoryequipment e 
              JOIN inventoryitems ii2 ON e.inventoryitemid = ii2.inventoryitemid 
              WHERE ii2.characterid = ii.characterid)
        THEN '✓ PASS - counts match'
        ELSE '✗ FAIL - equipment stats mismatch'
    END as equipment_check
FROM inventoryitems ii
WHERE ii.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
);

-- ============================================================================
-- TEST 7: Data Integrity Checks
-- ============================================================================

-- Check for orphaned records
SELECT 
    'Orphaned Characters' as check_type,
    COUNT(*) as count,
    CASE WHEN COUNT(*) = 0 THEN '✓ PASS' ELSE '✗ FAIL' END as status
FROM characters c
WHERE NOT EXISTS (SELECT 1 FROM accounts a WHERE a.id = c.accountid)

UNION ALL

SELECT 
    'Orphaned Skills' as check_type,
    COUNT(*) as count,
    CASE WHEN COUNT(*) = 0 THEN '✓ PASS' ELSE '✗ FAIL' END as status
FROM skills s
WHERE NOT EXISTS (SELECT 1 FROM characters c WHERE c.id = s.characterid)

UNION ALL

SELECT 
    'Orphaned Inventory Items' as check_type,
    COUNT(*) as count,
    CASE WHEN COUNT(*) = 0 THEN '✓ PASS' ELSE '✗ FAIL' END as status
FROM inventoryitems ii
WHERE NOT EXISTS (SELECT 1 FROM characters c WHERE c.id = ii.characterid)

UNION ALL

SELECT 
    'Orphaned Equipment Stats' as check_type,
    COUNT(*) as count,
    CASE WHEN COUNT(*) = 0 THEN '✓ PASS' ELSE '✗ FAIL' END as status
FROM inventoryequipment e
WHERE NOT EXISTS (SELECT 1 FROM inventoryitems ii WHERE ii.inventoryitemid = e.inventoryitemid);

-- Expected Results:
-- - All counts should be 0
-- - All statuses should be '✓ PASS'

-- ============================================================================
-- TEST 8: Complete Account Summary
-- ============================================================================

-- Get complete overview of test account
SELECT 
    '=== ACCOUNT ===' as section,
    a.name as account_name,
    a.nxCredit + a.nxPrepaid as total_nx,
    a.createdat as created
FROM accounts a
WHERE a.name = 'testuser001'

UNION ALL

SELECT 
    '=== CHARACTER ===' as section,
    c.name as info,
    CONCAT('Lv.', c.level, ' ', 
           CASE c.job 
               WHEN 100 THEN 'Warrior'
               WHEN 200 THEN 'Magician'
               WHEN 300 THEN 'Archer'
               WHEN 400 THEN 'Thief'
               WHEN 500 THEN 'Pirate'
               ELSE 'Beginner'
           END) as value,
    NULL as created
FROM characters c
WHERE c.name = 'TestChar001'

UNION ALL

SELECT 
    '=== STATS ===' as section,
    'Total Stats' as info,
    CONCAT('STR:', c.str, ' DEX:', c.dex, ' INT:', c.`int`, ' LUK:', c.luk) as value,
    NULL
FROM characters c
WHERE c.name = 'TestChar001'

UNION ALL

SELECT 
    '=== CURRENCY ===' as section,
    'Mesos' as info,
    FORMAT(c.meso, 0) as value,
    NULL
FROM characters c
WHERE c.name = 'TestChar001'

UNION ALL

SELECT 
    '=== SKILLS ===' as section,
    'Skills Allocated' as info,
    CONCAT(COUNT(*), ' skills, ', SUM(s.skilllevel), ' SP used') as value,
    NULL
FROM skills s
WHERE s.characterid = (SELECT id FROM characters WHERE name = 'TestChar001')

UNION ALL

SELECT 
    '=== INVENTORY ===' as section,
    'Items' as info,
    CONCAT(COUNT(*), ' items total, ', 
           COUNT(CASE WHEN ii.inventorytype = 1 THEN 1 END), ' equipment') as value,
    NULL
FROM inventoryitems ii
WHERE ii.characterid = (SELECT id FROM characters WHERE name = 'TestChar001');

-- ============================================================================
-- TEST 9: Performance Check
-- ============================================================================

-- Check table row counts (for performance monitoring)
SELECT 
    'accounts' as table_name,
    COUNT(*) as row_count
FROM accounts

UNION ALL

SELECT 
    'characters' as table_name,
    COUNT(*) as row_count
FROM characters

UNION ALL

SELECT 
    'skills' as table_name,
    COUNT(*) as row_count
FROM skills

UNION ALL

SELECT 
    'inventoryitems' as table_name,
    COUNT(*) as row_count
FROM inventoryitems

UNION ALL

SELECT 
    'inventoryequipment' as table_name,
    COUNT(*) as row_count
FROM inventoryequipment;

-- ============================================================================
-- CLEANUP - Run this to remove test data
-- ============================================================================

-- CAUTION: This will delete the test account and all related data
-- Uncomment and run only when testing is complete

/*
START TRANSACTION;

DELETE FROM inventoryequipment 
WHERE inventoryitemid IN (
    SELECT inventoryitemid FROM inventoryitems 
    WHERE characterid IN (
        SELECT id FROM characters WHERE name = 'TestChar001'
    )
);

DELETE FROM inventoryitems 
WHERE characterid IN (
    SELECT id FROM characters WHERE name = 'TestChar001'
);

DELETE FROM skills 
WHERE characterid IN (
    SELECT id FROM characters WHERE name = 'TestChar001'
);

DELETE FROM characters 
WHERE name = 'TestChar001';

DELETE FROM accounts 
WHERE name = 'testuser001';

COMMIT;

-- Verify cleanup
SELECT 
    'accounts' as cleaned_table,
    COUNT(*) as remaining_test_accounts
FROM accounts WHERE name LIKE 'testuser%'
UNION ALL
SELECT 
    'characters' as cleaned_table,
    COUNT(*) as remaining
FROM characters WHERE name LIKE 'TestChar%';
*/

-- ============================================================================
-- END OF VERIFICATION QUERIES
-- ============================================================================
