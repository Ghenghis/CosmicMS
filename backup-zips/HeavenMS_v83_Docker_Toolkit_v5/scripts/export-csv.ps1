\
    Param(
      [string]$DbUser = "root",
      [string]$DbPass = "heaven",
      [string]$DbName = "heavenms"
    )
    $outDir = ".\exports"
    if (-not (Test-Path $outDir)) { New-Item -ItemType Directory $outDir | Out-Null }

    function Dump([string]$table,[string]$file) {
      $sql = "SELECT * FROM {0}" -f $table
      $tmp = Join-Path $outDir "$table.tmp.tsv"
      $csv = Join-Path $outDir $file
      docker exec -i heavenms-db mysql -u$DbUser -p$DbPass -N -e "USE $DbName; $sql" | Out-File -Encoding UTF8 $tmp
      # Convert TSV to CSV
      (Get-Content $tmp) | ForEach-Object { $_ -replace "\t", "," } | Set-Content $csv
      Remove-Item $tmp
      Write-Host "Exported $table -> $csv" -ForegroundColor Green
    }

    # Only dump if exists
    function Table-Exists([string]$t) {
      $q = "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='$DbName' AND TABLE_NAME='$t';"
      $c = docker exec -i heavenms-db mysql -u$DbUser -p$DbPass -N -e "$q"
      return ($c -as [int]) -gt 0
    }

    foreach ($t in @("accounts","characters")) {
      if (Table-Exists $t) { Dump $t "$t.csv" } else { Write-Host "$t not found; skipped." -ForegroundColor Yellow }
    }
