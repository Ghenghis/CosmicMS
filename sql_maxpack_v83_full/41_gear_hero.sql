USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

SELECT @CID AS target_id, @AID AS account_id;

-- Append-on: does NOT wipe, only adds.

-- Example: Hero 1h sword + shield style set (IDs are examples, adjust).
-- 1) Weapon
INSERT INTO inventoryitems
  (type, characterid, accountid, itemid, inventorytype, position,
   quantity, owner, petid, flag, expiration, giftFrom)
VALUES
  (0, @CID, @AID, 1302152, 1, -11,
   1, 'HeroSet', -1, 0, -1, '');

SET @HWID := LAST_INSERT_ID();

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
  (@HWID, 7, 0,
   80, 40, 0, 40,
   500, 0,
   180, 0,
   150, 150,
   30, 30,
   30, 10, 10,
   1, 0, 1, 0, -1);
