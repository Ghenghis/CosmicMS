-- 00_schema_check.sql
USE cosmicms;

-- Core tables
DESCRIBE accounts;
DESCRIBE characters;
DESCRIBE skills;
DESCRIBE keymap;
DESCRIBE inventoryitems;
DESCRIBE inventoryequipment;

-- Optional tables (may or may not exist)
SHOW TABLES LIKE 'inventoryslot';
SHOW TABLES LIKE 'drop_data';
