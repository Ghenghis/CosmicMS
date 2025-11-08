-- wipe-inventories.sql
-- Remove all inventory items for a character by name.
-- Placeholders: @CHAR_NAME@

SET @CHAR := (SELECT id FROM characters WHERE name='@CHAR_NAME@' LIMIT 1);
DELETE FROM inventoryitems WHERE characterid = @CHAR;
