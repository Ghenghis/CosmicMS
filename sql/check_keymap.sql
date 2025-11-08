-- Check for keymap entries
USE cosmicms;

SET @ghenghis_id = (SELECT id FROM accounts WHERE name = 'Ghenghis');
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');
SET @neo_id = (SELECT id FROM accounts WHERE name = 'NeoGodSpeed');

SELECT 'Checking keymap entries for god characters...';

SELECT 
    c.id as char_id,
    c.name as char_name,
    COUNT(k.characterid) as keymap_count
FROM characters c
LEFT JOIN keymap k ON c.id = k.characterid
WHERE c.accountid IN (@ghenghis_id, @fnice_id, @neo_id)
GROUP BY c.id, c.name
LIMIT 10;

SELECT '';
SELECT 'If keymap_count is 0, that is the problem!';
