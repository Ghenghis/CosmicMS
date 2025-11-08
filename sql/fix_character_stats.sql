-- ==========================================
-- FIX CHARACTER STATS (Safe for v83)
-- ==========================================
-- Reduces HP/MP to safe values
-- MapleStory v83 max safe: 30,000 HP/MP
-- ==========================================

USE cosmicms;

-- Get account IDs
SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Fix ALL characters to use SAFE values
UPDATE characters 
SET 
    hp = 30000,           -- Safe max HP for v83
    mp = 30000,           -- Safe max MP for v83
    maxhp = 30000,
    maxmp = 30000,
    str = 9999,           -- Reduced to safer value
    dex = 9999,
    luk = 9999,
    `int` = 9999
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Verify the changes
SELECT 
    name AS Character_Name,
    level AS Level,
    job AS Job_ID,
    maxhp AS HP,
    maxmp AS MP,
    str AS STR,
    dex AS DEX,
    luk AS LUK,
    `int` AS INTELLIGENCE,
    meso AS Mesos
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
ORDER BY accountid, job;

SELECT '==========================================';
SELECT '✓ CHARACTER STATS FIXED!';
SELECT '==========================================';
SELECT 'HP/MP: 30,000 (SAFE for v83)';
SELECT 'Stats: 9,999 (SAFE for v83)';
SELECT 'Level: 200 | Mesos: 2.1 billion';
SELECT '==========================================';
