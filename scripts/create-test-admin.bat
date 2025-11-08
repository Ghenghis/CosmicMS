@echo off
echo ==========================================
echo   CREATE TEST ADMIN ACCOUNT
echo ==========================================
echo.
echo This will create:
echo   - Account: TestAdmin
echo   - Password: admin123
echo   - Character: TestHero  
echo   - GM Level: 6
echo.
echo This is an EXACT copy of the working Admin account.
echo Safe, minimal, tested.
echo.
pause

echo.
echo Creating test admin...

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_test_admin.sql"

echo.
echo ==========================================
echo   TEST ADMIN CREATED!
echo ==========================================
echo.
echo Login: TestAdmin
echo Password: admin123
echo Character: TestHero
echo.
echo Try logging in and entering the game!
echo.
pause
