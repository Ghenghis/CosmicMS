# ✅ CosmicMS Database Setup Complete!

## What's Done

### ✓ MySQL 5.7 Database (Docker)
- **Container**: `cosmicms-mysql57` (running)
- **Database**: `cosmicms`
- **Port**: localhost:3306
- **Credentials**: 
  - Root: `root / cosmicRoot!57`
  - App User: `cosmic / cosmicDev!57`

### ✓ Schema Imported
- ✅ All 24 base Cosmic tables (accounts, characters, inventory, guilds, etc.)
- ✅ All base game data (shops, drops, maker recipes, NX items)
- ✅ Account Template system (5 new tables)
- ✅ Handbook system for GM item management

### ✓ Templates Ready
- Default template: **Maxed-Multi-Core** (code: `MAXCORE`)
- Auto-creates 1 Hero character at level 200 with 999 DEX and 2B mesos

---

## 🔌 Connect to Database (MySQL Workbench 6.3)

1. Open MySQL Workbench 6.3
2. Click **+** to create new connection
3. Enter:
   - **Connection Name**: CosmicMS Local
   - **Hostname**: `localhost`
   - **Port**: `3306`
   - **Username**: `root`
   - **Password**: Click "Store in Vault" → `cosmicRoot!57`
4. Click **Test Connection** → Should see "Successfully connected"
5. Click **OK**

---

## 📋 Next Steps (Java Integration)

### Step 1: Update Cosmic config.yaml

Open `g:\mapestory\backup-zips\Cosmic-master\config.yaml` and update:

```yaml
server:
    DB_URL_FORMAT: "jdbc:mysql://%s:3306/cosmicms"
    DB_HOST: "localhost"
    DB_USER: "cosmic"
    DB_PASS: "cosmicDev!57"
    AUTOMATIC_REGISTER: true
```

### Step 2: Copy Java Source Files

Copy these files from `g:\mapestory\server\src\` to your Cosmic repo (preserve package structure):

```
net/server/account/
  ├── AccountTemplateService.java
  └── AccountCreationService.java

client/command/normal/
  └── AccountInfoCommand.java

client/command/gm/
  └── TemplateGMCommand.java
```

### Step 3: Edit Login Handler

Find `LoginPasswordHandler.java` (or equivalent) and add after successful auto-register:

```java
import net.server.account.AccountCreationService;

// In the auto-register block, after account creation:
if (autoRegister && success && account != null) {
    AccountCreationService.handlePostRegisterTemplate(c, account.getId(), loginName);
}
```

### Step 4: Register Commands

In your command registry class, add:

```java
// Player command
commands.put("account", new AccountInfoCommand());

// GM commands  
gmCommands.put("templatelist", new TemplateGMCommand());
gmCommands.put("templatesetdefault", new TemplateGMCommand());
```

### Step 5: Copy Game Assets

```
📁 NPC Script:
   Copy: g:\mapestory\scripts\npc\9000010_AccountManager.js
   To: [Cosmic-repo]\scripts\npc\

📁 Login UI:
   Copy: g:\mapestory\ui\login\template-selector.html
   To: [Launcher]\login\ (or web assets)

📁 Admin UI:
   Copy: g:\mapestory\ui\handbook\editor.html
   To: [Admin-Panel]\tools\
```

---

## 🎮 How It Works

### For Players
1. On login page, select template from dropdown (optional)
2. Enter username (e.g., `john`)  
3. If template selected, username becomes `john#MAXCORE` automatically
4. On first login, template creates pre-configured character(s)
5. In-game: Talk to NPC 9000010 or use `@account` command to see account info

### For GMs
- `!templatelist` - View all templates
- `!templatesetdefault <id>` - Change default template

---

## 🐳 Docker Commands

```bash
# Start MySQL container
docker-compose up -d

# Stop container
docker-compose down

# View logs
docker logs cosmicms-mysql57

# Access MySQL shell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

# Restart container
docker-compose restart
```

---

## 📚 Documentation

- **Architecture**: `docs/01-Architecture-and-Guardrails.md`
- **DB Schema**: `docs/02-DB-Schema-and-Migrations.md`
- **Java Integration**: `docs/03-Backend-Integration-Java.md`
- **In-Game Features**: `docs/04-InGame-Features-Account-Manager.md`
- **Full Checklist**: `docs/09-Windsurf-Playbook.md`

---

## ⚠️ Important Notes

1. **WZ Files**: Ensure you have Character.wz, Map.wz, Mob.wz, etc. in your Cosmic repo `wz/` folder
2. **Compile**: After adding Java files, recompile your Cosmic server
3. **Test**: Create a test account with template code to verify auto-creation works
4. **Backup**: The database is in a Docker volume - use `docker-compose down -v` to remove it (data will be lost)

---

## 🆘 Troubleshooting

### Database won't connect
```bash
docker ps  # Check if cosmicms-mysql57 is running
docker logs cosmicms-mysql57  # Check for errors
```

### Reimport database
```powershell
docker-compose down -v  # Remove old data
docker-compose up -d    # Start fresh
.\scripts\import_cosmic_db.ps1  # Reimport
```

### Can't compile Java
- Verify files are in correct package structure
- Check imports match your Cosmic version
- Ensure you have `tools.DatabaseConnection` available

---

**Setup completed by Windsurf AI on** `2025-11-07`  
**Database container:** `cosmicms-mysql57` (MySQL 5.7.44)
