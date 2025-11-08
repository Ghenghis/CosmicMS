@echo off
echo ==========================================
echo   AUTOMATED CLIENT PATCHER
echo   Removes PIC and PIN Popups
echo ==========================================
echo.
echo This will automatically patch MapleStory.exe
echo to remove PIC and PIN verification popups.
echo.
echo A backup will be created automatically.
echo.
pause

cd g:\mapestory\scripts

echo.
echo ==========================================
echo STEP 1: Removing PIC (Character Selection)
echo ==========================================
echo.
powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pic.ps1

if %errorlevel% neq 0 (
    echo.
    echo ❌ PIC removal failed!
    pause
    exit /b 1
)

echo.
echo ==========================================
echo STEP 2: Removing PIN (Login)
echo ==========================================
echo.
powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pin.ps1

if %errorlevel% neq 0 (
    echo.
    echo ❌ PIN removal failed!
    echo PIC removal was successful though.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo ✅ ALL PATCHES APPLIED!
echo ==========================================
echo.
echo Your client has been patched!
echo.
echo NEXT: Test the client!
echo   1. Launch MapleStory.exe
echo   2. Login (no PIN popup should appear)
echo   3. Select character (no PIC popup should appear)
echo.
echo If something breaks:
echo   Run: restore-client.bat
echo.
pause
