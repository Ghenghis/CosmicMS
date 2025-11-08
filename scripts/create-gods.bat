@echo off
echo Creating ULTIMATE God Accounts...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_ultimate_simple.sql"
echo.
echo Done!
pause
