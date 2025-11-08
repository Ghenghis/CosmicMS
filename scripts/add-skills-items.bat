@echo off
echo ==========================================
echo   FIXING CHARACTER CRASH
echo   Adding Skills and Items
echo ==========================================
echo.
echo Characters with 0 skills crash when loading!
echo This will add:
echo   - Beginner skills
echo   - Maple Warrior
echo   - Basic items
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\add_skills_and_items.sql"

echo.
echo ==========================================
echo   DONE! Try loading character now!
echo ==========================================
echo.
pause
