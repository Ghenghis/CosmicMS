@echo off
echo ==========================================
echo Timelapse Build Script (Win32)
echo ==========================================
echo.

set "SOLUTION=g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln"
set "MSBUILD=C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe"

if not exist "%MSBUILD%" (
    set "MSBUILD=C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
)

if not exist "%MSBUILD%" (
    echo [ERROR] MSBuild not found!
    echo Please install Visual Studio 2022
    pause
    exit /b 1
)

echo [OK] Found MSBuild
echo.
echo Building Timelapse (Release x86)...
echo This may take 2-3 minutes...
echo.

"%MSBUILD%" "%SOLUTION%" /p:Configuration=Release /p:Platform=x86 /t:Rebuild /m /v:minimal

echo.
echo ==========================================

if %ERRORLEVEL% EQU 0 (
    echo [SUCCESS] Build completed!
    echo ==========================================
    echo.
    
    if exist "g:\mapestory\backup-zips\Timelapse-master\Release\Timelapse.dll" (
        echo [OK] Output: g:\mapestory\backup-zips\Timelapse-master\Release\Timelapse.dll
        dir "g:\mapestory\backup-zips\Timelapse-master\Release\Timelapse.dll"
    ) else (
        echo [WARNING] DLL not found at expected location
    )
) else (
    echo [FAILED] Build failed with error code %ERRORLEVEL%
    echo ==========================================
    echo.
    echo Common issues:
    echo 1. Platform Toolset v141 not installed
    echo 2. Windows SDK not found
    echo 3. C++/CLI support missing
    echo.
    echo Solution: Open Timelapse.sln in Visual Studio and allow project upgrade
)

echo.
echo Next Steps:
echo 1. Download Extreme Injector
echo 2. Launch MapleStory v83
echo 3. Inject Timelapse.dll
echo.
pause
