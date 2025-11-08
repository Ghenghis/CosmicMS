-- Simplified Hero Gear (uses actual schema columns only)
USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);

-- Clean old
DELETE ie FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = @CID;
DELETE FROM inventoryitems WHERE characterid = @CID;

-- WEAPON
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1402039, 1, -11, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 7, 0, 50, 0, 0, 0, 500, 0, 120, 0, 150, 0, 30, 0, 0, 10, 5, 1, 0);

-- HAT
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1002357, 1, -1, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 0, 0, 15, 15, 15, 15, 250, 250, 15, 15, 150, 150, 10, 10, 0, 0, 0, 1, 0);

-- OVERALL
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1051098, 1, -5, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 7, 0, 30, 0, 0, 0, 300, 0, 10, 0, 200, 0, 15, 0, 0, 5, 3, 1, 0);

-- SHOES
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1072238, 1, -7, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 7, 0, 10, 10, 0, 0, 0, 0, 5, 0, 100, 0, 10, 10, 0, 10, 5, 1, 0);

-- GLOVES
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1082149, 1, -9, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 7, 0, 15, 0, 0, 0, 0, 0, 15, 0, 80, 0, 10, 0, 0, 0, 0, 1, 0);

-- CAPE
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1102041, 1, -10, 1, 'BIS', -1, 0, -1, 0, '');
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious)
VALUES (LAST_INSERT_ID(), 5, 0, 10, 10, 10, 10, 0, 0, 5, 5, 80, 80, 8, 8, 0, 0, 0, 1, 0);

-- CONSUMABLES
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES
(@CID, 2000005, 2, 1, 30000, 'MAX', -1, 0, -1, 0, ''),  -- Power Elixir
(@CID, 2000006, 2, 2, 30000, 'MAX', -1, 0, -1, 0, ''),  -- Mana Elixir  
(@CID, 2022179, 2, 3, 1000, 'MAX', -1, 0, -1, 0, ''),   -- Onyx Apple
(@CID, 2000004, 2, 5, 10000, 'MAX', -1, 0, -1, 0, '');  -- Elixir

SELECT 'Gear added!' AS status;
SELECT COUNT(*) AS items FROM inventoryitems WHERE characterid=@CID;
