@echo off
echo ==========================================
echo   CREATE SAFELY MAXED ADMIN
echo ==========================================
echo.
echo Following proven v83 guard rails:
echo   - Stats: 32,767 (safe cap)
echo   - HP/MP: 30,000 (safe limit)
echo   - Meso: 2 billion
echo   - Level: 200
echo   - All Hero skills maxed
echo.
echo Account: MaxAdmin
echo Password: max123
echo Character: MaxHero (Hero job)
echo.
echo fnice/NeoGODspeed stays UNTOUCHED!
echo.
pause

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_maxed_admin_safe.sql"

echo.
echo ==========================================
echo   SAFELY MAXED ADMIN CREATED!
echo ==========================================
echo.
echo Login: MaxAdmin / max123
echo Character: MaxHero
echo.
echo Try logging in and entering the game!
echo This should work without crashing!
echo.
pause
