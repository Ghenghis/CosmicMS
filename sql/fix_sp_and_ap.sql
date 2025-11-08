-- ==========================================
-- FIX SP AND AP VALUES
-- ==========================================
-- SP must be 10 comma-separated values
-- AP should be reasonable (not 32767)
-- ==========================================

USE cosmicms;

-- Get account IDs
SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Fix SP format and AP values
UPDATE characters 
SET 
    -- SP must be 10 values (one per job advancement level)
    -- Format: 1st,2nd,3rd,4th,5th,6th,7th,8th,9th,10th
    sp = '0,0,0,0,0,0,0,0,0,0',
    
    -- AP should be reasonable (not 32767)
    ap = 0,
    
    -- Keep everything else the same
    hp = 30000,
    mp = 30000,
    maxhp = 30000,
    maxmp = 30000,
    str = 999,
    dex = 999,
    luk = 999,
    `int` = 999
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Verify the fix
SELECT 
    name,
    level,
    job,
    maxhp AS HP,
    maxmp AS MP,
    ap AS AP,
    sp AS SP_Format,
    LENGTH(sp) as SP_Length
FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 3;

SELECT '==========================================';
SELECT '✓ SP FORMAT FIXED!';
SELECT '==========================================';
SELECT 'SP: 0,0,0,0,0,0,0,0,0,0 (10 values)';
SELECT 'AP: 0 (reasonable value)';
SELECT 'HP/MP: 30,000 | Stats: 999';
SELECT '==========================================';
