# ⚡ MapleStory v83 Cosmic - Quick Reference Guide

**One-page reference for common tasks**

---

## 🚀 Quick Start Commands

### Start Everything
```powershell
# Start game server
cd g:\mapestory\scripts
.\start_server.ps1

# Start ModMenu (web registration)
cd g:\mapestory\web-registration
.\start_web_registration.ps1
```

### Stop Everything
```powershell
# Stop server
.\scripts\stop_server.ps1

# Stop server + database
.\scripts\stop_server.ps1 -StopDatabase
```

### Check Status
```powershell
.\scripts\check_status.ps1
```

---

## 🌐 Access URLs

| Service | URL | Purpose |
|---------|-----|---------|
| Game Server | `127.0.0.1:8484` | Login server |
| Channel 1-3 | `127.0.0.1:7575-7577` | Game channels |
| Web ModMenu | `http://localhost:3000` | Account creation |
| Enhanced ModMenu | `http://localhost:3000/index-enhanced.html` | Full customization |

---

## 🎮 Player Actions

### Create Account (Web - Recommended)
1. Start ModMenu: `.\web-registration\start_web_registration.ps1`
2. Open: http://localhost:3000/index-enhanced.html
3. Create account with full customization

### Create Account (In-Game - Quick)
1. Launch MapleStory client
2. Enter ANY username/password
3. Click Login (account auto-creates)

### Make Yourself GM
```sql
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
UPDATE accounts SET gm = 6 WHERE name = 'yourusername';
exit
```
Then relog in-game.

---

## 🎯 ModMenu Features

### Level Options
- **Preset**: 1, 10, 30, 70, 120, 200
- **Custom**: Any level 1-200
- **Max**: Instant level 200

### Skill Points
- **Normal**: Based on level (×3 SP per level)
- **999 SP**: For testing builds
- **9999 SP**: Unlimited allocation
- **Custom**: Set any amount

### Equipment
- **Starter Set**: Beginner items
- **Godly Set**: Best in Slot (BiS)
- **Zakum Set**: Boss equipment
- **Custom**: Pick individual items

### Mesos
- **Presets**: 0, 100K, 1M, 10M, 100M, 999M
- **Custom**: 0 to 999,999,999

---

## 🗄️ Database Quick Commands

### Connect to Database
```powershell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

### Common Queries
```sql
-- View accounts
SELECT name, gm, createdat FROM accounts;

-- View characters
SELECT id, name, level, job FROM characters;

-- Check skills
SELECT skillid, skilllevel FROM skills WHERE characterid = ID;

-- Set GM level
UPDATE accounts SET gm = 6 WHERE name = 'username';

-- Give mesos
UPDATE characters SET meso = 999999999 WHERE name = 'charname';

-- Delete account
DELETE FROM accounts WHERE name = 'username';
```

---

## 🛠️ Server Management

### Rebuild Server (After Code Changes)
```powershell
cd g:\mapestory\scripts
.\build_cosmic.ps1
```

### View Server Logs
Server logs appear in console when running `.\start_server.ps1`

### Check MySQL Container
```powershell
docker ps | findstr cosmicms
docker logs cosmicms-mysql57
```

### Restart MySQL
```powershell
docker-compose restart
```

---

## 🎨 GM Commands (In-Game)

### Player Commands (@)
```
@help       - Show commands
@online     - Players online
@rates      - Server rates
```

### GM Commands (!) - Requires gm=6
```
!warp 100000000      - Teleport to Henesys
!item 2000002        - Spawn white potion
!level 200           - Set level to 200
!job 100             - Change to Warrior
!maxstat             - Max all stats
!heal                - Full HP/MP
!kill                - Kill all monsters
!shop                - Open shop
!save                - Save character
!saveall             - Save all characters
```

### Map IDs (Common)
```
100000000 - Henesys
101000000 - Ellinia
102000000 - Perion
103000000 - Kerning City
104000000 - Lith Harbor
200000000 - Orbis
240000000 - Leafre
```

---

## 📋 Configuration Files

### Server Config
```
g:\mapestory\backup-zips\Cosmic-master\config.yaml
```

**Key Settings**:
```yaml
exp_rate: 10           # EXP multiplier
meso_rate: 10          # Mesos multiplier
drop_rate: 10          # Drop rate
USE_AUTOASSIGN_STARTERS_AP: true
AUTOMATIC_REGISTER: true
```

### Database Config
```
g:\mapestory\docker-compose.yml
```

### Web ModMenu Config
```
g:\mapestory\web-registration\server.js
```

---

## 🔧 Troubleshooting

### Server Won't Start
```powershell
# Check MySQL
docker ps | findstr cosmicms

# Start MySQL if needed
cd g:\mapestory
docker-compose up -d

# Check Java version
java -version  # Should be Java 21

# Rebuild if needed
.\scripts\build_cosmic.ps1
```

### Client Won't Connect
1. Check server is running: `.\scripts\check_status.ps1`
2. Verify ports: `netstat -an | findstr "8484"`
3. Check firewall settings
4. Ensure client configured for 127.0.0.1

### Registration Fails
1. Ensure web server is running
2. Check database connection
3. Verify all required fields filled
4. Check browser console for errors

### Can't Login Existing Account
1. Check password (case-sensitive)
2. Verify account exists: `SELECT * FROM accounts WHERE name = 'user';`
3. Check banned status: Should be 0
4. Check character exists in same world

---

## 📁 Project Structure

```
g:\mapestory\
├── scripts\                      # Management scripts
│   ├── start_server.ps1          # Start game server
│   ├── stop_server.ps1           # Stop server
│   ├── check_status.ps1          # Health check
│   └── build_cosmic.ps1          # Rebuild server
│
├── web-registration\             # ModMenu system
│   ├── index-enhanced.html       # Full customization UI
│   ├── server.js                 # Backend API
│   ├── equipment-data.js         # Item database
│   ├── skills-data.js            # Skill database
│   └── start_web_registration.ps1
│
├── backup-zips\Cosmic-master\    # Server files
│   ├── config.yaml               # Server config
│   ├── target\Cosmic.jar         # Game server
│   └── src\                      # Source code
│
├── docker-compose.yml            # MySQL container
│
└── Documentation\                # All guides
    ├── SERVER_READY.md           # Quick start
    ├── MODMENU.md                # ModMenu features
    ├── MODMENU_GRANDMASTER.md    # Future vision
    ├── PROJECT_PROGRESS.md       # Development status
    ├── CLIENT_CONNECTION_GUIDE.md
    └── QUICK_REFERENCE.md        # This file
```

---

## 🎯 Common Workflows

### Testing Workflow
```powershell
# 1. Start ModMenu
cd g:\mapestory\web-registration
.\start_web_registration.ps1

# 2. Create max level character
# - Open http://localhost:3000/index-enhanced.html
# - Set level: 200
# - Set SP: 9999
# - Apply Godly equipment set
# - Set mesos: 999,999,999
# - Create account

# 3. Start game server
cd ..\scripts
.\start_server.ps1

# 4. Login and test
# - Launch MapleStory client
# - Login with created account
# - Test features

# 5. Make GM for commands
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms -e "UPDATE accounts SET gm=6 WHERE name='username';"
```

### Normal Player Workflow
```powershell
# 1. Start game server
cd g:\mapestory\scripts
.\start_server.ps1

# 2. Launch client and login
# - Use any username/password (auto-creates)

# 3. Or use ModMenu for custom start
cd ..\web-registration
.\start_web_registration.ps1
# - Create account at http://localhost:3000
# - Set level 10, normal SP, starter set
# - Then login in-game
```

### Development Workflow
```powershell
# 1. Make code changes
# Edit files in: g:\mapestory\backup-zips\Cosmic-master\src\

# 2. Rebuild
cd g:\mapestory\scripts
.\build_cosmic.ps1

# 3. Restart server
.\stop_server.ps1
.\start_server.ps1

# 4. Test changes
# Login and verify
```

---

## 📊 Status Indicators

### Server Status
```
✓ MySQL Running        - docker ps shows cosmicms-mysql57
✓ Server Running       - Ports 8484, 7575-7577 listening
✓ ModMenu Running      - http://localhost:3000 accessible
✓ All Systems Go       - Ready for players!
```

### Health Check
```powershell
.\scripts\check_status.ps1
```
Should show:
- MySQL: Running
- Cosmic Server: Running  
- Login port 8484: Listening
- Channel ports: Listening

---

## 🔗 Documentation Links

### Essential Guides
- **SERVER_READY.md** - Server status & overview
- **MODMENU.md** - Current ModMenu features
- **CLIENT_CONNECTION_GUIDE.md** - Player setup

### Advanced Guides
- **MODMENU_GRANDMASTER.md** - Future features vision
- **PROJECT_PROGRESS.md** - Development timeline
- **SETUP_COMPLETE.md** - Database details

### Web Registration
- **web-registration/README.md** - Web system guide

---

## 💡 Pro Tips

### For Server Admins
- Set `gm = 6` for full admin access
- Use `!saveall` regularly to save player data
- Monitor server console for errors
- Backup database weekly
- Check `check_status.ps1` daily

### For Players
- Use web ModMenu for best experience
- Start at level 10 for normal gameplay
- Level 200 + 9999 SP for testing
- Join Discord for updates
- Report bugs to admin

### For Developers
- Always rebuild after code changes
- Test in-game before committing
- Document new features
- Follow project coding standards
- Check logs for errors

---

## 📞 Need Help?

1. **Check Status**: `.\scripts\check_status.ps1`
2. **Read Docs**: Start with `SERVER_READY.md`
3. **Check Logs**: Server console or `docker logs cosmicms-mysql57`
4. **Database Check**: Connect via MySQL and verify data
5. **Rebuild**: `.\scripts\build_cosmic.ps1` if something breaks

---

**Quick Reference v1.0** | **MapleStory v83 Cosmic** | **Last Updated: Nov 2025**
