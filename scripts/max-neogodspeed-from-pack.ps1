# Max NeoGODspeed using sql_maxpack_v83
$pack = 'g:\mapestory\sql_maxpack_v83'

Write-Host "Applying max template from sql_maxpack_v83..." -ForegroundColor Cyan

Get-Content (Join-Path $pack '60_quick_max_any_char.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
Get-Content (Join-Path $pack '30_skills_max_hero.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`nDone! NeoGODspeed should now be LV200 Hero." -ForegroundColor Green
Write-Host "Login and test!" -ForegroundColor Yellow
