USE cosmicms;

-- Clone keymap from 'Admin' to any char missing keymaps.

SET @TCID := (SELECT id FROM characters WHERE name = 'Admin');

INSERT INTO keymap (characterid, `key`, type, action)
SELECT c.id, k.`key`, k.type, k.action
FROM characters c
LEFT JOIN keymap km ON km.characterid = c.id
CROSS JOIN keymap k
WHERE k.characterid = @TCID
  AND km.characterid IS NULL;
