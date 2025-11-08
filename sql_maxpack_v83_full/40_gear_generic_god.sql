USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

SELECT @CID AS target_id, @AID AS account_id;

-- Wipe existing items for this char (optional)
DELETE ie FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = @CID;

DELETE FROM inventoryitems WHERE characterid = @CID;

-- Helper macro: insert an equip & stats
-- Example IDs are placeholders; replace with IDs from your GM Handbook.

-- Weapon (equipped in slot -11)
INSERT INTO inventoryitems
  (type, characterid, accountid, itemid, inventorytype, position,
   quantity, owner, petid, flag, expiration, giftFrom)
VALUES
  (0, @CID, @AID, 1302152, 1, -11,
   1, 'MaxPack', -1, 0, -1, '');

SET @WID := LAST_INSERT_ID();

INSERT INTO inventoryequipment
  (inventoryitemid, upgradeslots, level,
   str, dex, `int`, luk,
   hp, mp,
   watk, matk,
   wdef, mdef,
   acc, avoid,
   hands, speed, jump,
   locked, vicious, itemlevel, itemexp, ringid)
VALUES
  (@WID, 7, 0,
   100, 100, 100, 100,
   1000, 1000,
   200, 0,
   200, 200,
   50, 50,
   40, 20, 20,
   1, 0, 1, 0, -1);

-- Add more pieces similarly (hat -1, overall -5, shoes -7, gloves -9, cape -10).
