# Config Doctor

```powershell
.\scripts\config-doctor.ps1 -ExportJson
```
Scans `server/configuration.ini` and `server/config.yaml`, finds common keys (ip, channels, exp/drop/meso, login/channel ports), prints a summary, and optionally exports `logs/config-summary.json`.
