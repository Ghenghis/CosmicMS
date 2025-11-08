SELECT id, accountid, name, level, job, str, maxhp, meso 
FROM characters 
WHERE accountid = (SELECT id FROM accounts WHERE name = 'fnice');
