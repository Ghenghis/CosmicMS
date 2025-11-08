# Fix Docker Desktop Update Error
# Run this script as Administrator

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Docker Desktop Fix Script" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Stop Docker processes
Write-Host "Step 1: Stopping Docker processes..." -ForegroundColor Yellow
Get-Process | Where-Object {$_.ProcessName -like "*Docker*"} | ForEach-Object {
    Write-Host "  Stopping: $($_.ProcessName) (PID: $($_.Id))" -ForegroundColor Gray
    Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
}
Start-Sleep -Seconds 3
Write-Host "  ✓ Docker processes stopped" -ForegroundColor Green
Write-Host ""

# Step 2: Clear update cache
Write-Host "Step 2: Clearing Docker update cache..." -ForegroundColor Yellow
$updateStatePath = "$env:LOCALAPPDATA\Docker\update-state"
if (Test-Path $updateStatePath) {
    Remove-Item -Path $updateStatePath -Force -Recurse -ErrorAction SilentlyContinue
    Write-Host "  ✓ Update cache cleared" -ForegroundColor Green
} else {
    Write-Host "  - No update cache found (that's OK)" -ForegroundColor Gray
}
Write-Host ""

# Step 3: Clear temp files
Write-Host "Step 3: Clearing Docker temp files..." -ForegroundColor Yellow
$dockerTemp = "$env:TEMP\Docker Desktop"
if (Test-Path $dockerTemp) {
    Remove-Item -Path $dockerTemp -Force -Recurse -ErrorAction SilentlyContinue
    Write-Host "  ✓ Temp files cleared" -ForegroundColor Green
} else {
    Write-Host "  - No temp files found (that's OK)" -ForegroundColor Gray
}
Write-Host ""

# Step 4: Check Docker Desktop path
Write-Host "Step 4: Locating Docker Desktop..." -ForegroundColor Yellow
$dockerPath = "C:\Program Files\Docker\Docker\Docker Desktop.exe"
if (Test-Path $dockerPath) {
    Write-Host "  ✓ Found: $dockerPath" -ForegroundColor Green
} else {
    Write-Host "  ✗ Docker Desktop not found at default location" -ForegroundColor Red
    Write-Host "  Please reinstall Docker Desktop from: https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
    pause
    exit 1
}
Write-Host ""

# Step 5: Restart Docker Desktop
Write-Host "Step 5: Restarting Docker Desktop..." -ForegroundColor Yellow
Write-Host "  Starting Docker Desktop..." -ForegroundColor Gray
Start-Process -FilePath $dockerPath
Write-Host "  ✓ Docker Desktop started" -ForegroundColor Green
Write-Host ""

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Fix Applied Successfully!" -ForegroundColor Green
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Wait 30-60 seconds for Docker to initialize" -ForegroundColor White
Write-Host "2. Check the system tray - whale icon should turn solid/green" -ForegroundColor White
Write-Host "3. If still broken, run this script again or try Factory Reset" -ForegroundColor White
Write-Host ""
Write-Host "To verify Docker is working, run:" -ForegroundColor Yellow
Write-Host "  docker version" -ForegroundColor Cyan
Write-Host ""
pause
