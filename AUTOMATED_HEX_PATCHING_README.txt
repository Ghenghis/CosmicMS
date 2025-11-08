╔════════════════════════════════════════════════════════════════╗
║                                                                ║
║        ✅ AUTOMATED HEX PATCHING - READY TO USE! ✅             ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝

🎯 WHAT THIS DOES:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

I've created AUTOMATED PowerShell scripts that will:
✅ Scan your MapleStory.exe for PIC/PIN checks
✅ Automatically patch the correct bytes
✅ Create backups before any changes
✅ Let you test after each patch
✅ Easy restore if something breaks

NO MANUAL HEX EDITING REQUIRED! 🎉

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


🚀 QUICK START (3 EASY STEPS):
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Open PowerShell as Administrator
   (Right-click Start → Windows PowerShell (Admin))

2. Run this command:
   cd g:\mapestory\scripts
   .\auto-patch-client.bat

3. Follow the prompts and test!

That's it! The scripts will do everything automatically.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


📋 AVAILABLE SCRIPTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

All scripts are in: g:\mapestory\scripts\

╔════════════════════════════════════════════════════════════════╗
║ auto-patch-client.bat                                          ║
║ → MAIN SCRIPT: Patches both PIC and PIN automatically         ║
║ → Run this first!                                              ║
╚════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════╗
║ hex-edit-remove-pic.ps1                                        ║
║ → Removes PIC popup (character selection)                     ║
║ → Advanced: Run separately if needed                           ║
╚════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════╗
║ hex-edit-remove-pin.ps1                                        ║
║ → Removes PIN popup (login screen)                            ║
║ → Advanced: Run separately if needed                           ║
╚════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════╗
║ backup-client.bat                                              ║
║ → Creates backup manually                                      ║
║ → Auto-runs before patching                                    ║
╚════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════╗
║ restore-client.bat                                             ║
║ → Restores from backup if something breaks                     ║
║ → USE THIS if client crashes after patching                    ║
╚════════════════════════════════════════════════════════════════╝

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


⚙️ HOW IT WORKS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Script reads MapleStory.exe into memory
2. Searches for hex patterns:
   - PIC: 74 ?? 8B (JE jump instruction)
   - PIN: 75 ?? 8D (JNZ jump instruction)
3. Shows you all matching locations
4. You choose which to patch
5. Changes 74/75 → EB (converts conditional jump to unconditional)
6. Saves patched exe
7. You test immediately!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


📖 DETAILED USAGE:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

### Option 1: Automatic (Recommended)

cd g:\mapestory\scripts
.\auto-patch-client.bat

This runs both PIC and PIN patches automatically.


### Option 2: Manual Control

# Step 1: Backup (optional, auto-creates anyway)
.\backup-client.bat

# Step 2: Remove PIC only
powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pic.ps1

# Test client here! If works, continue:

# Step 3: Remove PIN only
powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pin.ps1

# Test again!


### Option 3: Dry Run (See what would change)

powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pic.ps1 -DryRun
powershell -ExecutionPolicy Bypass -File .\hex-edit-remove-pin.ps1 -DryRun

This shows patterns found WITHOUT making changes.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


✅ TESTING AFTER EACH PATCH:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

After PIC patch:
[ ] Double-click MapleStory.exe - does it launch?
[ ] Login with username/password
[ ] Click on character selection
[ ] Is PIC popup GONE? ✅
[ ] Does character load into game?

If YES to all → Continue to PIN patch!
If NO → Run restore-client.bat


After PIN patch:
[ ] Double-click MapleStory.exe - does it launch?
[ ] Is PIN popup GONE at login? ✅
[ ] Login with username/password
[ ] Select character
[ ] Does character load into game?

If YES to all → SUCCESS! 🎉
If NO → Run restore-client.bat

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


🚨 IF SOMETHING BREAKS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Symptom: Client won't start / crashes / black screen

Solution 1: Restore from backup
    cd g:\mapestory\scripts
    .\restore-client.bat

Solution 2: Manual restore
    cd g:\mapestory
    del MapleStory.exe
    copy MapleStory_ORIGINAL.exe MapleStory.exe

Solution 3: Try different pattern
    - Rerun script
    - Choose different pattern number
    - Test again

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


🎓 WHAT THE SCRIPT LOOKS FOR:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PIC Pattern:
    74 0F 8B ...
    ^^
    This is JE (Jump if Equal) - conditional jump
    
    Changed to:
    EB 0F 8B ...
    ^^
    This is JMP (Jump) - unconditional (always skips PIC)


PIN Pattern:
    75 12 8D ...
    ^^
    This is JNZ (Jump if Not Zero) - conditional jump
    
    Changed to:
    EB 12 8D ...
    ^^
    This is JMP (Jump) - unconditional (always skips PIN)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


📂 FILES CREATED:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Automated Scripts:
✅ g:\mapestory\scripts\auto-patch-client.bat
✅ g:\mapestory\scripts\hex-edit-remove-pic.ps1
✅ g:\mapestory\scripts\hex-edit-remove-pin.ps1

Backup/Restore:
✅ g:\mapestory\scripts\backup-client.bat
✅ g:\mapestory\scripts\restore-client.bat

Documentation:
✅ g:\mapestory\docs\HEX_EDIT_GUIDE_STEP_BY_STEP.md
✅ g:\mapestory\hex_edit_log.txt
✅ g:\mapestory\AUTOMATED_HEX_PATCHING_README.txt (this file)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


⚡ QUICK REFERENCE:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Patch client:      .\auto-patch-client.bat
Restore backup:    .\restore-client.bat
View patterns:     hex-edit-remove-pic.ps1 -DryRun

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


🎉 READY TO PATCH!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Run this command to start:

    cd g:\mapestory\scripts
    .\auto-patch-client.bat

The script will:
1. Create backup automatically
2. Find PIC/PIN patterns
3. Ask you which to patch
4. Apply patches
5. Tell you to test

Good luck! 🚀
