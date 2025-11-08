# LAN/WAN Toggle

Switch your advertised server IP and ensure firewall:
```powershell
.\scripts\network-toggle.ps1 -Mode LOCAL
.\scripts\network-toggle.ps1 -Mode LAN -IP 192.168.1.50 -PatchConfigurationIni
.\scripts\network-toggle.ps1 -Mode WAN -IP 203.0.113.12 -PatchConfigurationIni
```

For WAN: forward **TCP 8484** and your **channel range** (default 7575–7585) from your router to this PC.
Make sure your client/launcher points to the same IP you selected.
