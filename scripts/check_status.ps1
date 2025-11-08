# Check CosmicMS Server Status
# This script checks if the database and game server are running

Write-Host "`n=== CosmicMS Status Check ===" -ForegroundColor Cyan

# Check MySQL container
Write-Host "`n[MySQL Database]" -ForegroundColor Yellow
$containerStatus = docker ps --filter "name=cosmicms-mysql57" --format "{{.Status}}"

if ($containerStatus) {
    Write-Host "  Status: Running" -ForegroundColor Green
    Write-Host "  Details: $containerStatus" -ForegroundColor Gray
    
    # Test database connection
    Write-Host "  Testing connection..." -ForegroundColor Gray
    $testQuery = "SELECT COUNT(*) FROM accounts;"
    $result = docker exec cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms -e $testQuery 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Database connection successful" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Database connection failed" -ForegroundColor Red
    }
} else {
    Write-Host "  Status: Not Running" -ForegroundColor Red
    Write-Host "  Run: docker-compose up -d" -ForegroundColor Yellow
}

# Check Cosmic server
Write-Host "`n[Cosmic Server]" -ForegroundColor Yellow
$cosmicProcess = Get-Process -Name "java" -ErrorAction SilentlyContinue | Where-Object {
    $_.CommandLine -like "*Cosmic.jar*"
}

if ($cosmicProcess) {
    Write-Host "  Status: Running" -ForegroundColor Green
    Write-Host "  PID: $($cosmicProcess.Id)" -ForegroundColor Gray
    Write-Host "  Memory: $([math]::Round($cosmicProcess.WorkingSet64 / 1MB, 2)) MB" -ForegroundColor Gray
    
    # Check if ports are listening
    $loginPort = Get-NetTCPConnection -LocalPort 8484 -State Listen -ErrorAction SilentlyContinue
    $channel1Port = Get-NetTCPConnection -LocalPort 7575 -State Listen -ErrorAction SilentlyContinue
    
    if ($loginPort) {
        Write-Host "  ✓ Login port 8484 listening" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Login port 8484 not listening" -ForegroundColor Red
    }
    
    if ($channel1Port) {
        Write-Host "  ✓ Channel ports listening" -ForegroundColor Green
    } else {
        Write-Host "  ⚠ Channel ports may still be starting..." -ForegroundColor Yellow
    }
} else {
    Write-Host "  Status: Not Running" -ForegroundColor Red
    Write-Host "  Run: .\scripts\start_server.ps1" -ForegroundColor Yellow
}

# Connection info
Write-Host "`n[Connection Information]" -ForegroundColor Yellow
Write-Host "  Client IP: 127.0.0.1" -ForegroundColor Gray
Write-Host "  Login Port: 8484" -ForegroundColor Gray
Write-Host "  Channel Ports: 7575-7577" -ForegroundColor Gray

Write-Host ""
