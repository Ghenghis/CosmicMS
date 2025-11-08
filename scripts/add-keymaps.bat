@echo off
echo ==========================================
echo   FIXING CHARACTER CRASH ISSUE
echo   Adding Default Keymaps
echo ==========================================
echo.
echo This will add keyboard bindings for all god characters.
echo Without keymaps, the game crashes when loading characters!
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\add_default_keymaps.sql"

echo.
echo ==========================================
echo   DONE! Characters should work now!
echo ==========================================
echo.
echo Try logging in and selecting a character.
echo The game should NOT crash anymore!
echo.
pause
