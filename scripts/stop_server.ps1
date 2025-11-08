# Stop CosmicMS Server
# This script gracefully stops the game server and optionally the database

param(
    [switch]$StopDatabase = $false
)

Write-Host "`n=== CosmicMS Server Shutdown ===" -ForegroundColor Cyan

# Find and stop Java process running Cosmic.jar
Write-Host "`nLooking for running Cosmic server..." -ForegroundColor Yellow
$cosmicProcess = Get-Process -Name "java" -ErrorAction SilentlyContinue | Where-Object {
    $_.CommandLine -like "*Cosmic.jar*"
}

if ($cosmicProcess) {
    Write-Host "Found Cosmic server process (PID: $($cosmicProcess.Id))" -ForegroundColor Yellow
    Write-Host "Stopping server..." -ForegroundColor Yellow
    Stop-Process -Id $cosmicProcess.Id -Force
    Start-Sleep -Seconds 2
    Write-Host "✓ Server stopped" -ForegroundColor Green
} else {
    Write-Host "✓ No running Cosmic server found" -ForegroundColor Green
}

# Optionally stop database
if ($StopDatabase) {
    Write-Host "`nStopping MySQL container..." -ForegroundColor Yellow
    docker-compose -f g:\mapestory\docker-compose.yml down
    Write-Host "✓ MySQL container stopped" -ForegroundColor Green
} else {
    Write-Host "`nMySQL container left running (use -StopDatabase to stop it)" -ForegroundColor Gray
}

Write-Host "`n✓ Shutdown complete`n" -ForegroundColor Green
