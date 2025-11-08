@echo off
echo ==========================================
echo   DELETE BROKEN CHARACTERS
echo ==========================================
echo.
echo This will delete all characters from fnice account.
echo The character selection screen will be cleared.
echo.
pause

echo.
echo Deleting broken characters...

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\delete_broken_chars.sql"

echo.
echo ==========================================
echo   DONE! Characters deleted!
echo ==========================================
echo.
echo Logout and login again to see empty character screen.
echo.
pause
