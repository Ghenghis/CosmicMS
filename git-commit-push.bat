@echo off
echo Configuring git...
git config user.name "Ghenghis"
git config user.email "ghenghis@users.noreply.github.com"

echo Committing files...
git commit -m "Initial release v1.0 - COSMIC-MS Admin Toolkit"

echo.
echo ========================================
echo READY TO PUSH!
echo ========================================
echo.
echo Next steps:
echo 1. Create repository: https://github.com/new
echo    Name: COSMIC-MS-Character-Maxing
echo.
echo 2. Then run these commands:
echo    git remote add origin https://github.com/Ghenghis/COSMIC-MS-Character-Maxing.git
echo    git branch -M main
echo    git push -u origin main
echo.
pause
