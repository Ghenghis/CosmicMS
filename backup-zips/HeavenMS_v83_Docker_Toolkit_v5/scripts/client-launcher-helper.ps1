\
    Param(
      [ValidateSet("guide","scan","patch")][string]$Mode = "guide",
      [string]$ExePath,
      [string]$TargetIP,
      [switch]$ConfirmPatch
    )

    function Save-Guide() {
      $out = ".\client\LAUNCHER_HELPER.md"
      $txt = @"
# Client Launcher Helper (Guide)

**Options**

1) **Open-source client (recommended): HeavenClient**
   - Clone the repo (per its docs).
   - Locate the IP/host config in source (often an app config or constant).
   - Set to your server IP (127.0.0.1 for local; LAN/WAN otherwise).
   - Build the client; copy the build next to your v83 files.
   - Pros: safer, no hex edits; you control the code.
   - Cons: you must build it.

2) **Existing launcher / localhost.exe**
   - Many legacy launchers embed a dotted IP string (e.g., `127.0.0.1`).
   - If the launcher refuses config files, people historically **hex-edit the IP**.
   - **This script can only report finds or attempt a same-length ASCII replacement**.
   - For different-length IPs (e.g., changing `127.0.0.1` to `192.168.1.50`), use a proper hex editor and guides.
"@
      Set-Content $out $txt
      Write-Host "Saved $out" -ForegroundColor Green
    }

    function Scan-Exe([string]$path) {
      if (-not (Test-Path $path)) { Write-Error "Not found: $path"; exit 1 }
      $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path $path))
      $text  = [System.Text.Encoding]::ASCII.GetString($bytes)
      $regex = [regex]'\b\d{1,3}(\.\d{1,3}){3}\b'
      $matches = $regex.Matches($text)
      $ips = New-Object System.Collections.Generic.HashSet[string]
      foreach ($m in $matches) { [void]$ips.Add($m.Value) }
      $report = ".\client\launcher_scan_report.txt"
      "IP strings found in $path:" | Set-Content $report
      foreach ($ip in $ips) { Add-Content $report " - $ip" }
      Write-Host "Wrote report -> $report" -ForegroundColor Green
    }

    function Patch-Exe([string]$path,[string]$target,[switch]$confirm) {
      if (-not (Test-Path $path)) { Write-Error "Not found: $path"; exit 1 }
      if (-not $target) { Write-Error "Provide -TargetIP"; exit 1 }
      $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path $path))
      $text  = [System.Text.Encoding]::ASCII.GetString($bytes)
      $regex = [regex]'\b\d{1,3}(\.\d{1,3}){3}\b'
      $matches = $regex.Matches($text)

      if ($matches.Count -eq 0) { Write-Warning "No dotted IP strings found."; return }

      # Only allow same-length replacement for safety
      $replCount = 0
      foreach ($m in $matches) {
        $ip = $m.Value
        if ($ip.Length -eq $target.Length) {
          if (-not $confirm) {
            Write-Host "Found candidate same-length IP: $ip -> (can patch to) $target. Re-run with -ConfirmPatch to apply." -ForegroundColor Yellow
          } else {
            $text = $text.Substring(0, $m.Index) + $target + $text.Substring($m.Index + $ip.Length)
            $replCount++
          }
        }
      }
      if ($replCount -gt 0 -and $confirm) {
        $out = [System.IO.Path]::Combine((Split-Path $path), ([System.IO.Path]::GetFileNameWithoutExtension($path) + ".patched" + [System.IO.Path]::GetExtension($path)))
        $outBytes = [System.Text.Encoding]::ASCII.GetBytes($text)
        [System.IO.File]::WriteAllBytes($out, $outBytes)
        Write-Host "Patched file saved -> $out  (Backup original!)" -ForegroundColor Green
      } elseif ($confirm) {
        Write-Warning "No same-length candidates to patch."
      }
    }

    switch ($Mode) {
      "guide" { Save-Guide }
      "scan"  { if (-not $ExePath) { Write-Error "Provide -ExePath"; exit 1 }; Scan-Exe -path $ExePath }
      "patch" { if (-not $ExePath) { Write-Error "Provide -ExePath"; exit 1 }; Patch-Exe -path $ExePath -target $TargetIP -confirm:$ConfirmPatch }
    }
