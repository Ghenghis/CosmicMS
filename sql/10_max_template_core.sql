-- 10_max_template_core.sql
-- Max a legit in-game character safely (no schema guessing)
USE cosmicms;

-- CONFIGURE
SET @CHAR_NAME    := 'NeoGODspeed';  -- target existing char
SET @JOB_ID       := 112;            -- 112 = Hero
SET @GM_LEVEL     := 6;              -- 0 normal, 6 admin
SET @TARGET_MAP   := 100000000;      -- Henesys
SET @TARGET_SPAWN := 0;
SET @MESO_CAP     := 2000000000;     -- safe below 2,147,483,647
SET @STAT_MAX     := 32767;          -- smallint-safe
SET @HP_MAX       := 30000;
SET @MP_MAX       := 30000;

-- Resolve character id
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME LIMIT 1);
SELECT @CID AS target_character_id; -- if NULL, stop

-- Core safe update (only known-good columns)
UPDATE characters
SET
  level      = 200,
  exp        = 0,
  job        = @JOB_ID,
  str        = @STAT_MAX,
  dex        = @STAT_MAX,
  `int`      = @STAT_MAX,
  luk        = @STAT_MAX,
  maxhp      = @HP_MAX,
  maxmp      = @MP_MAX,
  hp         = @HP_MAX,
  mp         = @MP_MAX,
  ap         = 0,
  sp         = '0,0,0,0,0,0,0,0,0,0', -- CRITICAL: valid 10-group SP string
  gm         = @GM_LEVEL,
  map        = @TARGET_MAP,
  spawnpoint = @TARGET_SPAWN,
  meso       = @MESO_CAP
WHERE id = @CID;
