@echo off
echo Fixing SP and AP format...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\fix_sp_and_ap.sql"
echo.
echo Done!
pause
