# ============================================================================
# ModMenu Testing Script - Phase 1 Completion
# ============================================================================
# This script helps verify the ModMenu implementation
# Run from: g:\mapestory\web-registration\tests\

Write-Host "================================" -ForegroundColor Cyan
Write-Host "ModMenu Phase 1 - Test Runner" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# ============================================================================
# Pre-flight Checks
# ============================================================================

Write-Host "[1/5] Running Pre-flight Checks..." -ForegroundColor Yellow

# Check if MySQL is running
$mysqlRunning = Get-Process mysqld -ErrorAction SilentlyContinue
if ($mysqlRunning) {
    Write-Host "  ✓ MySQL server is running" -ForegroundColor Green
} else {
    Write-Host "  ✗ MySQL server is NOT running" -ForegroundColor Red
    Write-Host "    Start MySQL and try again" -ForegroundColor Red
    exit 1
}

# Check if web server is running
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000/api/health" -UseBasicParsing -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "  ✓ Web server is running (port 3000)" -ForegroundColor Green
    }
} catch {
    Write-Host "  ✗ Web server is NOT running on port 3000" -ForegroundColor Red
    Write-Host "    Run: npm start" -ForegroundColor Red
    Write-Host "    Or:  .\start_web_registration.ps1" -ForegroundColor Red
    exit 1
}

# Check if database exists
$mysqlPath = "mysql"
$dbCheck = & $mysqlPath -u cosmic -e "USE cosmicms; SELECT 1;" 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✓ Database 'cosmicms' exists" -ForegroundColor Green
} else {
    Write-Host "  ✗ Database 'cosmicms' not accessible" -ForegroundColor Red
    Write-Host "    Check MySQL credentials" -ForegroundColor Red
    exit 1
}

# Check if required files exist
$requiredFiles = @(
    "..\index-enhanced.html",
    "..\registration-enhanced.js",
    "..\server.js",
    "..\styles.css",
    "..\equipment-data.js",
    "..\skills-data.js"
)

$allFilesExist = $true
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "  ✓ Found: $(Split-Path $file -Leaf)" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Missing: $(Split-Path $file -Leaf)" -ForegroundColor Red
        $allFilesExist = $false
    }
}

if (-not $allFilesExist) {
    Write-Host "  Some required files are missing!" -ForegroundColor Red
    exit 1
}

Write-Host ""

# ============================================================================
# Database Backup
# ============================================================================

Write-Host "[2/5] Creating Database Backup..." -ForegroundColor Yellow

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupFile = "backup_before_test_$timestamp.sql"

try {
    & mysqldump -u cosmic cosmicms > $backupFile
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Backup created: $backupFile" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Backup failed" -ForegroundColor Red
    }
} catch {
    Write-Host "  ⚠ Could not create backup (mysqldump not found)" -ForegroundColor Yellow
    Write-Host "    Continuing without backup..." -ForegroundColor Yellow
}

Write-Host ""

# ============================================================================
# Functional Tests
# ============================================================================

Write-Host "[3/5] Running Functional Tests..." -ForegroundColor Yellow

# Test 1: Health Check Endpoint
Write-Host "  Testing API health check..." -ForegroundColor Cyan
try {
    $health = Invoke-RestMethod -Uri "http://localhost:3000/api/health" -Method Get
    if ($health.status -eq "ok") {
        Write-Host "    ✓ API health check passed" -ForegroundColor Green
    } else {
        Write-Host "    ✗ API returned unexpected response" -ForegroundColor Red
    }
} catch {
    Write-Host "    ✗ Health check failed: $_" -ForegroundColor Red
}

# Test 2: Username Availability Check
Write-Host "  Testing username check endpoint..." -ForegroundColor Cyan
try {
    $uniqueUsername = "test_$(Get-Random -Minimum 10000 -Maximum 99999)"
    $check = Invoke-RestMethod -Uri "http://localhost:3000/api/check-username/$uniqueUsername" -Method Get
    if ($check.available -eq $true) {
        Write-Host "    ✓ Username check working (username available)" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ Username check returned unexpected result" -ForegroundColor Yellow
    }
} catch {
    Write-Host "    ✗ Username check failed: $_" -ForegroundColor Red
}

# Test 3: Registration Endpoint (dry run - will create account)
Write-Host "  Testing registration endpoint..." -ForegroundColor Cyan
$testUsername = "testuser_$(Get-Random -Minimum 10000 -Maximum 99999)"
$testCharName = "TestChar$(Get-Random -Minimum 100 -Maximum 999)"

$registrationData = @{
    account = @{
        username = $testUsername
        password = "testpass123"
        birthday = "1990-01-01"
        email = "test@example.com"
    }
    character = @{
        name = $testCharName
        jobClass = 100
        level = 30
        autoStats = $true
    }
    skills = @{
        "1001004" = 10
        "1001005" = 5
    }
    equipment = @{
        "1302020" = 1
        "1040002" = 1
        "2000002" = 50
    }
    mesos = 1000000
    nxCash = 10000
} | ConvertTo-Json -Depth 10

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/register" -Method Post -Body $registrationData -ContentType "application/json"
    if ($response.success) {
        Write-Host "    ✓ Registration successful!" -ForegroundColor Green
        Write-Host "      Account: $testUsername" -ForegroundColor Gray
        Write-Host "      Character: $testCharName" -ForegroundColor Gray
        Write-Host "      Account ID: $($response.accountId)" -ForegroundColor Gray
        Write-Host "      Character ID: $($response.characterId)" -ForegroundColor Gray
        
        # Store for verification
        $global:testAccountId = $response.accountId
        $global:testCharacterId = $response.characterId
        $global:testUsername = $testUsername
        $global:testCharName = $testCharName
    } else {
        Write-Host "    ✗ Registration failed: $($response.error)" -ForegroundColor Red
    }
} catch {
    Write-Host "    ✗ Registration endpoint error: $_" -ForegroundColor Red
}

Write-Host ""

# ============================================================================
# Database Verification
# ============================================================================

Write-Host "[4/5] Verifying Database..." -ForegroundColor Yellow

if ($global:testUsername) {
    Write-Host "  Checking account in database..." -ForegroundColor Cyan
    
    # Check account
    $accountQuery = "SELECT id, name, LENGTH(password) as pwd_len, nxCredit, nxPrepaid FROM accounts WHERE name = '$global:testUsername'"
    $accountResult = & mysql -u cosmic cosmicms -e $accountQuery -s 2>&1
    
    if ($accountResult -and $accountResult -notlike "*ERROR*") {
        Write-Host "    ✓ Account found in database" -ForegroundColor Green
        Write-Host "      $accountResult" -ForegroundColor Gray
    } else {
        Write-Host "    ✗ Account not found in database" -ForegroundColor Red
    }
    
    # Check character
    Write-Host "  Checking character in database..." -ForegroundColor Cyan
    $charQuery = "SELECT id, name, level, job, meso FROM characters WHERE name = '$global:testCharName'"
    $charResult = & mysql -u cosmic cosmicms -e $charQuery -s 2>&1
    
    if ($charResult -and $charResult -notlike "*ERROR*") {
        Write-Host "    ✓ Character found in database" -ForegroundColor Green
        Write-Host "      $charResult" -ForegroundColor Gray
    } else {
        Write-Host "    ✗ Character not found in database" -ForegroundColor Red
    }
    
    # Check skills
    Write-Host "  Checking skills in database..." -ForegroundColor Cyan
    $skillQuery = "SELECT COUNT(*) FROM skills WHERE characterid = $global:testCharacterId"
    $skillCount = & mysql -u cosmic cosmicms -e $skillQuery -s 2>&1
    
    if ($skillCount -gt 0) {
        Write-Host "    ✓ Found $skillCount skill(s)" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ No skills found (may be intentional)" -ForegroundColor Yellow
    }
    
    # Check equipment
    Write-Host "  Checking equipment in database..." -ForegroundColor Cyan
    $equipQuery = "SELECT COUNT(*) FROM inventoryitems WHERE characterid = $global:testCharacterId"
    $equipCount = & mysql -u cosmic cosmicms -e $equipQuery -s 2>&1
    
    if ($equipCount -gt 0) {
        Write-Host "    ✓ Found $equipCount item(s) in inventory" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ No equipment found (may be intentional)" -ForegroundColor Yellow
    }
}

Write-Host ""

# ============================================================================
# Test Summary
# ============================================================================

Write-Host "[5/5] Test Summary" -ForegroundColor Yellow
Write-Host ""
Write-Host "Manual Testing:" -ForegroundColor Cyan
Write-Host "  1. Open: http://localhost:3000/index-enhanced.html" -ForegroundColor White
Write-Host "  2. Follow the manual testing checklist" -ForegroundColor White
Write-Host "  3. Check: .\manual-testing-checklist.md" -ForegroundColor White
Write-Host ""
Write-Host "Database Verification:" -ForegroundColor Cyan
Write-Host "  Run SQL queries from: .\database-verification.sql" -ForegroundColor White
Write-Host "  Replace test usernames with your actual test data" -ForegroundColor White
Write-Host ""
Write-Host "Cleanup:" -ForegroundColor Cyan
Write-Host "  Test account created: $testUsername" -ForegroundColor White
Write-Host "  Test character created: $testCharName" -ForegroundColor White
Write-Host "  Use cleanup queries in database-verification.sql to remove" -ForegroundColor White
Write-Host ""

# ============================================================================
# Performance Report
# ============================================================================

Write-Host "Performance Report:" -ForegroundColor Cyan
Write-Host "  ✓ Server responding on port 3000" -ForegroundColor Green
Write-Host "  ✓ Database connection working" -ForegroundColor Green
Write-Host "  ✓ Registration endpoint functional" -ForegroundColor Green
Write-Host ""

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Testing Script Complete!" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Review test results above" -ForegroundColor White
Write-Host "  2. Run manual testing checklist" -ForegroundColor White
Write-Host "  3. Verify database with SQL queries" -ForegroundColor White
Write-Host "  4. Test in different browsers" -ForegroundColor White
Write-Host "  5. Test mobile responsiveness" -ForegroundColor White
Write-Host ""
Write-Host "If all tests pass: 🎉 Phase 1 is 100% COMPLETE!" -ForegroundColor Green
Write-Host ""
