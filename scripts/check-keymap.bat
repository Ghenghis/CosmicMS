@echo off
echo Checking keymap entries...
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\check_keymap.sql"
pause
