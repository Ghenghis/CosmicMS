# MapleStory Web Registration - ModMenu (Phase 1 Complete)

A comprehensive web-based registration system for MapleStory v83 Cosmic server with advanced character customization (equipment, skills, mesos, and more).

**Status**: ✅ Phase 1 Implementation 100% Complete  
**Version**: 1.0.0

---

## 🎉 AFTER REBOOT? START HERE!

**→ See [`QUICK_START_AFTER_REBOOT.md`](QUICK_START_AFTER_REBOOT.md) for step-by-step instructions**

Quick commands:
```powershell
# 1. Start Docker Desktop (manually from Windows)
# 2. Start MySQL
cd g:\mapestory
docker-compose up -d mysql

# 3. Start Web Server
cd g:\mapestory\web-registration
npm start

# 4. Open Browser
# http://localhost:3000/index-enhanced.html
```

---

## ✨ Features (Phase 1 Complete)

- **Modern Web Interface**: Beautiful, responsive design with animations
- **6-Step Registration Process**:
  1. **Account Information** - Username, password, birthday
  2. **Character Setup** - Name, job, level (preset/custom/max), SP modes
  3. **Skill Allocation** - Visual editor with presets, MAX all, reset
  4. **Equipment Selection** - Search, filter, presets (Starter, Godly, Zakum)
  5. **Mesos & NX Cash** - Custom amounts with animated display
  6. **Confirmation** - Complete summary of all selections

### Advanced Features
- **Equipment System**: 50+ items with search, category filters, and preset bundles
- **Skill Editor**: Visual point allocation, presets, MAX all, real-time SP tracking
- **Level Modes**: Preset (1,10,30,70,120,200), Custom (1-200), or Max (200)
- **SP Modes**: Normal, 999, 9999, or Custom (0-99999)
- **Mesos Presets**: 0, 100K, 1M, 10M, 100M, 999M (max)
- **Mobile Responsive**: Works on desktop, tablet, and phone
- **Secure**: bcrypt password hashing, SQL injection prevention
- **Transaction Safety**: Atomic database operations with rollback

## 📋 Prerequisites

- **Docker Desktop** - MySQL runs in container
- **Node.js** (v18 or higher) - [Download](https://nodejs.org/)
- **MySQL Database** (cosmicms) - Runs in Docker container
- **Web Browser** - Chrome, Firefox, Edge, or Safari

## 🚀 Quick Start (First Time Setup)

### 1. Install Dependencies

```powershell
cd g:\mapestory\web-registration
npm install
```

### 2. Start the Server

**Option A: Use the startup script** (Recommended)
```powershell
.\start_web_registration.ps1
```

**Option B: Manual start**
```powershell
npm start
```

### 3. Access the Registration Page

Open your browser and go to:
```
http://localhost:3000
```

## 📖 Usage Guide

### For Players

1. **Open the registration page** in your browser
2. **Step 1 - Account**: Enter your desired username, password, and birthday
3. **Step 2 - Character**: Choose your character name, job class, and starting level
4. **Step 3 - Skills**: Allocate your skill points
   - Use the `+` and `-` buttons to adjust skill levels
   - Try the preset buttons for quick builds
   - Watch your available SP counter
5. **Step 4 - Confirm**: Review your choices and create your account
6. **Launch MapleStory** and login with your new credentials!

### Starting Levels Explained

| Level | Description | SP Available |
|-------|-------------|--------------|
| 1 | Complete beginner | 0 SP |
| 10 | Ready for 1st job | 0 SP (use this if you want to allocate in-game) |
| 30 | 1st job completed | 60 SP (20 levels × 3 SP) |
| 70 | 2nd job completed | 180 SP |
| 120 | 3rd job completed | 330 SP |

**Tip**: Start at level 10 if you want the full MapleStory experience. Higher levels are for quick testing or advanced characters.

### Skill Presets

- **Balanced Build**: Mix of offensive and defensive skills
- **Offensive Build**: Maximum damage output
- **Defensive Build**: Maximum survivability

### Auto-Stats

When enabled, stats are automatically distributed based on your job class:
- **Warrior**: STR primary, DEX secondary
- **Magician**: INT primary, LUK secondary
- **Bowman**: DEX primary, STR secondary
- **Thief**: LUK primary, DEX secondary
- **Pirate**: STR and DEX evenly

## 🔧 Configuration

### Database Connection

Edit `server.js` if your database credentials differ:

```javascript
const dbConfig = {
    host: 'localhost',
    port: 3306,
    user: 'cosmic',
    password: 'cosmicDev!57',
    database: 'cosmicms'
};
```

### Server Port

Change the port in `server.js`:

```javascript
const PORT = 3000;  // Change to any available port
```

## 🛠️ API Endpoints

### POST /api/register
Create a new account with character and skills.

**Request Body**:
```json
{
  "account": {
    "username": "testuser",
    "password": "password123",
    "birthday": "1990-01-01",
    "email": "optional@email.com"
  },
  "character": {
    "name": "TestChar",
    "jobClass": 100,
    "level": 30,
    "autoStats": true
  },
  "skills": {
    "1001004": 20,
    "1001005": 15
  }
}
```

**Response**:
```json
{
  "success": true,
  "message": "Account created successfully",
  "accountId": 1,
  "characterId": 1
}
```

### GET /api/check-username/:username
Check if a username is available.

**Response**:
```json
{
  "available": true,
  "username": "testuser"
}
```

### GET /api/health
Check server health status.

**Response**:
```json
{
  "status": "ok",
  "message": "Registration API is running",
  "database": "connected"
}
```

## 📁 File Structure

```
web-registration/
├── index.html              # Main registration page
├── styles.css              # Styling
├── registration.js         # Frontend logic
├── skills-data.js          # Skill definitions and presets
├── server.js               # Backend API server
├── package.json            # Node.js dependencies
├── start_web_registration.ps1  # Startup script
└── README.md               # This file
```

## 🎨 Customization

### Adding New Skills

Edit `skills-data.js` and add your skills to the appropriate job class:

```javascript
SKILLS_DATA[100].skills.push({
    id: 1001999,
    name: "Custom Skill",
    maxLevel: 20,
    description: "Does something awesome"
});
```

### Creating Custom Presets

Add to `SKILL_PRESETS` in `skills-data.js`:

```javascript
SKILL_PRESETS.custom = {
    100: [
        { id: 1001004, level: 10 },
        { id: 1001005, level: 10 }
    ]
};
```

Then update the HTML to include your preset button.

### Styling

Modify `styles.css` to customize colors, fonts, and layout:

```css
/* Change primary color */
.btn-next {
    background: linear-gradient(135deg, #your-color 0%, #your-color-dark 100%);
}
```

## 🐛 Troubleshooting

### Server won't start

**Problem**: `Error: Cannot find module 'express'`

**Solution**:
```powershell
npm install
```

---

**Problem**: `Failed to connect to database`

**Solution**: Ensure MySQL container is running:
```powershell
docker ps | findstr cosmicms
```

If not running:
```powershell
cd g:\mapestory
docker-compose up -d
```

### Registration fails

**Problem**: "Username already exists"

**Solution**: Choose a different username or check the database:
```sql
SELECT name FROM accounts WHERE name = 'yourusername';
```

---

**Problem**: Skills not saving

**Solution**: Check server console for errors. Verify skill IDs match your server's skill table.

### Can't access http://localhost:3000

**Problem**: Port may be in use

**Solution**: 
1. Change PORT in `server.js`
2. Or stop the process using port 3000:
```powershell
netstat -ano | findstr :3000
taskkill /PID <pid> /F
```

## 🔐 Security Notes

- Passwords are hashed with bcrypt (12 rounds) before storage
- No plain text passwords are stored or logged
- Input validation on both frontend and backend
- SQL injection protection via prepared statements
- CORS enabled for localhost development

**For production deployment**:
- Use HTTPS
- Add rate limiting
- Implement CAPTCHA
- Add email verification
- Configure proper CORS restrictions

## 🚀 Advanced Usage

### Integration with Game Server

The web registration system works alongside your existing auto-registration:
- **Web Registration**: Pre-configured characters with skills
- **In-Game Auto-Register**: Quick access, configure later

Both methods create accounts in the same database with the same security.

### Running in Production

For public deployment:

1. **Use a process manager**:
```powershell
npm install -g pm2
pm2 start server.js --name maplestory-registration
```

2. **Set up reverse proxy** (nginx recommended)

3. **Enable HTTPS** with Let's Encrypt

4. **Configure firewall** to allow port 3000 (or your chosen port)

## 📝 To-Do / Future Enhancements

- [ ] Character appearance customization
- [ ] Email verification system
- [ ] Account recovery
- [ ] Multi-character creation per account
- [ ] Import/export skill builds
- [ ] Visual skill tree display
- [ ] 2nd, 3rd, and 4th job skills
- [ ] Admin panel for account management

## 🤝 Contributing

Feel free to customize and enhance this registration system for your server!

## 📄 License

MIT License - Feel free to use and modify for your MapleStory server.

---

**Made for CosmicMS v83** | Compatible with your existing server setup

**Need help?** Check the server console for detailed error messages and connection status.
