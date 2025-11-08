-- ==========================================
-- CREATE SAFELY MAXED ADMIN (SIMPLE)
-- ==========================================
-- Copies exact structure from working Admin account
-- Only modifies what's needed for maxed stats
-- ==========================================

USE cosmicms;

-- Create account by copying Admin's structure
INSERT INTO accounts (name, password, webadmin, characterslots)
VALUES ('MaxAdmin', SHA1('max123'), 6, 15);

SET @account_id = LAST_INSERT_ID();

-- Create maxed character by copying Admin but with maxed stats
INSERT INTO characters (
    accountid, world, name, level, exp, gachaexp,
    str, dex, luk, `int`, hp, mp, maxhp, maxmp, meso, hpMpUsed,
    job, skincolor, gender, fame, hair, face, ap, sp,
    map, spawnpoint, gm, buddyCapacity, createdate,
    equipslots, useslots, setupslots, etcslots
)
SELECT
    @account_id,                    -- New account ID
    world,
    'MaxHero',                      -- Character name
    200,                            -- MAXED LEVEL
    0,                              -- exp
    gachaexp,
    32767,                          -- MAXED STR
    32767,                          -- MAXED DEX
    32767,                          -- MAXED LUK
    32767,                          -- MAXED INT
    30000,                          -- SAFE HP
    30000,                          -- SAFE MP
    30000,                          -- SAFE maxHP
    30000,                          -- SAFE maxMP
    2000000000,                     -- MAXED meso (2 billion)
    hpMpUsed,
    112,                            -- Hero job
    skincolor,
    gender,
    1000,                           -- fame
    hair,
    face,
    0,                              -- AP all spent
    '0,0,0,0,0,0,0,0,0,0',         -- SP correct format
    map,
    spawnpoint,
    6,                              -- GM level 6
    buddyCapacity,
    NOW(),
    96,                             -- Max equip slots
    96,                             -- Max use slots
    96,                             -- Max setup slots
    96                              -- Max etc slots
FROM characters
WHERE id = 1;

SET @char_id = LAST_INSERT_ID();

-- Copy keymaps from working Admin
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @char_id, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1;

-- Add maxed Hero skills
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
VALUES
    -- Core beginner
    (@char_id, 1001003, 8, 8, -1),
    (@char_id, 1000002, 8, 8, -1),
    -- 4th job Hero skills (maxed)
    (@char_id, 1121000, 20, 20, -1),    -- Maple Warrior
    (@char_id, 1121002, 30, 30, -1),    -- Power Stance
    (@char_id, 1121006, 30, 30, -1),    -- Rush
    (@char_id, 1121008, 30, 30, -1),    -- Brandish
    (@char_id, 1121010, 30, 30, -1),    -- Enrage
    (@char_id, 1121011, 30, 30, -1);    -- Hero's Will

SELECT '==========================================';
SELECT '✓ MAXED ADMIN CREATED!';
SELECT '==========================================';
SELECT '';
SELECT 'Login: MaxAdmin / max123';
SELECT 'Character: MaxHero';
SELECT '';
SELECT 'Stats: 32,767 (all)';
SELECT 'HP/MP: 30,000';
SELECT 'Meso: 2 billion';
SELECT 'Level: 200';
SELECT 'Job: Hero';
SELECT 'GM: 6';
SELECT '';
SELECT 'fnice/NeoGODspeed untouched!';
SELECT '==========================================';

-- Verify
SELECT '';
SELECT c.name, c.level, c.job, c.str, c.maxhp, c.meso, c.gm,
       (SELECT COUNT(*) FROM skills WHERE characterid = c.id) as skills,
       (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) as keymaps
FROM characters c
WHERE c.id = @char_id;
