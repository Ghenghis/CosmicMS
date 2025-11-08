\
    Param(
      [string]$OutDir = ".\diagnostics"
    )
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory $OutDir | Out-Null }
    $ts = Get-Date -Format "yyyyMMdd-HHmm"
    $dir = Join-Path $OutDir "diag-$ts"
    New-Item -ItemType Directory $dir | Out-Null

    function copyIf($p) { if (Test-Path $p) { Copy-Item $p $dir -Recurse -Force } }

    # Copy key files (redact secrets manually if needed)
    copyIf ".\compose.yml"
    copyIf ".\.env"
    copyIf ".\.env-profiles"
    copyIf ".\server\configuration.ini"
    copyIf ".\server\config.yaml"
    copyIf ".\logs"

    # Docker and system info
    "== docker version ==" | Set-Content (Join-Path $dir "docker_version.txt")
    docker version >> (Join-Path $dir "docker_version.txt")
    "== docker info ==" | Set-Content (Join-Path $dir "docker_info.txt")
    docker info >> (Join-Path $dir "docker_info.txt")
    "== docker compose ps ==" | Set-Content (Join-Path $dir "compose_ps.txt")
    docker compose ps >> (Join-Path $dir "compose_ps.txt")
    "== docker compose logs --tail 500 ==" | Set-Content (Join-Path $dir "compose_logs.txt")
    docker compose logs --tail 500 >> (Join-Path $dir "compose_logs.txt")

    # Doctors
    try { .\scripts\config-doctor.ps1 -ExportJson | Out-Null } catch {}
    copyIf ".\logs\config-summary.json"
    "== port-doctor ==" | Set-Content (Join-Path $dir "port_doctor.txt")
    try { .\scripts\port-doctor.ps1 >> (Join-Path $dir "port_doctor.txt") } catch {}

    # OS info
    "== systeminfo ==" | Set-Content (Join-Path $dir "systeminfo.txt")
    try { systeminfo >> (Join-Path $dir "systeminfo.txt") } catch {}

    # Zip it
    $zip = Join-Path $OutDir ("diag-" + $ts + ".zip")
    if (Test-Path $zip) { Remove-Item $zip -Force }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [System.IO.Compression.ZipFile]::CreateFromDirectory($dir, $zip)
    Write-Host "Diagnostics bundle -> $zip" -ForegroundColor Green
