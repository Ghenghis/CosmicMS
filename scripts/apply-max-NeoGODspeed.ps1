# Applies the max template sequence to NeoGODspeed using defaults inside each SQL file
$base = 'g:\\mapestory\\sql'
& .\run-sql.ps1 -File (Join-Path $base '10_max_template_core.sql')
& .\run-sql.ps1 -File (Join-Path $base '20_keymap_clone_from_template.sql')
& .\run-sql.ps1 -File (Join-Path $base '30_skills_max_hero.sql')
# Optional items
# & .\run-sql.ps1 -File (Join-Path $base '40_items_endgame_pack.sql')
