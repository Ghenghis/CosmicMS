-- starter-gear-set.sql
-- Grant a basic gear set to a character.
-- Placeholders: @CHAR_NAME@
-- Adjust inventory table/columns and item IDs to your fork.
-- Common schema guess: characters(id,name), inventoryitems(characterid,itemid,inventorytype,position,quantity,owner)

SET @CHAR := (SELECT id FROM characters WHERE name='@CHAR_NAME@' LIMIT 1);

-- Hat (itemid 1002000), Equip type = 1, position = 1
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@CHAR, 1002000, 1, 1, 1, 'starter');

-- Overall (1050000), position = 2
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@CHAR, 1050000, 1, 2, 1, 'starter');

-- Shoes (1072000), position = 3
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@CHAR, 1072000, 1, 3, 1, 'starter');

-- Weapon (1302000), position = 11
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@CHAR, 1302000, 1, 11, 1, 'starter');

-- Potions in USE tab (inventorytype=2); position negative for stacked slots if your fork requires
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner)
VALUES (@CHAR, 2000001, 2, -1, 50, 'starter'); -- Orange Potion x50
