USE cosmicms;

-- Only works if you have an inventoryslot-style table.
-- Adjust table/columns to your schema if different.

SET @CHAR_NAME     := 'NeoGODspeed';
SET @TEMPLATE_NAME := 'Admin';

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @TCID := (SELECT id FROM characters WHERE name = @TEMPLATE_NAME);

-- Example for table 'inventoryslot(characterid,equip,`use`,setup,etc,cash)'
-- If your schema differs, edit before running.
INSERT INTO inventoryslot (characterid, equip, `use`, setup, etc, cash)
SELECT @CID, equip, `use`, setup, etc, cash
FROM inventoryslot
WHERE characterid = @TCID
  AND NOT EXISTS (
    SELECT 1 FROM inventoryslot WHERE characterid = @CID
  );
