# Admin & Audit

## GM Commands

`TemplateGMCommand` (GM-only) supports:

- `!templatelist`
  - Lists all templates: id, name, code, default, enabled, max chars.
- `!templatesetdefault <id>`
  - Clears previous default and sets new one.

Recommended extensions (same class, same patterns):

- `!templateenable <id>`
- `!templatedisable <id>`
- `!acctemplate <accountName> <templateId>`
- `!acctemplateapply <accountName>`

## Audit Logging

`account_template_audit`:

- Use `AccountTemplateService.logAction` to record:
  - `AUTO_APPLY` (first login),
  - future admin actions.

This gives you a full trail of template usage.
