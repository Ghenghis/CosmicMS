@echo off
echo ==========================================
echo   BACKUP MAPLESTORY CLIENT
echo ==========================================
echo.

cd g:\mapestory

REM Create timestamped backup
set timestamp=%date:~-4%%date:~-10,2%%date:~-7,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set timestamp=%timestamp: =0%

if not exist "MapleStory_ORIGINAL.exe" (
    echo Creating ORIGINAL backup...
    copy MapleStory.exe MapleStory_ORIGINAL.exe
    echo ✓ Original backup saved!
)

echo Creating timestamped backup...
copy MapleStory.exe "MapleStory_BACKUP_%timestamp%.exe"

echo.
echo ==========================================
echo ✓ Backups Created!
echo ==========================================
echo.
echo Original: MapleStory_ORIGINAL.exe
echo Timestamped: MapleStory_BACKUP_%timestamp%.exe
echo.
echo You can now safely hex edit MapleStory.exe!
echo.
pause
