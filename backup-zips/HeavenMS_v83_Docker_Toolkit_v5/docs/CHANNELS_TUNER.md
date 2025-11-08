# Channels Tuner

Adjust channels and port range:
```powershell
.\scripts\channels-tuner.ps1 -Channels 3 -BasePort 7575 -PatchConfigurationIni -Restart
```

What it does:
- Computes the range `BasePort..BasePort+Channels-1`.
- Updates `compose.yml` to map `"BASE-END:BASE-END"` under the server's `ports:`.
- Replaces any old "Maple v83 Channels ..." firewall rule with the new range.
- Optionally edits `server/configuration.ini` (`channels=...` or `channel.count=...`) if `-PatchConfigurationIni` is set.
- Optionally restarts the stack if `-Restart` is set.
