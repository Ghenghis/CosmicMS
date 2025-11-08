USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

-- Example utility items (edit IDs/rules per your source)
INSERT INTO inventoryitems
  (type, characterid, accountid, itemid, inventorytype, position,
   quantity, owner, petid, flag, expiration, giftFrom)
VALUES
  (0, @CID, @AID, 5041000, 2,  5, 100, 'MaxPack', -1, 0, -1, ''), -- VIP Tele Rock
  (0, @CID, @AID, 5510000, 2,  6, 50,  'MaxPack', -1, 0, -1, ''); -- Wheel of Destiny
