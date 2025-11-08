# Build Timelapse Trainer
# Builds the project using MSBuild directly

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Timelapse Build Script" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Paths
$projectPath = "g:\mapestory\backup-zips\Timelapse-master"
$solutionFile = "$projectPath\Timelapse.sln"
$msbuildPath = "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"

# Alternative MSBuild paths if Community not found
if (-not (Test-Path $msbuildPath)) {
    $msbuildPath = "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe"
}
if (-not (Test-Path $msbuildPath)) {
    $msbuildPath = "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\MSBuild\Current\Bin\MSBuild.exe"
}

# Check if MSBuild exists
if (-not (Test-Path $msbuildPath)) {
    Write-Host "✗ MSBuild not found!" -ForegroundColor Red
    Write-Host "Please open Timelapse.sln in Visual Studio manually:" -ForegroundColor Yellow
    Write-Host "  $solutionFile" -ForegroundColor White
    Write-Host ""
    Write-Host "Then build using: Build > Build Solution (Ctrl+Shift+B)" -ForegroundColor White
    pause
    exit 1
}

Write-Host "✓ Found MSBuild at:" -ForegroundColor Green
Write-Host "  $msbuildPath" -ForegroundColor Gray
Write-Host ""

# Build configurations
$configs = @(
    @{Name="Release|Win32"; Output="Release\Timelapse.dll"; Type="DLL Library 32-bit"},
    @{Name="Debug|Win32"; Output="Debug\Timelapse.dll"; Type="DLL Library Debug"}
)

Write-Host "⚠️  IMPORTANT: This is a 32-bit (x86) trainer!" -ForegroundColor Yellow
Write-Host "   x64 build will fail due to inline assembly" -ForegroundColor Gray
Write-Host ""
Write-Host "Select build configuration:" -ForegroundColor Yellow
Write-Host "1. Release Win32 (Recommended for production)" -ForegroundColor White
Write-Host "2. Debug Win32 (For troubleshooting)" -ForegroundColor White
Write-Host "3. Both" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Enter choice (1-3)"

$configsToBuild = @()
switch ($choice) {
    "1" { $configsToBuild += $configs[0] }
    "2" { $configsToBuild += $configs[1] }
    "3" { $configsToBuild = $configs }
    default { 
        Write-Host "Invalid choice, defaulting to Release Win32" -ForegroundColor Yellow
        $configsToBuild += $configs[0]
    }
}

Write-Host ""
Write-Host "Building Timelapse..." -ForegroundColor Cyan
Write-Host ""

foreach ($config in $configsToBuild) {
    Write-Host "-----------------------------------" -ForegroundColor Gray
    Write-Host "Building: $($config.Name)" -ForegroundColor Yellow
    Write-Host "Type: $($config.Type)" -ForegroundColor Gray
    Write-Host ""
    
    $platform = $config.Name.Split('|')[1]
    
    Write-Host "Running MSBuild..." -ForegroundColor Cyan
    $buildResult = & $msbuildPath $solutionFile "/p:Configuration=Release" "/p:Platform=$platform" "/m" "/v:minimal" 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        $outputFile = Join-Path $projectPath $config.Output
        if (Test-Path $outputFile) {
            Write-Host ""
            Write-Host "✓ Build successful!" -ForegroundColor Green
            Write-Host "Output: $outputFile" -ForegroundColor White
            Write-Host ""
        } else {
            Write-Host ""
            Write-Host "⚠ Build completed but output file not found" -ForegroundColor Yellow
            Write-Host "Expected: $outputFile" -ForegroundColor Gray
            Write-Host ""
        }
    } else {
        Write-Host ""
        Write-Host "✗ Build failed!" -ForegroundColor Red
        Write-Host "Check output above for errors" -ForegroundColor Yellow
        Write-Host ""
    }
}

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Build Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Show build outputs
Write-Host "Build Outputs:" -ForegroundColor Yellow
Get-ChildItem "$projectPath\x64\Release" -ErrorAction SilentlyContinue | Select-Object Name, Length | Format-Table
Get-ChildItem "$projectPath\Release" -ErrorAction SilentlyContinue | Select-Object Name, Length | Format-Table

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Launch MapleStory v83 client" -ForegroundColor White
Write-Host "2. Run Timelapse.exe as Administrator" -ForegroundColor White
Write-Host "3. Attach to MapleStory process" -ForegroundColor White
Write-Host "4. Test basic features (auto-attack, auto-loot)" -ForegroundColor White
Write-Host ""
pause
