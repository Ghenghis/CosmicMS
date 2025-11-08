\
    Param(
      [int]$ExpRate,
      [int]$DropRate,
      [int]$MesoRate,
      [string]$IniPath = ".\server\configuration.ini"
    )

    if (-not (Test-Path $IniPath)) {
      Write-Error "Not found: $IniPath"
      exit 1
    }

    $txt = Get-Content $IniPath -Raw
    $changed = $false

    function Patch-Key([string]$keyPattern,[string]$value) {
      param($txtRef)
      if (-not $value) { return $txtRef, $false }
      $rx = "(?im)^($keyPattern\s*=\s*).*$"
      if ($txtRef -match $rx) {
        $txtRef = [regex]::Replace($txtRef, $rx, "`$1$value")
        return $txtRef, $true
      }
      return $txtRef, $false
    }

    # Try a handful of common patterns per rate
    if ($PSBoundParameters.ContainsKey("ExpRate")) {
      foreach ($pat in @("expRate","rate\.exp","exp")) {
        $txt, $hit = Patch-Key -keyPattern $pat -value $ExpRate -txtRef $txt
        if ($hit) { $changed = $true; break }
      }
    }
    if ($PSBoundParameters.ContainsKey("DropRate")) {
      foreach ($pat in @("dropRate","rate\.drop","drop")) {
        $txt, $hit = Patch-Key -keyPattern $pat -value $DropRate -txtRef $txt
        if ($hit) { $changed = $true; break }
      }
    }
    if ($PSBoundParameters.ContainsKey("MesoRate")) {
      foreach ($pat in @("mesoRate","rate\.meso","meso")) {
        $txt, $hit = Patch-Key -keyPattern $pat -value $MesoRate -txtRef $txt
        if ($hit) { $changed = $true; break }
      }
    }

    # Append any missing keys (use common names)
    if ($PSBoundParameters.ContainsKey("ExpRate") -and ($txt -notmatch '(?im)^expRate\s*=')) { $txt += "`nexpRate=$ExpRate" ; $changed = $true }
    if ($PSBoundParameters.ContainsKey("DropRate") -and ($txt -notmatch '(?im)^dropRate\s*=')) { $txt += "`ndropRate=$DropRate" ; $changed = $true }
    if ($PSBoundParameters.ContainsKey("MesoRate") -and ($txt -notmatch '(?im)^mesoRate\s*=')) { $txt += "`nmesoRate=$MesoRate" ; $changed = $true }

    if ($changed) {
      Set-Content $IniPath $txt
      Write-Host "Rates updated in $IniPath." -ForegroundColor Green
    } else {
      Write-Host "No changes made; keys may already match." -ForegroundColor Yellow
    }
