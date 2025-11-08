-- Check for a working character (not our broken ones)
USE cosmicms;

SELECT 'WORKING CHARACTER EXAMPLE:';
SELECT 
    id,
    accountid,
    name,
    level,
    job,
    hp,
    mp,
    maxhp,
    maxmp,
    str,
    dex,
    luk,
    `int`,
    ap,
    sp,
    gm,
    map,
    spawnpoint
FROM characters 
WHERE accountid NOT IN (3,4,5)
LIMIT 1;
