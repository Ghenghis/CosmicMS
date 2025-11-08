@echo off
echo ========================================
echo   RESTARTING MAPLESTORY SERVER
echo   (After PIN Configuration Change)
echo ========================================
echo.
echo Changes made:
echo  - PIN requirement: DISABLED
echo  - Config file: config.yaml line 182
echo.
echo This script will help you restart the server...
echo.
pause

echo.
echo Step 1: Checking if server is running...
echo.

cd g:\mapestory\backup-zips\Cosmic-master

echo.
echo Step 2: Starting MapleStory Server...
echo.
echo NOTE: Make sure you've stopped any running server first!
echo.

echo Starting server...
echo (Server will start in a new window)
echo.

REM Check if there's a start script
if exist "start.bat" (
    echo Found start.bat, launching...
    start cmd /k start.bat
) else if exist "run.bat" (
    echo Found run.bat, launching...
    start cmd /k run.bat
) else (
    echo No start script found!
    echo Please start your server manually from:
    echo g:\mapestory\backup-zips\Cosmic-master
)

echo.
echo ========================================
echo   Server should be starting...
echo ========================================
echo.
echo REMEMBER: PIN is now DISABLED!
echo Players will NOT see PIN prompts.
echo.
echo Check logs at:
echo g:\mapestory\backup-zips\Cosmic-master\logs\cosmic-log.log
echo.
pause
