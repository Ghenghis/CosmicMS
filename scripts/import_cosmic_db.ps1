# Import CosmicMS database schema into running Docker MySQL container
param([string]$DbName = "cosmicms")

$ErrorActionPreference = 'Continue'
$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

Write-Host "`n=== Importing CosmicMS Database ===" -ForegroundColor Cyan

# Check container is running
$running = docker ps --filter "name=cosmicms-mysql57" --format "{{.Names}}"
if ($running -ne "cosmicms-mysql57") {
  Write-Host "ERROR: Container cosmicms-mysql57 is not running. Run 'docker-compose up -d' first." -ForegroundColor Red
  exit 1
}

Write-Host "[1/3] Importing base Cosmic schema (tables)..." -ForegroundColor Yellow
$cosmicTables = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\tables'
$tableFiles = Get-ChildItem -Path $cosmicTables -Filter '*.sql' | Sort-Object Name
$count = 0
foreach ($f in $tableFiles) {
  $count++
  Write-Host "  [$count/$($tableFiles.Count)] $($f.Name)" -ForegroundColor Gray
  Get-Content $f.FullName | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 $DbName 2>$null
}

Write-Host "[2/3] Importing base Cosmic data..." -ForegroundColor Yellow
$cosmicData = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\data'
$dataFiles = Get-ChildItem -Path $cosmicData -Filter '*.sql' | Sort-Object Name
$count = 0
foreach ($f in $dataFiles) {
  $count++
  Write-Host "  [$count/$($dataFiles.Count)] $($f.Name)" -ForegroundColor Gray
  Get-Content $f.FullName | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 $DbName 2>$null
}

Write-Host "[3/3] Applying Account Customizer migrations..." -ForegroundColor Yellow
$sqlDir = Join-Path $projectRoot 'sql'
$migrations = @('V001_create_account_template_tables.sql','V002_seed_maxcore_template.sql','V003_mysql57_compat.sql','V004_create_template_audit_log.sql','V005_create_handbook_tables.sql')
$count = 0
foreach ($m in $migrations) {
  $mPath = Join-Path $sqlDir $m
  if (Test-Path $mPath) {
    $count++
    Write-Host "  [$count/$($migrations.Count)] $m" -ForegroundColor Gray
    Get-Content $mPath | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 $DbName 2>$null
  }
}

Write-Host "`n=== Import Complete ===" -ForegroundColor Green
Write-Host "Database: $DbName" -ForegroundColor Cyan
Write-Host "`nVerify tables:" -ForegroundColor Yellow
docker exec cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 -e "SHOW TABLES;" $DbName
Write-Host "`nConnect in MySQL Workbench 6.3:" -ForegroundColor Yellow
Write-Host "  Host: localhost" -ForegroundColor Gray
Write-Host "  Port: 3306" -ForegroundColor Gray  
Write-Host "  User: root" -ForegroundColor Gray
Write-Host "  Password: cosmicRoot!57`n" -ForegroundColor Gray
