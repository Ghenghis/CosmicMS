-- ==========================================
-- ADD DEFAULT KEYMAPS FOR ALL GOD CHARACTERS
-- ==========================================
-- The game CRASHES without keymap entries!
-- ==========================================

USE cosmicms;

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

-- Delete any existing keymaps
DELETE FROM keymap WHERE characterid IN (
    SELECT id FROM characters WHERE accountid IN (@ghenghis_id, @fnice_id, @neo_id)
);

-- Insert DEFAULT keymaps for each character
-- These are the standard MapleStory key bindings
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT 
    c.id,
    k.`key`,
    k.`type`,
    k.`action`
FROM characters c
CROSS JOIN (
    -- Default keymap layout
    SELECT 2 as `key`, 4 as `type`, 10 as `action` UNION ALL
    SELECT 3, 4, 12 UNION ALL
    SELECT 4, 4, 13 UNION ALL
    SELECT 5, 4, 18 UNION ALL
    SELECT 6, 4, 24 UNION ALL
    SELECT 7, 4, 21 UNION ALL
    SELECT 16, 4, 8 UNION ALL
    SELECT 17, 4, 5 UNION ALL
    SELECT 18, 4, 0 UNION ALL
    SELECT 19, 4, 4 UNION ALL
    SELECT 23, 4, 1 UNION ALL
    SELECT 25, 4, 19 UNION ALL
    SELECT 26, 4, 14 UNION ALL
    SELECT 27, 4, 15 UNION ALL
    SELECT 29, 5, 52 UNION ALL
    SELECT 31, 4, 2 UNION ALL
    SELECT 33, 4, 17 UNION ALL
    SELECT 34, 4, 11 UNION ALL
    SELECT 35, 4, 3 UNION ALL
    SELECT 37, 4, 20 UNION ALL
    SELECT 38, 4, 16 UNION ALL
    SELECT 39, 4, 9 UNION ALL
    SELECT 40, 4, 26 UNION ALL
    SELECT 41, 4, 22 UNION ALL
    SELECT 43, 4, 6 UNION ALL
    SELECT 44, 5, 53 UNION ALL
    SELECT 45, 5, 54 UNION ALL
    SELECT 46, 4, 23 UNION ALL
    SELECT 47, 4, 25 UNION ALL
    SELECT 48, 5, 56 UNION ALL
    SELECT 50, 4, 7 UNION ALL
    SELECT 56, 4, 29 UNION ALL
    SELECT 57, 4, 28 UNION ALL
    SELECT 59, 6, 100 UNION ALL
    SELECT 60, 6, 101 UNION ALL
    SELECT 61, 6, 102 UNION ALL
    SELECT 62, 6, 103 UNION ALL
    SELECT 63, 6, 104 UNION ALL
    SELECT 64, 6, 105 UNION ALL
    SELECT 65, 6, 106
) k
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id);

-- Verify
SELECT 
    c.name,
    COUNT(k.characterid) as keymap_entries
FROM characters c
LEFT JOIN keymap k ON c.id = k.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 10;

SELECT '==========================================';
SELECT '✓ DEFAULT KEYMAPS ADDED!';
SELECT '==========================================';
SELECT 'Each character now has ~40 keymap entries';
SELECT 'Characters should load without crashing!';
SELECT '==========================================';
