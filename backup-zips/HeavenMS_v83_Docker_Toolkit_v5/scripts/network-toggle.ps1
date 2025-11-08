\
    Param(
      [ValidateSet("LOCAL","LAN","WAN")] [string]$Mode = "LOCAL",
      [string]$IP,
      [int]$ChannelFrom = 7575,
      [int]$ChannelTo = 7585,
      [switch]$PatchConfigurationIni
    )

    function Update-EnvIP([string]$newIp) {
      $envPath = ".\.env"
      if (-not (Test-Path $envPath)) {
        if (Test-Path ".\.env.example") { Copy-Item .\.env.example .\.env -Force }
      }
      if (-not (Test-Path $envPath)) {
        Set-Content $envPath "SERVER_IP=$newIp`n"
        return
      }
      $lines = Get-Content $envPath
      $found = $false
      $out = @()
      foreach ($ln in $lines) {
        if ($ln -match "^\s*SERVER_IP\s*=") {
          $out += "SERVER_IP=$newIp"
          $found = $true
        } else { $out += $ln }
      }
      if (-not $found) { $out += "SERVER_IP=$newIp" }
      Set-Content $envPath ($out -join "`n")
    }

    function Ensure-Firewall([int]$from,[int]$to) {
      $range = "$from-$to"
      $login = Get-NetFirewallRule -DisplayName "Maple v83 Login 8484" -ErrorAction SilentlyContinue
      if (-not $login) { New-NetFirewallRule -DisplayName "Maple v83 Login 8484" -Direction Inbound -Protocol TCP -LocalPort 8484 -Action Allow | Out-Null }
      $chan = Get-NetFirewallRule -DisplayName "Maple v83 Channels $range" -ErrorAction SilentlyContinue
      if (-not $chan) { New-NetFirewallRule -DisplayName "Maple v83 Channels $range" -Direction Inbound -Protocol TCP -LocalPort $range -Action Allow | Out-Null }
    }

    function Patch-ConfigurationIni([string]$newIp) {
      $ini = ".\server\configuration.ini"
      if (-not (Test-Path $ini)) { return }
      $txt = Get-Content $ini -Raw
      $txt = $txt -replace "(?im)^(server\.ip\s*=\s*).*$", "`$1$newIp"
      $txt = $txt -replace "(?im)^(host\s*=\s*).*$", "`$1$newIp"
      Set-Content $ini $txt
      Write-Host "Patched server\\configuration.ini IP to $newIp" -ForegroundColor Green
    }

    switch ($Mode) {
      "LOCAL" {
        $target = "127.0.0.1"
        Update-EnvIP $target
        Ensure-Firewall -from $ChannelFrom -to $ChannelTo
        if ($PatchConfigurationIni) { Patch-ConfigurationIni $target }
        Write-Host "Switched to LOCAL ($target)." -ForegroundColor Green
      }
      "LAN" {
        if (-not $IP) { Write-Error "Provide -IP your_LAN_IP (e.g., 192.168.1.50)"; exit 1 }
        Update-EnvIP $IP
        Ensure-Firewall -from $ChannelFrom -to $ChannelTo
        if ($PatchConfigurationIni) { Patch-ConfigurationIni $IP }
        Write-Host "Switched to LAN ($IP). Configure your client/launcher to this IP." -ForegroundColor Green
      }
      "WAN" {
        if (-not $IP) { Write-Error "Provide -IP your_public_IP"; exit 1 }
        Update-EnvIP $IP
        Ensure-Firewall -from $ChannelFrom -to $ChannelTo
        if ($PatchConfigurationIni) { Patch-ConfigurationIni $IP }
        Write-Host "Switched to WAN ($IP)." -ForegroundColor Green
        Write-Host ">> IMPORTANT: Set up router port forwarding for TCP 8484 and $ChannelFrom-$ChannelTo to this host."
      }
    }
