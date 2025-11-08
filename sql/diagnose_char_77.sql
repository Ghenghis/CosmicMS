-- Diagnose MaxedHero (id 77)
USE cosmicms;

SELECT '=== CHARACTERS ROW (id=77) ===';
SELECT * FROM characters WHERE id = 77;

SELECT '=== CHARACTERS COLUMNS ===';
SHOW COLUMNS FROM characters;

SELECT '=== COUNTS ===';
SELECT 
  (SELECT COUNT(*) FROM keymap WHERE characterid=77) AS keymaps,
  (SELECT COUNT(*) FROM skills WHERE characterid=77) AS skills,
  (SELECT COUNT(*) FROM inventoryitems WHERE characterid=77) AS items_count
;

SELECT '=== TABLES STARTING WITH inventory ===';
SHOW TABLES LIKE 'inventory%';

SELECT '=== INVENTORY TABLE STRUCTURES ===';
SHOW COLUMNS FROM inventory;
SHOW COLUMNS FROM inventoryitems;
SHOW COLUMNS FROM inventoryequipment;

SELECT '=== INVENTORY BASE ROWS FOR id=77 ===';
SELECT * FROM inventory WHERE characterid=77;

SELECT '=== ADMIN HAIR/FACE FOR REFERENCE (id=1) ===';
SELECT hair, face FROM characters WHERE id=1;

SELECT '=== MAXEDHERO HAIR/FACE ===';
SELECT hair, face FROM characters WHERE id=77;
