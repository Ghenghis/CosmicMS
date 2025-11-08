-- Verify MaxedHero was created
USE cosmicms;

SELECT '=== MAXEDHERO CHARACTER ===';
SELECT 
    c.id,
    c.name,
    c.level,
    c.job,
    c.str,
    c.dex,
    c.`int`,
    c.luk,
    c.maxhp,
    c.maxmp,
    c.meso,
    c.gm,
    c.ap,
    c.sp,
    (SELECT COUNT(*) FROM skills WHERE characterid = c.id) as skill_count,
    (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) as keymap_count
FROM characters c
WHERE c.name = 'MaxedHero';
