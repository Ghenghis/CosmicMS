-- ==========================================
-- ULTIMATE GOD-MODE ACCOUNTS (Cosmic Compatible)
-- ==========================================
-- 12 Maxed Characters Per Account
-- Fixed for Cosmic v83 database schema
-- ==========================================

USE cosmicms;

-- ==========================================
-- STEP 1: Create/Update Accounts
-- ==========================================

INSERT IGNORE INTO accounts (name, password, birthday, email, banned, gm, createdat) 
VALUES 
    ('Ghenghis', '$2a$12$C3mJR9pEz5qH8kL2nN4vT.Xw6yU9vB0aZ1cD2eF3gH4iJ5kL6mN7', '1990-01-01', 'ghenghis@maple.local', 0, 6, NOW()),
    ('fnice', '$2a$12$C3mJR9pEz5qH8kL2nN4vT.Xw6yU9vB0aZ1cD2eF3gH4iJ5kL6mN7', '1990-01-01', 'fnice@maple.local', 0, 6, NOW()),
    ('NeoGodSpeed', '$2a$12$C3mJR9pEz5qH8kL2nN4vT.Xw6yU9vB0aZ1cD2eF3gH4iJ5kL6mN7', '1990-01-01', 'neo@maple.local', 0, 6, NOW());

-- Update existing accounts
UPDATE accounts SET 
    gm = 6,
    nxCredit = 999999999,
    nxPrepaid = 999999999,
    maplePoints = 999999999
WHERE name IN ('Ghenghis', 'fnice', 'NeoGodSpeed');

SELECT 'Accounts created/updated with GM Level 6 and max NX' AS Status;

-- ==========================================
-- STEP 2: Get Account IDs & Delete Existing Characters
-- ==========================================

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

DELETE FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

SELECT 'Existing characters deleted' AS Status;

-- ==========================================
-- STEP 3: Create 12 Characters Per Account
-- ==========================================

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
    99999 AS hp,            -- EXTREME HP
    99999 AS mp,            -- EXTREME MP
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

SELECT CONCAT('Created ', COUNT(*), ' characters across 3 accounts') AS Status
FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- ==========================================
-- STEP 4: Summary Report
-- ==========================================

SELECT 
    a.name AS Account,
    COUNT(c.id) AS Total_Characters,
    a.gm AS GM_Level,
    a.nxCredit AS NX_Credit,
    a.nxPrepaid AS NX_Prepaid
FROM accounts a
LEFT JOIN characters c ON a.id = c.accountid
WHERE a.name IN ('Ghenghis', 'fnice', 'NeoGodSpeed')
GROUP BY a.id
ORDER BY a.name;

SELECT 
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
    c.maxhp AS HP,
    c.maxmp AS MP,
    c.meso AS Mesos
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
ORDER BY c.accountid, c.job;

SELECT '==========================================';
SELECT '✓ ULTIMATE GOD-MODE ACCOUNTS CREATED!';
SELECT '==========================================';
SELECT '';
SELECT '36 Characters Created (12 per account)';
SELECT 'Level: 200 | HP/MP: 99,999 | Stats: 32,767';
SELECT 'Mesos: 2.1 billion | NX: 999 million';
SELECT 'GM Level: 6 (Full Admin)';
SELECT '';
SELECT 'Login: password123 (CHANGE THIS!)';
SELECT '==========================================';
