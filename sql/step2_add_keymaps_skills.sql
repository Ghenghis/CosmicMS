-- ==========================================
-- STEP 2: Add Keymaps and Skills
-- ==========================================
-- Adds keyboard bindings and maxed Hero skills
-- ==========================================

USE cosmicms;

-- Get the character ID we just created
SET @char_id = (SELECT id FROM characters WHERE name = 'MaxedHero' ORDER BY id DESC LIMIT 1);

SELECT CONCAT('Adding keymaps and skills for character ID: ', @char_id) as '';

-- Add keymaps (copy from working Admin)
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @char_id, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1;

-- Add MAXED HERO SKILLS (following safe limits)
INSERT INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
VALUES
    -- Beginner skills
    (@char_id, 1001003, 8, 8, -1),      -- Recovery
    (@char_id, 1000002, 8, 8, -1),      -- Nimble Feet
    (@char_id, 1001005, 1, 1, -1),      -- Echo of Hero
    
    -- 1st Job Warrior
    (@char_id, 1000001, 16, 16, -1),    -- Improving Max HP Increase
    (@char_id, 1001004, 20, 20, -1),    -- Iron Body
    (@char_id, 1000000, 20, 20, -1),    -- Improved MaxHP Increase (FIXED duplicate)
    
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
    (@char_id, 1111005, 20, 20, -1),    -- Coma (Sword)
    (@char_id, 1111006, 30, 30, -1),    -- Armor Crash
    (@char_id, 1111008, 20, 20, -1),    -- Shout
    
    -- 4th Job Hero (ALL MAXED!)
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
SELECT '✓ STEP 2: KEYMAPS & SKILLS ADDED!';
SELECT '==========================================';
SELECT CONCAT('Character: ', @char_id) as '';
SELECT CONCAT('Keymaps: ', (SELECT COUNT(*) FROM keymap WHERE characterid = @char_id)) as '';
SELECT CONCAT('Skills: ', (SELECT COUNT(*) FROM skills WHERE characterid = @char_id)) as '';
SELECT '==========================================';
SELECT '';
SELECT 'Character is now ready to test in-game!';
SELECT 'Login to fnice account and select MaxedHero.';
SELECT '==========================================';
