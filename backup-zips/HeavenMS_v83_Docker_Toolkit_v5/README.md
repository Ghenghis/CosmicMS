# HeavenMS v83 — Windows 11 + Docker Toolkit (v5)

**New in v5** (adds to v1–v4):
- **System Tray App** (`scripts\tray.ps1`) — small tray icon with Start/Stop/Restart, Tail Logs, Smoke Tests, Config Doctor, and live status polling (Docker + ports).
- **Client Launcher Helper** (`scripts\client-launcher-helper.ps1`) — guided flow:
  - Generate a checklist for open-source **HeavenClient** builds (safe IP config).
  - Scan a provided EXE for embedded dotted IP strings (e.g., `127.0.0.1`) and produce a report.
  - (Advanced) Attempt **same-length** ASCII IP replacement if you pass `-ConfirmPatch` (only when the target IP’s length matches the found string).
- **One‑Click Diagnostics Bundle** (`scripts\collect-diagnostics.ps1`) — collects compose/.env/configs, Docker ps/logs, Config Doctor JSON, Port Doctor output, OS & Docker info; then zips to `diagnostics/diag-*.zip` for sharing.

## Quickstart
```powershell
.\scripts\00-checks.ps1
.\Start_HeavenMS.ps1
.\scripts\tray.ps1             # Tray app (recommended to keep open while playing)
```
