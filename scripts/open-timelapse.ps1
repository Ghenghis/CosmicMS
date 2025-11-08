# Open Timelapse Solution in Visual Studio
$solutionPath = "g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln"

Write-Host "Opening Timelapse solution in Visual Studio..." -ForegroundColor Cyan
Start-Process -FilePath $solutionPath

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "Visual Studio should be opening..." -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Wait for Visual Studio to load" -ForegroundColor White
Write-Host "2. Set configuration to: Release | x86" -ForegroundColor White
Write-Host "3. Right-click solution > Restore NuGet Packages" -ForegroundColor White
Write-Host "4. Build > Build Solution (Ctrl+Shift+B)" -ForegroundColor White
Write-Host ""
