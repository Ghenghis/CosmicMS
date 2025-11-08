@echo off
echo ==========================================
echo   RESET DATABASE TO STOCK
echo ==========================================
echo.
echo WARNING: This will DELETE:
echo   - Account: Ghenghis
echo   - Account: fnice  
echo   - Account: NeoGodSpeed
echo   - All their characters (36 total)
echo.
echo This will KEEP:
echo   - Admin account (original working account)
echo.
set /p confirm="Type YES to confirm: "

if /i "%confirm%" NEQ "YES" (
    echo Cancelled.
    pause
    exit /b
)

echo.
echo Resetting database...

docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms < "g:\mapestory\sql\reset_to_stock.sql"

echo.
echo ==========================================
echo   DATABASE RESET COMPLETE!
echo ==========================================
echo.
echo Only Admin account remains.
echo.
pause
