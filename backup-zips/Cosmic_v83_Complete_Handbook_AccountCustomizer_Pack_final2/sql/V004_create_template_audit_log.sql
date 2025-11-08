CREATE TABLE IF NOT EXISTS account_template_audit (
  id INT AUTO_INCREMENT PRIMARY KEY,
  account_id INT NOT NULL,
  template_id INT NOT NULL,
  action VARCHAR(32) NOT NULL,
  gm_name VARCHAR(64) DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_account (account_id),
  INDEX idx_template (template_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
