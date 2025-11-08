-- ==========================================
-- UPGRADE NeoGODspeed SAFELY (uses in-game created base)
-- ==========================================
-- - Only touches safe columns
-- - Leaves inventory untouched (empty inventory is safe)
-- - Ensures keymaps exist
-- - Adds valid Hero skills with proper caps
-- ==========================================

USE cosmicms;

-- Resolve character id by name
SET @cid := (SELECT id FROM characters WHERE name = 'NeoGODspeed' LIMIT 1);

SELECT '=== TARGET CHARACTER ===' AS msg; 
SELECT @cid AS cid, (SELECT accountid FROM characters WHERE id=@cid) AS accountid, (SELECT job FROM characters WHERE id=@cid) AS current_job;

-- Guard: if not found, stop
SELECT IF(@cid IS NULL, 'ERROR: NeoGODspeed not found', 'OK: Found character') AS status_msg;

-- Update core stats to SAFE MAX
UPDATE characters
SET 
  level   = 200,
  exp     = 0,
  job     = 112,           -- Hero
  str     = 32767,
  dex     = 32767,
  `int`   = 32767,
  luk     = 32767,
  maxhp   = 30000,
  maxmp   = 30000,
  hp      = 30000,
  mp      = 30000,
  fame    = 1000,
  meso    = 2000000000,
  map     = 100000000,     -- Henesys
  spawnpoint = 0,
  gm      = 6              -- Admin for testing
WHERE id = @cid;

-- Ensure keymaps exist (copy from Admin id=1 only if none)
SET @have_km := (SELECT COUNT(*) FROM keymap WHERE characterid=@cid);
INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @cid, `key`, `type`, `action`
FROM keymap
WHERE characterid = 1 AND @have_km = 0;

-- Add HERO skills (skip if already present)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel, expiration)
VALUES
  -- Beginner
  (@cid, 1001003, 8, 8, -1),      -- Recovery
  (@cid, 1000002, 8, 8, -1),      -- Nimble Feet
  (@cid, 1001005, 1, 1, -1),      -- Echo of Hero
  -- 1st Job Warrior
  (@cid, 1000001, 16, 16, -1),    -- Improving Max HP Increase
  (@cid, 1001004, 20, 20, -1),    -- Iron Body
  (@cid, 1000000, 20, 20, -1),    -- Improved MaxHP Increase
  -- 2nd Job Fighter
  (@cid, 1100001, 20, 20, -1),    -- Sword Mastery
  (@cid, 1100002, 20, 20, -1),    -- Axe Mastery
  (@cid, 1101004, 20, 20, -1),    -- Sword Booster
  (@cid, 1101005, 20, 20, -1),    -- Axe Booster
  (@cid, 1101006, 20, 20, -1),    -- Rage
  (@cid, 1101007, 20, 20, -1),    -- Power Guard
  -- 3rd Job Crusader
  (@cid, 1110000, 20, 20, -1),    -- Improving MP Recovery
  (@cid, 1110001, 20, 20, -1),    -- Shield Mastery
  (@cid, 1111002, 30, 30, -1),    -- Combo Attack
  (@cid, 1111003, 20, 20, -1),    -- Panic (Shout)
  (@cid, 1111005, 20, 20, -1),    -- Coma (Sword)
  (@cid, 1111006, 30, 30, -1),    -- Armor Crash
  (@cid, 1111008, 20, 20, -1),    -- Shout
  -- 4th Job Hero
  (@cid, 1120003, 10, 10, -1),    -- Advanced Combo Attack
  (@cid, 1120004, 30, 30, -1),    -- Sword Mastery
  (@cid, 1120005, 30, 30, -1),    -- Axe Mastery
  (@cid, 1121000, 20, 20, -1),    -- Maple Warrior
  (@cid, 1121001, 30, 30, -1),    -- Monster Magnet
  (@cid, 1121002, 30, 30, -1),    -- Power Stance
  (@cid, 1121006, 30, 30, -1),    -- Rush
  (@cid, 1121008, 30, 30, -1),    -- Brandish
  (@cid, 1121010, 30, 30, -1),    -- Enrage
  (@cid, 1121011, 30, 30, -1);    -- Hero's Will

SELECT '=== VERIFICATION ===' AS msg;
SELECT 
  c.id, c.name, c.level, c.job, c.str, c.dex, c.`int`, c.luk,
  c.hp, c.mp, c.maxhp, c.maxmp, c.meso, c.gm, c.map, c.spawnpoint,
  (SELECT COUNT(*) FROM keymap WHERE characterid=c.id) AS keymaps,
  (SELECT COUNT(*) FROM skills WHERE characterid=c.id) AS skills
FROM characters c
WHERE c.id=@cid;
