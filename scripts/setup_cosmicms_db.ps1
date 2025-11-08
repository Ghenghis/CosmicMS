param(
  [string]$MySQLBase = "C:\mysql-5.7.44",
  [string]$RootPwd = "cosmicRoot!57",
  [string]$DbName = "CosmicMS",
  [string]$DbUser = "cosmic",
  [string]$DbPwd = "cosmicDev!57"
)

$mysql = Join-Path $MySQLBase 'bin\mysql.exe'

function Invoke-MySql([string]$Sql) {
  & $mysql -uroot -p$RootPwd -e $Sql
}

# Create DB, user, and grant privileges (idempotent)
Invoke-MySql "CREATE DATABASE IF NOT EXISTS `${DbName} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
Invoke-MySql "DROP USER IF EXISTS '${DbUser}'@'localhost';"
Invoke-MySql "CREATE USER '${DbUser}'@'localhost' IDENTIFIED BY '${DbPwd}';"
Invoke-MySql "GRANT ALL PRIVILEGES ON `${DbName}.* TO '${DbUser}'@'localhost'; FLUSH PRIVILEGES;"

# Determine if base schema exists (accounts table)
$accCount = & $mysql -N -B -uroot -p$RootPwd -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${DbName}' AND table_name='accounts';"
if ($accCount -eq '0') {
  Write-Host "WARNING: Base Cosmic schema not found in $DbName (missing 'accounts' table). Run Cosmic base schema first, then re-run this script for migrations." -ForegroundColor Yellow
}

# Paths to migrations
$packRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$sqlDir = Join-Path $packRoot 'sql'
$files = @(
  'V001_create_account_template_tables.sql',
  'V002_seed_maxcore_template.sql',
  'V003_mysql57_compat.sql',
  'V004_create_template_audit_log.sql',
  'V005_create_handbook_tables.sql'
) | ForEach-Object { Join-Path $sqlDir $_ }

foreach ($f in $files) {
  if (Test-Path $f) {
    Write-Host "Applying $(Split-Path $f -Leaf)" -ForegroundColor Cyan
    # Using input redirection to support DELIMITER and multi-statements
    $cmd = "`"$mysql`" -uroot -p$RootPwd `${DbName} < `"$f`""
    cmd.exe /c $cmd | Out-Null
  }
}

Write-Host "Migration complete." -ForegroundColor Green
