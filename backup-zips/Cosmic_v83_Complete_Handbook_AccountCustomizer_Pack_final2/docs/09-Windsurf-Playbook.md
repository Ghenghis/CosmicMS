# Windsurf Playbook – Integration Checklist

In Windsurf (or your IDE):

1. Create branch:
   - `feature/account-customizer-handbook`.
2. Add pack files:
   - Copy `server/src/` additions.
   - Copy `scripts/npc/9000010_AccountManager.js`.
   - Copy `ui/login/template-selector.html`.
   - Copy `ui/handbook/editor.html`.
   - Add `sql/` migrations.
3. Wire backend:
   - In login handler:
     - Call `AccountCreationService.handlePostRegisterTemplate(...)` after auto-register.
   - Register:
     - `@account` → `AccountInfoCommand`.
     - `!templatelist`, `!templatesetdefault` → `TemplateGMCommand`.
4. Run migrations on dev DB.
5. Test:
   - Create new account via UI (with and without template code).
   - Confirm template chars created.
   - Confirm `@account` output.
   - Confirm NPC 9000010 shows expected info.
6. Code review & merge.

Follow this and you have a clean, auditable integration.
