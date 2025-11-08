-- 10_max_template_core_by_name.sql
-- Safely transform an existing, in-game-created character
-- into a level 200 max-style character using guard rails.
-- Assumes a HeavenMS/Cosmic-style schema with:
--  - characters.gm
--  - characters.sp as VARCHAR in '0,0,0,0,0,0,0,0,0,0' format.

USE cosmicms;

-- CONFIGURE:
SET @CHAR_NAME    := 'NeoGODspeed';  -- target existing character
SET @JOB_ID       := 112;           -- 112=Hero; change per use
SET @GM_LEVEL     := 6;             -- 0=normal, 6=admin
SET @TARGET_MAP   := 100000000;     -- Henesys
SET @TARGET_SPAWN := 0;
SET @MESO_CAP     := 2000000000;
SET @STAT_MAX     := 32767;
SET @HP_MAX       := 30000;
SET @MP_MAX       := 30000;

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT @CID AS target_character_id;

-- Abort if not found
DO CASE WHEN @CID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Target character not found. Create it in-game first.';
END CASE;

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
