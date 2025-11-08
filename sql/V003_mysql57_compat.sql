-- MySQL 5.7 compatibility for V003 (no IF NOT EXISTS on ADD COLUMN)
-- Safe to run multiple times.

DELIMITER $$
DROP PROCEDURE IF EXISTS add_accounts_columns $$
CREATE PROCEDURE add_accounts_columns()
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'accounts' AND COLUMN_NAME = 'custom_template_id'
  ) THEN
    ALTER TABLE accounts ADD COLUMN custom_template_id INT NULL;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'accounts' AND COLUMN_NAME = 'is_template_applied'
  ) THEN
    ALTER TABLE accounts ADD COLUMN is_template_applied TINYINT(1) NOT NULL DEFAULT 0;
  END IF;
END $$
DELIMITER ;
CALL add_accounts_columns();
DROP PROCEDURE add_accounts_columns;

-- Ensure unique key for account_template_characters(template_id,slot)
SET @have := (
  SELECT COUNT(1) FROM INFORMATION_SCHEMA.STATISTICS 
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'account_template_characters' AND INDEX_NAME = 'uq_tpl_slot'
);
SET @sql := IF(@have = 0,
  'ALTER TABLE account_template_characters ADD UNIQUE KEY uq_tpl_slot (template_id,slot)',
  'SELECT 1');
PREPARE s FROM @sql; EXECUTE s; DEALLOCATE PREPARE s;
