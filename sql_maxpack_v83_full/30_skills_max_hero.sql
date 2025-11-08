-- Max skills for Hero (112)
USE cosmicms;
SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS hero_id;

DELETE FROM skills WHERE characterid = @CID;

-- Beginner
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1000, 3, 3),
(@CID, 1001, 3, 3),
(@CID, 1002, 3, 3);

-- Hero line (IDs based on common v83; adjust to your GM Handbook)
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
