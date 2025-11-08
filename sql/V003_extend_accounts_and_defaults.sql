ALTER TABLE accounts
  ADD COLUMN IF NOT EXISTS custom_template_id INT NULL,
  ADD COLUMN IF NOT EXISTS is_template_applied TINYINT(1) NOT NULL DEFAULT 0;

UPDATE account_templates t
JOIN (
  SELECT id
  FROM account_templates
  WHERE enabled = 1
  ORDER BY is_default DESC, id ASC
  LIMIT 1
) x ON t.id = x.id
SET t.is_default = 1;
