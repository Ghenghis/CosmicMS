# Copy NPC scripts and UI files to Cosmic repo
$ErrorActionPreference = 'Stop'

$packRoot = "g:\mapestory"
$cosmicRepo = "$packRoot\backup-zips\Cosmic-master"

Write-Host "`n=== Copying Game Assets to Cosmic Repo ===" -ForegroundColor Cyan

# Copy NPC script
Write-Host "`n[1/2] Copying NPC Script..." -ForegroundColor Yellow
$npcSource = "$packRoot\scripts\npc\9000010_AccountManager.js"
$npcDest = "$cosmicRepo\scripts\npc\9000010_AccountManager.js"

if (Test-Path $npcSource) {
    Copy-Item -Path $npcSource -Destination $npcDest -Force
    Write-Host "✓ Copied 9000010_AccountManager.js to scripts/npc/" -ForegroundColor Green
} else {
    Write-Host "✗ NPC script not found" -ForegroundColor Red
}

# Copy UI files (create ui directory structure)
Write-Host "`n[2/2] Copying UI Files..." -ForegroundColor Yellow

$uiDirs = @(
    "$cosmicRepo\ui",
    "$cosmicRepo\ui\login",
    "$cosmicRepo\ui\handbook"
)

foreach ($dir in $uiDirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
}

$uiFiles = @(
    @{
        Source = "$packRoot\ui\login\template-selector.html"
        Dest = "$cosmicRepo\ui\login\template-selector.html"
        Name = "template-selector.html (Login UI)"
    },
    @{
        Source = "$packRoot\ui\handbook\editor.html"
        Dest = "$cosmicRepo\ui\handbook\editor.html"
        Name = "editor.html (Admin Handbook)"
    }
)

foreach ($file in $uiFiles) {
    if (Test-Path $file.Source) {
        Copy-Item -Path $file.Source -Destination $file.Dest -Force
        Write-Host "✓ Copied $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "✗ Missing: $($file.Name)" -ForegroundColor Red
    }
}

Write-Host "`n=== Assets Copy Complete ===" -ForegroundColor Green
Write-Host "`nNPC Script: $cosmicRepo\scripts\npc\" -ForegroundColor Cyan
Write-Host "UI Files: $cosmicRepo\ui\" -ForegroundColor Cyan
