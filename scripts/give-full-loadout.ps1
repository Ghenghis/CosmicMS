# Give NeoGODspeed full BIS gear + consumables + NX cash
Write-Host "Adding Hero BIS gear + items..." -ForegroundColor Cyan
Get-Content 'g:\mapestory\sql\give_hero_bis_gear.sql' | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`nAdding NX Cash to fnice account..." -ForegroundColor Cyan
Get-Content 'g:\mapestory\sql\add_nx_cash.sql' | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n✅ Complete! NeoGODspeed now has:" -ForegroundColor Green
Write-Host "  - Full BIS equipment (weapon, armor, accessories)" -ForegroundColor Yellow
Write-Host "  - 30,000+ potions" -ForegroundColor Yellow
Write-Host "  - 1,000+ Onyx Apples" -ForegroundColor Yellow
Write-Host "  - Scrolls and teleport rocks" -ForegroundColor Yellow
Write-Host "  - 999,999,999 NX Cash" -ForegroundColor Yellow
Write-Host "`nRelog to see items!" -ForegroundColor Magenta
