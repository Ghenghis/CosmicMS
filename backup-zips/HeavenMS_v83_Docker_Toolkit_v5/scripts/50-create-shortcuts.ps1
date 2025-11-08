\
    Param()

    $Desktop = [Environment]::GetFolderPath('Desktop')
    function Make-Link($name,$target,$args) {
      $ws = New-Object -ComObject WScript.Shell
      $lnk = $ws.CreateShortcut((Join-Path $Desktop "$name.lnk"))
      $lnk.TargetPath = "powershell.exe"
      $lnk.Arguments = "-NoProfile -ExecutionPolicy Bypass -File `"$target`" $args"
      $lnk.WorkingDirectory = (Split-Path $target)
      $lnk.IconLocation = "powershell.exe,0"
      $lnk.Save()
    }

    $root = (Get-Location).Path
    Make-Link "HeavenMS - Start" (Join-Path $root "Start_HeavenMS.ps1") ""
    Make-Link "HeavenMS - Stop" (Join-Path $root "scripts\stop.ps1") ""
    Make-Link "HeavenMS - Admin CLI" (Join-Path $root "scripts\admin-cli.ps1") ""
    Make-Link "HeavenMS - Tail Logs" (Join-Path $root "scripts\tail-logs.ps1") ""

    Write-Host "✓ Shortcuts created on Desktop." -ForegroundColor Green
