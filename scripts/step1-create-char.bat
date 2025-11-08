@echo off
echo ==========================================
echo   STEP 1: Create Maxed Character
echo ==========================================
echo.
echo Creating MaxedHero character with:
echo   - Level 200
echo   - Stats: 32,767
echo   - HP/MP: 30,000
echo   - Meso: 2 billion
echo   - Job: Hero
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\step1_create_maxed_char.sql"

echo.
echo ==========================================
echo   STEP 1 COMPLETE!
echo ==========================================
echo.
echo Character created! Next: Add keymaps and skills.
echo.
pause
