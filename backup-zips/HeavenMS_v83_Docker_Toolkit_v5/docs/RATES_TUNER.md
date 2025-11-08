# Rates Tuner

Patch experience / drop / meso rates in `server/configuration.ini` using common key patterns.

```powershell
.\scripts\rates-tuner.ps1 -ExpRate 5 -DropRate 3 -MesoRate 2
```

The script searches for any of these keys (case-insensitive) and updates the first it finds:
- `expRate`, `rate.exp`, `exp`
- `dropRate`, `rate.drop`, `drop`
- `mesoRate`, `rate.meso`, `meso`

Missing keys are appended using the `*Rate` names.
