-- 20_keymap_clone_from_template.sql
USE cosmicms;

-- CONFIGURE
SET @CHAR_NAME     := 'NeoGODspeed';
SET @TEMPLATE_NAME := 'Admin';

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);
SET @TCID := (SELECT id FROM characters WHERE name = @TEMPLATE_NAME LIMIT 1);

-- Clean existing keymap (optional)
DELETE FROM keymap WHERE characterid = @CID;

-- Clone from template
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @CID, `key`, `type`, `action`
FROM keymap
WHERE characterid = @TCID;
