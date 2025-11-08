-- Check for issues that cause crash when loading character
USE cosmicms;

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

SELECT '=== CHARACTER INVENTORY CHECK ===';
SELECT 
    c.name,
    COUNT(DISTINCT i.inventorytype) as inventory_types,
    COUNT(i.itemid) as total_items
FROM characters c
LEFT JOIN inventoryitems i ON c.id = i.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 5;

SELECT '';
SELECT '=== SKILLS CHECK ===';
SELECT 
    c.name,
    COUNT(s.skillid) as skill_count
FROM characters c
LEFT JOIN skills s ON c.id = s.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 5;

SELECT '';
SELECT '=== QUESTS CHECK ===';
SELECT 
    c.name,
    COUNT(q.questid) as quest_count
FROM characters c
LEFT JOIN queststatus q ON c.characterid = q.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 5;

SELECT '';
SELECT '=== CHECKING FOR NULL/INVALID SPAWN POINTS ===';
SELECT 
    c.name,
    c.map,
    c.spawnpoint,
    CASE 
        WHEN c.map IS NULL THEN 'NULL MAP - WILL CRASH!'
        WHEN c.map = 0 THEN 'INVALID MAP (0) - WILL CRASH!'
        WHEN c.spawnpoint IS NULL THEN 'NULL SPAWN'
        ELSE 'OK'
    END as status
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 5;

SELECT '';
SELECT '=== CHECKING STORAGE/MOUNT ===';
SELECT 
    c.name,
    c.storageslots,
    c.mountlevel,
    c.mountexp,
    c.mounttiredness
FROM characters c
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
LIMIT 5;
