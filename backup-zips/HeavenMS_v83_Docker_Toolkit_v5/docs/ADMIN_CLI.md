# Admin CLI (safe helpers)

Run:
```powershell
.\scripts\admin-cli.ps1
```

Features:
- Set GM level for a character (schema-aware).
- Set mesos for a character (detects `meso` or `mesos` column).
- Grant NX/Maple Points to an account (searches common columns like `nxCredit`, `maplepoints`, etc.).
- Warp character to a map ID.
- Ban/unban an account (uses `accounts.banned` if present).
- Execute SQL templates from `admin/sql-templates` with a preview and confirmation.
- Run arbitrary SQL (quick one-liners).

The CLI auto-checks column names via `information_schema` to avoid mismatches across forks.
