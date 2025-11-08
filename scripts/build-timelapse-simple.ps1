# Simple Timelapse Build Script
# Builds Win32 Release configuration only

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Timelapse Build Script (Win32)" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Paths
$projectPath = "g:\mapestory\backup-zips\Timelapse-master"
$solutionFile = "$projectPath\Timelapse.sln"

# Find MSBuild
$msbuildPaths = @(
    "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\MSBuild\Current\Bin\MSBuild.exe"
)

$msbuild = $null
foreach ($path in $msbuildPaths) {
    if (Test-Path $path) {
        $msbuild = $path
        break
    }
}

if (-not $msbuild) {
    Write-Host "✗ MSBuild not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Visual Studio 2022 with C++ workload" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "✓ Found MSBuild" -ForegroundColor Green
Write-Host ""
Write-Host "Building Timelapse (Release Win32)..." -ForegroundColor Cyan
Write-Host "This may take 2-3 minutes..." -ForegroundColor Gray
Write-Host ""

# Change to project directory
Set-Location $projectPath

# Build using MSBuild
$arguments = @(
    "`"$solutionFile`"",
    "/p:Configuration=Release",
    "/p:Platform=Win32",
    "/t:Rebuild",
    "/m",
    "/v:minimal"
)

$process = Start-Process -FilePath $msbuild -ArgumentList $arguments -NoNewWindow -Wait -PassThru

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan

if ($process.ExitCode -eq 0) {
    Write-Host "✓ Build Successful!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
    
    $dllPath = "$projectPath\Release\Timelapse.dll"
    if (Test-Path $dllPath) {
        Write-Host "✓ Output found:" -ForegroundColor Green
        Write-Host "  $dllPath" -ForegroundColor White
        Write-Host ""
        
        $fileInfo = Get-Item $dllPath
        Write-Host "File size: $([math]::Round($fileInfo.Length / 1MB, 2)) MB" -ForegroundColor Gray
        Write-Host "Modified: $($fileInfo.LastWriteTime)" -ForegroundColor Gray
    } else {
        Write-Host "⚠ Build succeeded but DLL not found at expected location" -ForegroundColor Yellow
        Write-Host "Expected: $dllPath" -ForegroundColor Gray
    }
} else {
    Write-Host "✗ Build Failed!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "1. Platform Toolset v141 not installed (need VS 2017 tools)" -ForegroundColor White
    Write-Host "2. Windows SDK 10.0.17763.0 not found" -ForegroundColor White
    Write-Host "3. C++/CLI support not installed" -ForegroundColor White
    Write-Host ""
    Write-Host "To fix, open the solution in Visual Studio and allow it to upgrade:" -ForegroundColor Yellow
    Write-Host "  start `"$solutionFile`"" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Download Extreme Injector" -ForegroundColor White
Write-Host "2. Launch MapleStory v83" -ForegroundColor White
Write-Host "3. Inject Timelapse.dll into MapleStory process" -ForegroundColor White
Write-Host "4. Test features in-game" -ForegroundColor White
Write-Host ""
Write-Host "See: g:\mapestory\docs\TIMELAPSE_INJECTION_GUIDE.md" -ForegroundColor Cyan
Write-Host ""
pause
