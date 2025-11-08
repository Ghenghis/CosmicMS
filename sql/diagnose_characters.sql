-- ==========================================
-- DIAGNOSE CHARACTER ISSUES
-- ==========================================
-- Check what fields might be causing crashes
-- ==========================================

USE cosmicms;

-- Get account IDs
SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

SELECT '=== ACCOUNT INFO ===';
SELECT id, name, webadmin, loggedin, banned 
FROM accounts 
WHERE name IN ('Ghenghis', 'fnice', 'NeoGodSpeed');

SELECT '';
SELECT '=== CHARACTER COUNT ===';
SELECT accountid, COUNT(*) as char_count
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY accountid;

SELECT '';
SELECT '=== CHARACTER DETAILS (First 3) ===';
SELECT 
    id,
    accountid,
    name,
    level,
    job,
    hp,
    mp,
    maxhp,
    maxmp,
    str,
    dex,
    `int`,
    luk,
    ap,
    sp,
    gm,
    map,
    spawnpoint,
    equipslots,
    useslots
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 3;

SELECT '';
SELECT '=== CHECKING FOR NULL/INVALID VALUES ===';
SELECT 
    name,
    CASE WHEN hp IS NULL THEN 'NULL HP' 
         WHEN hp > 30000 THEN 'HP TOO HIGH'
         WHEN hp <= 0 THEN 'HP TOO LOW'
         ELSE 'HP OK' END as hp_status,
    CASE WHEN mp IS NULL THEN 'NULL MP'
         WHEN mp > 30000 THEN 'MP TOO HIGH' 
         WHEN mp <= 0 THEN 'MP TOO LOW'
         ELSE 'MP OK' END as mp_status,
    CASE WHEN job IS NULL THEN 'NULL JOB'
         WHEN job < 0 THEN 'INVALID JOB'
         ELSE 'JOB OK' END as job_status,
    CASE WHEN map IS NULL THEN 'NULL MAP'
         WHEN map = 0 THEN 'MAP = 0'
         ELSE 'MAP OK' END as map_status
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 5;

SELECT '';
SELECT '=== CHECKING SP STRING FORMAT ===';
SELECT name, sp, LENGTH(sp) as sp_length
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 3;

SELECT '';
SELECT '=== EQUIPMENT CHECK ===';
SELECT COUNT(*) as equipment_count, characterid
FROM inventoryitems
WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
)
GROUP BY characterid
LIMIT 5;
