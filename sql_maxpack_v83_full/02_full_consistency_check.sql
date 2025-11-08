USE cosmicms;

SELECT '=== CHARACTERS WITH BAD SP FORMAT (not 10 groups) ===' AS info;
SELECT id, name, sp
FROM characters
WHERE sp IS NOT NULL
  AND (LENGTH(sp) - LENGTH(REPLACE(sp, ',', ''))) <> 9;

SELECT '=== CHARS WITH INVALID MAP (<10000) ===' AS info;
SELECT id, name, map, spawnpoint
FROM characters
WHERE map < 10000;

SELECT '=== CHARS WITH ZERO KEYMAP ENTRIES ===' AS info;
SELECT c.id, c.name
FROM characters c
LEFT JOIN keymap k ON k.characterid = c.id
GROUP BY c.id
HAVING COUNT(k.key) = 0
LIMIT 100;

SELECT '=== ORPHAN INVENTORYEQUIPMENT ROWS ===' AS info;
SELECT ie.inventoryequipmentid, ie.inventoryitemid
FROM inventoryequipment ie
LEFT JOIN inventoryitems ii ON ii.inventoryitemid = ie.inventoryitemid
WHERE ii.inventoryitemid IS NULL
LIMIT 100;
