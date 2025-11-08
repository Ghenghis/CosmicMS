@echo off
echo ==========================================
echo   COMPLETE CHARACTER FIX
echo   Fixing ALL Missing Data
echo ==========================================
echo.
echo This will fix:
echo   - Buddy list data
echo   - Storage slots
echo   - Mount data
echo   - Additional skills
echo   - Party/Guild data
echo   - All other missing fields
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\complete_character_fix.sql"

echo.
echo ==========================================
echo   COMPLETE! Try loading now!
echo ==========================================
echo.
pause
