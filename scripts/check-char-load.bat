@echo off
echo Checking character load issues...
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\check_char_load_issues.sql"
pause
