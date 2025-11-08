@echo off
echo ==========================================
echo God-Mode Account Creator
echo ==========================================
echo.
echo Accounts: Ghenghis, fnice, NeoGodSpeed
echo.
echo Features:
echo   - GM Level 6
echo   - Level 200
echo   - Max Stats
echo   - Max Mesos (2.1 billion)
echo   - Best Equipment
echo.

set /p confirm="Continue? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo Cancelled
    pause
    exit /b
)

echo.
echo Executing SQL...
echo.

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\create_godmode_accounts.sql"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==========================================
    echo SUCCESS! God-Mode Accounts Created!
    echo ==========================================
    echo.
    echo Login Details:
    echo   Username: Ghenghis / fnice / NeoGodSpeed
    echo   Password: password123 ^(CHANGE THIS!^)
    echo.
    echo What You Got:
    echo   - Level 200 character
    echo   - 2.1 billion mesos
    echo   - Max stats ^(32,767^)
    echo   - All thief skills maxed
    echo   - Best equipment
    echo   - GM Level 6 powers
    echo.
    echo GM Commands:
    echo   @job [jobid] - Change job
    echo   @level [level] - Change level
    echo   @item [itemid] - Spawn items
    echo   !commands - See all commands
    echo.
) else (
    echo.
    echo [ERROR] Failed to execute SQL
    echo Make sure MySQL container is running
    echo.
)

pause
