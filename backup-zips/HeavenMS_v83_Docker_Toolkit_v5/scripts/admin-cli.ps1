\
    Param(
      [string]$DbUser = "root",
      [string]$DbPass = "heaven",
      [string]$DbName = "heavenms"
    )

    function Exec-SQL([string]$sql) {
      docker exec -i heavenms-db mysql -u$DbUser -p$DbPass $DbName -N -e "$sql"
    }
    function Table-HasColumn([string]$table, [string]$column) {
      $q = "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='$DbName' AND TABLE_NAME='$table' AND COLUMN_NAME='$column';"
      $c = docker exec -i heavenms-db mysql -u$DbUser -p$DbPass -N -e "$q"
      return ($c -as [int]) -gt 0
    }
    function Pause-Read() { Write-Host ""; Read-Host "Press ENTER to continue" | Out-Null }

    function Fill-Placeholders([string]$sqlText) {
      $matches = [regex]::Matches($sqlText, "@([A-Z0-9_]+)@")
      $names = @()
      foreach ($m in $matches) {
        $n = $m.Groups[1].Value
        if (-not $names.Contains($n)) { $names += $n }
      }
      foreach ($name in $names) {
        $val = Read-Host "Value for @$name@"
        $sqlText = $sqlText.Replace("@$name@", $val)
      }
      return $sqlText
    }

    while ($true) {
      Clear-Host
      Write-Host "==> HeavenMS Admin CLI" -ForegroundColor Cyan
      Write-Host "1) Set GM level for character"
      Write-Host "2) Set mesos for character"
      Write-Host "3) Grant NX / Maple Points to account"
      Write-Host "4) Warp character to map id"
      Write-Host "5) Ban / Unban account"
      Write-Host "6) Execute SQL template (admin\\sql-templates) with @PLACEHOLDER@ prompts"
      Write-Host "7) Run arbitrary SQL"
      Write-Host "0) Exit"
      $c = Read-Host "Choose"
      switch ($c) {
        "1" {
          $name = Read-Host "Character name"
          $gm = Read-Host "GM level (0..5)"; if (-not $gm) { $gm = "5" }
          if (Table-HasColumn "characters" "gm") {
            Exec-SQL "UPDATE characters SET gm=$gm WHERE name='$name';"
            Write-Host "GM updated for $name." -ForegroundColor Green
          } else { Write-Warning "characters.gm not found." }
          Pause-Read
        }
        "2" {
          $name = Read-Host "Character name"
          $meso = Read-Host "Mesos amount (e.g., 10000000)"
          $col = (Table-HasColumn "characters" "meso") ? "meso" : ((Table-HasColumn "characters" "mesos") ? "mesos" : $null)
          if ($col) {
            Exec-SQL "UPDATE characters SET $col=$meso WHERE name='$name';"
            Write-Host "Mesos updated for $name." -ForegroundColor Green
          } else { Write-Warning "characters.meso/mesos column not found." }
          Pause-Read
        }
        "3" {
          $acc = Read-Host "Account name"
          $amount = Read-Host "Amount"
          $col = $null
          foreach ($cand in @("nxCredit","nx","maplepoints","mPoints","cash")) {
            if (Table-HasColumn "accounts" $cand) { $col = $cand; break }
          }
          if ($col) {
            Exec-SQL "UPDATE accounts SET $col=$amount WHERE name='$acc';"
            Write-Host "NX/Points updated for $acc ($col=$amount)." -ForegroundColor Green
          } else { Write-Warning "No known NX/points column found on accounts." }
          Pause-Read
        }
        "4" {
          $name = Read-Host "Character name"
          $map = Read-Host "Target map id"
          $col = (Table-HasColumn "characters" "map") ? "map" : ((Table-HasColumn "characters" "mapid") ? "mapid" : $null)
          if ($col) {
            Exec-SQL "UPDATE characters SET $col=$map WHERE name='$name';"
            Write-Host "Warped $name to map $map (on next login)." -ForegroundColor Green
          } else { Write-Warning "characters.map/mapid column not found." }
          Pause-Read
        }
        "5" {
          $acc = Read-Host "Account name"
          $ban = Read-Host "Ban? (y/n)"
          if (Table-HasColumn "accounts" "banned") {
            $v = ($ban -match "y|Y") ? 1 : 0
            Exec-SQL "UPDATE accounts SET banned=$v WHERE name='$acc';"
            Write-Host "Account $acc " -NoNewline
            if ($v -eq 1) { Write-Host "banned." -ForegroundColor Yellow } else { Write-Host "unbanned." -ForegroundColor Green }
          } else { Write-Warning "accounts.banned column not found." }
          Pause-Read
        }
        "6" {
          $tplDir = "admin\\sql-templates"
          if (-not (Test-Path $tplDir)) { Write-Warning "Template dir missing."; Pause-Read; continue }
          Write-Host "Templates:" -ForegroundColor Cyan
          Get-ChildItem $tplDir -Filter *.sql | ForEach-Object { Write-Host " - $($_.Name)" }
          $file = Read-Host "Enter template filename (e.g., starter-gear-set.sql)"
          $full = Join-Path $tplDir $file
          if (-not (Test-Path $full)) { Write-Warning "Not found: $full"; Pause-Read; continue }
          $sql = Get-Content $full -Raw
          $sql = Fill-Placeholders $sql
          Write-Host "`n--- SQL Preview ---`n$sql`n-------------------"
          $ok = Read-Host "Execute? (type YES)"
          if ($ok -eq "YES") {
            Exec-SQL "$sql"
            Write-Host "Executed." -ForegroundColor Green
          } else { Write-Host "Skipped." -ForegroundColor Yellow }
          Pause-Read
        }
        "7" {
          Write-Host "Enter SQL to run (single line)."
          $sql = Read-Host "SQL"
          if ($sql) {
            Exec-SQL "$sql"
            Write-Host "Executed." -ForegroundColor Green
          }
          Pause-Read
        }
        "0" { break }
        default { }
      }
    }
