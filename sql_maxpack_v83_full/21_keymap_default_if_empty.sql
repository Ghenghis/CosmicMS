USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_id;

-- Only insert if no existing keymap
INSERT INTO keymap (characterid, `key`, type, action)
SELECT @CID, t.k, t.t, t.a
FROM (
  SELECT 1 AS k,  4 AS t, 4 AS a UNION ALL -- attack
  SELECT 2,      4, 5 UNION ALL            -- pick up
  SELECT 3,      4, 6 UNION ALL            -- sit
  SELECT 4,      4, 7 UNION ALL            -- skill macro slot 1
  SELECT 5,      4, 8                      -- skill macro slot 2
) t
WHERE NOT EXISTS (
  SELECT 1 FROM keymap WHERE characterid = @CID
);
