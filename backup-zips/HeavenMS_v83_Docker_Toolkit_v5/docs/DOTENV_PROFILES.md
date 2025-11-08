# .env Profiles

Save and load .env configurations:
```powershell
.\scripts\dotenv-profiles.ps1 -Action save -Name local
.\scripts\dotenv-profiles.ps1 -Action use -Name local
.\scripts\dotenv-profiles.ps1 -Action list
```
Optionally override IP when loading:
```powershell
.\scripts\dotenv-profiles.ps1 -Action use -Name lan -ServerIP 192.168.1.50
```
