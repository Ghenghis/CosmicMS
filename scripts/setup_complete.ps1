# Complete MapleStory CosmicMS Database Setup
# Installs MySQL 5.7, creates cosmicms database, imports base schema + account customizer

param(
  [string]$MySQLBase = "C:\mysql-5.7.44",
  [string]$RootPwd = "cosmicRoot!57",
  [string]$DbName = "cosmicms",
  [string]$DbUser = "cosmic",
  [string]$DbPwd = "cosmicDev!57"
)

$ErrorActionPreference = 'Continue'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectRoot = Split-Path -Parent $scriptDir
$mysql = Join-Path $MySQLBase 'bin\mysql.exe'
$mysqld = Join-Path $MySQLBase 'bin\mysqld.exe'
$mysqladmin = Join-Path $MySQLBase 'bin\mysqladmin.exe'

Write-Host "`n=== CosmicMS Complete Setup ===" -ForegroundColor Cyan
Write-Host "Project: $projectRoot" -ForegroundColor Gray
Write-Host "MySQL: $MySQLBase" -ForegroundColor Gray
Write-Host "Database: $DbName`n" -ForegroundColor Gray

# STEP 1: Stop and remove old MySQL services
Write-Host "[1/6] Stopping old MySQL services..." -ForegroundColor Yellow
foreach ($svc in 'MySQL','MySQL57','MySQL80','mysqld') {
  $s = Get-Service -Name $svc -ErrorAction SilentlyContinue
  if ($s) {
    if ($s.Status -ne 'Stopped') { 
      Write-Host "  Stopping $svc..." -ForegroundColor Gray
      Stop-Service $svc -Force -ErrorAction SilentlyContinue 
    }
  }
}
try { & $mysqld --remove MySQL57 2>$null | Out-Null } catch {}

# STEP 2: Initialize MySQL 5.7
Write-Host "[2/6] Initializing MySQL 5.7..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $MySQLBase | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $MySQLBase 'data') | Out-Null

$ini = "[mysqld]`r`nbasedir=$MySQLBase`r`ndatadir=$MySQLBase\data`r`nport=3306`r`ncharacter-set-server=utf8mb4`r`ncollation-server=utf8mb4_unicode_ci`r`nexplicit_defaults_for_timestamp=true`r`n`r`n[client]`r`ndefault-character-set=utf8mb4`r`n"
Set-Content -Path (Join-Path $MySQLBase 'my.ini') -Value $ini -Encoding Ascii

if (-not (Test-Path (Join-Path $MySQLBase 'data\ibdata1'))) {
  Write-Host "  Initializing data directory..." -ForegroundColor Gray
  & $mysqld --initialize-insecure --basedir=$MySQLBase --datadir=(Join-Path $MySQLBase 'data') 2>$null
}

& $mysqld --install MySQL57 --defaults-file=(Join-Path $MySQLBase 'my.ini') 2>$null | Out-Null
Start-Service MySQL57
Start-Sleep -Seconds 6

try { & $mysqladmin -u root password $RootPwd 2>$null | Out-Null } catch {}

# STEP 3: Create cosmicms database and user
Write-Host "[3/6] Creating cosmicms database and user..." -ForegroundColor Yellow
& $mysql -uroot -p$RootPwd -e "CREATE DATABASE IF NOT EXISTS $DbName CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>$null
& $mysql -uroot -p$RootPwd -e "DROP USER IF EXISTS '${DbUser}'@'localhost';" 2>$null
& $mysql -uroot -p$RootPwd -e "CREATE USER '${DbUser}'@'localhost' IDENTIFIED BY '${DbPwd}';" 2>$null
& $mysql -uroot -p$RootPwd -e "GRANT ALL PRIVILEGES ON ${DbName}.* TO '${DbUser}'@'localhost'; FLUSH PRIVILEGES;" 2>$null

# STEP 4: Import base Cosmic schema (tables 001-024)
Write-Host "[4/6] Importing base Cosmic schema..." -ForegroundColor Yellow
$cosmicTables = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\tables'
if (Test-Path $cosmicTables) {
  $tableFiles = Get-ChildItem -Path $cosmicTables -Filter '*.sql' | Sort-Object Name
  foreach ($f in $tableFiles) {
    Write-Host "  Importing $($f.Name)..." -ForegroundColor Gray
    cmd /c "`"$mysql`" -uroot -p$RootPwd $DbName < `"$($f.FullName)`"" 2>$null
  }
}

# STEP 5: Import base Cosmic data (shops, drops, maker recipes)
Write-Host "[5/6] Importing base Cosmic data..." -ForegroundColor Yellow
$cosmicData = Join-Path $projectRoot 'backup-zips\Cosmic-master\src\main\resources\db\data'
if (Test-Path $cosmicData) {
  $dataFiles = Get-ChildItem -Path $cosmicData -Filter '*.sql' | Sort-Object Name
  foreach ($f in $dataFiles) {
    Write-Host "  Importing $($f.Name)..." -ForegroundColor Gray
    cmd /c "`"$mysql`" -uroot -p$RootPwd $DbName < `"$($f.FullName)`"" 2>$null
  }
}

# STEP 6: Apply Account Customizer migrations
Write-Host "[6/6] Applying Account Customizer migrations..." -ForegroundColor Yellow
$sqlDir = Join-Path $projectRoot 'sql'
$migrations = @('V001_create_account_template_tables.sql','V002_seed_maxcore_template.sql','V003_mysql57_compat.sql','V004_create_template_audit_log.sql','V005_create_handbook_tables.sql')
foreach ($m in $migrations) {
  $mPath = Join-Path $sqlDir $m
  if (Test-Path $mPath) {
    Write-Host "  Applying $m..." -ForegroundColor Gray
    cmd /c "`"$mysql`" -uroot -p$RootPwd $DbName < `"$mPath`"" 2>$null
  }
}

Write-Host "`n=== Setup Complete ===" -ForegroundColor Green
Write-Host "MySQL 5.7 service: MySQL57" -ForegroundColor Cyan
Write-Host "Database: $DbName" -ForegroundColor Cyan
Write-Host "DB User: $DbUser / $DbPwd" -ForegroundColor Cyan
Write-Host "Root: root / $RootPwd" -ForegroundColor Cyan
Write-Host "`nConnect in Workbench 6.3:" -ForegroundColor Yellow
Write-Host "  Host: localhost:3306" -ForegroundColor Gray
Write-Host "  User: root" -ForegroundColor Gray
Write-Host "  Password: $RootPwd" -ForegroundColor Gray
Write-Host "`nNext: Update config.yaml DB settings and copy Java sources to Cosmic repo.`n" -ForegroundColor White
