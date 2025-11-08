-- ==========================================
-- CREATE ADMIN ACCOUNT FOR TESTING
-- ==========================================
-- Creates separate admin account to test maxed stats
-- Keeps NeoGODspeed account untouched
-- ==========================================

USE cosmicms;

-- Create TestAdmin account with more character slots
INSERT INTO accounts (name, password, email, birthday, gender, loggedin, lastlogin, createdat, banned, banreason, gm, macs, nxCredit, maplePoint, nxPrepaid, characterslots, tos, webadmin, nick, mute, email_code, forumaccid, ip)
VALUES ('TestAdmin', SHA1('admin123'), 'admin@test.com', '2000-01-01', 0, 0, '2025-01-01 00:00:00', NOW(), 0, '', 6, '', 999999999, 999999999, 999999999, 15, 1, 6, '', 0, '', 0, '127.0.0.1');

SET @admin_id = LAST_INSERT_ID();

-- Create ONE test character - exact copy of working Admin character
INSERT INTO characters (
    accountid, world, name, level, exp, gachaexp, str, dex, luk, `int`, hp, mp, maxhp, maxmp,
    meso, hpMpUsed, job, skincolor, gender, fame, hair, face, ap, sp, map, spawnpoint,
    gm, party, buddyCapacity, createdate, equipslots, useslots, setupslots, etcslots, monsterbookcover,
    subcategory, rankMove, jobRankMove, marriageRing, jailExpire, mountlevel, mountexp, mounttiredness
)
SELECT
    @admin_id,
    world, 
    'AdminHero',
    level, exp, gachaexp, str, dex, luk, `int`, hp, mp, maxhp, maxmp,
    meso, hpMpUsed, job, skincolor, gender, fame, hair, face, ap, sp, map, spawnpoint,
    gm, party, buddyCapacity, NOW(), equipslots, useslots, setupslots, etcslots, monsterbookcover,
    subcategory, rankMove, jobRankMove, marriageRing, jailExpire, mountlevel, mountexp, mounttiredness
FROM characters
WHERE id = 1
LIMIT 1;

SET @char_id = LAST_INSERT_ID();

-- Copy keymap from working Admin
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @char_id, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1;

-- Copy skills from working Admin
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
SELECT @char_id, skillid, skilllevel, masterlevel, expiration
FROM skills
WHERE characterid = 1;

SELECT '==========================================';
SELECT '✓ ADMIN ACCOUNT CREATED FOR TESTING!';
SELECT '==========================================';
SELECT 'Account: TestAdmin';
SELECT 'Password: admin123';
SELECT 'Character: AdminHero';
SELECT 'Character Slots: 15';
SELECT 'GM Level: 6';
SELECT 'NX: 999,999,999';
SELECT '==========================================';
SELECT '';
SELECT 'fnice account and NeoGODspeed are UNTOUCHED!';
SELECT 'Use TestAdmin for testing max stats safely.';
SELECT '==========================================';

-- Show both accounts
SELECT '';
SELECT '=== ALL ACCOUNTS ===';
SELECT 
    a.id,
    a.name,
    a.gm,
    a.characterslots,
    (SELECT COUNT(*) FROM characters WHERE accountid = a.id) as char_count
FROM accounts a
WHERE a.name IN ('fnice', 'TestAdmin', 'Admin')
ORDER BY a.id;
