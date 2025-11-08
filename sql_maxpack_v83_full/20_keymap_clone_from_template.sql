USE cosmicms;

SET @CHAR_NAME     := 'NeoGODspeed'; -- target
SET @TEMPLATE_NAME := 'Admin';       -- source with working keymap

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @TCID := (SELECT id FROM characters WHERE name = @TEMPLATE_NAME);

SELECT @CID AS target_id, @TCID AS template_id;

DELETE FROM keymap WHERE characterid = @CID;

INSERT INTO keymap (characterid, `key`, type, action)
SELECT @CID, `key`, type, action
FROM keymap
WHERE characterid = @TCID;
