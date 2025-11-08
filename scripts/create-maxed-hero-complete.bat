@echo off
echo ==========================================
echo   CREATE COMPLETE MAXED HERO
echo ==========================================
echo.
echo This will create MaxedHero character with:
echo   - Level 200
echo   - STR/DEX/INT/LUK: 32,767
echo   - HP/MP: 30,000
echo   - Meso: 2 billion
echo   - Job: Hero (112)
echo   - GM: 6
echo   - 40 keymaps
echo   - 30 maxed skills
echo.
echo Account: fnice (keeps NeoGODspeed safe!)
echo.
pause

echo.
echo ==========================================
echo   STEP 1/2: Creating character...
echo ==========================================
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\step1_create_maxed_char.sql"

echo.
echo ==========================================
echo   STEP 2/2: Adding keymaps and skills...
echo ==========================================
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\step2_add_keymaps_skills.sql"

echo.
echo ==========================================
echo   ✓ MAXED HERO COMPLETE!
echo ==========================================
echo.
echo Login Details:
echo   Account: fnice
echo   Password: password123
echo   Character: MaxedHero
echo.
echo Try logging in and entering the game!
echo This should work without crashing!
echo.
pause
