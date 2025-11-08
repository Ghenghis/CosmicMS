\
    Param(
      [ValidateSet("save","use","list")] [string]$Action,
      [string]$Name,
      [string]$ServerIP
    )

    $dir = ".\.env-profiles"
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory $dir | Out-Null }

    switch ($Action) {
      "save" {
        if (-not $Name) { Write-Error "Provide -Name"; exit 1 }
        $envPath = ".\.env"
        if (-not (Test-Path $envPath)) { Write-Error ".env not found"; exit 1 }
        Copy-Item $envPath (Join-Path $dir "$Name.env") -Force
        Write-Host "Saved profile '$Name'." -ForegroundColor Green
      }
      "use" {
        if (-not $Name) { Write-Error "Provide -Name"; exit 1 }
        $src = Join-Path $dir "$Name.env"
        if (-not (Test-Path $src)) { Write-Error "Profile not found: $Name"; exit 1 }
        Copy-Item $src ".\.env" -Force
        if ($ServerIP) {
          (Get-Content ".\.env") | ForEach-Object {
            if ($_ -match "^\s*SERVER_IP\s*=") {
              "SERVER_IP=$ServerIP"
            } else { $_ }
          } | Set-Content ".\.env"
        }
        Write-Host "Using profile '$Name'." -ForegroundColor Green
      }
      "list" {
        Get-ChildItem $dir -Filter *.env | ForEach-Object { Write-Host " - $($_.BaseName)" }
      }
    }
