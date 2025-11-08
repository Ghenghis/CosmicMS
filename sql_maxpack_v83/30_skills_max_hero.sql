-- 30_skills_max_hero.sql
-- Max-skill template for Hero (112).
-- USE: Set @CHAR_NAME to an existing character of that job, then run.

USE cosmicms;

SET @CHAR_NAME := 'CHANGE_ME_Hero_(112)';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_character_id;

DO CASE WHEN @CID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Target character not found.';
END CASE;

-- Wipe existing skills (optional; comment out if you only want to top-up)
DELETE FROM skills WHERE characterid = @CID;

-- Beginner / Common skills (adjust to your server's IDs)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1000, 3, 3),
(@CID, 1001, 3, 3),
(@CID, 1002, 3, 3);

-- Job-specific skills below:

INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1100000, 20, 20),
(@CID, 1100001, 20, 20),
(@CID, 1100002, 30, 30),
(@CID, 1101004, 20, 20),
(@CID, 1101005, 20, 20),
(@CID, 1110000, 30, 30),
(@CID, 1110001, 30, 30),
(@CID, 1111002, 30, 30),
(@CID, 1111003, 30, 30),
(@CID, 1111006, 30, 30),
(@CID, 1120003, 30, 30),
(@CID, 1120004, 30, 30),
(@CID, 1120005, 30, 30),
(@CID, 1121000, 30, 30),
(@CID, 1121001, 30, 30),
(@CID, 1121002, 30, 30),
(@CID, 1121006, 30, 30),
(@CID, 1121008, 30, 30),
(@CID, 1121010, 30, 30),
(@CID, 1121011, 5, 5);

