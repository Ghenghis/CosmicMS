# MapleStory v83 Client Connection Guide

## 🎮 Quick Start

Your Cosmic server is now running and ready for connections!

### Server Status
- **Login Server**: Port 8484 ✓
- **Game Channels**: Ports 7575-7577 ✓
- **Database**: MySQL 5.7 on localhost:3306 ✓

### Connection IP
- **127.0.0.1** (localhost)

## 📋 Prerequisites

### 1. MapleStory v83 Client
You need a clean MapleStory v83 client. If you don't have one:
- Original GMS v83 client (recommended)
- Or a pre-patched v83 private server client

### 2. Client IP Configuration
Your client needs to connect to `127.0.0.1` instead of the original Nexon servers.

## 🔧 Client Setup Methods

### Method 1: Localhost File (Easiest)
1. Open Notepad as Administrator
2. Edit: `C:\Windows\System32\drivers\etc\hosts`
3. Add this line:
   ```
   127.0.0.1 login.nexon.net
   ```
4. Save and close

### Method 2: Hexadecimal IP Edit (Most Reliable)
Edit your `MapleStory.exe` with a hex editor (HxD recommended):

1. Download HxD Hex Editor (free)
2. Open your `MapleStory.exe`
3. Search for the IP address bytes (depends on your client):
   - Look for Nexon's server IP
   - Common: `8 C A7 19 34` (8.197.25.52) or similar
4. Replace with localhost: `7F 00 00 01` (127.0.0.1)
5. Save the file

**Note**: The exact bytes depend on your specific v83 client build.

### Method 3: Launcher/Patcher
If you have a custom launcher or patcher for v83:
- Configure it to point to `127.0.0.1:8484`
- Most launchers have an IP configuration setting

## 🚀 Connecting to Your Server

### Step 1: Start the Server
```powershell
# From g:\mapestory\scripts\
.\start_server.ps1
```

Wait for the message: "Cosmic is now online"

### Step 2: Check Server Status
```powershell
.\check_status.ps1
```

Verify both MySQL and Cosmic server are running.

### Step 3: Launch Client
1. Run your configured MapleStory.exe
2. The game should connect to 127.0.0.1:8484

## 🔐 Creating Your First Account

### Auto-Registration is ENABLED
Your server has automatic account creation enabled:

1. At the login screen, enter ANY username and password
2. Click "Login" (not "Register")
3. The server will automatically create the account
4. You'll be logged in immediately

**Example**:
- Username: `admin`
- Password: `admin123`
- These credentials will be created on first login

### Manual Account Creation (Alternative)
You can also create accounts via SQL:

```sql
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

INSERT INTO accounts (name, password, birthday, banned)
VALUES ('testuser', '$2a$12$7l6EKhL0LReB0n7QpZt.2utlz0hC5WRPVv3dJKCYC4lW5gW3Y4Lry', '1990-01-01', 0);
-- Password is 'password' (bcrypt hashed)
```

## 🎯 In-Game Testing

### First Login Checklist
- ✓ Can you see the login screen?
- ✓ Does login with new credentials work?
- ✓ Can you select a world (Scania)?
- ✓ Can you create a character?
- ✓ Does character creation work?
- ✓ Can you enter the game?

### GM Commands
Create a GM account by updating the database:

```sql
UPDATE accounts SET gm = 6 WHERE name = 'admin';
```

**GM Levels**:
- 0 = Normal Player
- 1-2 = Intern/GM (basic commands)
- 3-4 = Super GM (world management)
- 5 = Admin (debug commands)
- 6 = Super Admin (full access)

### Available Commands
After setting GM level, you'll have access to:

**Player Commands** (`@` prefix):
- `@help` - List available commands
- `@online` - See who's online
- `@rates` - Check server rates

**GM Commands** (`!` prefix):
- `!warp <mapid>` - Teleport to map
- `!item <itemid>` - Spawn items
- `!level <level>` - Set your level
- `!job <jobid>` - Change job
- See `@commands` in-game for full list

## 🐛 Troubleshooting

### Client Won't Connect
**Symptom**: "Unable to connect to server" or timeout

**Solutions**:
1. Check server status: `.\scripts\check_status.ps1`
2. Verify ports are listening:
   ```powershell
   netstat -an | findstr "8484"
   netstat -an | findstr "7575"
   ```
3. Check Windows Firewall isn't blocking ports
4. Ensure client is configured for 127.0.0.1

### Client Connects but Crashes
**Symptom**: Client crashes after login or channel select

**Solutions**:
1. Check server logs in the console
2. Verify WZ files are present in client directory
3. Ensure you're using a v83 client (not v62, v75, etc.)
4. Try a different v83 client build

### Can't Login (Wrong Password)
**Symptom**: "Invalid username/password"

**Solutions**:
1. Remember: First login AUTO-CREATES the account
2. Check `AUTOMATIC_REGISTER: true` in config.yaml
3. Try a completely new username
4. Check database:
   ```sql
   SELECT name, banned FROM accounts;
   ```

### Character Creation Fails
**Symptom**: Can't create character or error on creation

**Solutions**:
1. Check database has required tables:
   ```sql
   SHOW TABLES;
   ```
2. Verify `characters` table exists
3. Check server console for errors
4. Ensure WZ data is properly loaded

### "This is an ID that has been deleted..."
**Symptom**: Character exists but can't login

**Solutions**:
1. Character may be in a deleted state
2. Check database:
   ```sql
   SELECT id, name, level, world FROM characters WHERE accountid = <your_account_id>;
   ```
3. Update if needed:
   ```sql
   UPDATE characters SET gm = 0 WHERE id = <char_id>;
   ```

## 📊 Server Management

### Starting the Server
```powershell
cd g:\mapestory\scripts
.\start_server.ps1
```

### Stopping the Server
```powershell
.\stop_server.ps1          # Stops server only
.\stop_server.ps1 -StopDatabase  # Stops server and database
```

### Checking Status
```powershell
.\check_status.ps1
```

### Rebuilding After Code Changes
```powershell
.\build_cosmic.ps1
```

### Viewing Database
```powershell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

### Server Console Commands
While server is running in console:
- Press `Ctrl+C` to stop gracefully
- View real-time logs directly in console

## 🎨 Server Rates

Your server is configured with:
- **EXP Rate**: 10x
- **Meso Rate**: 10x
- **Drop Rate**: 10x
- **Boss Drop Rate**: 10x

Edit `config.yaml` to change these rates.

## 📚 Next Steps

### 1. Test Basic Functionality
- Create account and character
- Walk around, kill monsters
- Level up and job advance
- Test inventory and equipment

### 2. Configure Server Features
Edit `g:\mapestory\backup-zips\Cosmic-master\config.yaml`:
- Adjust rates
- Enable/disable features
- Configure events
- Modify game mechanics

### 3. Add Content
- Import custom items
- Add custom NPCs
- Create custom maps
- Set up events

### 4. Optional: Account Templates
The database is set up for account templates, but the feature is disabled for now.
If you want auto character creation on registration:
- Let me know and I'll port it to Cosmic's API
- This creates pre-configured characters automatically

## ⚠️ Important Notes

### Database Backups
Your database contains all player data. Back it up regularly:

```powershell
docker exec cosmicms-mysql57 mysqldump -uroot -pcosmicRoot!57 cosmicms > backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').sql
```

### Security
- This setup is for LOCAL development/testing
- DO NOT expose to the internet without security hardening
- Change default database passwords if deploying publicly
- Implement proper GM account protection

### Performance
- Current setup is optimized for local testing
- For production, consider connection pooling adjustments
- Monitor server memory usage
- Adjust JVM heap size if needed:
  ```powershell
  java -Xms1G -Xmx2G -jar target\Cosmic.jar
  ```

## 🆘 Need Help?

### Check Logs
1. **Server Console**: Real-time logs
2. **Database Logs**: `docker logs cosmicms-mysql57`
3. **Client Logs**: Usually in client folder

### Common Files
- Server config: `g:\mapestory\backup-zips\Cosmic-master\config.yaml`
- Database config: `g:\mapestory\docker-compose.yml`
- Scripts: `g:\mapestory\scripts\`

### Quick Commands Reference
```powershell
# Start everything
.\scripts\start_server.ps1

# Check if running
.\scripts\check_status.ps1

# Stop everything
.\scripts\stop_server.ps1 -StopDatabase

# Rebuild server
.\scripts\build_cosmic.ps1

# Database shell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

---

**Server is ready! Connect with your v83 client to 127.0.0.1 and start playing! 🎮**
