@echo off
echo Fixing characters PROPERLY with all required fields...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\fix_characters_properly.sql"
echo.
echo Done! Characters should work now.
pause
