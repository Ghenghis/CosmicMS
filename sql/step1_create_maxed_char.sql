-- ==========================================
-- STEP 1: Create Maxed Character (Safe Limits)
-- ==========================================
-- Following proven v83 guard rails
-- ==========================================

USE cosmicms;

-- Get fnice account ID (we'll add to existing account)
SET @account_id = (SELECT id FROM accounts WHERE name = 'fnice');

-- Create ONE maxed character with SAFE values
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
    buddyCapacity,
    createdate,
    equipslots,
    useslots,
    setupslots,
    etcslots
)
VALUES (
    @account_id,
    0,                              -- world 0
    'MaxedHero',                    -- character name
    200,                            -- ✅ MAX LEVEL
    0,                              -- exp (0 at cap)
    0,                              -- gachaexp
    32767,                          -- ✅ MAX STR (safe smallint cap)
    32767,                          -- ✅ MAX DEX
    32767,                          -- ✅ MAX LUK
    32767,                          -- ✅ MAX INT
    30000,                          -- ✅ SAFE HP (not 99,999!)
    30000,                          -- ✅ SAFE MP
    30000,                          -- ✅ SAFE maxHP
    30000,                          -- ✅ SAFE maxMP
    2000000000,                     -- ✅ SAFE meso (2 billion)
    0,                              -- hpMpUsed
    112,                            -- Hero (4th job warrior)
    0,                              -- skincolor
    0,                              -- gender (male)
    1000,                           -- fame
    30000,                          -- hair
    20000,                          -- face
    0,                              -- ✅ AP (all spent)
    '0,0,0,0,0,0,0,0,0,0',         -- ✅ SP (correct format!)
    100000000,                      -- Henesys map
    0,                              -- spawnpoint
    6,                              -- ✅ GM level 6
    20,                             -- buddyCapacity
    NOW(),                          -- createdate
    96,                             -- ✅ max equip slots
    96,                             -- ✅ max use slots
    96,                             -- ✅ max setup slots
    96                              -- ✅ max etc slots
);

SET @char_id = LAST_INSERT_ID();

SELECT '==========================================';
SELECT '✓ STEP 1: CHARACTER CREATED!';
SELECT '==========================================';
SELECT CONCAT('Character ID: ', @char_id) as '';
SELECT 'Name: MaxedHero';
SELECT 'Level: 200';
SELECT 'Stats: 32,767 (all)';
SELECT 'HP/MP: 30,000';
SELECT 'Meso: 2 billion';
SELECT 'Job: Hero (112)';
SELECT 'GM: 6';
SELECT '==========================================';
SELECT '';
SELECT 'NEXT: Add keymaps and skills...';
SELECT '==========================================';

-- Show the character
SELECT id, name, level, job, str, dex, `int`, luk, maxhp, maxmp, meso, gm, sp
FROM characters
WHERE id = @char_id;
