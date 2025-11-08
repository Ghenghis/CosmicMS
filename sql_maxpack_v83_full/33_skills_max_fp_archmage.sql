-- Max skills template for F/P Arch Mage (212)
-- NOTE: Fill/confirm skill IDs using your GM Handbook v83.
USE cosmicms;
SET @CHAR_NAME := 'CHANGE_ME';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_id;

DELETE FROM skills WHERE characterid = @CID;

-- Beginner
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1000, 3, 3),
(@CID, 1001, 3, 3),
(@CID, 1002, 3, 3);

-- TODO: Add full F/P Arch Mage (212) skill list here with correct IDs and caps.
-- Example pattern:
-- INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
-- (@CID, <skillid>, <max>, <max>),
-- (@CID, <skillid>, <max>, <max>);
