USE cosmicms;

SET @CHAR_NAME := 'NeoGODspeed';

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SELECT @CID AS target_character_id;

UPDATE characters
SET
  level      = 1,
  exp        = 0,
  job        = 0,
  str        = 12,
  dex        = 5,
  `int`      = 4,
  luk        = 4,
  maxhp      = 50,
  maxmp      = 5,
  hp         = 50,
  mp         = 5,
  ap         = 0,
  sp         = '0,0,0,0,0,0,0,0,0,0',
  gm         = 0,
  map        = 10000,
  spawnpoint = 0,
  meso       = 0
WHERE id = @CID;
