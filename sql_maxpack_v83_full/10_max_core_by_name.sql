USE cosmicms;

-- Configure before run
SET @CHAR_NAME    := 'NeoGODspeed';  -- target existing character
SET @JOB_ID       := 112;            -- Hero
SET @GM_LEVEL     := 6;              -- 0 normal, 6 admin
SET @TARGET_MAP   := 100000000;      -- Henesys
SET @TARGET_SPAWN := 0;

SET @MESO_CAP     := 2000000000;
SET @STAT_MAX     := 32767;
SET @HP_MAX       := 30000;
SET @MP_MAX       := 30000;

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_character_id;

-- No SIGNAL/DO (for MySQL 5.7 compatibility); user must check @CID not null.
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
  sp         = '0,0,0,0,0,0,0,0,0,0',
  gm         = @GM_LEVEL,
  map        = @TARGET_MAP,
  spawnpoint = @TARGET_SPAWN,
  meso       = @MESO_CAP
WHERE id = @CID;
