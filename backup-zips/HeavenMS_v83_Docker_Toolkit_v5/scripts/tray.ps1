\
    Param()

    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing

    $notifyIcon = New-Object System.Windows.Forms.NotifyIcon
    $notifyIcon.Icon = [System.Drawing.SystemIcons]::Information
    $notifyIcon.Text = "HeavenMS v83"
    $notifyIcon.Visible = $true

    $menu = New-Object System.Windows.Forms.ContextMenuStrip

    function Add-Item($text, $action) {
      $item = New-Object System.Windows.Forms.ToolStripMenuItem($text)
      $item.add_Click($action)
      [void]$menu.Items.Add($item)
      return $item
    }

    $startItem   = Add-Item "Start" { Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\Start_HeavenMS.ps1" }
    $stopItem    = Add-Item "Stop"  { Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\scripts\stop.ps1" }
    $restartItem = Add-Item "Restart" { 
      Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-Command","docker compose down; docker compose up -d --build" 
    }
    [void]$menu.Items.Add("-")
    $logsItem    = Add-Item "Tail Logs" { Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\scripts\tail-logs.ps1" }
    $smokeItem   = Add-Item "Smoke Tests" { Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\tests\smoke-tests.ps1" }
    $configItem  = Add-Item "Config Doctor" { Start-Process powershell -ArgumentList "-NoProfile","-ExecutionPolicy","Bypass","-File",".\scripts\config-doctor.ps1","-ExportJson" }
    [void]$menu.Items.Add("-")
    $exitItem    = Add-Item "Quit" { $notifyIcon.Visible = $false; [System.Windows.Forms.Application]::Exit() }

    $notifyIcon.ContextMenuStrip = $menu

    function Get-Status() {
      $state = @{
        docker = $false
        ports = @{
          login = $false
          channel = $false
        }
      }
      try {
        $v = (& docker info --format "{{json .ServerVersion}}" 2>$null)
        if ($v) { $state.docker = $true }
      } catch { $state.docker = $false }
      try {
        $p1 = Test-NetConnection -ComputerName 127.0.0.1 -Port 8484 -WarningAction SilentlyContinue
        $p2 = Test-NetConnection -ComputerName 127.0.0.1 -Port 7575 -WarningAction SilentlyContinue
        $state.ports.login = $p1.TcpTestSucceeded
        $state.ports.channel = $p2.TcpTestSucceeded
      } catch {}
      return $state
    }

    $timer = New-Object System.Windows.Forms.Timer
    $timer.Interval = 8000
    $timer.Add_Tick({
      $s = Get-Status
      $tip = "Docker: {0} | 8484: {1} | 7575: {2}" -f ($s.docker ? "OK" : "down"), ($s.ports.login ? "open" : "closed"), ($s.ports.channel ? "open" : "closed")
      $notifyIcon.Text = $tip
    })
    $timer.Start()

    [System.Windows.Forms.Application]::Run()
