SELECT id,name,level,job,str,dex,`int`,luk,hp,mp,maxhp,maxmp,meso,gm,map,spawnpoint,sp 
FROM characters WHERE name='NeoGODspeed';

SELECT COUNT(*) AS keymaps FROM keymap WHERE characterid=(SELECT id FROM characters WHERE name='NeoGODspeed');
SELECT COUNT(*) AS skills FROM skills WHERE characterid=(SELECT id FROM characters WHERE name='NeoGODspeed');
SELECT COUNT(*) AS items FROM inventoryitems WHERE characterid=(SELECT id FROM characters WHERE name='NeoGODspeed');
