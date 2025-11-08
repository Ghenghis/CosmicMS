# Start Here

Follow these steps on your Cosmic / `ghenghis` v83 repo:

1. Run the SQL migrations from `sql/` in order:
   - V001 → V005.
2. Copy `server/src/` contents into your repo, preserving package paths.
3. Copy `scripts/npc/9000010_AccountManager.js` into your NPC scripts.
4. Copy `ui/login/template-selector.html` into your launcher / web assets.
5. Copy `ui/handbook/editor.html` into your staff/admin web assets.
6. Apply the login-handler hook from `docs/03-Backend-Integration-Java.md`.
7. Register `@account` and GM `!template` commands in your command registry.

Use `docs/09-Windsurf-Playbook.md` as your implementation checklist.
