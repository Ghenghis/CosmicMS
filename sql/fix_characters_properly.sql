-- ==========================================
-- PROPER FIX FOR CHARACTERS
-- ==========================================
-- Adds all missing required fields
-- Uses safe v83 values
-- ==========================================

USE cosmicms;

-- Get account IDs
SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Fix characters with ALL required fields
UPDATE characters 
SET 
    -- Safe HP/MP values
    hp = 30000,
    mp = 30000,
    maxhp = 30000,
    maxmp = 30000,
    
    -- Safe stat values
    str = 999,
    dex = 999,
    luk = 999,
    `int` = 999,
    
    -- Add GM level to characters
    gm = 6,
    
    -- Set proper spawn point (Henesys)
    map = 100000000,
    spawnpoint = 0,
    
    -- Add missing fields with defaults
    hpMpUsed = 0,
    fquest = 0,
    buddyCapacity = 100,
    mountlevel = 30,
    mountexp = 0,
    mounttiredness = 0,
    equipslots = 96,
    useslots = 96,
    setupslots = 96,
    etcslots = 96,
    familyId = -1,
    monsterbookcover = 0,
    allianceRank = 5,
    vanquisherStage = 0,
    ariantPoints = 0,
    dojoPoints = 0,
    lastDojoStage = 0,
    finishedDojoTutorial = 0,
    vanquisherKills = 0,
    summonValue = 0,
    partnerId = 0,
    marriageItemId = 0,
    reborns = 0,
    PQPoints = 0,
    partySearch = 1,
    jailexpire = 0
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Verify changes
SELECT 
    name,
    level,
    job,
    maxhp AS HP,
    maxmp AS MP,
    str,
    dex,
    luk,
    `int`,
    gm,
    meso
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 5;

SELECT '==========================================';
SELECT '✓ CHARACTERS PROPERLY FIXED!';
SELECT '==========================================';
SELECT 'HP/MP: 30,000 | Stats: 999';
SELECT 'GM Level: 6 | All fields set';
SELECT 'Spawn: Henesys | Inventory: 96 slots';
SELECT '==========================================';
