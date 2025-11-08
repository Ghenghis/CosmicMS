# Client Launcher Helper

Use interactive modes:
```powershell
# Guide (writes client/LAUNCHER_HELPER.md)
.\scripts\client-launcher-helper.ps1 -Mode guide

# Scan an EXE for dotted IP strings (report -> client/launcher_scan_report.txt)
.\scripts\client-launcher-helper.ps1 -Mode scan -ExePath "C:\Path\to\launcher.exe"

# Attempt same-length ASCII IP replacement (advanced; patches to *.patched.exe)
.\scripts\client-launcher-helper.ps1 -Mode patch -ExePath "C:\Path\to\launcher.exe" -TargetIP 127.0.0.2 -ConfirmPatch
```
**Note:** For different-length IPs (e.g., `127.0.0.1` -> `192.168.1.50`), use a proper hex editor.
Prefer building an open-source client (HeavenClient), where you can set IP in code.
