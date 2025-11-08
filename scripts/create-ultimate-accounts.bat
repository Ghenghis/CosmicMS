@echo off
echo ==========================================
echo ULTIMATE GOD-MODE ACCOUNT CREATOR
echo ==========================================
echo.
echo This will create 3 accounts with 12 MAXED characters EACH:
echo.
echo Accounts: Ghenghis, fnice, NeoGodSpeed
echo.
echo Each account gets:
echo   - 12 Characters (ALL job classes)
echo   - Level 200 with 32,767 all stats
echo   - HP: 99,999 / MP: 99,999 (EXTREME)
echo   - Mesos: 2.1 billion
echo   - NX Cash: 999 million
echo   - 15 character slots
echo   - 96 storage slots
echo   - Best equipment (+200 stats, +5000 HP/MP)
echo   - All skills maxed
echo.
echo Jobs: Hero, Paladin, Dark Knight, Arch Mage I/L, 
echo       Arch Mage F/P, Bishop, Bow Master, Marksman,
echo       Night Lord, Shadower, Buccaneer, Corsair
echo.

set /p confirm="Create ULTIMATE accounts? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo Cancelled
    pause
    exit /b
)

echo.
echo Executing SQL (this may take 30-60 seconds)...
echo.

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_ultimate_god_accounts_fixed.sql"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==========================================
    echo SUCCESS! ULTIMATE ACCOUNTS CREATED!
    echo ==========================================
    echo.
    echo 36 CHARACTERS CREATED ^(12 per account^)
    echo.
    echo Login Details:
    echo   Username: Ghenghis / fnice / NeoGodSpeed
    echo   Password: password123 ^(CHANGE THIS!^)
    echo.
    echo Character Names Pattern:
    echo   Hero_G, Paladin_G, DarkKnight_G, etc. ^(for Ghenghis^)
    echo   Hero_F, Paladin_F, DarkKnight_F, etc. ^(for fnice^)
    echo   Hero_N, Paladin_N, DarkKnight_N, etc. ^(for NeoGodSpeed^)
    echo.
    echo Stats Per Character:
    echo   - Level 200
    echo   - HP: 99,999 ^(EXTREME^)
    echo   - MP: 99,999 ^(EXTREME^)
    echo   - All Stats: 32,767
    echo   - Mesos: 2,147,483,647
    echo   - Fame: 32,767
    echo   - Equipment: +200 stats, +5000 HP/MP, +250 ATK
    echo.
    echo GM Commands:
    echo   @job [jobid] - Switch jobs
    echo   @item [itemid] - Spawn items
    echo   @goto [mapid] - Teleport
    echo   !commands - See all commands
    echo.
) else (
    echo.
    echo [ERROR] Failed to execute SQL
    echo Make sure MySQL container is running:
    echo   docker-compose up -d mysql
    echo.
)

pause
