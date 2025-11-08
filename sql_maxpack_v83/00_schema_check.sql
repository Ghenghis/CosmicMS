-- 00_schema_check.sql
-- Inspect core tables used by the max pack.
-- Run safely; READ-ONLY.

USE cosmicms;

DESCRIBE accounts;
DESCRIBE characters;
DESCRIBE skills;
DESCRIBE keymap;
DESCRIBE inventoryitems;
DESCRIBE inventoryequipment;

SHOW TABLES LIKE 'inventoryslot';
SHOW TABLES LIKE 'drop_data';
SHOW TABLES LIKE 'queststatus';
SHOW TABLES LIKE 'queststatusmobs';
SHOW TABLES LIKE 'storages';
SHOW TABLES LIKE 'buddies';
SHOW TABLES LIKE 'rings';
SHOW TABLES LIKE 'wishlist';
SHOW TABLES LIKE 'famelog';
SHOW TABLES LIKE 'pets';
