# =================================================================
# AUTOMATED HEX EDIT - REMOVE PIC POPUP
# =================================================================
# This script automatically patches MapleStory.exe to remove PIC
# =================================================================

param(
    [string]$ExePath = "g:\mapestory\MapleStory.exe",
    [switch]$DryRun
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AUTOMATED PIC REMOVAL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if file exists
if (-not (Test-Path $ExePath)) {
    Write-Host "ERROR: MapleStory.exe not found at: $ExePath" -ForegroundColor Red
    exit 1
}

# Create backup if not exists
$backupPath = $ExePath -replace '\.exe$', '_ORIGINAL.exe'
if (-not (Test-Path $backupPath)) {
    Write-Host "Creating backup: $backupPath" -ForegroundColor Yellow
    Copy-Item $ExePath $backupPath
    Write-Host "✓ Backup created!" -ForegroundColor Green
} else {
    Write-Host "✓ Backup already exists: $backupPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "Reading MapleStory.exe..." -ForegroundColor Yellow

# Read the entire file as bytes
$bytes = [System.IO.File]::ReadAllBytes($ExePath)
Write-Host "✓ File loaded: $($bytes.Length) bytes" -ForegroundColor Green

# Pattern to search for: 74 ?? 8B ?? ?? ?? ?? ?? 85
# We're looking for: 74 0F 8B (most common)
Write-Host ""
Write-Host "Searching for PIC check patterns..." -ForegroundColor Yellow

$patternsFound = @()
$editsToMake = @()

# Search for common PIC patterns
# Pattern 1: 74 0F 8B (JE instruction)
for ($i = 0; $i -lt ($bytes.Length - 10); $i++) {
    if ($bytes[$i] -eq 0x74 -and $bytes[$i+2] -eq 0x8B) {
        $context = ($bytes[$i..($i+9)] | ForEach-Object { $_.ToString("X2") }) -join " "
        Write-Host "  Found pattern at offset 0x$($i.ToString('X8')): $context" -ForegroundColor Cyan
        
        $patternsFound += @{
            Offset = $i
            OldByte = $bytes[$i]
            NewByte = 0xEB
            Context = $context
        }
    }
}

# Pattern 2: 74 ?? 8D (alternative PIC check)
for ($i = 0; $i -lt ($bytes.Length - 10); $i++) {
    if ($bytes[$i] -eq 0x74 -and $bytes[$i+2] -eq 0x8D) {
        $context = ($bytes[$i..($i+9)] | ForEach-Object { $_.ToString("X2") }) -join " "
        Write-Host "  Found pattern at offset 0x$($i.ToString('X8')): $context" -ForegroundColor Cyan
        
        $patternsFound += @{
            Offset = $i
            OldByte = $bytes[$i]
            NewByte = 0xEB
            Context = $context
        }
    }
}

if ($patternsFound.Count -eq 0) {
    Write-Host ""
    Write-Host "ERROR: No PIC patterns found!" -ForegroundColor Red
    Write-Host "This might mean:" -ForegroundColor Yellow
    Write-Host "  1. PIC is already removed" -ForegroundColor Yellow
    Write-Host "  2. This is a different client version" -ForegroundColor Yellow
    Write-Host "  3. Pattern has changed" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Found $($patternsFound.Count) potential PIC check(s)" -ForegroundColor Green
Write-Host ""

if ($DryRun) {
    Write-Host "DRY RUN MODE - No changes will be made" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Would patch the following:" -ForegroundColor Cyan
    foreach ($pattern in $patternsFound) {
        Write-Host "  Offset 0x$($pattern.Offset.ToString('X8')): 0x$($pattern.OldByte.ToString('X2')) → 0x$($pattern.NewByte.ToString('X2'))" -ForegroundColor White
    }
    exit 0
}

# Ask user which patterns to patch
Write-Host "Which pattern(s) should we patch?" -ForegroundColor Yellow
Write-Host "  [A] All patterns" -ForegroundColor White
Write-Host "  [1] First pattern only (recommended)" -ForegroundColor White
Write-Host "  [N] None (cancel)" -ForegroundColor White
Write-Host ""
$choice = Read-Host "Your choice"

$toPatch = @()
switch ($choice.ToUpper()) {
    "A" { $toPatch = $patternsFound }
    "1" { $toPatch = @($patternsFound[0]) }
    "N" { 
        Write-Host "Cancelled." -ForegroundColor Yellow
        exit 0
    }
    default {
        Write-Host "Invalid choice. Cancelled." -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "Applying patches..." -ForegroundColor Yellow

foreach ($patch in $toPatch) {
    $bytes[$patch.Offset] = $patch.NewByte
    Write-Host "  ✓ Patched offset 0x$($patch.Offset.ToString('X8')): 0x$($patch.OldByte.ToString('X2')) → 0x$($patch.NewByte.ToString('X2'))" -ForegroundColor Green
}

# Write the patched file
Write-Host ""
Write-Host "Writing patched file..." -ForegroundColor Yellow
[System.IO.File]::WriteAllBytes($ExePath, $bytes)
Write-Host "✓ File saved!" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  PIC REMOVAL COMPLETE!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Patched $($toPatch.Count) location(s)" -ForegroundColor Green
Write-Host ""
Write-Host "NEXT STEPS:" -ForegroundColor Yellow
Write-Host "  1. Launch MapleStory.exe" -ForegroundColor White
Write-Host "  2. Login and select a character" -ForegroundColor White
Write-Host "  3. Check if PIC popup is gone" -ForegroundColor White
Write-Host ""
Write-Host "If it doesn't work or breaks:" -ForegroundColor Yellow
Write-Host "  Run: .\restore-client.bat" -ForegroundColor White
Write-Host ""
