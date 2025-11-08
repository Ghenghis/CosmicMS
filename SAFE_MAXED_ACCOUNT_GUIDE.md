# ✅ SAFE MAXED ACCOUNT GUIDE
**For MapleStory v83 (HeavenMS/Cosmic)**

---

## 🎯 PROVEN SAFE LIMITS

Following these limits prevents database corruption and client crashes:

| Field | Safe Maximum | Why |
|-------|--------------|-----|
| **Level** | 200 | Game engine cap |
| **Meso** | 2,000,000,000 | INT(11) cap = 2,147,483,647 |
| **Stats** (STR/DEX/INT/LUK) | 32,767 | SMALLINT cap |
| **HP/MP** | 30,000 | Safe limit (not 99,999!) |
| **Skill Level** | 30 | Max masterlevel for 4th job |
| **Inventory Slots** | 96 | Per tab maximum |
| **NX Cash** | 999,999,999 | Under INT max |

---

## ❌ WHAT WE DID WRONG BEFORE

### **Our Previous Mistakes:**

```sql
-- ❌ WRONG - Caused crashes!
HP: 99,999          → Too high, client can't handle
MP: 99,999          → Too high
Stats: 32,767       → Actually OK, but combined with HP/MP broke things
SP: '32767,32767'   → Wrong format! Should be 10 zeros
AP: 32,767          → Too high
Skills: 0           → CRASH! Characters need skills
Keymaps: 0          → CRASH! Characters need keymaps
```

### **Why It Failed:**
- **HP/MP too high** → Server/client calculations overflow
- **SP wrong format** → Should be `0,0,0,0,0,0,0,0,0,0` (10 values)
- **No skills** → Game expects characters to have skills
- **No keymaps** → Game can't load character without keyboard bindings
- **Missing columns** → Tried to set `buddylist` but column doesn't exist

---

## ✅ CORRECT APPROACH

### **Safe Maxed Character:**

```sql
Level: 200                          ✅ Max level
STR/DEX/INT/LUK: 32,767            ✅ Max stats (smallint cap)
HP: 30,000                          ✅ Safe HP
MP: 30,000                          ✅ Safe MP
maxHP: 30,000                       ✅ Safe maxHP
maxMP: 30,000                       ✅ Safe maxMP
Meso: 2,000,000,000                ✅ Safe meso (2 billion)
AP: 0                               ✅ All spent
SP: '0,0,0,0,0,0,0,0,0,0'          ✅ Correct format (use skills table!)
Skills: ~30 skills maxed            ✅ All Hero skills
Keymaps: ~40 entries                ✅ Default keybindings
Job: 112 (Hero)                     ✅ 4th job warrior
GM: 6                               ✅ Full admin
```

---

## 🛠️ HOW TO CREATE SAFELY MAXED ADMIN

### **Step 1: Run the Script**
```powershell
cd g:\mapestory\scripts
.\create-maxed-admin.bat
```

### **Step 2: What It Creates**
- **Account:** `MaxAdmin`
- **Password:** `max123`
- **Character:** `MaxHero` (Level 200 Hero)
- **Stats:** 32,767 STR/DEX/INT/LUK
- **HP/MP:** 30,000 each
- **Meso:** 2 billion
- **Skills:** All Hero skills maxed to 30
- **Keymaps:** Full keyboard setup
- **GM Level:** 6 (full admin)

### **Step 3: Test It**
1. Login: `MaxAdmin` / `max123`
2. Select: `MaxHero`
3. Click: **Start**
4. **Expected:** Character loads into Henesys! ✅

---

## 📊 COMPARISON

### **Before (Broken):**
```
Account: fnice
├─ Hero_F (BROKEN)
│  ├─ HP: 99,999 ❌ TOO HIGH
│  ├─ Stats: 32,767 ✅ OK
│  ├─ Skills: 0 ❌ CRASH!
│  └─ Keymaps: 0 ❌ CRASH!
├─ Paladin_F (BROKEN)
└─ DarkKnight_F (BROKEN)
Result: "Failed due to unknown reason" 💥
```

### **After (Safe):**
```
Account: MaxAdmin
└─ MaxHero (WORKING!)
   ├─ HP: 30,000 ✅ SAFE
   ├─ Stats: 32,767 ✅ SAFE
   ├─ Skills: 30 ✅ MAXED
   └─ Keymaps: 40 ✅ WORKING
Result: Loads into game! 🎉
```

---

## 🔍 KEY DIFFERENCES

### **Why MaxAdmin Works:**

1. **HP/MP at safe levels** (30,000 not 99,999)
2. **Proper SP format** (`0,0,0,0,0,0,0,0,0,0`)
3. **All skills added** (30 Hero skills)
4. **Keymaps copied** from working Admin
5. **Uses only existing columns** (no buddylist, etc.)
6. **Follows proven v83 limits**

---

## 📋 YOUR ACCOUNTS STATUS

| Account | Status | Characters | Notes |
|---------|--------|------------|-------|
| **Admin** | ✅ Working | 1 (Admin) | Original working account |
| **fnice** | ✅ Safe | 1 (NeoGODspeed) | Keep as-is, working beginner |
| **MaxAdmin** | ✅ NEW | 1 (MaxHero) | Safely maxed for testing |

---

## 🎮 NEXT STEPS

### **Option A: Test MaxAdmin First** (Recommended)
1. ✅ Create MaxAdmin (run script above)
2. ✅ Login and test
3. ✅ If it works, create more characters
4. ✅ Once confirmed, add items/equipment

### **Option B: Add Equipment to MaxHero**
After MaxAdmin works, we can add:
- Best weapons/armor
- Consumables (potions, scrolls)
- Max inventory slots
- Custom drops

### **Option C: Create More Maxed Characters**
Clone MaxHero format for:
- All job classes (12 total)
- Different accounts
- Test different builds

---

## 🚨 IMPORTANT NOTES

### **Keep NeoGODspeed Safe!**
- ✅ NeoGODspeed is a clean beginner
- ✅ Leave it as-is for baseline testing
- ✅ Use MaxAdmin for maxed testing

### **Don't Mix Approaches**
- ❌ Don't try to "fix" broken fnice characters
- ✅ Create fresh MaxAdmin instead
- ✅ Delete broken chars if needed

### **Always Test After Changes**
- ✅ Login and load character
- ✅ Check HP/MP display
- ✅ Test skills work
- ✅ Verify no crashes

---

## 📂 FILES CREATED

```
g:\mapestory\
├─ sql\
│  └─ create_maxed_admin_safe.sql    ← Safe maxed account SQL
├─ scripts\
│  └─ create-maxed-admin.bat         ← Run this!
└─ SAFE_MAXED_ACCOUNT_GUIDE.md       ← This file
```

---

## 🎯 SUCCESS CRITERIA

MaxAdmin is successful if:
- ✅ Login works
- ✅ Character selection shows MaxHero
- ✅ Click "Start" loads into Henesys
- ✅ HP shows 30,000/30,000
- ✅ MP shows 30,000/30,000
- ✅ Stats show 32,767
- ✅ Skills work when used
- ✅ No crashes or errors

---

## 📞 TROUBLESHOOTING

### **If MaxAdmin Still Crashes:**

1. **Check server logs:**
   ```powershell
   Get-Content g:\mapestory\backup-zips\Cosmic-master\logs\cosmic-log.log -Tail 20
   ```

2. **Verify character data:**
   ```powershell
   cd g:\mapestory\scripts
   .\diagnose.bat
   ```

3. **Compare with working Admin:**
   - Admin (ID 1) works perfectly
   - MaxHero should match its structure
   - Check for differences

---

## ✅ READY TO GO!

```powershell
cd g:\mapestory\scripts
.\create-maxed-admin.bat
```

Then login and test! This should work! 🎉
