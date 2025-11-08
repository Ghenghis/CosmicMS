\
    Param(
      [string]$OutDir = ".\logs\archive"
    )
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory $OutDir | Out-Null }
    $ts = Get-Date -Format "yyyyMMdd-HHmmss"
    $src = ".\logs"
    $dest = Join-Path $OutDir "server-$ts.log"
    if (Test-Path $src) {
      Get-ChildItem $src -Filter *.log -File -Recurse | ForEach-Object {
        Get-Content $_.FullName | Add-Content $dest
      }
      Write-Host "Archived logs -> $dest" -ForegroundColor Green
    } else {
      Write-Host "No logs directory found." -ForegroundColor Yellow
    }
