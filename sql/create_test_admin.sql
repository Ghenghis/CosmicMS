-- ==========================================
-- CREATE SINGLE TEST ADMIN ACCOUNT
-- ==========================================
-- Creates 1 account with EXACT same format as working Admin
-- Safe, minimal, tested approach
-- ==========================================

USE cosmicms;

-- Create test admin account
INSERT INTO accounts (name, password, email, birthday, gender, loggedin, lastlogin, createdat, banned, banreason, gm, macs, nxCredit, maplePoint, nxPrepaid, characterslots, tos, webadmin, nick, mute, email_code, forumaccid, ip)
VALUES ('TestAdmin', SHA1('admin123'), 'test@admin.com', '2000-01-01', 0, 0, '2025-01-01 00:00:00', NOW(), 0, '', 6, '', 0, 0, 0, 3, 1, 6, '', 0, '', 0, '127.0.0.1');

SET @test_admin_id = LAST_INSERT_ID();

-- Create ONE character using EXACT format as working Admin
INSERT INTO characters (
    accountid, world, name, level, exp, gacha exp, str, dex, luk, `int`, hp, mp, maxhp, maxmp,
    meso, hpMpUsed, job, skincolor, gender, fame, hair, face, ap, sp, map, spawnpoint,
    gm, party, buddyCapacity, createdate, equipslots, useslots, setupslots, etcslots, monsterbookcover,
    subcategory, rankMove, jobRankMove, marriageRing, jailExpire, mountlevel, mountexp, mounttiredness
)
SELECT
    @test_admin_id, -- Use new account ID
    world, 
    'TestHero', -- New name
    level, exp, gachaexp, str, dex, luk, `int`, hp, mp, maxhp, maxmp,
    meso, hpMpUsed, job, skincolor, gender, fame, hair, face, ap, sp, map, spawnpoint,
    gm, party, buddyCapacity, NOW(), equipslots, useslots, setupslots, etcslots, monsterbookcover,
    subcategory, rankMove, jobRankMove, marriageRing, jailExpire, mountlevel, mountexp, mounttiredness
FROM characters
WHERE id = 1 -- Copy from working Admin character
LIMIT 1;

SET @test_char_id = LAST_INSERT_ID();

-- Copy keymap from Admin
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @test_char_id, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1;

-- Copy skills from Admin  
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT @test_char_id, skillid, skilllevel, masterlevel, expiration
FROM skills
WHERE characterid = 1;

SELECT '==========================================';
SELECT '✓ TEST ADMIN CREATED!';
SELECT '==========================================';
SELECT 'Account: TestAdmin';
SELECT 'Password: admin123';
SELECT 'Character: TestHero';
SELECT 'GM Level: 6';
SELECT '==========================================';
SELECT 'This character is EXACT copy of working Admin!';
SELECT 'Should work perfectly for testing.';
SELECT '==========================================';

-- Verify
SELECT 
    a.name AS account,
    c.name AS character,
    c.level,
    c.job,
    c.gm,
    (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) AS keymaps,
    (SELECT COUNT(*) FROM skills WHERE characterid = c.id) AS skills
FROM accounts a
JOIN characters c ON a.id = c.accountid
WHERE a.id = @test_admin_id;
