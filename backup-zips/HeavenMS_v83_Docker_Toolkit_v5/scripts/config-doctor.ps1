\
    Param(
      [switch]$ExportJson
    )

    $iniPath = ".\server\configuration.ini"
    $yamlPath = ".\server\config.yaml"
    $result = [ordered]@{
      found = @()
      suggestions = @()
    }

    function Parse-IniLine($line) {
      if ($line -match '^\s*#') { return $null }
      if ($line -match '^\s*;') { return $null }
      if ($line -match '^\s*$') { return $null }
      if ($line -match '^\s*([A-Za-z0-9\.\-_]+)\s*=\s*(.+?)\s*$') {
        return @{ key=$matches[1]; value=$matches[2] }
      }
      return $null
    }

    $keys = @{
      ip = @("server.ip","host","ip","login.ip","channel.ip")
      channels = @("channels","channel.count","channels.count","channelNumber")
      exp = @("expRate","rate.exp","exp")
      drop= @("dropRate","rate.drop","drop")
      meso= @("mesoRate","rate.meso","meso")
      loginPort = @("login.port","port.login","loginPort")
      channelBasePort = @("channel.base.port","channel.port","baseChannelPort")
    }

    $kv = @{}  # collected key->value
    if (Test-Path $iniPath) {
      Get-Content $iniPath | ForEach-Object {
        $p = Parse-IniLine $_
        if ($p) { $kv[$p.key] = $p.value }
      }
      $result.found += "configuration.ini"
    }
    if (Test-Path $yamlPath) {
      # naive YAML parse (key: value) top-level only
      Get-Content $yamlPath | ForEach-Object {
        if ($_ -match '^\s*([A-Za-z0-9\.\-_]+)\s*:\s*(.+?)\s*$') {
          $kv[$matches[1]] = $matches[2]
        }
      }
      $result.found += "config.yaml"
    }

    function Find-Any([string[]]$candidates) {
      foreach ($c in $candidates) {
        if ($kv.ContainsKey($c)) { return @{name=$c; value=$kv[$c]} }
      }
      return $null
    }

    $summary = [ordered]@{
      ip = (Find-Any $keys.ip)
      channels = (Find-Any $keys.channels)
      exp = (Find-Any $keys.exp)
      drop = (Find-Any $keys.drop)
      meso = (Find-Any $keys.meso)
      loginPort = (Find-Any $keys.loginPort)
      channelBasePort = (Find-Any $keys.channelBasePort)
    }

    Write-Host "==> Config Doctor" -ForegroundColor Cyan
    $summary.Keys | ForEach-Object {
      $v = $summary[$_]
      if ($v) { "{0}: {1} = {2}" -f $_, $v.name, $v.value | Write-Host }
      else { "{0}: (not found)" -f $_ | Write-Host }
    }

    if ($ExportJson) {
      $json = ConvertTo-Json -Depth 4 -InputObject $summary
      $out = ".\logs\config-summary.json"
      $dir = Split-Path $out
      if (-not (Test-Path $dir)) { New-Item -ItemType Directory $dir | Out-Null }
      Set-Content $out $json
      Write-Host "Exported to $out" -ForegroundColor Green
    }

    # Suggestions
    if (-not $summary.ip) { $result.suggestions += "Set server IP via scripts\\network-toggle.ps1" }
    if (-not $summary.channels) { $result.suggestions += "Set channel count via scripts\\channels-tuner.ps1" }
    if (-not $summary.exp) { $result.suggestions += "Set EXP rate via scripts\\rates-tuner.ps1" }
    if (-not $summary.drop) { $result.suggestions += "Set DROP rate via scripts\\rates-tuner.ps1" }
    if (-not $summary.meso) { $result.suggestions += "Set MESO rate via scripts\\rates-tuner.ps1" }

    if ($result.suggestions.Count -gt 0) {
      Write-Host "`nRecommendations:" -ForegroundColor Yellow
      $result.suggestions | ForEach-Object { " - $_" | Write-Host }
    }
