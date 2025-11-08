# Build and Run Cosmic Server
param(
    [switch]$SkipBuild = $false,
    [switch]$SkipTest = $false
)

$ErrorActionPreference = 'Continue'
$cosmicPath = "g:\mapestory\backup-zips\Cosmic-master"

Write-Host "`n=== Cosmic Server Build & Run ===" -ForegroundColor Cyan
Write-Host "Path: $cosmicPath`n" -ForegroundColor Gray

# Check Docker MySQL is running
Write-Host "[1/4] Checking MySQL container..." -ForegroundColor Yellow
$mysqlRunning = docker ps --filter "name=cosmicms-mysql57" --format "{{.Names}}"
if ($mysqlRunning -ne "cosmicms-mysql57") {
    Write-Host "  MySQL container not running. Starting..." -ForegroundColor Yellow
    Set-Location "g:\mapestory"
    docker-compose up -d
    Start-Sleep -Seconds 5
    Write-Host "  ✓ MySQL started" -ForegroundColor Green
} else {
    Write-Host "  ✓ MySQL is running" -ForegroundColor Green
}

if (-not $SkipBuild) {
    # Check for Maven
    Write-Host "`n[2/4] Checking build tools..." -ForegroundColor Yellow
    $mvnCmd = Get-Command mvn -ErrorAction SilentlyContinue
    
    if (-not $mvnCmd) {
        Write-Host "  Maven not found. Installing via Chocolatey..." -ForegroundColor Yellow
        
        # Check if Chocolatey is installed
        $chocoCmd = Get-Command choco -ErrorAction SilentlyContinue
        if (-not $chocoCmd) {
            Write-Host "`n  ERROR: Maven is required but not installed." -ForegroundColor Red
            Write-Host "`n  Please install Maven using ONE of these methods:" -ForegroundColor Yellow
            Write-Host "  1. Chocolatey: choco install maven" -ForegroundColor Gray
            Write-Host "  2. Download: https://maven.apache.org/download.cgi" -ForegroundColor Gray
            Write-Host "  3. Scoop: scoop install maven" -ForegroundColor Gray
            Write-Host "`n  After installing, run this script again.`n" -ForegroundColor Yellow
            exit 1
        }
        
        Write-Host "  Installing Maven..." -ForegroundColor Cyan
        choco install maven -y
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        Write-Host "  ✓ Maven installed" -ForegroundColor Green
    } else {
        Write-Host "  ✓ Maven found: $($mvnCmd.Source)" -ForegroundColor Green
    }

    # Build the project
    Write-Host "`n[3/4] Building Cosmic server..." -ForegroundColor Yellow
    Set-Location $cosmicPath
    
    if ($SkipTest) {
        mvn clean package -DskipTests
    } else {
        mvn clean package
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Build successful!" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Build failed. Check errors above." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "`n[2/4] Skipping build (using existing jar)" -ForegroundColor Yellow
    Write-Host "[3/4] Skipped" -ForegroundColor Gray
}

# Find the compiled jar
Write-Host "`n[4/4] Starting Cosmic server..." -ForegroundColor Yellow
$jarFile = Get-ChildItem -Path "$cosmicPath\target" -Filter "Cosmic-*.jar" -ErrorAction SilentlyContinue | Select-Object -First 1

if (-not $jarFile) {
    Write-Host "  ✗ No jar file found in target/. Build may have failed." -ForegroundColor Red
    exit 1
}

Write-Host "  Found: $($jarFile.Name)" -ForegroundColor Green
Write-Host "`n=== Starting Server ===" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the server`n" -ForegroundColor Gray

Set-Location $cosmicPath
java -jar "target\$($jarFile.Name)"
