# Setup CosmicMS MySQL 5.7 in Docker
param(
  [string]$RootPwd = "cosmicRoot!57",
  [string]$DbName = "cosmicms"
)

$ErrorActionPreference = 'Continue'
$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

Write-Host "`n=== CosmicMS Docker MySQL Setup ===" -ForegroundColor Cyan
Write-Host "Project: $projectRoot`n" -ForegroundColor Gray

# Start Docker container
Write-Host "[1/4] Starting MySQL 5.7 container..." -ForegroundColor Yellow
Set-Location $projectRoot
docker-compose up -d mysql
Start-Sleep -Seconds 10

# Wait for MySQL to be healthy
Write-Host "[2/4] Waiting for MySQL to be ready..." -ForegroundColor Yellow
$ready = $false
$maxRetries = 30
$retries = 0
while (-not $ready -and $retries -lt $maxRetries) {
  $status = docker exec cosmicms-mysql57 mysqladmin ping -h localhost -uroot -p$RootPwd 2>&1
  if ($status -match "mysqld is alive") {
    $ready = $true
  } else {
    Write-Host "  Waiting... ($retries/$maxRetries)" -ForegroundColor Gray
    Start-Sleep -Seconds 2
    $retries++
  }
}

if (-not $ready) {
  Write-Host "ERROR: MySQL failed to start" -ForegroundColor Red
  exit 1
}

Write-Host "  MySQL is ready!" -ForegroundColor Green

# Import base Cosmic schema
Write-Host "[3/4] Importing base Cosmic schema..." -ForegroundColor Yellow
$cosmicTables = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\tables'
$tableFiles = Get-ChildItem -Path $cosmicTables -Filter '*.sql' | Sort-Object Name
foreach ($f in $tableFiles) {
  Write-Host "  $($f.Name)" -ForegroundColor Gray
  Get-Content $f.FullName | docker exec -i cosmicms-mysql57 mysql -uroot -p$RootPwd $DbName
}

$cosmicData = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\data'
$dataFiles = Get-ChildItem -Path $cosmicData -Filter '*.sql' | Sort-Object Name
foreach ($f in $dataFiles) {
  Write-Host "  $($f.Name)" -ForegroundColor Gray
  Get-Content $f.FullName | docker exec -i cosmicms-mysql57 mysql -uroot -p$RootPwd $DbName
}

# Import Account Customizer migrations
Write-Host "[4/4] Applying Account Customizer migrations..." -ForegroundColor Yellow
$sqlDir = Join-Path $projectRoot 'sql'
$migrations = @('V001_create_account_template_tables.sql','V002_seed_maxcore_template.sql','V003_mysql57_compat.sql','V004_create_template_audit_log.sql','V005_create_handbook_tables.sql')
foreach ($m in $migrations) {
  $mPath = Join-Path $sqlDir $m
  if (Test-Path $mPath) {
    Write-Host "  $m" -ForegroundColor Gray
    Get-Content $mPath | docker exec -i cosmicms-mysql57 mysql -uroot -p$RootPwd $DbName
  }
}

Write-Host "`n=== Setup Complete ===" -ForegroundColor Green
Write-Host "MySQL 5.7 container: cosmicms-mysql57" -ForegroundColor Cyan
Write-Host "Database: $DbName" -ForegroundColor Cyan
Write-Host "Root password: $RootPwd" -ForegroundColor Cyan
Write-Host "`nConnect in Workbench 6.3:" -ForegroundColor Yellow
Write-Host "  Host: localhost:3306" -ForegroundColor Gray
Write-Host "  User: root" -ForegroundColor Gray
Write-Host "  Password: $RootPwd`n" -ForegroundColor Gray
Write-Host "Container commands:" -ForegroundColor Yellow
Write-Host "  Start: docker-compose up -d" -ForegroundColor Gray
Write-Host "  Stop: docker-compose down" -ForegroundColor Gray
Write-Host "  Logs: docker logs cosmicms-mysql57" -ForegroundColor Gray
Write-Host "  Shell: docker exec -it cosmicms-mysql57 bash`n" -ForegroundColor Gray
