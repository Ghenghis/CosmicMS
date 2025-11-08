# Create God-Mode Accounts
# Executes SQL to create maxed accounts

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "God-Mode Account Creator" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$sqlFile = "g:\mapestory\sql\create_godmode_accounts.sql"
$mysqlPassword = "cosmicRoot!57"

Write-Host "Accounts to create/max:" -ForegroundColor Yellow
Write-Host "  - Ghenghis" -ForegroundColor White
Write-Host "  - fnice" -ForegroundColor White
Write-Host "  - NeoGodSpeed" -ForegroundColor White
Write-Host ""
Write-Host "Features:" -ForegroundColor Yellow
Write-Host "  ✓ GM Level 6 (full admin)" -ForegroundColor Green
Write-Host "  ✓ Level 200" -ForegroundColor Green
Write-Host "  ✓ Max Stats (32,767 all stats)" -ForegroundColor Green
Write-Host "  ✓ Max Mesos (2.1 billion)" -ForegroundColor Green
Write-Host "  ✓ Max NX Cash (999 million)" -ForegroundColor Green
Write-Host "  ✓ All Thief Skills" -ForegroundColor Green
Write-Host "  ✓ Best Equipment" -ForegroundColor Green
Write-Host "  ✓ Godly Equipment Stats" -ForegroundColor Green
Write-Host ""

$confirm = Read-Host "Continue? (Y/N)"
if ($confirm -ne 'Y' -and $confirm -ne 'y') {
    Write-Host "Cancelled" -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "Executing SQL script..." -ForegroundColor Cyan

# Check if Docker MySQL is running
$mysqlRunning = docker ps --filter "name=mysql" --format "{{.Names}}" 2>$null
if (-not $mysqlRunning) {
    Write-Host "✗ MySQL container not running!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Start MySQL first:" -ForegroundColor Yellow
    Write-Host "  cd g:\mapestory" -ForegroundColor White
    Write-Host "  docker-compose up -d mysql" -ForegroundColor White
    pause
    exit 1
}

Write-Host "✓ MySQL is running" -ForegroundColor Green
Write-Host ""

# Execute SQL file
try {
    Get-Content $sqlFile | docker exec -i cosmicms-mysql57 mysql -uroot -p$mysqlPassword
    
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "✓ God-Mode Accounts Created!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
    
    Write-Host "Login Details:" -ForegroundColor Yellow
    Write-Host "  Username: Ghenghis / fnice / NeoGodSpeed" -ForegroundColor White
    Write-Host "  Password: password123 (CHANGE THIS!)" -ForegroundColor Red
    Write-Host ""
    Write-Host "What You Got:" -ForegroundColor Yellow
    Write-Host "  • Level 200 character" -ForegroundColor White
    Write-Host "  • 2.1 billion mesos" -ForegroundColor White
    Write-Host "  • Max stats (32,767)" -ForegroundColor White
    Write-Host "  • All thief skills maxed" -ForegroundColor White
    Write-Host "  • Best equipment with +100 all stats" -ForegroundColor White
    Write-Host "  • GM Level 6 powers" -ForegroundColor White
    Write-Host ""
    Write-Host "GM Commands:" -ForegroundColor Yellow
    Write-Host "  @job [jobid] - Change job" -ForegroundColor Cyan
    Write-Host "  @level [level] - Change level" -ForegroundColor Cyan
    Write-Host "  @item [itemid] - Spawn items" -ForegroundColor Cyan
    Write-Host "  @goto [mapid] - Teleport to map" -ForegroundColor Cyan
    Write-Host "  !commands - See all commands" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Job IDs:" -ForegroundColor Yellow
    Write-Host "  412 = Night Lord (current)" -ForegroundColor White
    Write-Host "  312 = Bow Master" -ForegroundColor White
    Write-Host "  212 = Arch Mage (I/L)" -ForegroundColor White
    Write-Host "  112 = Hero" -ForegroundColor White
    Write-Host "  512 = Buccaneer" -ForegroundColor White
    Write-Host ""
}
catch {
    Write-Host ""
    Write-Host "✗ Failed to execute SQL!" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
}

pause
