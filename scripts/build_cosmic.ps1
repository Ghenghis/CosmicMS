# Build Cosmic with correct Java 21
$ErrorActionPreference = 'Stop'

Write-Host "`n=== Building Cosmic Server ===" -ForegroundColor Cyan

# Set JAVA_HOME to Java 21
$env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-21.0.9.10-hotspot"
$env:Path = "$env:JAVA_HOME\bin;" + $env:Path

Write-Host "Using Java:" -ForegroundColor Yellow
java -version

Write-Host "`nBuilding project (this may take a few minutes)..." -ForegroundColor Yellow
Set-Location "g:\mapestory\backup-zips\Cosmic-master"

mvn clean package -DskipTests

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Build SUCCESS!" -ForegroundColor Green
    Write-Host "`nJar file created in: target\" -ForegroundColor Cyan
    Get-ChildItem target\*.jar | Select-Object Name, Length
} else {
    Write-Host "`n✗ Build FAILED" -ForegroundColor Red
    exit 1
}
