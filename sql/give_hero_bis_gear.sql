-- Give Hero BIS Gear + Consumables + Stars
-- For character: NeoGODspeed
USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);

-- Clean existing inventory (optional - comment out if you want to keep current items)
DELETE ie FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = @CID;
DELETE FROM inventoryitems WHERE characterid = @CID;

-- ==========================================
-- EQUIPS (Equipped = negative position, BIS for Hero v83)
-- ==========================================

-- 1) WEAPON: Dragon Carabella (1402047) or Elemental Wand 7 (1432018) - using Stonetooth Sword
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1402039, 1, -11, 1, 'BIS', -1, 0, -1, 0, '');
SET @WEAPON := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@WEAPON, 7, 0, 50, 0, 0, 0, 500, 0, 120, 0, 150, 0, 30, 0, 0, 10, 5, 1, 0);

-- 2) HAT: Zakum Helmet (1002357)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1002357, 1, -1, 1, 'BIS', -1, 0, -1, 0, '');
SET @HAT := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@HAT, 0, 0, 15, 15, 15, 15, 250, 250, 15, 15, 150, 150, 10, 10, 0, 0, 0, 1, 0);

-- 3) OVERALL: Brown Jangoon Armor (1051098) or Bloody Chainmail (1040103)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1051098, 1, -5, 1, 'BIS', -1, 0, -1, 0, '');
SET @OVERALL := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@OVERALL, 7, 0, 30, 0, 0, 0, 300, 0, 10, 0, 200, 0, 15, 0, 0, 5, 3, 1, 0);

-- 4) SHOES: Dark Snowshoes (1072238)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1072238, 1, -7, 1, 'BIS', -1, 0, -1, 0, '');
SET @SHOES := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@SHOES, 7, 0, 10, 10, 0, 0, 0, 0, 5, 0, 100, 0, 10, 10, 0, 10, 5, 1, 0);

-- 5) GLOVES: Work Gloves (1082149)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1082149, 1, -9, 1, 'BIS', -1, 0, -1, 0, '');
SET @GLOVES := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@GLOVES, 7, 0, 15, 0, 0, 0, 0, 0, 15, 0, 80, 0, 10, 0, 0, 0, 0, 1, 0);

-- 6) CAPE: Pink Adventurer Cape (1102041)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1102041, 1, -10, 1, 'BIS', -1, 0, -1, 0, '');
SET @CAPE := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@CAPE, 5, 0, 10, 10, 10, 10, 0, 0, 5, 5, 80, 80, 8, 8, 0, 0, 0, 1, 0);

-- 7) SHIELD: Maple Shield (1092030)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1092030, 1, -10, 1, 'BIS', -1, 0, -1, 0, '');
SET @SHIELD := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@SHIELD, 7, 0, 12, 12, 12, 12, 0, 0, 12, 12, 200, 200, 0, 0, 0, 0, 0, 1, 0);

-- 8) EARRINGS: Silver Earrings (1032013)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1032013, 1, -3, 1, 'BIS', -1, 0, -1, 0, '');
SET @EARRING := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@EARRING, 3, 0, 5, 5, 5, 5, 50, 50, 3, 3, 0, 0, 5, 5, 0, 0, 0, 1, 0);

-- 9) PENDANT: Horntail Necklace (1122000)
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES (@CID, 1122000, 1, -17, 1, 'BIS', -1, 0, -1, 0, '');
SET @PENDANT := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES (@PENDANT, 0, 0, 8, 8, 8, 8, 150, 150, 8, 8, 80, 80, 10, 10, 0, 0, 0, 1, 0);

-- 10-13) RINGS (4 slots: -12, -13, -15, -16): Onyx Rings
INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES 
(@CID, 1112413, 1, -12, 1, 'BIS', -1, 0, -1, 0, ''),
(@CID, 1112413, 1, -13, 1, 'BIS', -1, 0, -1, 0, ''),
(@CID, 1112413, 1, -15, 1, 'BIS', -1, 0, -1, 0, ''),
(@CID, 1112413, 1, -16, 1, 'BIS', -1, 0, -1, 0, '');
SET @R1 := LAST_INSERT_ID();
INSERT INTO inventoryequipment (inventoryitemid, upgradeslots, `level`, str, dex, `int`, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicioushammers)
VALUES 
(@R1, 0, 0, 5, 5, 5, 5, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(@R1+1, 0, 0, 5, 5, 5, 5, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(@R1+2, 0, 0, 5, 5, 5, 5, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(@R1+3, 0, 0, 5, 5, 5, 5, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0);

-- ==========================================
-- CONSUMABLES (inventorytype=2, position=positive bag slots)
-- ==========================================

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES
-- Potions
(@CID, 2000005, 2, 1, 30000, 'MAX', -1, 0, -1, 0, ''),  -- Power Elixir
(@CID, 2000006, 2, 2, 30000, 'MAX', -1, 0, -1, 0, ''),  -- Mana Elixir
(@CID, 2022179, 2, 3, 1000, 'MAX', -1, 0, -1, 0, ''),   -- Onyx Apple (boss drop HP/MP 3000/1000)
(@CID, 2022181, 2, 4, 1000, 'MAX', -1, 0, -1, 0, ''),   -- Unripe Onyx Apple
(@CID, 2000004, 2, 5, 10000, 'MAX', -1, 0, -1, 0, ''),  -- Elixir
(@CID, 2000003, 2, 6, 10000, 'MAX', -1, 0, -1, 0, ''),  -- Blue Potion

-- Scrolls (examples)
(@CID, 2043301, 2, 10, 100, 'MAX', -1, 0, -1, 0, ''),   -- Scroll for Sword ATK 60%
(@CID, 2044301, 2, 11, 100, 'MAX', -1, 0, -1, 0, ''),   -- Scroll for Two-Handed Sword ATK 60%
(@CID, 2040301, 2, 12, 100, 'MAX', -1, 0, -1, 0, ''),   -- Scroll for Helmet DEF 60%
(@CID, 2049100, 2, 13, 50, 'MAX', -1, 0, -1, 0, ''),    -- Chaos Scroll 60%

-- Summoning rocks / teleport
(@CID, 2030000, 2, 20, 100, 'MAX', -1, 0, -1, 0, ''),   -- Return Scroll (Nearest Town)
(@CID, 2030100, 2, 21, 100, 'MAX', -1, 0, -1, 0, ''),   -- Return Scroll (Sleepywood)
(@CID, 5040000, 2, 22, 10, 'MAX', -1, 0, -1, 0, '');    -- Teleport Rock

-- ==========================================
-- ETC / CASH (inventorytype=4 for etc, 5 for cash)
-- ==========================================

INSERT INTO inventoryitems (characterid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, type, giftFrom)
VALUES
(@CID, 4001126, 4, 1, 1000, 'MAX', -1, 0, -1, 0, ''),   -- White Essence (boss drop etc)
(@CID, 4000313, 4, 2, 1000, 'MAX', -1, 0, -1, 0, ''),   -- Lupin Doll (etc drop)
(@CID, 4031138, 4, 3, 100, 'MAX', -1, 0, -1, 0, '');    -- Maple Coin (event etc)

SELECT 'Hero BIS gear + consumables added!' AS status;
SELECT COUNT(*) AS total_items FROM inventoryitems WHERE characterid = @CID;
SELECT COUNT(*) AS total_equips FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = @CID;
