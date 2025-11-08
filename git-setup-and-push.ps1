# COSMIC-MS Character Maxing - Git Setup and Push
# Run this script to commit and prepare for GitHub push

Write-Host "=== COSMIC-MS CHARACTER MAXING - GIT SETUP ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initialize git
Write-Host "[1/5] Initializing Git repository..." -ForegroundColor Yellow
if (Test-Path .git) {
    Write-Host "Git already initialized" -ForegroundColor Green
} else {
    git init
    Write-Host "Git initialized" -ForegroundColor Green
}

Write-Host ""

# Step 2: Add all files (respects .gitignore)
Write-Host "[2/5] Adding files (only essential 21 files)..." -ForegroundColor Yellow
git add .
Write-Host "Files staged" -ForegroundColor Green

Write-Host ""

# Step 3: Show what will be committed
Write-Host "[3/5] Files to be committed:" -ForegroundColor Yellow
git status --short
Write-Host ""
$fileCount = (git diff --cached --name-only | Measure-Object).Count
Write-Host "Total files: $fileCount (should be ~21)" -ForegroundColor Cyan

Write-Host ""

# Step 4: Commit
Write-Host "[4/5] Creating commit..." -ForegroundColor Yellow
git commit -m "Initial release v1.0 - COSMIC-MS Character Maxing Toolkit

Complete character maxing solution for CosmicMS/HeavenMS v83

Features:
- One-command character maxing (max-neogodspeed-v2.ps1)
- Working NX Cash Shop (999,999,999 NX Credit & Maple Points)
- 8 MySQL 5.7 compatible SQL scripts
- 4 PowerShell automation scripts
- All 6 major challenges solved and documented
- No server restart needed for NX Cash
- Complete documentation (4 comprehensive guides)

What's Included:
- sql_maxpack_v83_v2/ - 8 tested SQL scripts
- scripts/ - 4 automation scripts
- docs/ - 4 documentation files
- .github/ - Bug report template
- LICENSE, CONTRIBUTING.md, README.md

Tested and verified working:
- Level 200 Hero with maxed stats
- 40 keymaps (crash prevention)
- 23 maxed skills
- BIS equipment
- 30k+ consumables
- NX Cash displaying correctly in Cash Shop

Database: MySQL 5.7.44 (Docker)
Server: CosmicMS/HeavenMS v83
Date: November 8, 2025
"

Write-Host "Commit created!" -ForegroundColor Green

Write-Host ""
Write-Host "=== NEXT STEPS ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create repository on GitHub:" -ForegroundColor Yellow
Write-Host "   https://github.com/new" -ForegroundColor White
Write-Host "   Name: COSMIC-MS-Character-Maxing" -ForegroundColor White
Write-Host "   Public, DO NOT initialize with README" -ForegroundColor White
Write-Host ""

Write-Host "2. Add remote and push:" -ForegroundColor Yellow
Write-Host "   git remote add origin https://github.com/Ghenghis/COSMIC-MS-Character-Maxing.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""

Write-Host "3. After pushing, add these topics on GitHub:" -ForegroundColor Yellow
Write-Host "   cosmicms, maplestory, v83, heavenms, character-maxing" -ForegroundColor White
Write-Host "   mysql, powershell, private-server, admin-tools" -ForegroundColor White
Write-Host ""

Write-Host "✅ Ready to push to GitHub!" -ForegroundColor Green
Write-Host ""
