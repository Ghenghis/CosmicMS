USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

-- Character core stats
SELECT '=== CHARACTER CORE ===' AS section;
SELECT id, name, level, job, str, dex, `int`, luk, 
       hp, mp, maxhp, maxmp, meso, gm, map, spawnpoint, sp
FROM characters WHERE id = @CID;

-- Counts
SELECT '=== COUNTS ===' AS section;
SELECT 
  (SELECT COUNT(*) FROM keymap WHERE characterid = @CID) AS keymaps,
  (SELECT COUNT(*) FROM skills WHERE characterid = @CID) AS skills,
  (SELECT COUNT(*) FROM inventoryitems WHERE characterid = @CID) AS items,
  (SELECT COUNT(*) FROM inventoryequipment ie 
   JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid 
   WHERE ii.characterid = @CID) AS equipped_items;

-- NX Cash
SELECT '=== ACCOUNT NX ===' AS section;
SELECT name, nxCredit, maplePoint, nxPrepaid
FROM accounts WHERE id = (SELECT accountid FROM characters WHERE id = @CID);

-- Sample equipped items
SELECT '=== EQUIPPED GEAR (position < 0) ===' AS section;
SELECT ii.inventoryitemid, ii.itemid, ii.position, ii.owner,
       ie.watk, ie.str, ie.dex, ie.hp, ie.mp
FROM inventoryitems ii
LEFT JOIN inventoryequipment ie ON ii.inventoryitemid = ie.inventoryitemid
WHERE ii.characterid = @CID AND ii.position < 0
ORDER BY ii.position
LIMIT 10;

-- Sample consumables
SELECT '=== CONSUMABLES (sample) ===' AS section;
SELECT itemid, position, quantity, owner
FROM inventoryitems
WHERE characterid = @CID AND inventorytype = 2
ORDER BY position
LIMIT 10;
