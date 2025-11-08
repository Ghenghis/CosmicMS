# Architecture & Guardrails

## Components

1. **Account Templates**
   - Tables: `account_templates`, `account_template_characters`.
   - Services: `AccountTemplateService`, `AccountCreationService`.
   - Purpose: auto-create a set of characters for new accounts based on templates.

2. **Handbook**
   - Tables: `handbook_items`, `account_handbook_items`.
   - Purpose: structure your v83 GM Handbook data so staff can:
     - Search items,
     - Build starter packs,
     - Assign packs to templates or specific accounts.

3. **In-Game UX**
   - NPC: `9000010_AccountManager` (read-only status panel).
   - Command: `@account` (player account summary).

4. **Admin UX**
   - Command: `!templatelist`, `!templatesetdefault <id>` (and extendable).
   - Audit table for all template actions.

5. **Login / Register UI**
   - `ui/login/template-selector.html`:
     - Optional dropdown to select template.
     - Encodes selection into `username#CODE`.

6. **Handbook Editor UI**
   - `ui/handbook/editor.html`:
     - Staff-only web tool to search items (via your API),
     - Build packs,
     - Target templates/accounts.

## Guardrails

- **Additive-only**: no destructive schema changes.
- **No hidden behavior**:
  - If no templates exist → stock behavior.
  - If no handbook rows → editor is inert.
- **Auditability**:
  - `account_template_audit` logs template actions.
- **Isolation**:
  - All core logic lives in `net.server.account` or dedicated command classes.
