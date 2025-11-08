USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT 'CHARACTER CORE' AS section;
SELECT * FROM characters WHERE id = @CID;

SELECT 'SKILLS' AS section;
SELECT * FROM skills WHERE characterid = @CID ORDER BY skillid;

SELECT 'KEYMAP' AS section;
SELECT * FROM keymap WHERE characterid = @CID ORDER BY `key`;

SELECT 'ITEMS (first 50)' AS section;
SELECT * FROM inventoryitems WHERE characterid = @CID ORDER BY inventorytype, position LIMIT 50;

SELECT 'EQUIPS (by inventoryitemid)' AS section;
SELECT * FROM inventoryequipment WHERE inventoryitemid IN
  (SELECT inventoryitemid FROM inventoryitems WHERE characterid = @CID)
ORDER BY inventoryitemid;
