-- 05_helper_show_char.sql
-- Quick lookup of a character row by name.
-- Edit @NAME then run.

USE cosmicms;

SET @NAME := 'NeoGODspeed';

SELECT * FROM characters WHERE name = @NAME\G;
