USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

-- Add standard consumables into USE inventory (inventorytype = 2)
INSERT INTO inventoryitems
  (type, characterid, accountid, itemid, inventorytype, position,
   quantity, owner, petid, flag, expiration, giftFrom)
VALUES
  (0, @CID, @AID, 2000005, 2,  1, 30000, 'MaxPack', -1, 0, -1, ''), -- Power Elixir
  (0, @CID, @AID, 2000006, 2,  2, 30000, 'MaxPack', -1, 0, -1, ''), -- Ginger Ale
  (0, @CID, @AID, 2022179, 2,  3, 1000,  'MaxPack', -1, 0, -1, ''), -- Onyx Apple
  (0, @CID, @AID, 2030007, 2,  4, 500,   'MaxPack', -1, 0, -1, ''); -- Teleport Rock
