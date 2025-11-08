-- 60_quick_max_any_char.sql
-- Convenience wrapper that:
--  1) Applies max template core
--  2) Clones keymap from Admin
--  3) Leaves skills/items to separate scripts
-- Configure @CHAR_NAME and @JOB_ID, then run.

USE cosmicms;

SET @CHAR_NAME    := 'NeoGODspeed';
SET @JOB_ID       := 112;
SET @GM_LEVEL     := 6;
SET @TARGET_MAP   := 100000000;
SET @TARGET_SPAWN := 0;
SET @MESO_CAP     := 2000000000;
SET @STAT_MAX     := 32767;
SET @HP_MAX       := 30000;
SET @MP_MAX       := 30000;

SET @CID  := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @TCID := (SELECT id FROM characters WHERE name = 'Admin');

SELECT @CID AS target_id, @TCID AS template_id;

DO CASE WHEN @CID IS NULL THEN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Target character not found.';
END CASE;

-- 1) Core max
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

-- 2) Clone keymap if Admin exists
IF @TCID IS NOT NULL THEN
  DELETE FROM keymap WHERE characterid = @CID;
  INSERT INTO keymap (characterid, `key`, `type`, action)
  SELECT @CID, `key`, `type`, action FROM keymap WHERE characterid = @TCID;
END IF;
