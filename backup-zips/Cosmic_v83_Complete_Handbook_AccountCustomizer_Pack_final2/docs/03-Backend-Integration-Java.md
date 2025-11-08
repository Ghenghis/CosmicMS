# Backend Integration (Java)

## Files to Add

Copy these into your Cosmic-style tree:

- `server/src/net/server/account/AccountTemplateService.java`
- `server/src/net/server/account/AccountCreationService.java`
- `server/src/client/command/normal/AccountInfoCommand.java`
- `server/src/client/command/gm/TemplateGMCommand.java`

Adjust package names only if your repo differs.

## Login / Auto-Register Hook

In your login handler (commonly `net.login.handler.LoginPasswordHandler`):

1. Locate the block where auto-register creates a new account and sets `success = true`.
2. After obtaining `account` and `loginName`:

```java
import net.server.account.AccountCreationService;

// ...

if (autoRegister && success && account != null) {
    AccountCreationService.handlePostRegisterTemplate(c, account.getId(), loginName);
}
```

- `loginName` is the original login ID string (may include `#CODE` from the UI).
- `AccountCreationService` will:
  - Parse the `#CODE` (if present),
  - Resolve the template by `code` or choose default,
  - Create characters per template,
  - Log the action (audit table).

If no template is configured, it exits without changing behavior.

## Commands Registration

- Map `@account` to `AccountInfoCommand.execute(client, args)`.
- Map:
  - `!templatelist`
  - `!templatesetdefault <id>`
  to `TemplateGMCommand.execute(client, args)` for GM accounts.

See `docs/09-Windsurf-Playbook.md` for an integration checklist.
