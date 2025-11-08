# Git Patch & Integration Guide

This file complements the code and SQL in this pack with a Git-style view of what is added.

Use this as:

- A checklist when reviewing changes in Windsurf / your IDE.
- A reference if you prefer to manually apply changes file-by-file.

All referenced files already exist in this pack:

- `sql/V001_create_account_template_tables.sql`
- `sql/V002_seed_maxcore_template.sql`
- `sql/V003_extend_accounts_and_defaults.sql`
- `sql/V004_create_template_audit_log.sql`
- `sql/V005_create_handbook_tables.sql`
- `server/src/net/server/account/AccountTemplateService.java`
- `server/src/net/server/account/AccountCreationService.java`
- `server/src/client/command/normal/AccountInfoCommand.java`
- `server/src/client/command/gm/TemplateGMCommand.java`
- `scripts/npc/9000010_AccountManager.js`
- `ui/login/template-selector.html`
- `ui/handbook/editor.html`
- `docs/*.md` (architecture, guardrails, handbook, tools, Windsurf playbook)

## Minimal required manual edit (Login Handler)

In your `LoginPasswordHandler` (or equivalent):

1. Add the import:

```java
import net.server.account.AccountCreationService;
```

2. After successful auto-register (when `account` is created and `success == true`),
   call:

```java
if (autoRegister && success && account != null) {
    // loginName is the original username string from the client (may include #CODE)
    AccountCreationService.handlePostRegisterTemplate(c, account.getId(), loginName);
}
```

This is the only modification to existing source required to enable the
template-based account creation flow.

Everything else in this pack is additive and can be dropped in directly.
