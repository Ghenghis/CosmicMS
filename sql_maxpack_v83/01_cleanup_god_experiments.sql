-- 01_cleanup_god_experiments.sql
-- Removes known-bad test accounts/characters and orphans.
-- Edit names as needed before running.

USE cosmicms;

-- Delete obvious throwaway test accounts with no remaining characters
DELETE FROM accounts
WHERE name IN ('Ghenghis','GhenghisGod','fniceGod','NeoGODspeed','NeoGodSpeed','MaxAdmin')
  AND id NOT IN (SELECT DISTINCT accountid FROM characters);

-- Delete experimental god characters by name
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

-- Remove skills for non-existent characters
DELETE s FROM skills s
LEFT JOIN characters c ON s.characterid = c.id
WHERE c.id IS NULL;

-- Remove keymaps for non-existent characters
DELETE k FROM keymap k
LEFT JOIN characters c ON k.characterid = c.id
WHERE c.id IS NULL;

-- Remove inventoryequipment rows whose base inventoryitems are gone
DELETE ie FROM inventoryequipment ie
LEFT JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.inventoryitemid IS NULL;

-- Remove inventoryitems that point to no character
DELETE ii FROM inventoryitems ii
LEFT JOIN characters c ON ii.characterid = c.id
WHERE c.id IS NULL;
