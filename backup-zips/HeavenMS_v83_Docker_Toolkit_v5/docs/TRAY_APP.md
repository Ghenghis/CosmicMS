# System Tray App

Launch:
```powershell
.\scripts	ray.ps1
```
A tray icon appears with a context menu (Start / Stop / Restart / Tail Logs / Smoke Tests / Config Doctor / Quit).
The tooltip polls Docker + ports (8484, 7575) every ~8s and shows live status.
