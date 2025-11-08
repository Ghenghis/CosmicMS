@echo off
echo Setting default PIN (0107) for all accounts...
echo.
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\set_default_pins.sql"
echo.
echo Done! All accounts now have PIN: 0107
pause
