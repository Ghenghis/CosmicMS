-- 36_skills_max_nightlord.sql
-- Max-skill template for Night Lord (412).
-- USE: Set @CHAR_NAME to an existing character of that job, then run.

USE cosmicms;

SET @CHAR_NAME := 'CHANGE_ME_Night_Lord_(412)';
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

-- TODO: Fill with correct Night Lord skill IDs.

