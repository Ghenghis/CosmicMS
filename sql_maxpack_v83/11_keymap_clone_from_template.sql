-- 11_keymap_clone_from_template.sql
-- Clone keymap from a known-good character (e.g. Admin)
-- so target has a full valid set and avoids load crashes.

USE cosmicms;

SET @CHAR_NAME     := 'NeoGODspeed'; -- target
SET @TEMPLATE_NAME := 'Admin';       -- source (must exist and work)

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @TCID := (SELECT id FROM characters WHERE name = @TEMPLATE_NAME);

SELECT @CID AS target_id, @TCID AS template_id;

DO CASE WHEN @CID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Target character not found.';
END CASE;

DO CASE WHEN @TCID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Template character not found.';
END CASE;

DELETE FROM keymap WHERE characterid = @CID;

INSERT INTO keymap (characterid, `key`, `type`, action)
SELECT @CID, `key`, `type`, action
FROM keymap
WHERE characterid = @TCID;
