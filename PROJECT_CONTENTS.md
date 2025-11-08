# CosmicMS Complete Working Project

**Status:** ✅ Production Ready  
**Last Updated:** November 8, 2025  
**Server:** CosmicMS/HeavenMS v83  
**Database:** MySQL 5.7.44 (Docker)

---

## 📦 What's Included

### **Core SQL Scripts (sql_maxpack_v83_v2/)**
Essential character maxing toolkit - tested and working:
- `00_schema_check.sql` - Verify database schema
- `10_max_core_by_name.sql` - Max level, stats, job, meso
- `20_keymap_clone_from_template.sql` - Fix keymaps (prevents crash)
- `30_skills_max_hero.sql` - Max all Hero skills
- `40_gear_hero_simple.sql` - BIS equipment with correct schema
- `50_items_consumables.sql` - Potions and consumables
- `60_add_nx_by_char_v2.sql` - **999,999,999 NX Cash (WORKING)**
- `90_diag_char_snapshot.sql` - Verification diagnostics

### **PowerShell Automation (scripts/)**
- `max-neogodspeed-v2.ps1` - **One command to max everything**
- `run-sql.ps1` - Execute SQL in Docker container
- `verify-and-test-nx.ps1` - NX verification helper
- `restart-cosmic-server.ps1` - Server management

### **Database Migrations (sql/)**
Complete Flyway-style migrations for:
- Base schema setup
- MySQL 5.7 compatibility fixes
- Account customizer tables
- Handbook system tables

### **Web Registration System (web-registration/)**
Full-featured account creation with:
- Character customization (appearance, equipment, skills)
- Template system for quick setup
- Backend API server (Express.js)
- Database integration
- Testing suite

### **Client Modifications**
- **.wz files excluded** (download separately from HeavenMS)
- Hex editing guides for client patches
- PIN/PIC removal guides
- Timelapse injection documentation

### **Comprehensive Documentation (docs/)**
- Complete setup guides
- NX Cash Shop troubleshooting
- Mod menu implementation plans
- Automation tools setup
- Client connection guides
- Project architecture documents

---

## 🚀 Quick Start

### **1. Start Database**
```powershell
docker-compose up -d
```

### **2. Max a Character**
```powershell
cd scripts
.\max-neogodspeed-v2.ps1
```

### **3. Fix NX Cash Display**
1. Logout from account
2. Close MapleStory client
3. Restart client
4. Login → Open Cash Shop
5. **Result:** 999,999,999 NX displayed ✅

---

## 📊 What's NOT Included

### **Excluded for Size/Licensing:**
- ❌ Cosmic server source code (5GB) - Download from official repo
- ❌ .wz client data files - Download from HeavenMS releases
- ❌ node_modules/ - Run `npm install` in web-registration/

### **Where to Get Missing Components:**
1. **Cosmic Server Source:**
   - https://github.com/P0nk/Cosmic
   - Extract to `backup-zips/Cosmic-master/`

2. **MapleStory v83 Client:**
   - Download from HeavenMS forums
   - Extract .wz files to project root

3. **Web Registration Dependencies:**
   ```bash
   cd web-registration
   npm install
   ```

---

## ✅ Verified Working Features

### **Character Maxing**
- Level 200, Job 112 (Hero)
- 32,767 all stats (STR/DEX/INT/LUK)
- 30,000 HP/MP
- 2,000,000,000 meso
- 40 keymaps (crash prevention)
- 23 maxed skills
- BIS equipment auto-equipped
- 30k+ consumables

### **NX Cash Shop**
- 999,999,999 NX Credit ✅
- 999,999,999 Maple Points ✅
- Displays correctly after client restart
- No server restart required

### **Database**
- MySQL 5.7.44 compatible
- All schema issues resolved
- Proper column names (vicious, giftFrom, etc.)
- Correct SP string format
- Migration system in place

---

## 🔧 Configuration

### **Database Connection**
```yaml
DB_URL_FORMAT: "jdbc:mysql://%s:3306/cosmicms"
DB_HOST: "localhost"
DB_USER: "cosmic"
DB_PASS: "cosmicDev!57"
```

### **Docker MySQL**
```bash
Container: cosmicms-mysql57
Database: cosmicms
Root Password: cosmicRoot!57
```

---

## 📚 Key Documentation

- `README.md` - Project overview
- `docs/COMPLETE_SETUP_GUIDE.md` - Full setup walkthrough
- `docs/NX_CASH_SHOP_FIX.md` - NX troubleshooting
- `docs/PROJECT_SUMMARY.md` - Technical summary
- `sql_maxpack_v83_v2/README.md` - SQL script reference

---

## 🐛 Troubleshooting

**Character crashes on start:**
```sql
-- Run keymap fix
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\20_keymap_clone_from_template.sql'
```

**NX shows 0 in Cash Shop:**
1. Logout completely (not just character select)
2. Close client entirely
3. Restart client
4. Login fresh

**Skills missing:**
```sql
-- Safe to run multiple times
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'
```

---

## 📈 Project Stats

- **Total Scripts:** 4 PowerShell + 8 SQL (core) + 70+ SQL (full/migrations)
- **Documentation:** 30+ markdown files
- **Web System:** Full-stack registration with templates
- **Challenges Solved:** 6 major (SP format, NX cache, schema columns, MySQL 5.7 compat)
- **Testing:** Complete and verified working

---

## 🎯 What Makes This Special

1. **One-Command Maxing** - `max-neogodspeed-v2.ps1` does everything
2. **NX Cash Works** - Proper cache handling, no server restart
3. **MySQL 5.7 Compatible** - All scripts rewritten for compatibility
4. **Schema Accurate** - Uses actual column names, no legacy fields
5. **Crash Prevention** - Proper keymaps and SP string format
6. **Fully Automated** - PowerShell scripts for Docker integration
7. **Production Ready** - Tested November 8, 2025

---

**This is a complete, working, production-ready CosmicMS v83 setup with all challenges solved and documented.** ✅
