-- 40_items_endgame_pack.sql
-- Give an endgame gear pack + consumables to one character.
-- Assumes HeavenMS-style inventoryitems/inventoryequipment schema.

USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_character_id;

DO CASE WHEN @CID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Target character not found.';
END CASE;

-- Optional: wipe old gear for a clean template
DELETE ie FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = @CID;

DELETE FROM inventoryitems
WHERE characterid = @CID;

-- Example: godly sword equipped in weapon slot (-11)
INSERT INTO inventoryitems
(characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type)
VALUES
(@CID, 1302152, 1, -11, 1, 'MAX', -1, 0, -1, 0);

SET @WEAPON_IID := LAST_INSERT_ID();

INSERT INTO inventoryequipment
(inventoryitemid, upgradeslots, level,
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

-- Example: add consumables & stars to USE inventory
INSERT INTO inventoryitems
(characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type)
VALUES
(@CID, 2000005, 2, 1, 30000, 'MAX', -1, 0, -1, 0), -- Power Elixir
(@CID, 2000006, 2, 2, 30000, 'MAX', -1, 0, -1, 0), -- Ginger Ale
(@CID, 2070018, 2, 3, 2000,  'MAX', -1, 0, -1, 0); -- Balanced Fury (verify ID)
