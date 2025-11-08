# Start MapleStory Web Registration Server
# This script installs dependencies and starts the registration web server

Write-Host "`n=== MapleStory Web Registration Server ===" -ForegroundColor Cyan

# Check if Node.js is installed
Write-Host "`nChecking Node.js installation..." -ForegroundColor Yellow
$nodeVersion = node --version 2>$null

if (-not $nodeVersion) {
    Write-Host "✗ Node.js is not installed!" -ForegroundColor Red
    Write-Host "`nPlease install Node.js from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "Recommended: Node.js LTS version" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Node.js version: $nodeVersion" -ForegroundColor Green

# Navigate to web-registration directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check if node_modules exists
if (-not (Test-Path "node_modules")) {
    Write-Host "`n📦 Installing dependencies..." -ForegroundColor Yellow
    npm install
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "`n✗ Failed to install dependencies" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "✓ Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "✓ Dependencies already installed" -ForegroundColor Green
}

# Check if MySQL is running
Write-Host "`nChecking database connection..." -ForegroundColor Yellow
$mysqlCheck = docker ps --filter "name=cosmicms-mysql57" --format "{{.Status}}"

if (-not $mysqlCheck) {
    Write-Host "⚠ Warning: MySQL container is not running!" -ForegroundColor Yellow
    Write-Host "Starting MySQL container..." -ForegroundColor Yellow
    
    Set-Location g:\mapestory
    docker-compose up -d
    Start-Sleep -Seconds 5
    
    Set-Location $scriptPath
    Write-Host "✓ MySQL container started" -ForegroundColor Green
} else {
    Write-Host "✓ MySQL is running: $mysqlCheck" -ForegroundColor Green
}

# Start the registration server
Write-Host "`n=== Starting Web Registration Server ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Server will be available at: http://localhost:3000" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the server`n" -ForegroundColor Yellow

npm start
