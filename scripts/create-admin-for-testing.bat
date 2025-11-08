@echo off
echo ==========================================
echo   CREATE ADMIN FOR TESTING
echo ==========================================
echo.
echo This creates a SEPARATE admin account:
echo   - Account: TestAdmin
echo   - Password: admin123
echo   - Character: AdminHero
echo   - 15 character slots
echo   - GM Level 6
echo.
echo Your fnice account and NeoGODspeed are safe!
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_admin_for_testing.sql"

echo.
echo ==========================================
echo   ADMIN ACCOUNT CREATED!
echo ==========================================
echo.
echo Login: TestAdmin / admin123
echo Character: AdminHero
echo.
echo Use THIS account for testing max stats!
echo fnice/NeoGODspeed is untouched.
echo.
pause
