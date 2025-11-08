-- 40_items_endgame_pack.sql
-- Give safe BIS-style items to a character (HeavenMS/Cosmic-style tables)
-- NOTE: Ensure your inventoryitems has a NOT NULL 'type' column; we set it explicitly.
USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);
SELECT @CID AS target_character_id;

-- OPTIONAL: clean existing items for this character
-- DELETE ie FROM inventoryequipment ie
-- JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
-- WHERE ii.characterid = @CID;
-- DELETE FROM inventoryitems WHERE characterid = @CID;

-- 1) Weapon equipped in slot -11 (example ID, replace using your GM Handbook)
INSERT INTO inventoryitems
(characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type)
VALUES
(@CID, 1302152, 1, -11, 1, 'MAX', -1, 0, -1, 0);
SET @WEAPON_IID := LAST_INSERT_ID();

INSERT INTO inventoryequipment
(inventoryitemid, upgradeslots, `level`,
 str, dex, `int`, luk,
 hp, mp,
 watk, matk,
 wdef, mdef,
 acc, avoid,
 hands, speed, jump,
 locked, vicioushammers)
VALUES
(@WEAPON_IID, 7, 0,
 100, 100, 100, 100,
 1000, 1000,
 200, 0,
 200, 200,
 50, 50,
 40, 20, 20,
 1, 0);

-- 2) Consumables (bag positions 1..3)
INSERT INTO inventoryitems
(characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type)
VALUES
(@CID, 2000005, 2, 1, 30000, 'MAX', -1, 0, -1, 0), -- Power Elixir
(@CID, 2000006, 2, 2, 30000, 'MAX', -1, 0, -1, 0), -- Ginger Ale / similar
(@CID, 2070018, 2, 3, 2000,  'MAX', -1, 0, -1, 0); -- Balanced Fury (confirm ID)

-- NOTE: Add more equips by copying the weapon block, changing itemid and position (-1 hat, -5 overall, -7 shoes, -9 gloves, -10 cape, -17 pendant, rings etc.)
