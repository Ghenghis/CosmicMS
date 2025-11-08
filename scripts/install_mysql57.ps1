param(
  [string]$MySQLBase = "C:\mysql-5.7.44",
  [int]$Port = 3306,
  [string]$RootPwd = "cosmicRoot!57"
)

$mysqld = Join-Path $MySQLBase 'bin\mysqld.exe'
$mysql = Join-Path $MySQLBase 'bin\mysql.exe'
$mysqladmin = Join-Path $MySQLBase 'bin\mysqladmin.exe'

# stop/remove older services if present
foreach ($n in 'MySQL','MySQL57','MySQL80','mysqld') {
  $s = Get-Service -Name $n -ErrorAction SilentlyContinue
  if ($s -and $s.Status -ne 'Stopped') { Stop-Service $n -Force -ErrorAction SilentlyContinue }
}
try { & $mysqld --remove MySQL57 | Out-Null } catch {}

# dirs and my.ini
New-Item -ItemType Directory -Force -Path $MySQLBase | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $MySQLBase 'data') | Out-Null
$ini = "[mysqld]`r`n"+
  "basedir=$MySQLBase`r`n"+
  "datadir=$MySQLBase\data`r`n"+
  "port=$Port`r`n"+
  "character-set-server=utf8mb4`r`n"+
  "collation-server=utf8mb4_unicode_ci`r`n"+
  "explicit_defaults_for_timestamp=true`r`n`r`n[client]`r`n"+
  "default-character-set=utf8mb4`r`n"
Set-Content -Path (Join-Path $MySQLBase 'my.ini') -Value $ini -Encoding Ascii

# init if needed
if (-not (Test-Path (Join-Path $MySQLBase 'data\ibdata1'))) {
  & $mysqld --initialize-insecure --basedir=$MySQLBase --datadir=(Join-Path $MySQLBase 'data')
}

# install service + start
& $mysqld --install MySQL57 --defaults-file=(Join-Path $MySQLBase 'my.ini')
Start-Service MySQL57
Start-Sleep -Seconds 5

# set root password if not set
try { & $mysqladmin -u root password $RootPwd } catch { }

# quick ping
& $mysql -uroot -p$RootPwd -e "SELECT VERSION() AS mysql57_version;"
