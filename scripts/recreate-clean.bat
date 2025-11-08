@echo off
echo DELETING and RECREATING characters from scratch...
echo Using WORKING values from Admin character...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\recreate_gods_clean.sql"
echo.
echo Done!
pause
