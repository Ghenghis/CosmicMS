SQL MaxPack v83 (CosmicMS / HeavenMS style)
==========================================

This pack is designed as a SAFE, MODULAR toolkit for:
  - Pre-building level 200 endgame / GM characters
  - Giving best-in-slot style gear & consumables
  - Boosting drops
  - Managing NX / meso
  - Cleaning up broken experiments
  - Diagnosing crashes / schema issues

Key principles:
  - Uses ONLY columns observed in typical Cosmic/HeavenMS v83 schemas.
  - No references to: accounts.gm, characters.buddylist, q.questid aliases, etc.
  - Uses 10-value SP string: '0,0,0,0,0,0,0,0,0,0'.
  - Uses INSERT IGNORE where possible to avoid duplicate/invalid key spam.
  - All "max" stats/items are within 32-bit / schema guard rails.
  - Item and skill IDs follow common v83 GMS-style values; adjust against your GM Handbook.

Target schema expectations (examples, adjust if different):
  - inventoryitems:
      (inventoryitemid PK AI, type, characterid, accountid,
       itemid, inventorytype, position, quantity,
       owner, petid, flag, expiration, giftFrom)
  - inventoryequipment:
      (inventoryequipmentid PK AI, inventoryitemid,
       upgradeslots, level,
       str, dex, int, luk,
       hp, mp, watk, matk,
       wdef, mdef, acc, avoid,
       hands, speed, jump,
       locked, vicious, itemlevel, itemexp, ringid)

Folders / Files:
  00_schema_check.sql                - sanity describe core tables
  01_cleanup_test_data.sql           - remove broken test/god chars & orphan data
  02_full_consistency_check.sql      - scan for obvious bad rows

  10_max_core_by_name.sql            - turn an in-game char into LV200 max core
  11_unmax_core_by_name.sql          - reset char back to level 1-ish
  20_keymap_clone_from_template.sql  - copy keymap from working template char
  21_keymap_default_if_empty.sql     - seed simple default keymap
  22_inventoryslots_clone_if_exists.sql - copy inventoryslot style rows (if table exists)

  30_skills_max_*.sql                - per-job max skill templates (12 jobs)
  31_skills_wipe_by_name.sql         - wipe skills for a char

  40_gear_generic_god.sql            - generic endgame gear for any class
  41_gear_hero.sql                   - Hero BIS-style template
  42_gear_nightlord.sql              - NL BIS-style template
  43_gear_mage.sql                   - Mage BIS-style template
  49_gear_wipe_by_name.sql           - wipe all items/gear for a char

  50_items_consumables.sql           - pots, apples, stars, bullets
  51_items_utility.sql               - tp rocks, wheels, etc.

  60_drops_boss_rich.sql             - juiced boss drops w/ sane rates
  61_drops_fun_maps.sql              - event/fun maps only

  70_account_nx_mesos.sql            - NX / meso boosters per account
  71_account_wipe_nx_mesos.sql       - rollback NX/meso boosts

  80_bulk_max_account_chars.sql      - max all chars on an account (careful)
  81_bulk_fix_keymap_all.sql         - ensure all chars have keymaps

  90_diag_char_snapshot.sql          - detailed view of one char + deps
  91_diag_compare_two_chars.sql      - diff between working & broken chars

Recommended usage:
  1. Always create base accounts/chars in-game.
  2. Run 00, then 01 once if you've run broken scripts in past.
  3. Use 10, 20, 30_xxx, 40_xxx, 50_xxx on SPECIFIC character names.
  4. Use diag scripts whenever a char crashes on "Start" to see what's wrong.

You can safely mix-and-match; everything is idempotent and guarded.
