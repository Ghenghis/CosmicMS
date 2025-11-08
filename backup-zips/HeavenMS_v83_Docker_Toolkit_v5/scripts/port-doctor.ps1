\
    Param()

    Write-Host "==> Port Doctor" -ForegroundColor Cyan

    $ini = ".\server\configuration.ini"
    $channels = $null
    if (Test-Path $ini) {
      $txt = Get-Content $ini -Raw
      if ($txt -match "(?im)^(channels|channel\.count|channels\.count|channelNumber)\s*=\s*(\d+)\s*$") {
        $channels = [int]$matches[2]
      }
    }
    if (-not $channels) { $channels = 1 }

    $compose = ".\compose.yml"
    $range = $null
    if (Test-Path $compose) {
      $m = (Get-Content $compose) -match '^\s*-\s*"\d+-\d+:\d+-\d+"'
      $line = $m | Select-Object -First 1
      if ($line -match '(\d+)-(\d+):(\d+)-(\d+)') {
        $range = @{ from=[int]$matches[1]; to=[int]$matches[2] }
      }
    }
    if (-not $range) { Write-Warning "Could not find channel port range in compose.yml"; }

    # Expected range length
    if ($range) {
      $expected = $range.to - $range.from + 1
      Write-Host ("compose.yml channels range: {0}-{1} ({2} ports)" -f $range.from,$range.to,$expected)
      Write-Host ("configuration.ini channels: {0}" -f $channels)
      if ($expected -ne $channels) {
        Write-Warning "Mismatch: compose publishes $expected channel ports but configuration.ini reports $channels"
      } else {
        Write-Host "compose.yml and configuration.ini appear consistent." -ForegroundColor Green
      }
    }

    foreach ($p in 8484, 7575) {
      $res = Test-NetConnection 127.0.0.1 -Port $p -WarningAction SilentlyContinue
      "{0}: {1}" -f $p, ($res.TcpTestSucceeded ? "OPEN" : "closed") | Write-Host
    }
