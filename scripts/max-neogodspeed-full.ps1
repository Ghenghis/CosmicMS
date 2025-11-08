# Max NeoGODspeed using sql_maxpack_v83_full
$pack = 'g:\mapestory\sql_maxpack_v83_full'

Write-Host "=== MAXING NEOGODSPEED ===" -ForegroundColor Cyan

Write-Host "`n1. Core max (stats, level 200, Hero job)..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '10_max_core_by_name.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n2. Clone keymaps from template..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '20_keymap_clone_from_template.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n3. Add Hero skills..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '30_skills_max_hero.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n4. Add Hero BIS gear..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '41_gear_hero.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n5. Add consumables..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '50_items_consumables.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n6. Add utility items..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '51_items_utility.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n7. Add NX cash..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '70_account_nx_mesos.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n✅ COMPLETE!" -ForegroundColor Green
Write-Host "NeoGODspeed is now:" -ForegroundColor Cyan
Write-Host "  - Level 200 Hero" -ForegroundColor White
Write-Host "  - 32,767 all stats" -ForegroundColor White
Write-Host "  - 30,000 HP/MP" -ForegroundColor White
Write-Host "  - Full skills + keymaps" -ForegroundColor White
Write-Host "  - BIS gear + consumables" -ForegroundColor White
Write-Host "  - NX cash loaded" -ForegroundColor White
Write-Host "`nRelog to test!" -ForegroundColor Magenta
