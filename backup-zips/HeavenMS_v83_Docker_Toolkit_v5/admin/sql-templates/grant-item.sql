-- Example template: grant an equip to a character by name (adjust fields to your schema)
-- Fill in placeholders:
--   @CHAR_NAME@, @ITEM_ID@, @QUANTITY@, @INVENTORY_TYPE@ (e.g., 1=equip, 2=use, 3=set-up, 4=etc, 5=cash)
-- This example assumes tables: characters(id,name), inventoryitems(characterid,itemid,inventorytype,position,quantity,owner)
-- Always backup first!

SET @char := (SELECT id FROM characters WHERE name='@CHAR_NAME@' LIMIT 1);
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@char, @ITEM_ID@, @INVENTORY_TYPE@, 1, @QUANTITY@, 'admin');
