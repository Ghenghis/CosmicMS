-- 30_skills_max_hero.sql
-- Maxed skill set for Hero (112). Uses INSERT IGNORE to avoid dupes.
USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);
SELECT @CID AS hero_id;

-- Optional: wipe prior skills for clean slate
-- DELETE FROM skills WHERE characterid = @CID;

-- Beginner skills (IDs consistent with your earlier successful inserts)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration) VALUES
(@CID, 1001003, 8, 8, -1),      -- Recovery
(@CID, 1000002, 8, 8, -1),      -- Nimble Feet
(@CID, 1001005, 1, 1, -1);      -- Echo of Hero

-- 1st Job Warrior
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration) VALUES
(@CID, 1000001, 16, 16, -1),    -- Improving Max HP Increase
(@CID, 1001004, 20, 20, -1),    -- Iron Body
(@CID, 1000000, 20, 20, -1);    -- Improved MaxHP Increase

-- 2nd Job Fighter
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration) VALUES
(@CID, 1100001, 20, 20, -1),    -- Sword Mastery
(@CID, 1100002, 20, 20, -1),    -- Axe Mastery
(@CID, 1101004, 20, 20, -1),    -- Sword Booster
(@CID, 1101005, 20, 20, -1),    -- Axe Booster
(@CID, 1101006, 20, 20, -1),    -- Rage
(@CID, 1101007, 20, 20, -1);    -- Power Guard

-- 3rd Job Crusader
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration) VALUES
(@CID, 1110000, 20, 20, -1),    -- Improving MP Recovery
(@CID, 1110001, 20, 20, -1),    -- Shield Mastery
(@CID, 1111002, 30, 30, -1),    -- Combo Attack
(@CID, 1111003, 20, 20, -1),    -- Panic
(@CID, 1111005, 20, 20, -1),    -- Coma (Sword)
(@CID, 1111006, 30, 30, -1),    -- Armor Crash
(@CID, 1111008, 20, 20, -1);    -- Shout

-- 4th Job Hero
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration) VALUES
(@CID, 1120003, 10, 10, -1),    -- Advanced Combo Attack
(@CID, 1120004, 30, 30, -1),    -- Sword Mastery
(@CID, 1120005, 30, 30, -1),    -- Axe Mastery
(@CID, 1121000, 20, 20, -1),    -- Maple Warrior
(@CID, 1121001, 30, 30, -1),    -- Monster Magnet
(@CID, 1121002, 30, 30, -1),    -- Power Stance
(@CID, 1121006, 30, 30, -1),    -- Rush
(@CID, 1121008, 30, 30, -1),    -- Brandish
(@CID, 1121010, 30, 30, -1),    -- Enrage
(@CID, 1121011, 30, 30, -1);    -- Hero's Will
