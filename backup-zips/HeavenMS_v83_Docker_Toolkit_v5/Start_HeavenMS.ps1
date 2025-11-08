\
    Param(
      [switch]$ForceDbInit
    )
    Write-Host "==> HeavenMS v83 Start (idempotent)" -ForegroundColor Cyan

    if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
      Write-Error "Docker Desktop / docker CLI not found. Install Docker Desktop and retry."
      exit 1
    }

    # First-run detection: if server folder missing or empty, clone; otherwise update.
    $server = ".\server"
    $isFirst = $true
    if (Test-Path $server) {
      $files = Get-ChildItem $server -Force | Where-Object { $_.Name -ne ".git" }
      if ($files) { $isFirst = $false }
    }

    if ($isFirst) {
      .\scripts\10-clone-or-update.ps1
    } else {
      .\scripts\10-clone-or-update.ps1
    }

    .\scripts\40-open-firewall.ps1
    .\scripts\30-build-and-run.ps1

    if ($isFirst -or $ForceDbInit) {
      .\scripts\20-db-bootstrap.ps1
    }

    .\tests\smoke-tests.ps1
    Write-Host "==> Start complete." -ForegroundColor Green
