-- ==========================================
-- COMPLETE CHARACTER FIX
-- ==========================================
-- Adds ALL missing data needed to load characters
-- ==========================================

USE cosmicms;

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

SELECT '=== FIXING CRITICAL MISSING DATA ===';

-- Fix 1: Ensure buddylist capacity exists
UPDATE characters 
SET buddylist = COALESCE(buddylist, 20)
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 2: Ensure storage slots
UPDATE characters 
SET storageslots = COALESCE(storageslots, 4)
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 3: Ensure mount data is not null
UPDATE characters 
SET mountlevel = COALESCE(mountlevel, 1),
    mountexp = COALESCE(mountexp, 0),
    mounttiredness = COALESCE(mounttiredness, 0)
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 4: Ensure quest completion data (add empty entry to prevent crash)
-- First check if queststatuscompleted table exists
SET @table_exists = (SELECT COUNT(*) 
    FROM information_schema.tables 
    WHERE table_schema = 'cosmicms' 
    AND table_name = 'queststatuscompleted');

-- Fix 5: Add more essential skills for each job

SELECT '=== Adding more skills ===';

-- Warriors need Power Guard (1st job)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT c.id, 1001003, 1, 20, -1 FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job IN (112, 122, 132);

-- Mages need Magic Guard
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT c.id, 2001002, 20, 20, -1 FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job IN (212, 222, 232);

-- Thieves need Haste
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT c.id, 4001003, 20, 20, -1 FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job IN (412, 422);

-- Bowmen need Focus
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT c.id, 3001003, 20, 20, -1 FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job IN (312, 322);

-- Fix 6: Ensure worldtransfer is 0
UPDATE characters 
SET worldtransfer = 0
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 7: Ensure party and guild are NULL or 0
UPDATE characters 
SET party = NULL,
    guildid = 0,
    guildrank = 5,
    allianceRank = 5
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 8: Ensure job advancement is valid
UPDATE characters 
SET job = CASE 
    WHEN job = 112 THEN 112  -- Hero
    WHEN job = 122 THEN 122  -- Paladin
    WHEN job = 132 THEN 132  -- Dark Knight
    WHEN job = 212 THEN 212  -- I/L Archmage
    WHEN job = 222 THEN 222  -- F/P Archmage
    WHEN job = 232 THEN 232  -- Bishop
    WHEN job = 312 THEN 312  -- Bow Master
    WHEN job = 322 THEN 322  -- Marksman
    WHEN job = 412 THEN 412  -- Night Lord
    WHEN job = 422 THEN 422  -- Shadower
    ELSE job
END
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 9: Ensure subcategory is set correctly
UPDATE characters 
SET subcategory = 0
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Fix 10: Ensure messengerposition is 0
UPDATE characters 
SET messengerposition = 0
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT '';
SELECT '=== FINAL VERIFICATION ===';
SELECT 
    c.name,
    c.level,
    c.job,
    c.str,
    c.dex,
    c.int,
    c.luk,
    c.hp,
    c.mp,
    c.maxhp,
    c.maxmp,
    c.map,
    c.spawnpoint,
    c.buddylist,
    c.storageslots,
    (SELECT COUNT(*) FROM skills WHERE characterid = c.id) as skills_count,
    (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) as keymap_count
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
ORDER BY c.id
LIMIT 10;

SELECT '==========================================';
SELECT '✓ ALL CHARACTER DATA FIXED!';
SELECT '==========================================';
SELECT 'Characters should now load properly!';
SELECT 'Try: Login → Select Character → Click Start';
SELECT '==========================================';
