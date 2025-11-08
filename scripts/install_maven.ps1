# Quick Maven installer via Chocolatey
Write-Host "`n=== Installing Maven ===" -ForegroundColor Cyan

# Check if Chocolatey is installed
$choco = Get-Command choco -ErrorAction SilentlyContinue
if (-not $choco) {
    Write-Host "Installing Chocolatey first..." -ForegroundColor Yellow
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Write-Host "✓ Chocolatey installed" -ForegroundColor Green
}

# Install Maven
Write-Host "Installing Maven..." -ForegroundColor Yellow
choco install maven -y

# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host "`n✓ Maven installed successfully!" -ForegroundColor Green
Write-Host "Verify: " -NoNewline
mvn --version
