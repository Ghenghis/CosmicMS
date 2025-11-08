# Timelapse Build Status

**Date**: November 7, 2025  
**Status**: 🟢 Ready to Build

---

## ✅ Prerequisites Verified

- ✅ Visual Studio 2022 Professional installed
- ✅ Visual Studio 2022 Community installed  
- ✅ MSBuild.exe available
- ✅ Source code extracted (`g:\mapestory\backup-zips\Timelapse-master\`)
- ✅ Build scripts created

---

## 🚀 Build Options

### Option 1: Automated Build Script (Recommended)
```powershell
cd g:\mapestory\scripts
.\build-timelapse.ps1
```

**What it does**:
1. Finds MSBuild automatically
2. Lets you choose configuration (x64 EXE or Win32 DLL)
3. Builds the project
4. Shows output location

### Option 2: Visual Studio GUI
```powershell
# Open the solution file
start "g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln"
```

**Then**:
1. Wait for Visual Studio to load
2. If prompted, allow project upgrade (VS 2017 → 2022)
3. Set configuration: **Release | x64**
4. Menu → Build → Build Solution (`Ctrl+Shift+B`)
5. Find output: `x64\Release\Timelapse.exe`

### Option 3: Command Line MSBuild
```powershell
# For x64 Application (EXE)
& "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe" `
  "g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln" `
  /p:Configuration=Release /p:Platform=x64 /m

# For Win32 DLL
& "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe" `
  "g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln" `
  /p:Configuration=Release /p:Platform=Win32 /m
```

---

## 📊 Build Configurations

| Configuration | Output Type | Output Location | Use Case |
|---------------|-------------|-----------------|----------|
| **Release x64** | `.exe` Application | `x64\Release\Timelapse.exe` | Standalone trainer (Recommended) |
| **Release Win32** | `.dll` Library | `Release\Timelapse.dll` | DLL injection with Extreme Injector |
| Debug x64 | `.exe` Debug | `x64\Debug\Timelapse.exe` | Development/troubleshooting |
| Debug Win32 | `.dll` Debug | `Debug\Timelapse.dll` | Development/troubleshooting |

**Recommendation**: Use **Release x64** for the standalone application.

---

## 🔧 Expected Build Output

After successful build, you'll find:

### x64 Release Build:
```
g:\mapestory\backup-zips\Timelapse-master\x64\Release\
├── Timelapse.exe          # Main executable
├── Timelapse.pdb          # Debug symbols
└── (other runtime files)
```

### Win32 Release Build:
```
g:\mapestory\backup-zips\Timelapse-master\Release\
├── Timelapse.dll          # Injectable library
├── Timelapse.pdb          # Debug symbols
└── detours.lib            # Already included
```

---

## ⚠️ Potential Build Issues & Solutions

### Issue 1: Platform Toolset Not Found
**Error**: "Platform Toolset 'v141' not found"

**Solution**:
1. Open project in Visual Studio
2. Right-click project → Properties
3. Configuration Properties → General
4. Platform Toolset → Change to **v143** (VS 2022)
5. Save and rebuild

### Issue 2: Windows SDK Not Found
**Error**: "Windows SDK version 10.0.17763.0 not found"

**Solution**:
1. Visual Studio Installer → Modify
2. Individual Components → Search "Windows 10 SDK"
3. Check latest Windows 10 SDK
4. Install

**Or** update project to use latest SDK:
1. Project Properties → General
2. Windows SDK Version → Select "10.0 (latest installed version)"

### Issue 3: .NET Framework Missing
**Error**: "Could not load file or assembly"

**Solution**:
1. Download .NET Framework 4.7.2+ Developer Pack
2. Install from: https://dotnet.microsoft.com/download/dotnet-framework

### Issue 4: Missing C++/CLI Support
**Error**: "C++/CLI not supported"

**Solution**:
1. Visual Studio Installer → Modify
2. Individual Components → Search "C++/CLI"
3. Check "C++/CLI support for v143 build tools"
4. Install

---

## 🎮 After Building

### Step 1: Test the Build
1. Navigate to output folder
2. Check if `Timelapse.exe` exists
3. Check file size (should be several MB)

### Step 2: Prepare for Use
1. **Copy** `Timelapse.exe` to a convenient location
2. Or create desktop shortcut

### Step 3: Launch MapleStory
1. Start your MapleStory v83 client
2. Log in to a character
3. **Then** launch Timelapse

### Step 4: Attach to Process
1. Run `Timelapse.exe` **as Administrator**
2. Should auto-detect MapleStory process
3. If not, manually select from process list

### Step 5: Test Basic Features
- ✅ Auto Attack (set to 200ms delay)
- ✅ Auto Loot (set to 200ms delay)
- ✅ Check if HP/MP values display correctly

---

## 🛡️ Safety Reminders

1. **Private Server Only**: Use on your Cosmic v83 server only
2. **Test Character**: Test on a low-level character first
3. **Backup**: Database backup before testing
4. **Admin Rights**: Run both MapleStory and Timelapse as admin
5. **Start Order**: MapleStory FIRST, then Timelapse

---

## 📚 Documentation Reference

- **Setup Guide**: `g:\mapestory\docs\AUTOMATION_TOOLS_SETUP.md`
- **Quick Start**: `g:\mapestory\docs\TIMELAPSE_QUICKSTART.md`
- **Timelapse README**: `g:\mapestory\backup-zips\Timelapse-master\README.md`
- **Build Script**: `g:\mapestory\scripts\build-timelapse.ps1`

---

## ✅ Build Checklist

Pre-Build:
- [ ] Visual Studio 2022 installed
- [ ] C++/CLI workload installed
- [ ] Windows 10 SDK installed
- [ ] .NET Framework 4.7.2+ installed

Build:
- [ ] Solution opened or MSBuild executed
- [ ] Configuration set to Release | x64
- [ ] Build completed without errors
- [ ] Output files found in x64\Release\

Post-Build:
- [ ] Timelapse.exe copied to convenient location
- [ ] MapleStory v83 running
- [ ] Timelapse launched as Administrator
- [ ] Process attached successfully
- [ ] Basic features tested

---

## 🚀 Quick Start Command

```powershell
# One command to rule them all:
cd g:\mapestory\scripts
.\build-timelapse.ps1
```

**Ready to build? Run the command above!** 🎯
