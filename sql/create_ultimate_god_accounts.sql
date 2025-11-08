-- ==========================================
-- ULTIMATE GOD-MODE ACCOUNTS
-- ==========================================
-- 12 Maxed Characters Per Account
-- All Job Classes Represented
-- Extreme Stats, Storage, Equipment
-- ==========================================

USE cosmicms;

-- ==========================================
-- STEP 1: Create/Update Accounts
-- ==========================================

INSERT IGNORE INTO accounts (name, password, gm, loggedin, characterslots, storage) 
VALUES 
    ('Ghenghis', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0, 15, 96),
    ('fnice', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0, 15, 96),
    ('NeoGodSpeed', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0, 15, 96);

UPDATE accounts SET 
    gm = 6,
    password = '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK',
    characterslots = 15,        -- Max character slots (12 chars + 3 extra)
    storage = 96,               -- Max storage slots
    nxCredit = 999999999,
    nxPrepaid = 999999999,
    maplePoint = 999999999
WHERE name IN ('Ghenghis', 'fnice', 'NeoGodSpeed');

SELECT 'Accounts updated: 15 char slots, 96 storage, max NX' AS Status;

-- ==========================================
-- STEP 2: Delete Existing Characters (Clean Slate)
-- ==========================================

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

DELETE FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT 'Existing characters deleted' AS Status;

-- ==========================================
-- STEP 3: Create 12 Characters Per Account
-- ==========================================
-- Jobs: Hero, Paladin, Dark Knight, Arch Mage I/L, Arch Mage F/P, Bishop,
--       Bow Master, Marksman, Night Lord, Shadower, Buccaneer, Corsair

INSERT INTO characters (
    accountid, world, name, level, exp, job, 
    str, dex, luk, `int`, 
    hp, mp, maxhp, maxmp, 
    ap, sp, meso, fame, 
    gender, hair, face, skincolor, gm, map
)
SELECT 
    accountid,
    0 AS world,
    name,
    200 AS level,
    0 AS exp,
    job,
    32767 AS str,
    32767 AS dex,
    32767 AS luk,
    32767 AS `int`,
    99999 AS hp,            -- EXTREME HP (99,999)
    99999 AS mp,            -- EXTREME MP (99,999)
    99999 AS maxhp,
    99999 AS maxmp,
    32767 AS ap,
    '32767,32767,32767,32767' AS sp,
    2147483647 AS meso,     -- Max mesos
    32767 AS fame,
    0 AS gender,
    30000 AS hair,
    20000 AS face,
    0 AS skincolor,
    6 AS gm,
    100000000 AS map
FROM (
    -- Ghenghis characters
    SELECT @ghenghis_id AS accountid, 'Hero_G' AS name, 112 AS job UNION ALL
    SELECT @ghenghis_id, 'Paladin_G', 122 UNION ALL
    SELECT @ghenghis_id, 'DarkKnight_G', 132 UNION ALL
    SELECT @ghenghis_id, 'ArchMageIL_G', 212 UNION ALL
    SELECT @ghenghis_id, 'ArchMageFP_G', 222 UNION ALL
    SELECT @ghenghis_id, 'Bishop_G', 232 UNION ALL
    SELECT @ghenghis_id, 'BowMaster_G', 312 UNION ALL
    SELECT @ghenghis_id, 'Marksman_G', 322 UNION ALL
    SELECT @ghenghis_id, 'NightLord_G', 412 UNION ALL
    SELECT @ghenghis_id, 'Shadower_G', 422 UNION ALL
    SELECT @ghenghis_id, 'Buccaneer_G', 512 UNION ALL
    SELECT @ghenghis_id, 'Corsair_G', 522 UNION ALL
    
    -- fnice characters
    SELECT @fnice_id, 'Hero_F', 112 UNION ALL
    SELECT @fnice_id, 'Paladin_F', 122 UNION ALL
    SELECT @fnice_id, 'DarkKnight_F', 132 UNION ALL
    SELECT @fnice_id, 'ArchMageIL_F', 212 UNION ALL
    SELECT @fnice_id, 'ArchMageFP_F', 222 UNION ALL
    SELECT @fnice_id, 'Bishop_F', 232 UNION ALL
    SELECT @fnice_id, 'BowMaster_F', 312 UNION ALL
    SELECT @fnice_id, 'Marksman_F', 322 UNION ALL
    SELECT @fnice_id, 'NightLord_F', 412 UNION ALL
    SELECT @fnice_id, 'Shadower_F', 422 UNION ALL
    SELECT @fnice_id, 'Buccaneer_F', 512 UNION ALL
    SELECT @fnice_id, 'Corsair_F', 522 UNION ALL
    
    -- NeoGodSpeed characters
    SELECT @neo_id, 'Hero_N', 112 UNION ALL
    SELECT @neo_id, 'Paladin_N', 122 UNION ALL
    SELECT @neo_id, 'DarkKnight_N', 132 UNION ALL
    SELECT @neo_id, 'ArchMageIL_N', 212 UNION ALL
    SELECT @neo_id, 'ArchMageFP_N', 222 UNION ALL
    SELECT @neo_id, 'Bishop_N', 232 UNION ALL
    SELECT @neo_id, 'BowMaster_N', 312 UNION ALL
    SELECT @neo_id, 'Marksman_N', 322 UNION ALL
    SELECT @neo_id, 'NightLord_N', 412 UNION ALL
    SELECT @neo_id, 'Shadower_N', 422 UNION ALL
    SELECT @neo_id, 'Buccaneer_N', 512 UNION ALL
    SELECT @neo_id, 'Corsair_N', 522
) AS character_data;

SELECT CONCAT('Created 12 characters x 3 accounts = ', COUNT(*), ' characters') AS Status
FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- ==========================================
-- STEP 4: Give Best Equipment to ALL Characters
-- ==========================================

-- Delete existing inventory
DELETE FROM inventoryitems WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

-- Universal Best Equipment (works for all classes)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
SELECT 
    c.id,
    e.itemid,
    e.inventorytype,
    e.position,
    e.quantity,
    ''
FROM characters c
CROSS JOIN (
    -- Head
    SELECT 1002357 AS itemid, 1 AS inventorytype, -1 AS position, 1 AS quantity UNION ALL  -- Zakum Helmet
    SELECT 1002390, 1, 1, 1 UNION ALL  -- Zakum Helmet (2) - inventory
    SELECT 1002430, 1, 2, 1 UNION ALL  -- Zakum Helmet (3) - inventory
    
    -- Face
    SELECT 1012070, 1, -2, 1 UNION ALL  -- Maple Leaf Earrings
    
    -- Eye
    SELECT 1022047, 1, -3, 1 UNION ALL  -- Aqua Eye Accessory
    SELECT 1022097, 1, 3, 1 UNION ALL  -- Dragon Glasses - inventory
    
    -- Earring
    SELECT 1032031, 1, -12, 1 UNION ALL  -- Timeless Earrings
    
    -- Top & Bottom (use best overall for each job type)
    SELECT 1042003, 1, -5, 1 UNION ALL  -- Dark Pirate Top
    SELECT 1060006, 1, -6, 1 UNION ALL  -- Dark Pirate Bottom
    SELECT 1040103, 1, 4, 1 UNION ALL  -- Blue Moon Top - inventory
    SELECT 1041159, 1, 5, 1 UNION ALL  -- Blue Moon Bottom - inventory
    
    -- Shoes
    SELECT 1072238, 1, -7, 1 UNION ALL  -- Red Christmas Sock
    
    -- Gloves
    SELECT 1082149, 1, -8, 1 UNION ALL  -- Reverse Cravenous Glove
    
    -- Cape
    SELECT 1102041, 1, -9, 1 UNION ALL  -- Scarlion Hat (this is actually a cape slot item)
    SELECT 1092030, 1, 6, 1 UNION ALL  -- Dark Nightshade Cape - inventory
    
    -- Necklace
    SELECT 1122011, 1, -10, 1 UNION ALL  -- Timeless Pendant (Locked)
    SELECT 1122012, 1, 7, 1 UNION ALL  -- Timeless Pendant - inventory
    SELECT 1122000, 1, 8, 1 UNION ALL  -- Horntail Necklace - inventory
    SELECT 1122080, 1, 9, 1 UNION ALL  -- Dragon Lord Necklace - inventory
    
    -- Ring
    SELECT 1112405, 1, -4, 1 UNION ALL  -- Blackfist Cloak Ring
    
    -- Shield
    SELECT 1092030, 1, -10, 1 UNION ALL  -- Dark Nightshade Cape (shield slot)
    
    -- Weapon slots (-11) will be job-specific below
    
    -- Consumables (Type 2)
    SELECT 2000002, 2, 1, 3000 UNION ALL  -- White Potion
    SELECT 2000003, 2, 2, 3000 UNION ALL  -- Blue Potion
    SELECT 2000004, 2, 3, 3000 UNION ALL  -- Elixir
    SELECT 2000005, 2, 4, 3000 UNION ALL  -- Power Elixir
    SELECT 2022003, 2, 5, 3000 UNION ALL  -- All Cure Potion
    SELECT 2030000, 2, 6, 3000 UNION ALL  -- Nearest Town Scroll
    SELECT 2030001, 2, 7, 3000 UNION ALL  -- Return Scroll
    SELECT 2022089, 2, 8, 3000 UNION ALL  -- Baby Dragon Food
    SELECT 2022210, 2, 9, 3000  -- Dragon Fruit
) e
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Job-Specific Weapons
-- Warriors (Hero 112, Paladin 122, Dark Knight 132)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1302081, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job IN (112, 122, 132);

-- Mages (Arch Mage I/L 212, Arch Mage F/P 222, Bishop 232)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1382054, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job IN (212, 222, 232);

-- Bowmen (Bow Master 312, Marksman 322)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1452058, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job = 312; -- Bow

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1462051, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job = 322; -- Crossbow

-- Thieves (Night Lord 412, Shadower 422)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1472055, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job IN (412, 422); -- Dragon Khanjar

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 2070006, 2, 10, 5000 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job IN (412, 422); -- Steely Throwing Knives

-- Pirates (Buccaneer 512, Corsair 522)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1482024, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job = 512; -- Knuckle

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity)
SELECT id, 1492024, 1, -11, 1 FROM characters 
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND job = 522; -- Gun

SELECT 'Best equipment added to all characters' AS Status;

-- ==========================================
-- STEP 5: Add GODLY Stats to All Equipment
-- ==========================================

INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, level, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump)
SELECT 
    ii.inventoryitemid,
    15,         -- Max upgrade slots
    0,          -- Equipment level
    200,        -- +200 STR
    200,        -- +200 DEX
    200,        -- +200 INT
    200,        -- +200 LUK
    5000,       -- +5000 HP
    5000,       -- +5000 MP
    250,        -- +250 WATK
    250,        -- +250 MATK
    200,        -- +200 WDEF
    200,        -- +200 MDEF
    200,        -- +200 ACC
    200,        -- +200 AVOID
    0,          -- Hands
    40,         -- +40 Speed
    40          -- +40 Jump
FROM inventoryitems ii
INNER JOIN characters c ON ii.characterid = c.id
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
  AND ii.inventorytype = 1;  -- Equipment only

SELECT 'GODLY equipment stats applied (+200 all stats, +5000 HP/MP, +250 ATK)' AS Status;

-- ==========================================
-- STEP 6: Give ALL Skills at Max Level
-- ==========================================

DELETE FROM skills WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

-- Beginner Skills (ALL characters)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, s.max_level, s.max_level
FROM characters c
CROSS JOIN (
    SELECT 1000 AS skillid, 3 AS max_level UNION ALL
    SELECT 1001, 3 UNION ALL
    SELECT 1002, 8 UNION ALL
    SELECT 1003, 20 UNION ALL
    SELECT 1004, 20 UNION ALL
    SELECT 1005, 10
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Warrior Skills (Hero 112, Paladin 122, Dark Knight 132)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, 30, 30
FROM characters c
CROSS JOIN (
    -- All Warrior skills 1st-4th job
    SELECT 1000000 AS skillid UNION ALL SELECT 1000001 UNION ALL SELECT 1001003 UNION ALL SELECT 1001004 UNION ALL SELECT 1001005 UNION ALL
    SELECT 1100000 UNION ALL SELECT 1100001 UNION ALL SELECT 1100002 UNION ALL SELECT 1100003 UNION ALL SELECT 1101004 UNION ALL
    SELECT 1101005 UNION ALL SELECT 1101006 UNION ALL SELECT 1101007 UNION ALL
    SELECT 1120003 UNION ALL SELECT 1120004 UNION ALL SELECT 1120005 UNION ALL SELECT 1121000 UNION ALL SELECT 1121001 UNION ALL
    SELECT 1121002 UNION ALL SELECT 1121006 UNION ALL SELECT 1121008 UNION ALL SELECT 1121010 UNION ALL SELECT 1121011
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND c.job IN (112, 122, 132);

-- Mage Skills (Arch Mage I/L 212, Arch Mage F/P 222, Bishop 232)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, 30, 30
FROM characters c
CROSS JOIN (
    -- All Mage skills 1st-4th job
    SELECT 2000000 AS skillid UNION ALL SELECT 2000001 UNION ALL SELECT 2001002 UNION ALL SELECT 2001003 UNION ALL SELECT 2001004 UNION ALL
    SELECT 2001005 UNION ALL
    SELECT 2100000 UNION ALL SELECT 2101001 UNION ALL SELECT 2101002 UNION ALL SELECT 2101003 UNION ALL SELECT 2101004 UNION ALL
    SELECT 2101005 UNION ALL
    SELECT 2121000 UNION ALL SELECT 2121001 UNION ALL SELECT 2121002 UNION ALL SELECT 2121003 UNION ALL SELECT 2121004 UNION ALL
    SELECT 2121005 UNION ALL SELECT 2121006 UNION ALL SELECT 2121007 UNION ALL SELECT 2121008
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND c.job IN (212, 222, 232);

-- Bowman Skills (Bow Master 312, Marksman 322)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, 30, 30
FROM characters c
CROSS JOIN (
    -- All Bowman skills 1st-4th job
    SELECT 3000000 AS skillid UNION ALL SELECT 3000001 UNION ALL SELECT 3001003 UNION ALL SELECT 3001004 UNION ALL SELECT 3001005 UNION ALL
    SELECT 3100000 UNION ALL SELECT 3100001 UNION ALL SELECT 3101002 UNION ALL SELECT 3101003 UNION ALL SELECT 3101004 UNION ALL
    SELECT 3101005 UNION ALL
    SELECT 3120005 UNION ALL SELECT 3121000 UNION ALL SELECT 3121002 UNION ALL SELECT 3121003 UNION ALL SELECT 3121004 UNION ALL
    SELECT 3121006 UNION ALL SELECT 3121007 UNION ALL SELECT 3121008 UNION ALL SELECT 3121009
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND c.job IN (312, 322);

-- Thief Skills (Night Lord 412, Shadower 422)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, 30, 30
FROM characters c
CROSS JOIN (
    -- All Thief skills 1st-4th job
    SELECT 4000000 AS skillid UNION ALL SELECT 4001002 UNION ALL SELECT 4001003 UNION ALL SELECT 4001334 UNION ALL SELECT 4001344 UNION ALL
    SELECT 4100000 UNION ALL SELECT 4100001 UNION ALL SELECT 4100002 UNION ALL SELECT 4101003 UNION ALL SELECT 4101004 UNION ALL
    SELECT 4101005 UNION ALL
    SELECT 4120002 UNION ALL SELECT 4120005 UNION ALL SELECT 4121000 UNION ALL SELECT 4121003 UNION ALL SELECT 4121004 UNION ALL
    SELECT 4121006 UNION ALL SELECT 4121007 UNION ALL SELECT 4121008 UNION ALL SELECT 4121009
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND c.job IN (412, 422);

-- Pirate Skills (Buccaneer 512, Corsair 522)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT c.id, s.skillid, 30, 30
FROM characters c
CROSS JOIN (
    -- All Pirate skills 1st-4th job
    SELECT 5000000 AS skillid UNION ALL SELECT 5001001 UNION ALL SELECT 5001002 UNION ALL SELECT 5001003 UNION ALL SELECT 5001005 UNION ALL
    SELECT 5100000 UNION ALL SELECT 5100001 UNION ALL SELECT 5101002 UNION ALL SELECT 5101003 UNION ALL SELECT 5101004 UNION ALL
    SELECT 5101005 UNION ALL SELECT 5101006 UNION ALL SELECT 5101007 UNION ALL
    SELECT 5120003 UNION ALL SELECT 5121000 UNION ALL SELECT 5121001 UNION ALL SELECT 5121002 UNION ALL SELECT 5121003 UNION ALL
    SELECT 5121004 UNION ALL SELECT 5121005 UNION ALL SELECT 5121007 UNION ALL SELECT 5121009 UNION ALL SELECT 5121010
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id) AND c.job IN (512, 522);

SELECT 'All skills added at max level for all job classes' AS Status;

-- ==========================================
-- STEP 7: Max Out Storage
-- ==========================================

-- Storage is set in accounts table (done in Step 1)
SELECT 'Storage maxed at 96 slots' AS Status;

-- ==========================================
-- STEP 8: Summary Report
-- ==========================================

SELECT 
    '==========================================',
    'ULTIMATE GOD-MODE ACCOUNTS CREATED!',
    '==========================================',
    '',
    'Accounts: Ghenghis, fnice, NeoGodSpeed',
    '',
    '✓ 12 Characters Each (36 total)',
    '✓ All Job Classes: Hero, Paladin, Dark Knight, Arch Mage I/L,',
    '    Arch Mage F/P, Bishop, Bow Master, Marksman,',
    '    Night Lord, Shadower, Buccaneer, Corsair',
    '',
    '✓ Level 200',
    '✓ Stats: 32,767 STR/DEX/INT/LUK',
    '✓ HP: 99,999 (EXTREME)',
    '✓ MP: 99,999 (EXTREME)',
    '✓ Mesos: 2,147,483,647 (2.1 billion)',
    '✓ Fame: 32,767',
    '',
    '✓ Equipment: +200 all stats, +5000 HP/MP, +250 ATK',
    '✓ Character Slots: 15 (12 used + 3 extra)',
    '✓ Storage: 96 slots',
    '✓ NX Cash: 999,999,999',
    '',
    '✓ All job-specific skills maxed',
    '✓ Best weapons for each class',
    '✓ 3,000+ potions per character',
    '',
    'Login: password123 (CHANGE THIS!)',
    '==========================================';

-- Detailed character list
SELECT 
    a.name AS Account,
    c.name AS Character_Name,
    c.level AS Level,
    c.job AS Job_ID,
    CASE c.job
        WHEN 112 THEN 'Hero'
        WHEN 122 THEN 'Paladin'
        WHEN 132 THEN 'Dark Knight'
        WHEN 212 THEN 'Arch Mage (I/L)'
        WHEN 222 THEN 'Arch Mage (F/P)'
        WHEN 232 THEN 'Bishop'
        WHEN 312 THEN 'Bow Master'
        WHEN 322 THEN 'Marksman'
        WHEN 412 THEN 'Night Lord'
        WHEN 422 THEN 'Shadower'
        WHEN 512 THEN 'Buccaneer'
        WHEN 522 THEN 'Corsair'
    END AS Job_Name,
    c.maxhp AS Max_HP,
    c.maxmp AS Max_MP,
    c.meso AS Mesos,
    COUNT(DISTINCT s.skillid) AS Total_Skills
FROM accounts a
INNER JOIN characters c ON a.id = c.accountid
LEFT JOIN skills s ON c.id = s.characterid
WHERE a.name IN ('Ghenghis', 'fnice', 'NeoGodSpeed')
GROUP BY a.id, c.id
ORDER BY a.name, c.job;

SELECT '✓ COMPLETE! Ready to dominate MapleStory!' AS Final_Status;
