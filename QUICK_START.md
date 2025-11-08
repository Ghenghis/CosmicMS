# 🚀 CosmicMS v83 - Quick Start Guide

## ✅ COMPLETED

```
[✓] MySQL 5.7 installed (Docker)
[✓] Database 'cosmicms' created  
[✓] Base Cosmic schema imported (70+ tables)
[✓] Account Customizer migrations applied
[✓] Default template seeded (MAXCORE)
[✓] MySQL Workbench 6.3 ready to connect
```

---

## 🎯 CONNECT TO DATABASE (2 minutes)

### Option 1: MySQL Workbench 6.3
```
Host: localhost
Port: 3306
User: root
Password: cosmicRoot!57
```

### Option 2: Docker Command Line
```powershell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

---

## 🔧 NEXT: Integrate with Cosmic Server (30 minutes)

### 1️⃣ Update `config.yaml`
```yaml
DB_URL_FORMAT: "jdbc:mysql://%s:3306/cosmicms"
DB_HOST: "localhost"
DB_USER: "cosmic"
DB_PASS: "cosmicDev!57"
```

### 2️⃣ Copy Java Files
From `g:\mapestory\server\src\` to your Cosmic repo:
- ✅ 4 Java classes (AccountTemplateService, AccountCreationService, 2 Commands)

### 3️⃣ Edit 1 File
Add one line to `LoginPasswordHandler.java`:
```java
AccountCreationService.handlePostRegisterTemplate(c, account.getId(), loginName);
```

### 4️⃣ Copy Assets
- ✅ 1 NPC script (`9000010_AccountManager.js`)
- ✅ 2 HTML files (login template selector, handbook editor)

### 5️⃣ Compile & Run!

---

## 📖 Full Documentation

- See **`SETUP_COMPLETE.md`** for detailed step-by-step guide
- See **`docs/`** folder for architecture and integration details

---

## 🐳 Docker Quick Commands

```bash
# Start database
docker-compose up -d

# Stop database  
docker-compose down

# View logs
docker logs cosmicms-mysql57

# Check status
docker ps
```

---

## 📞 Server Will Connect At

```
jdbc:mysql://localhost:3306/cosmicms
Username: cosmic
Password: cosmicDev!57
```

**All migrations applied. Database ready for Cosmic v83 server! 🎉**
