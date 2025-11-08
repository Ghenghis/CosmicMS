-- 12_inventoryslot_clone_if_exists.sql
-- If your schema has an inventoryslot (or inventoryslots) table with per-character slot caps,
-- clone from a working template character.

USE cosmicms;

SET @TABLE_EXISTS := (
  SELECT COUNT(*)
  FROM information_schema.tables
  WHERE table_schema = DATABASE()
    AND table_name = 'inventoryslot'
);

SET @CHAR_NAME     := 'NeoGODspeed';
SET @TEMPLATE_NAME := 'Admin';

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @TCID := (SELECT id FROM characters WHERE name = @TEMPLATE_NAME);

-- Only run if table exists
DO CASE WHEN @TABLE_EXISTS = 1 AND @CID IS NOT NULL AND @TCID IS NOT NULL THEN
  DELETE FROM inventoryslot WHERE characterid = @CID;
  INSERT INTO inventoryslot (characterid, equip, `use`, setup, etc, cash)
  SELECT @CID, equip, `use`, setup, etc, cash
  FROM inventoryslot
  WHERE characterid = @TCID;
END CASE;
