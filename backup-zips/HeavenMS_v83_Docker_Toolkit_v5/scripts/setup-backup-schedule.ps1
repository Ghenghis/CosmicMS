\
    Param(
      [string]$Time = "02:30"
    )
    $taskName = "HeavenMS Nightly Backup"
    $ps = (Get-Location).Path + "\scripts\backup-db.ps1"
    $trigger = New-ScheduledTaskTrigger -Daily -At $Time
    $action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$ps`""
    Register-ScheduledTask -TaskName $taskName -Trigger $trigger -Action $action -Description "HeavenMS nightly DB backup" -User "$env:UserName" -RunLevel LeastPrivilege -Force | Out-Null
    Write-Host "Scheduled '$taskName' at $Time." -ForegroundColor Green
