# Copy Account Customizer Java files to Cosmic repo
$ErrorActionPreference = 'Stop'

$packRoot = "g:\mapestory"
$cosmicRepo = "$packRoot\backup-zips\Cosmic-master\src\main\java"

Write-Host "`n=== Copying Java Files to Cosmic Repo ===" -ForegroundColor Cyan

# Create directories
$dirs = @(
    "$cosmicRepo\net\server\account",
    "$cosmicRepo\client\command\normal",
    "$cosmicRepo\client\command\gm"
)

foreach ($dir in $dirs) {
    if (-not (Test-Path $dir)) {
        Write-Host "Creating directory: $dir" -ForegroundColor Yellow
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
}

# Copy files
$files = @(
    @{
        Source = "$packRoot\server\src\net\server\account\AccountTemplateService.java"
        Dest = "$cosmicRepo\net\server\account\AccountTemplateService.java"
    },
    @{
        Source = "$packRoot\server\src\net\server\account\AccountCreationService.java"
        Dest = "$cosmicRepo\net\server\account\AccountCreationService.java"
    },
    @{
        Source = "$packRoot\server\src\client\command\normal\AccountInfoCommand.java"
        Dest = "$cosmicRepo\client\command\normal\AccountInfoCommand.java"
    },
    @{
        Source = "$packRoot\server\src\client\command\gm\TemplateGMCommand.java"
        Dest = "$cosmicRepo\client\command\gm\TemplateGMCommand.java"
    }
)

$copied = 0
foreach ($file in $files) {
    if (Test-Path $file.Source) {
        Write-Host "✓ Copying $(Split-Path $file.Source -Leaf)" -ForegroundColor Green
        Copy-Item -Path $file.Source -Destination $file.Dest -Force
        $copied++
    } else {
        Write-Host "✗ Missing: $(Split-Path $file.Source -Leaf)" -ForegroundColor Red
    }
}

Write-Host "`n=== Copy Complete ===" -ForegroundColor Green
Write-Host "Copied $copied Java files to Cosmic repo" -ForegroundColor Cyan
Write-Host "`nLocation: $cosmicRepo" -ForegroundColor Gray
