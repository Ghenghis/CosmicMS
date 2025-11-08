docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms -e "SELECT id, name, level, job FROM characters WHERE accountid = (SELECT id FROM accounts WHERE name = 'fnice');"
