-- ==========================================
-- ADD SKILLS AND BASIC ITEMS TO GOD CHARACTERS
-- ==========================================
-- Characters crash when loading with 0 skills!
-- ==========================================

USE cosmicms;

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Clear existing (if any)
DELETE FROM skills WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

DELETE FROM inventoryitems WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

SELECT '=== ADDING SKILLS FOR ALL CHARACTERS ===';

-- Add beginner skills (all classes need these)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    1000, -- Recovery (beginner skill)
    3,
    3,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    1001, -- Nimble Feet
    3,
    3,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Add 4th job skills based on job ID
-- Warriors (Hero=112, Paladin=122, DarkKnight=132)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    1120003, -- Maple Warrior (Hero)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 112;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    1220005, -- Maple Warrior (Paladin)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 122;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    1320005, -- Maple Warrior (Dark Knight)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 132;

-- Mages (ArchMageIL=212, ArchMageFP=222, Bishop=232)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    2121000, -- Maple Warrior (I/L Archmage)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 212;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    2221000, -- Maple Warrior (F/P Archmage)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 222;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    2321000, -- Maple Warrior (Bishop)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 232;

-- Bowmen (BowMaster=312, Marksman=322)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    3120005, -- Maple Warrior (Bow Master)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 312;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    3220004, -- Maple Warrior (Marksman)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 322;

-- Thieves (NightLord=412, Shadower=422)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    4120002, -- Maple Warrior (Night Lord)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 412;

INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT 
    c.id,
    4220002, -- Maple Warrior (Shadower)
    30,
    30,
    -1
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
AND c.job = 422;

SELECT '=== ADDING BASIC INVENTORY ITEMS ===';

-- Add basic equipment in EQUIPPED slot
-- Red Bandana (hat)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, flag)
SELECT 
    c.id,
    1002140, -- Red Bandana
    -1, -- EQUIPPED
    -1, -- Head slot
    1,
    '',
    0
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Add some potions in USE inventory
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, flag)
SELECT 
    c.id,
    2000001, -- Red Potion
    2, -- USE tab
    1,
    100,
    '',
    0
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, flag)
SELECT 
    c.id,
    2000003, -- Blue Potion
    2, -- USE tab
    2,
    100,
    '',
    0
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Verify results
SELECT '';
SELECT '=== VERIFICATION ===';
SELECT 
    c.name,
    COUNT(DISTINCT s.skillid) as skill_count,
    (SELECT COUNT(*) FROM inventoryitems WHERE characterid = c.id) as item_count
FROM characters c
LEFT JOIN skills s ON c.id = s.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 10;

SELECT '==========================================';
SELECT '✓ SKILLS AND ITEMS ADDED!';
SELECT '==========================================';
SELECT 'Each character now has:';
SELECT '  - Beginner skills (Recovery, Nimble Feet)';
SELECT '  - Maple Warrior (level 30)';
SELECT '  - Basic items (bandana, potions)';
SELECT 'Characters should load now!';
SELECT '==========================================';
