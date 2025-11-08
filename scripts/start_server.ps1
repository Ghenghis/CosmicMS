# Start CosmicMS Server
# This script ensures the database is running and starts the game server

Write-Host "`n=== CosmicMS Server Startup ===" -ForegroundColor Cyan

# Check if Docker container is running
Write-Host "`nChecking MySQL container status..." -ForegroundColor Yellow
$containerStatus = docker ps --filter "name=cosmicms-mysql57" --format "{{.Status}}"

if (-not $containerStatus) {
    Write-Host "MySQL container not running. Starting it now..." -ForegroundColor Yellow
    docker-compose -f ..\docker-compose.yml up -d
    Start-Sleep -Seconds 5
    Write-Host "✓ MySQL container started" -ForegroundColor Green
} else {
    Write-Host "✓ MySQL container is running: $containerStatus" -ForegroundColor Green
}

# Navigate to Cosmic directory
$cosmicPath = "g:\mapestory\backup-zips\Cosmic-master"
Set-Location $cosmicPath

# Check if JAR exists
$jarPath = "target\Cosmic.jar"
if (-not (Test-Path $jarPath)) {
    Write-Host "`n✗ Cosmic.jar not found! Building server..." -ForegroundColor Red
    & "g:\mapestory\scripts\build_cosmic.ps1"
    
    if (-not (Test-Path $jarPath)) {
        Write-Host "`n✗ Build failed! Cannot start server." -ForegroundColor Red
        exit 1
    }
}

# Start the server
Write-Host "`n=== Starting Cosmic Server ===" -ForegroundColor Cyan
Write-Host "Server logs will appear below. Press Ctrl+C to stop the server.`n" -ForegroundColor Yellow

java -jar $jarPath
