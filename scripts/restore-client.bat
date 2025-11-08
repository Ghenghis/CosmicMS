@echo off
echo ==========================================
echo   RESTORE MAPLESTORY CLIENT FROM BACKUP
echo ==========================================
echo.

cd g:\mapestory

if not exist "MapleStory_ORIGINAL.exe" (
    echo ❌ ERROR: No backup found!
    echo    MapleStory_ORIGINAL.exe does not exist.
    echo.
    pause
    exit /b
)

echo Current exe will be replaced with original backup.
echo.
pause

echo Deleting current MapleStory.exe...
del MapleStory.exe

echo Restoring from MapleStory_ORIGINAL.exe...
copy MapleStory_ORIGINAL.exe MapleStory.exe

echo.
echo ==========================================
echo ✓ CLIENT RESTORED!
echo ==========================================
echo.
echo MapleStory.exe has been restored to original state.
echo Your hex edits have been reverted.
echo.
pause
