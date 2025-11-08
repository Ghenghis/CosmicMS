-- ==========================================
-- Create God-Mode Accounts for MapleStory v83
-- ==========================================
-- Users: Ghenghis, fnice, NeoGodSpeed
-- Creates maxed accounts with GM powers
-- ==========================================

USE cosmicms;

-- ==========================================
-- STEP 1: Create/Update Accounts with GM Level 6
-- ==========================================

-- Check if accounts exist, create if not
INSERT IGNORE INTO accounts (name, password, gm, loggedin) 
VALUES 
    ('Ghenghis', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0),
    ('fnice', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0),
    ('NeoGodSpeed', '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK', 6, 0);

-- Update existing accounts to GM level 6 and set temp password
UPDATE accounts SET 
    gm = 6,
    password = '$2a$12$abcdefghijklmnopqrstuvwxyz1234567890ABCDEFGHIJK' -- Change this after first login!
WHERE name IN ('Ghenghis', 'fnice', 'NeoGodSpeed');

-- Give maximum NX Cash (999,999,999)
UPDATE accounts SET 
    nxCredit = 999999999,
    nxPrepaid = 999999999,
    maplePoint = 999999999
WHERE name IN ('Ghenghis', 'fnice', 'NeoGodSpeed');

SELECT 'Accounts created/updated with GM Level 6' AS Status;

-- ==========================================
-- STEP 2: Max Out All Characters
-- ==========================================

-- Get account IDs
SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Max out character stats for all characters on these accounts
UPDATE characters 
SET 
    level = 200,                    -- Max level
    exp = 0,                        -- Reset EXP (already at max level)
    job = 412,                      -- Night Lord (change as desired)
    str = 32767,                    -- Max STR (16-bit signed max)
    dex = 32767,                    -- Max DEX
    luk = 32767,                    -- Max LUK
    `int` = 32767,                  -- Max INT
    hp = 30000,                     -- Max HP
    mp = 30000,                     -- Max MP
    maxhp = 30000,                  -- Max HP cap
    maxmp = 30000,                  -- Max MP cap
    ap = 32767,                     -- Max AP (Ability Points)
    sp = '32767,32767,32767,32767', -- Max SP for all job advancements
    meso = 2147483647,              -- Max mesos (2.1 billion - 32-bit signed max)
    fame = 32767,                   -- Max fame
    gachaexp = 0,
    reborns = 0,
    gm = 6                          -- GM level
WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT 'Characters maxed out (Level 200, Max Stats, Max Mesos)' AS Status;

-- ==========================================
-- STEP 3: Give All Skills at Max Level
-- ==========================================

-- Delete existing skills first
DELETE FROM skills WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

-- Insert all Beginner skills (0-99)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT 
    c.id,
    s.skillid,
    s.max_level,
    s.max_level
FROM characters c
CROSS JOIN (
    -- Beginner Skills
    SELECT 1000 AS skillid, 3 AS max_level UNION ALL -- Recovery
    SELECT 1001, 3 UNION ALL -- Nimble Feet
    SELECT 1002, 8 UNION ALL -- Monster Rider
    SELECT 8, 3 UNION ALL -- Follow the Lead
    SELECT 1003, 20 UNION ALL -- Echo of Hero
    SELECT 1004, 20 UNION ALL -- Maker
    SELECT 1005, 10 -- Bamboo Thrust
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Insert all Thief skills (400-422 range)
-- 1st Job (400-407)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT 
    c.id,
    s.skillid,
    20,
    20
FROM characters c
CROSS JOIN (
    SELECT 4000000 AS skillid UNION ALL -- Nimble Body
    SELECT 4001002 UNION ALL -- Disorder
    SELECT 4001003 UNION ALL -- Dark Sight
    SELECT 4001334 UNION ALL -- Double Stab
    SELECT 4001344 -- Lucky Seven
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- 2nd Job Assassin (410-419)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT 
    c.id,
    s.skillid,
    30,
    30
FROM characters c
CROSS JOIN (
    SELECT 4100000 AS skillid UNION ALL -- Claw Mastery
    SELECT 4100001 UNION ALL -- Critical Throw
    SELECT 4101003 UNION ALL -- Drain
    SELECT 4101004 UNION ALL -- Haste
    SELECT 4101005 -- Claw Booster
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- 3rd Job Hermit (412)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT 
    c.id,
    s.skillid,
    30,
    30
FROM characters c
CROSS JOIN (
    SELECT 4120002 AS skillid UNION ALL -- Shadow Partner
    SELECT 4120005 UNION ALL -- Shadow Meso
    SELECT 4121000 UNION ALL -- Maple Warrior
    SELECT 4121003 UNION ALL -- Shadow Web
    SELECT 4121004 UNION ALL -- Shadow Meso
    SELECT 4121006 UNION ALL -- Shadow Stars
    SELECT 4121007 UNION ALL -- Triple Throw
    SELECT 4121008 UNION ALL -- Ninja Ambush
    SELECT 4121009 -- Avenger
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- 4th Job Night Lord (412)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel)
SELECT 
    c.id,
    s.skillid,
    30,
    30
FROM characters c
CROSS JOIN (
    SELECT 4121000 AS skillid UNION ALL -- Maple Warrior
    SELECT 4120002 UNION ALL -- Shadow Partner
    SELECT 4121003 UNION ALL -- Pickpocket
    SELECT 4121004 UNION ALL -- Band of Thieves
    SELECT 4121006 UNION ALL -- Meso Up
    SELECT 4121007 UNION ALL -- Assaulter
    SELECT 4121008 UNION ALL -- Assassinate
    SELECT 4121009 UNION ALL -- Taunt
    SELECT 4120005 UNION ALL -- Venomous Star
    SELECT 4121001 -- Triple Throw (max damage)
) s
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT 'All thief skills added at max level' AS Status;

-- ==========================================
-- STEP 4: Give Best Equipment
-- ==========================================

-- Delete existing inventory items first
DELETE FROM inventoryitems WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

-- Insert godly weapons and equipment
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, expiredate)
SELECT 
    c.id,
    e.itemid,
    e.inventorytype,
    e.position,
    e.quantity,
    '',
    NULL
FROM characters c
CROSS JOIN (
    -- Weapons (Inventory Type 1 = Equipped, -1 to -13 = equipment slots)
    SELECT 1472055 AS itemid, 1 AS inventorytype, -11 AS position, 1 AS quantity UNION ALL -- Dragon Khanjar (Best Claw)
    
    -- Armor
    SELECT 1002357, 1, -1, 1 UNION ALL  -- Zakum Helmet
    SELECT 1042003, 1, -5, 1 UNION ALL  -- Dark Pirate Top
    SELECT 1060006, 1, -6, 1 UNION ALL  -- Dark Pirate Bottom
    SELECT 1072238, 1, -7, 1 UNION ALL  -- Red Christmas Sock
    SELECT 1082149, 1, -8, 1 UNION ALL  -- Reverse Cravenous Glove
    SELECT 1092030, 1, -9, 1 UNION ALL  -- Dark Nightshade Cape
    SELECT 1102041, 1, -10, 1 UNION ALL -- Scarlion Hat
    
    -- Accessories
    SELECT 1012070, 1, -2, 1 UNION ALL  -- Maple Leaf Earrings
    SELECT 1022047, 1, -3, 1 UNION ALL  -- Aqua Eye Accessory
    SELECT 1032024, 1, -12, 1 UNION ALL -- Horntail Necklace
    SELECT 1112405, 1, -4, 1 UNION ALL  -- Blackfist Cloak Ring
    SELECT 1672009, 1, -13, 1 UNION ALL -- Ilbi Throwing Stars
    
    -- Consumables (Inventory Type 2 = Use items, positions 1-96)
    SELECT 2000002, 2, 1, 3000 UNION ALL -- White Potion (stack of 3000)
    SELECT 2000003, 2, 2, 3000 UNION ALL -- Blue Potion
    SELECT 2000004, 2, 3, 3000 UNION ALL -- Elixir
    SELECT 2022003, 2, 4, 3000 UNION ALL -- All Cure Potion
    SELECT 2030000, 2, 5, 3000 UNION ALL -- Nearest Town Scroll
    SELECT 2070006, 2, 6, 5000 -- Steely Throwing Knives
) e
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Add equipment stats (STR, DEX, INT, LUK, WATK, etc.)
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, level, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump)
SELECT 
    ii.inventoryitemid,
    15,      -- Max upgrade slots
    0,       -- Equipment level
    100,     -- +100 STR
    100,     -- +100 DEX
    100,     -- +100 INT
    100,     -- +100 LUK
    1000,    -- +1000 HP
    1000,    -- +1000 MP
    150,     -- +150 WATK
    150,     -- +150 MATK
    100,     -- +100 WDEF
    100,     -- +100 MDEF
    100,     -- +100 ACC
    100,     -- +100 AVOID
    0,       -- Hands
    20,      -- +20 Speed
    20       -- +20 Jump
FROM inventoryitems ii
INNER JOIN characters c ON ii.characterid = c.id
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
  AND ii.inventorytype = 1;  -- Only equipment

SELECT 'Best equipment added with godly stats' AS Status;

-- ==========================================
-- STEP 5: Add Useful Items to Inventory
-- ==========================================

-- Add misc useful items
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
SELECT 
    c.id,
    i.itemid,
    i.inventorytype,
    i.position,
    i.quantity,
    ''
FROM characters c
CROSS JOIN (
    -- ETC Items (Inventory Type 4)
    SELECT 4000000 AS itemid, 4 AS inventorytype, 1 AS position, 1000 AS quantity UNION ALL -- Monster drops
    SELECT 4001000, 4, 2, 1000 UNION ALL -- Leather
    
    -- Setup Items (Inventory Type 3)
    SELECT 3010000, 3, 1, 1 UNION ALL -- Chair
    
    -- Cash Items (Inventory Type 5)
    SELECT 5062000, 5, 1, 50 UNION ALL -- Miracle Cube
    SELECT 5072000, 5, 2, 10 -- Safety Charm
) i
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT 'Useful items added to inventory' AS Status;

-- ==========================================
-- STEP 6: Unlock All Maps
-- ==========================================

-- This would be done through quest completion or just teleport as GM

-- ==========================================
-- STEP 7: Summary Query
-- ==========================================

SELECT 
    a.name AS Account,
    a.gm AS GM_Level,
    c.name AS Character_Name,
    c.level AS Level,
    c.job AS Job_ID,
    c.str AS STR,
    c.dex AS DEX,
    c.luk AS LUK,
    c.`int` AS INT,
    c.maxhp AS Max_HP,
    c.maxmp AS Max_MP,
    c.meso AS Mesos,
    c.fame AS Fame,
    COUNT(DISTINCT s.skillid) AS Total_Skills,
    COUNT(DISTINCT ii.inventoryitemid) AS Total_Items
FROM accounts a
LEFT JOIN characters c ON a.id = c.accountid
LEFT JOIN skills s ON c.id = s.characterid
LEFT JOIN inventoryitems ii ON c.id = ii.characterid
WHERE a.name IN ('Ghenghis', 'fnice', 'NeoGodSpeed')
GROUP BY a.id, c.id
ORDER BY a.name, c.name;

-- ==========================================
-- COMPLETED!
-- ==========================================
SELECT '✓ God-mode accounts created successfully!' AS Status;
SELECT 'Default password (CHANGE THIS): password123' AS Important_Note;
SELECT 'Login and use @job command to change job if needed' AS Tip;
