@echo off
echo Fixing character stats to SAFE values...
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\fix_character_stats.sql"
echo.
echo Done! Characters fixed.
pause
