INSERT INTO account_templates (name, code, description, is_default, max_chars, enabled)
VALUES (
  'Maxed-Multi-Core',
  'MAXCORE',
  'Max-level multi-class dev/test template. Adjust items/values before production use.',
  1,
  12,
  1
)
ON DUPLICATE KEY UPDATE
  description = VALUES(description),
  is_default = VALUES(is_default),
  max_chars = VALUES(max_chars),
  enabled = VALUES(enabled);

INSERT INTO account_template_characters
(template_id, slot, job, level, map, str, dex, `int`, luk, ap, sp, mesos,
 equip_preset_json, inventory_preset_json)
SELECT t.id, 0, 112, 200, 100000000, 4, 999, 4, 4, 0, 0, 2000000000,
       NULL, NULL
FROM account_templates t WHERE t.code = 'MAXCORE'
ON DUPLICATE KEY UPDATE
  level = VALUES(level),
  mesos = VALUES(mesos);
