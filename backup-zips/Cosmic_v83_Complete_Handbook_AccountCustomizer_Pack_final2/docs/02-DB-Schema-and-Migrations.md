# DB Schema & Migrations

Run these in order:

1. `V001_create_account_template_tables.sql`
2. `V002_seed_maxcore_template.sql`
3. `V003_extend_accounts_and_defaults.sql`
4. `V004_create_template_audit_log.sql`
5. `V005_create_handbook_tables.sql`

## Summary

### `account_templates`
- Defines an account template (name, `code`, description, max chars, default flag, enabled flag).

### `account_template_characters`
- Defines characters that a template will auto-create:
  - slot, job, level, map, stats, mesos, optional equip/inventory JSON.

### `accounts` (extended)
- `custom_template_id` (optional future use).
- `is_template_applied` (reserved; current logic logs via audit table).

### `account_template_audit`
- Records: account_id, template_id, action, gm_name, timestamp.

### `handbook_items`
- Structured catalog of itemId, name, category, meta (JSON).

### `account_handbook_items`
- Tracks planned / executed item grants per account.
