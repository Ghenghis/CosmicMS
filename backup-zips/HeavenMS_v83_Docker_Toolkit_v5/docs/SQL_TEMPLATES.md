# SQL Templates

Placeholders are written as `@NAME@`. The Admin CLI will prompt you for values before running.

## starter-gear-set.sql
Give a starter set to a character by name (adjust for your schema and item IDs).

## wipe-inventories.sql
Delete all inventory items for a character (by name).

## set-rates.sql
Example DB-based rate changes. Not all forks store rates in DB; you might prefer `scripts/rates-tuner.ps1` which edits `configuration.ini`.
