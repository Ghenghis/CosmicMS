# Remove incompatible Java files to allow clean build
$cosmicSrc = "g:\mapestory\backup-zips\Cosmic-master\src\main\java"

Write-Host "`n=== Removing Incompatible Java Files ===" -ForegroundColor Yellow

# Remove account customizer files
$filesToRemove = @(
    "$cosmicSrc\net\server\account",
    "$cosmicSrc\client\command\normal\AccountInfoCommand.java",
    "$cosmicSrc\client\command\gm\TemplateGMCommand.java"
)

foreach ($file in $filesToRemove) {
    if (Test-Path $file) {
        Remove-Item -Path $file -Recurse -Force
        Write-Host "✓ Removed: $file" -ForegroundColor Green
    }
}

Write-Host "`n✓ Cleanup complete" -ForegroundColor Green
