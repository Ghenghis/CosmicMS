-- 31_skills_max_paladin.sql
-- Max-skill template for Paladin (122).
-- USE: Set @CHAR_NAME to an existing character of that job, then run.

USE cosmicms;

SET @CHAR_NAME := 'CHANGE_ME_Paladin_(122)';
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

-- TODO: Fill with correct Paladin skill IDs (check GM Handbook v83).
-- Example pattern:
-- (@CID, 1200003, 20, 20), ...

