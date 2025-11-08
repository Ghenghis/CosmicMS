@echo off
echo Running CHARACTER DIAGNOSTICS...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\diagnose_characters.sql"
echo.
pause
