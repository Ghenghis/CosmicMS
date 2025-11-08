USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SELECT @CID AS target_id;

DELETE FROM skills WHERE characterid = @CID;
