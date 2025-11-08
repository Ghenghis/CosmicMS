\
    Param(
      [Parameter(Mandatory=$true)][int]$Channels,
      [int]$BasePort = 7575,
      [string]$ComposePath = ".\compose.yml",
      [switch]$PatchConfigurationIni,
      [switch]$Restart
    )

    if ($Channels -lt 1) { Write-Error "Channels must be >= 1"; exit 1 }
    $endPort = $BasePort + $Channels - 1
    $range = "$BasePort-$endPort"

    if (-not (Test-Path $ComposePath)) {
      Write-Error "compose file not found: $ComposePath"
      exit 1
    }

    $lines = Get-Content $ComposePath
    $updated = $false
    $pattern = '^\s*-\s*"\d+-\d+:\d+-\d+"'
    for ($i=0; $i -lt $lines.Count; $i++) {
      if ($lines[$i] -match $pattern -and $lines[$i] -match "ports") {
        # unlikely to have "ports" on same line; keep searching
      }
    }
    # Simplest approach: replace any mapping that contains :####-####:####-####
    for ($i=0; $i -lt $lines.Count; $i++) {
      if ($lines[$i] -match '^\s*-\s*"\d+-\d+:\d+-\d+"') {
        $indent = ($lines[$i] -match '^(\s*)')[1]
        $lines[$i] = "$indent- `"$range:$range`""
        $updated = $true
        break
      }
    }
    if (-not $updated) {
      # Try to insert under server: ports:
      $insertAt = -1
      for ($i=0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*ports:\s*$') {
          $insertAt = $i + 1
        }
      }
      if ($insertAt -gt -1) {
        $lines = $lines[0..($insertAt-1)] + @("      - `"$range:$range`"") + $lines[$insertAt..($lines.Count-1)]
        $updated = $true
      }
    }

    if ($updated) {
      Set-Content $ComposePath ($lines -join "`n")
      Write-Host "Updated compose ports to $range" -ForegroundColor Green
    } else {
      Write-Warning "Could not find/add channel port mapping in compose.yml. Please update manually to $range:$range."
    }

    # Firewall: remove old "Maple v83 Channels ..." and add new
    Get-NetFirewallRule -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like "Maple v83 Channels *" } | ForEach-Object { Remove-NetFirewallRule -Name $_.Name }
    New-NetFirewallRule -DisplayName "Maple v83 Channels $range" -Direction Inbound -Protocol TCP -LocalPort $range -Action Allow | Out-Null
    Write-Host "Ensured firewall rule for channels $range." -ForegroundColor Green

    if ($PatchConfigurationIni) {
      $ini = ".\server\configuration.ini"
      if (Test-Path $ini) {
        $txt = Get-Content $ini -Raw
        $patched = $false
        $patterns = @("(?im)^(channel\.count\s*=\s*).*$","(?im)^(channels\s*=\s*).*$","(?im)^(channels\.count\s*=\s*).*$","(?im)^(channelNumber\s*=\s*).*$")
        foreach ($p in $patterns) {
          if ($txt -match $p) {
            $txt = [regex]::Replace($txt, $p, "`$1$Channels")
            $patched = $true
          }
        }
        if (-not $patched) {
          $txt += "`nchannels=$Channels`n"
        }
        Set-Content $ini $txt
        Write-Host "Patched server\\configuration.ini channel count to $Channels" -ForegroundColor Green
      } else {
        Write-Warning "server\\configuration.ini not found; skipped."
      }
    }

    if ($Restart) {
      Write-Host "Restarting stack..." -ForegroundColor Cyan
      docker compose down
      docker compose up -d --build
      Write-Host "Done." -ForegroundColor Green
    }
