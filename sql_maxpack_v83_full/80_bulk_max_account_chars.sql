USE cosmicms;

-- Max all characters on a given account to lv200 Hero-style.
-- CAREFUL: this touches multiple rows.

SET @ACC_NAME := 'fnice';

SET @AID := (SELECT id FROM accounts WHERE name = @ACC_NAME);
SELECT @AID AS target_account_id;

UPDATE characters
SET
  level  = 200,
  exp    = 0,
  job    = 112,
  str    = 32767,
  dex    = 32767,
  `int`  = 32767,
  luk    = 32767,
  maxhp  = 30000,
  maxmp  = 30000,
  hp     = 30000,
  mp     = 30000,
  ap     = 0,
  sp     = '0,0,0,0,0,0,0,0,0,0',
  gm     = 6,
  meso   = 2000000000
WHERE accountid = @AID;
