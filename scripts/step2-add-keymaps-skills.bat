@echo off
echo ==========================================
echo   STEP 2: Add Keymaps and Skills
echo ==========================================
echo.
echo Adding to MaxedHero:
echo   - 40 keyboard bindings
echo   - 30 Hero skills (all maxed)
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\step2_add_keymaps_skills.sql"

echo.
echo ==========================================
echo   STEP 2 COMPLETE!
echo ==========================================
echo.
echo Character is ready to test!
echo Login to fnice and select MaxedHero.
echo.
pause
