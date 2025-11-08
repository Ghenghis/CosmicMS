# 📚 MapleStory v83 Cosmic - Complete Documentation Index

**Your complete guide to the server and ModMenu system**

---

## 🎯 Start Here

New to this server? Start with these documents in order:

1. **[SERVER_READY.md](SERVER_READY.md)** - Server status and quick start guide
2. **[QUICK_REFERENCE.md](QUICK_REFERENCE.md)** - One-page command reference
3. **[CLIENT_CONNECTION_GUIDE.md](CLIENT_CONNECTION_GUIDE.md)** - How to connect your client
4. **[MODMENU.md](MODMENU.md)** - ModMenu features and user guide

---

## 📖 Documentation Categories

### 🚀 Getting Started
| Document | Description | Audience |
|----------|-------------|----------|
| [SERVER_READY.md](SERVER_READY.md) | Complete server overview and quick start | Everyone |
| [QUICK_REFERENCE.md](QUICK_REFERENCE.md) | One-page cheat sheet for common tasks | Everyone |
| [CLIENT_CONNECTION_GUIDE.md](CLIENT_CONNECTION_GUIDE.md) | Detailed client setup and troubleshooting | Players |

### 🎮 ModMenu System
| Document | Description | Status |
|----------|-------------|--------|
| [MODMENU.md](MODMENU.md) | Current features and user guide | ✅ Complete |
| [MODMENU_GRANDMASTER.md](MODMENU_GRANDMASTER.md) | Future vision and roadmap | 🚧 WIP |
| [web-registration/README.md](web-registration/README.md) | Web registration technical docs | ✅ Complete |

### 🛠️ Development & Progress
| Document | Description | Audience |
|----------|-------------|----------|
| [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md) | Complete development timeline | Admins/Devs |
| [SETUP_COMPLETE.md](SETUP_COMPLETE.md) | Database setup details | Admins |
| [INTEGRATION_STATUS.md](INTEGRATION_STATUS.md) | Account template integration | Admins/Devs |

---

## 🎯 Quick Access by Task

### I want to...

#### Start the Server
→ See [SERVER_READY.md - Quick Start](SERVER_READY.md#quick-start-commands)

#### Create an Account
→ See [MODMENU.md - User Guide](MODMENU.md#user-guide) or [QUICK_REFERENCE.md - Player Actions](QUICK_REFERENCE.md#player-actions)

#### Connect My Client
→ See [CLIENT_CONNECTION_GUIDE.md](CLIENT_CONNECTION_GUIDE.md)

#### Become a GM
→ See [QUICK_REFERENCE.md - Make Yourself GM](QUICK_REFERENCE.md#make-yourself-gm)

#### Use ModMenu Features
→ See [MODMENU.md - Feature Breakdown](MODMENU.md#feature-breakdown)

#### Customize Character Creation
→ See [MODMENU.md - Current Features](MODMENU.md#current-features)

#### Troubleshoot Issues
→ See [CLIENT_CONNECTION_GUIDE.md - Troubleshooting](CLIENT_CONNECTION_GUIDE.md#troubleshooting) or [QUICK_REFERENCE.md - Troubleshooting](QUICK_REFERENCE.md#troubleshooting)

#### Understand Future Features
→ See [MODMENU_GRANDMASTER.md](MODMENU_GRANDMASTER.md)

#### Access Database
→ See [QUICK_REFERENCE.md - Database Quick Commands](QUICK_REFERENCE.md#database-quick-commands)

#### Use GM Commands
→ See [QUICK_REFERENCE.md - GM Commands](QUICK_REFERENCE.md#gm-commands-in-game)

---

## 📂 File Locations

### Scripts
```
g:\mapestory\scripts\
├── start_server.ps1       # Start game server
├── stop_server.ps1        # Stop server
├── check_status.ps1       # Health check
├── build_cosmic.ps1       # Rebuild server
└── build_and_run.ps1      # Build and start
```

### Web Registration (ModMenu)
```
g:\mapestory\web-registration\
├── index-enhanced.html         # Enhanced ModMenu UI
├── index.html                  # Basic registration UI
├── server.js                   # Backend API
├── equipment-data.js           # Item database
├── skills-data.js              # Skill database
├── registration-enhanced.js    # Enhanced frontend logic
├── start_web_registration.ps1  # Startup script
└── README.md                   # Technical documentation
```

### Server Files
```
g:\mapestory\backup-zips\Cosmic-master\
├── config.yaml          # Server configuration
├── target\Cosmic.jar    # Compiled server
└── src\                 # Source code
```

### Documentation
```
g:\mapestory\
├── SERVER_READY.md              # Quick start guide
├── QUICK_REFERENCE.md           # Command reference
├── MODMENU.md                   # ModMenu user guide
├── MODMENU_GRANDMASTER.md       # Future vision
├── PROJECT_PROGRESS.md          # Development status
├── CLIENT_CONNECTION_GUIDE.md   # Client setup
├── SETUP_COMPLETE.md            # Database details
├── INTEGRATION_STATUS.md        # Templates info
└── DOCUMENTATION_INDEX.md       # This file
```

---

## 🎓 Learning Paths

### Path 1: Player (Just Want to Play)
1. Read [SERVER_READY.md](SERVER_READY.md) - Sections: Quick Start, How to Connect
2. Skim [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - Note the GM commands
3. Optional: [CLIENT_CONNECTION_GUIDE.md](CLIENT_CONNECTION_GUIDE.md) if connection issues

**Time**: 10 minutes

### Path 2: Advanced Player (Want Custom Characters)
1. Complete Path 1
2. Read [MODMENU.md](MODMENU.md) - Full guide
3. Browse [MODMENU_GRANDMASTER.md](MODMENU_GRANDMASTER.md) - See what's coming
4. Reference [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - For database tweaks

**Time**: 30 minutes

### Path 3: Server Admin
1. Complete Path 2
2. Read [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md) - Understand the system
3. Study [SETUP_COMPLETE.md](SETUP_COMPLETE.md) - Database structure
4. Review all scripts in `g:\mapestory\scripts\`
5. Test all workflows in [QUICK_REFERENCE.md](QUICK_REFERENCE.md)

**Time**: 2 hours

### Path 4: Developer
1. Complete Path 3
2. Review all technical docs
3. Study source code in `Cosmic-master\src\`
4. Examine [web-registration/README.md](web-registration/README.md)
5. Plan contributions using [MODMENU_GRANDMASTER.md](MODMENU_GRANDMASTER.md)

**Time**: 4+ hours

---

## 📊 Documentation Status

| Document | Status | Last Updated | Completeness |
|----------|--------|--------------|--------------|
| SERVER_READY.md | ✅ Current | Nov 2025 | 100% |
| QUICK_REFERENCE.md | ✅ Current | Nov 2025 | 100% |
| MODMENU.md | ✅ Current | Nov 2025 | 100% |
| MODMENU_GRANDMASTER.md | 🚧 Living Doc | Nov 2025 | 90% (ongoing) |
| PROJECT_PROGRESS.md | ✅ Current | Nov 2025 | 100% |
| CLIENT_CONNECTION_GUIDE.md | ✅ Current | Nov 2025 | 100% |
| SETUP_COMPLETE.md | ✅ Current | Nov 2025 | 100% |
| INTEGRATION_STATUS.md | ✅ Current | Nov 2025 | 100% |

---

## 🔄 Update Schedule

### Regular Updates
- **PROJECT_PROGRESS.md**: Updated after each major milestone
- **MODMENU_GRANDMASTER.md**: Updated as features are added
- **QUICK_REFERENCE.md**: Updated when commands change

### Stable Docs
- **SERVER_READY.md**: Only updated for major server changes
- **CLIENT_CONNECTION_GUIDE.md**: Rarely changes
- **SETUP_COMPLETE.md**: Database schema stable

---

## 💡 Documentation Tips

### For Readers
- Use Ctrl+F to search within documents
- Check the Table of Contents in each doc
- Follow links to related sections
- Bookmark frequently used pages

### For Contributors
- Keep docs up-to-date with code changes
- Use consistent formatting
- Add examples where helpful
- Link related sections
- Update this index when adding new docs

---

## 🎯 Common Questions → Documentation

| Question | Document | Section |
|----------|----------|---------|
| How do I start the server? | QUICK_REFERENCE.md | Quick Start Commands |
| How do I create an account? | MODMENU.md | User Guide |
| My client won't connect | CLIENT_CONNECTION_GUIDE.md | Troubleshooting |
| How do I become GM? | QUICK_REFERENCE.md | Make Yourself GM |
| What features are available? | MODMENU.md | Current Features |
| What's coming in the future? | MODMENU_GRANDMASTER.md | Complete Feature Matrix |
| How do I access the database? | QUICK_REFERENCE.md | Database Quick Commands |
| Where are the config files? | QUICK_REFERENCE.md | Configuration Files |
| What GM commands exist? | QUICK_REFERENCE.md | GM Commands |
| How do I rebuild the server? | QUICK_REFERENCE.md | Server Management |

---

## 📱 External Resources

### MapleStory v83 Resources
- [Hidden Street](https://www.hidden-street.net/) - Item/monster database
- [Bbb.hidden-street.net](https://bbb.hidden-street.net/) - Comprehensive database
- [MapleWiki](https://maplestory.fandom.com/) - General MS information

### Development Resources
- [Cosmic GitHub](https://github.com/P0nk/Cosmic) - Original Cosmic source
- [Node.js Docs](https://nodejs.org/docs/) - For web registration
- [MySQL Docs](https://dev.mysql.com/doc/) - Database reference

---

## 🆘 Getting Help

### Priority Order
1. **Search this documentation** - Use index above
2. **Check QUICK_REFERENCE.md** - Most common tasks
3. **Review troubleshooting sections** - In relevant docs
4. **Check server console** - For error messages
5. **Inspect database** - Verify data correctness
6. **Ask for help** - With specific error details

### When Asking for Help, Include
- What you're trying to do
- What document you followed
- Error messages (exact text)
- Steps you've already tried
- Server console output
- Database state (if relevant)

---

## 🎊 Quick Win Checklist

New user? Complete these tasks to verify everything works:

### Basic Setup ✅
- [ ] Start MySQL container
- [ ] Start game server
- [ ] Server shows "online"
- [ ] Ports are listening

### Player Experience ✅
- [ ] Create account (web or in-game)
- [ ] Login to game
- [ ] Create character
- [ ] Enter game world
- [ ] Walk around and test movement

### ModMenu Experience ✅
- [ ] Start web registration server
- [ ] Access http://localhost:3000
- [ ] Create account with custom settings
- [ ] Test equipment selection
- [ ] Test skill allocation
- [ ] Login with created account

### Admin Tasks ✅
- [ ] Make yourself GM
- [ ] Test GM commands
- [ ] Access database
- [ ] Check server logs
- [ ] Use status check script

---

## 🚀 What's Next?

After reading the documentation:

### For Players
1. Create your first character
2. Explore the world
3. Try different classes
4. Share feedback

### For Admins
1. Configure server rates
2. Set up regular backups
3. Monitor server health
4. Plan events

### For Developers
1. Study the codebase
2. Review [MODMENU_GRANDMASTER.md](MODMENU_GRANDMASTER.md)
3. Identify features to implement
4. Contribute improvements

---

## 📝 Documentation Feedback

Help us improve! If you find:
- **Errors**: Report them with document name and section
- **Unclear sections**: Suggest improvements
- **Missing information**: Request additions
- **Outdated content**: Note what changed

---

**Documentation Index v1.0** | **Complete Reference Guide** | **Last Updated: November 2025**

---

*All documentation is maintained in Markdown format for easy reading and editing.*  
*Use any Markdown viewer or read directly in your IDE/text editor.*
