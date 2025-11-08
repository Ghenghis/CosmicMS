-- 01_cleanup_god_experiments.sql
USE cosmicms;

-- Wipe obviously broken/experimental accounts (keep if they still have chars)
DELETE FROM accounts
WHERE name IN ('Ghenghis','GhenghisGod','fniceGod','NeoGodSpeed','NeoGODspeed','MaxedHero','MaxHero','AdminHero','Hero_Test')
  AND id NOT IN (SELECT accountid FROM characters);

-- Wipe experimental characters by name
DELETE FROM characters
WHERE name IN (
  'Hero_F','Paladin_F','DarkKnight_F','ArchMageIL_F','ArchMageFP_F','Bishop_F',
  'BowMaster_F','Marksman_F','NightLord_F','Shadower_F','Buccaneer_F','Corsair_F',
  'Hero_G','Paladin_G','DarkKnight_G','ArchMageIL_G','ArchMageFP_G','Bishop_G',
  'BowMaster_G','Marksman_G','NightLord_G','Shadower_G','Buccaneer_G','Corsair_G',
  'Hero_N','Paladin_N','DarkKnight_N','ArchMageIL_N','ArchMageFP_N','Bishop_N',
  'BowMaster_N','Marksman_N','NightLord_N','Shadower_N','Buccaneer_N','Corsair_N',
  'MaxedHero','MaxHero','AdminHero','Hero_Test'
);

-- Clean orphans
DELETE s FROM skills s
LEFT JOIN characters c ON s.characterid = c.id
WHERE c.id IS NULL;

DELETE k FROM keymap k
LEFT JOIN characters c ON k.characterid = c.id
WHERE c.id IS NULL;

DELETE ie FROM inventoryequipment ie
LEFT JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.inventoryitemid IS NULL;

DELETE ii FROM inventoryitems ii
LEFT JOIN characters c ON ii.characterid = c.id
WHERE c.id IS NULL;
