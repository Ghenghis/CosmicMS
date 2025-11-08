-- ==========================================
-- CREATE SAFELY MAXED ADMIN ACCOUNT
-- ==========================================
-- Following proven v83 guard rails:
-- - Max stats: 32,767 (smallint cap)
-- - Max HP/MP: 30,000 (safe limit)
-- - Max meso: 2,000,000,000 (int cap)
-- - Level: 200
-- - All skills maxed to legal limits
-- ==========================================

USE cosmicms;

-- Parameters
SET @account_name = 'MaxAdmin';
SET @password = 'max123';
SET @char_name = 'MaxHero';

-- Create maxed admin account (no 'gm' column in accounts table!)
INSERT INTO accounts (name, password, email, birthday, gender, loggedin, lastlogin, createdat, banned, banreason, macs, nxCredit, maplePoint, nxPrepaid, characterslots, tos, webadmin, nick, mute, email_code, forumaccid, ip)
VALUES (
    @account_name,
    SHA1(@password),
    'max@admin.com',
    '2000-01-01',
    0,              -- gender: male
    0,              -- not logged in
    '2025-01-01 00:00:00',
    NOW(),
    0,              -- not banned
    '',
    '',
    999999999,      -- NX Credit (under int max)
    999999999,      -- Maple Points
    999999999,      -- NX Prepaid
    15,             -- 15 character slots
    1,
    6,              -- webadmin (GM level is in characters table, not accounts!)
    '',
    0,
    '',
    0,
    '127.0.0.1'
);

SET @account_id = LAST_INSERT_ID();

-- Create MAXED character following safe limits
INSERT INTO characters (
    accountid,
    world,
    name,
    level,
    exp,
    gachaexp,
    str,
    dex,
    luk,
    `int`,
    hp,
    mp,
    maxhp,
    maxmp,
    meso,
    hpMpUsed,
    job,
    skincolor,
    gender,
    fame,
    hair,
    face,
    ap,
    sp,
    map,
    spawnpoint,
    gm,
    party,
    buddyCapacity,
    createdate,
    equipslots,
    useslots,
    setupslots,
    etcslots,
    monsterbookcover,
    subcategory,
    rankMove,
    jobRankMove,
    marriageRing,
    jailExpire,
    mountlevel,
    mountexp,
    mounttiredness
)
VALUES (
    @account_id,
    0,                              -- world 0 (Scania)
    @char_name,
    200,                            -- MAX LEVEL
    0,                              -- exp (0 at cap)
    0,
    32767,                          -- MAX STR (safe smallint cap)
    32767,                          -- MAX DEX
    32767,                          -- MAX LUK
    32767,                          -- MAX INT
    30000,                          -- SAFE HP (not 99,999!)
    30000,                          -- SAFE MP
    30000,                          -- SAFE maxHP
    30000,                          -- SAFE maxMP
    2000000000,                     -- SAFE meso (2 billion, under int cap)
    0,
    112,                            -- Hero (4th job warrior)
    0,
    0,
    1000,                           -- fame
    30000,                          -- hair
    20000,                          -- face
    0,                              -- AP (all spent)
    '0,0,0,0,0,0,0,0,0,0',         -- SP (10 zeros - use skills table instead!)
    100000000,                      -- Henesys map
    0,
    6,                              -- GM level 6
    0,
    20,                             -- buddy capacity
    NOW(),
    96,                             -- equip slots
    96,                             -- use slots
    96,                             -- setup slots
    96,                             -- etc slots
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0
);

SET @char_id = LAST_INSERT_ID();

-- Add DEFAULT KEYMAPS (copy from working Admin)
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @char_id, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1;

-- Add MAXED HERO SKILLS (4th job + important skills)
-- Following safe limits: skilllevel ≤ masterlevel ≤ 30
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
VALUES
    -- Beginner
    (@char_id, 1001003, 8, 8, -1),      -- Recovery
    (@char_id, 1000002, 8, 8, -1),      -- Nimble Feet
    (@char_id, 1001005, 1, 1, -1),      -- Echo of Hero
    
    -- 1st Job Warrior
    (@char_id, 1000001, 16, 16, -1),    -- Improving Max HP Increase
    (@char_id, 1001004, 20, 20, -1),    -- Iron Body
    (@char_id, 1001003, 20, 20, -1),    -- Power Strike
    
    -- 2nd Job Fighter
    (@char_id, 1100001, 20, 20, -1),    -- Sword Mastery
    (@char_id, 1100002, 20, 20, -1),    -- Axe Mastery
    (@char_id, 1101004, 20, 20, -1),    -- Sword Booster
    (@char_id, 1101005, 20, 20, -1),    -- Axe Booster
    (@char_id, 1101006, 20, 20, -1),    -- Rage
    (@char_id, 1101007, 20, 20, -1),    -- Power Guard
    
    -- 3rd Job Crusader
    (@char_id, 1110000, 20, 20, -1),    -- Improving MP Recovery
    (@char_id, 1110001, 20, 20, -1),    -- Shield Mastery
    (@char_id, 1111002, 30, 30, -1),    -- Combo Attack
    (@char_id, 1111003, 20, 20, -1),    -- Panic (Shout)
    (@char_id, 1111004, 20, 20, -1),    -- Coma (Axe)
    (@char_id, 1111005, 20, 20, -1),    -- Coma (Sword)
    (@char_id, 1111006, 30, 30, -1),    -- Armor Crash
    (@char_id, 1111008, 20, 20, -1),    -- Shout
    
    -- 4th Job Hero
    (@char_id, 1120003, 10, 10, -1),    -- Advanced Combo Attack
    (@char_id, 1120004, 30, 30, -1),    -- Sword Mastery
    (@char_id, 1120005, 30, 30, -1),    -- Axe Mastery
    (@char_id, 1121000, 20, 20, -1),    -- Maple Warrior
    (@char_id, 1121001, 30, 30, -1),    -- Monster Magnet
    (@char_id, 1121002, 30, 30, -1),    -- Power Stance
    (@char_id, 1121006, 30, 30, -1),    -- Rush
    (@char_id, 1121008, 30, 30, -1),    -- Brandish
    (@char_id, 1121010, 30, 30, -1),    -- Enrage
    (@char_id, 1121011, 30, 30, -1);    -- Hero's Will

SELECT '==========================================';
SELECT '✓ SAFELY MAXED ADMIN CREATED!';
SELECT '==========================================';
SELECT CONCAT('Account: ', @account_name) as '';
SELECT CONCAT('Password: ', @password) as '';
SELECT CONCAT('Character: ', @char_name) as '';
SELECT '==========================================';
SELECT 'SAFE MAXED STATS:';
SELECT '  Level: 200';
SELECT '  STR/DEX/INT/LUK: 32,767 (safe cap)';
SELECT '  HP/MP: 30,000 (safe limit)';
SELECT '  Meso: 2 billion';
SELECT '  Job: Hero (112)';
SELECT '  GM: Level 6';
SELECT '  Skills: All Hero skills maxed';
SELECT '  Keymaps: Default set';
SELECT '==========================================';
SELECT 'fnice/NeoGODspeed remains UNTOUCHED!';
SELECT '==========================================';

-- Verify
SELECT '';
SELECT '=== VERIFICATION ===';
SELECT 
    c.name,
    c.level,
    c.job,
    c.str,
    c.dex,
    c.`int`,
    c.luk,
    c.maxhp,
    c.maxmp,
    c.meso,
    c.gm,
    (SELECT COUNT(*) FROM skills WHERE characterid = c.id) as skill_count,
    (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) as keymap_count
FROM characters c
WHERE c.id = @char_id;
