// MapleStory Registration API Server
// Backend for web registration with skill editor

const express = require('express');
const mysql = require('mysql2/promise');
const bcrypt = require('bcryptjs');
const path = require('path');
const cors = require('cors');

const app = express();
const PORT = 3000;

// Middleware
app.use(express.json());
app.use(cors());
app.use(express.static(path.join(__dirname)));

// Database configuration
const dbConfig = {
    host: 'localhost',
    port: 3306,
    user: 'cosmic',
    password: 'cosmicDev!57',
    database: 'cosmicms'
};

// Database connection pool
let pool;

async function initializeDatabase() {
    try {
        pool = mysql.createPool({
            ...dbConfig,
            waitForConnections: true,
            connectionLimit: 10,
            queueLimit: 0
        });
        
        // Test connection
        const connection = await pool.getConnection();
        console.log('✓ Connected to MySQL database');
        connection.release();
        
        return true;
    } catch (error) {
        console.error('✗ Failed to connect to database:', error.message);
        return false;
    }
}

// API Routes

// Health check
app.get('/api/health', (req, res) => {
    res.json({ 
        status: 'ok', 
        message: 'Registration API is running',
        database: pool ? 'connected' : 'disconnected'
    });
});

// Register new account
app.post('/api/register', async (req, res) => {
    try {
        const { account, character, skills, equipment, mesos, nxCash } = req.body;
        
        // Validate input
        if (!account || !account.username || !account.password || !account.birthday) {
            return res.status(400).json({ error: 'Missing required account fields' });
        }
        
        if (!character || !character.name || character.jobClass === undefined || !character.level) {
            return res.status(400).json({ error: 'Missing required character fields' });
        }
        
        // Validate appearance fields (Phase 2)
        if (character.hair === undefined || character.face === undefined || character.skincolor === undefined) {
            return res.status(400).json({ error: 'Missing required appearance fields' });
        }
        
        // Validate appearance IDs
        const hairValid = (character.gender === 0 && character.hair >= 30000 && character.hair < 40000) ||
                         (character.gender === 1 && character.hair >= 31000 && character.hair < 40000);
        const faceValid = (character.gender === 0 && character.face >= 20000 && character.face < 30000) ||
                         (character.gender === 1 && character.face >= 21000 && character.face < 30000);
        const skinValid = character.skincolor >= 0 && character.skincolor <= 4;
        
        if (!hairValid || !faceValid || !skinValid) {
            return res.status(400).json({ error: 'Invalid appearance values' });
        }
        
        const connection = await pool.getConnection();
        
        try {
            await connection.beginTransaction();
            
            // Check if username already exists
            const [existingAccounts] = await connection.execute(
                'SELECT id FROM accounts WHERE name = ?',
                [account.username]
            );
            
            if (existingAccounts.length > 0) {
                await connection.rollback();
                connection.release();
                return res.status(409).json({ error: 'Username already exists' });
            }
            
            // Hash password with bcrypt (matching server's security)
            const passwordHash = await bcrypt.hash(account.password, 12);
            
            // Insert account
            const [accountResult] = await connection.execute(
                `INSERT INTO accounts (name, password, birthday, email, banned, gm, createdat) 
                 VALUES (?, ?, ?, ?, 0, 0, NOW())`,
                [
                    account.username,
                    passwordHash,
                    account.birthday,
                    account.email || null
                ]
            );
            
            const accountId = accountResult.insertId;
            
            // Calculate stats based on job and level
            const stats = calculateStats(character.jobClass, character.level, character.autoStats);
            
            // Validate and set mesos
            const startingMesos = validateMesos(mesos || 0);
            
            // Insert character with appearance (Phase 2)
            const [charResult] = await connection.execute(
                `INSERT INTO characters 
                (accountid, world, name, level, exp, job, str, dex, luk, \`int\`, hp, mp, maxhp, maxmp, meso, map, spawnpoint, gender, hair, face, skincolor)
                VALUES (?, 0, ?, ?, 0, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 100000000, 0, ?, ?, ?, ?)`,
                [
                    accountId,
                    character.name,
                    character.level,
                    character.jobClass,
                    stats.str,
                    stats.dex,
                    stats.luk,
                    stats.int,
                    stats.hp,
                    stats.mp,
                    stats.maxhp,
                    stats.maxmp,
                    startingMesos,
                    character.gender || 0,
                    character.hair,
                    character.face,
                    character.skincolor
                ]
            );
            
            const characterId = charResult.insertId;
            
            // Insert skills if any were allocated
            if (skills && Object.keys(skills).length > 0) {
                const skillInserts = [];
                
                for (const [skillId, skillLevel] of Object.entries(skills)) {
                    if (skillLevel > 0) {
                        skillInserts.push([characterId, parseInt(skillId), skillLevel, 0]);
                    }
                }
                
                if (skillInserts.length > 0) {
                    await connection.query(
                        'INSERT INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES ?',
                        [skillInserts]
                    );
                }
            }
            
            // Insert equipment if any were selected
            if (equipment && Object.keys(equipment).length > 0) {
                await insertEquipment(connection, characterId, equipment);
            }
            
            // Set NX Cash if provided
            if (nxCash && nxCash > 0) {
                await setNXCash(connection, accountId, nxCash);
            }
            
            await connection.commit();
            connection.release();
            
            console.log(`✓ Created account: ${account.username} with character: ${character.name}`);
            console.log(`  - Level: ${character.level}, Job: ${character.jobClass}`);
            console.log(`  - Appearance: Hair=${character.hair}, Face=${character.face}, Skin=${character.skincolor}, Gender=${character.gender || 0}`);
            console.log(`  - Mesos: ${startingMesos.toLocaleString()}`);
            console.log(`  - Equipment items: ${Object.keys(equipment || {}).length}`);
            console.log(`  - NX Cash: ${nxCash || 0}`);
            
            res.json({
                success: true,
                message: 'Account created successfully',
                accountId: accountId,
                characterId: characterId
            });
            
        } catch (error) {
            await connection.rollback();
            connection.release();
            throw error;
        }
        
    } catch (error) {
        console.error('Registration error:', error);
        res.status(500).json({ 
            error: 'Failed to create account', 
            details: error.message 
        });
    }
});

// Check username availability
app.get('/api/check-username/:username', async (req, res) => {
    try {
        const { username } = req.params;
        
        const [rows] = await pool.execute(
            'SELECT id FROM accounts WHERE name = ?',
            [username]
        );
        
        res.json({ 
            available: rows.length === 0,
            username: username
        });
        
    } catch (error) {
        console.error('Check username error:', error);
        res.status(500).json({ error: 'Failed to check username' });
    }
});

// ============================================================================
// HELPER FUNCTIONS
// ============================================================================

/**
 * Validate mesos amount
 * @param {number} mesos - Mesos amount
 * @returns {number} Validated mesos
 */
function validateMesos(mesos) {
    const amount = parseInt(mesos) || 0;
    if (amount < 0) return 0;
    if (amount > 999999999) return 999999999;
    return amount;
}

/**
 * Get inventory type from item ID
 * @param {number} itemId - Item ID
 * @returns {number} Inventory type
 */
function getInventoryType(itemId) {
    const prefix = Math.floor(itemId / 1000000);
    
    switch(prefix) {
        case 1: return 1;  // Equipment
        case 2: return 2;  // Use
        case 3: return 3;  // Setup
        case 4: return 4;  // ETC
        case 5: return 5;  // Cash
        default: return 4; // Default to ETC
    }
}

/**
 * Insert equipment items into character inventory
 * @param {Connection} connection - MySQL connection
 * @param {number} characterId - Character ID
 * @param {Object} equipment - Equipment object { itemId: quantity }
 */
async function insertEquipment(connection, characterId, equipment) {
    if (!characterId || !equipment || Object.keys(equipment).length === 0) {
        return;
    }
    
    const inventoryItems = [];
    const equipmentStats = [];
    let position = 1;
    
    for (const [itemId, quantity] of Object.entries(equipment)) {
        const itemIdNum = parseInt(itemId);
        const quantityNum = parseInt(quantity);
        
        // GUARD: Validate item and quantity
        if (isNaN(itemIdNum) || isNaN(quantityNum) || quantityNum < 1) {
            console.warn(`Invalid item: ${itemId}, quantity: ${quantity}`);
            continue;
        }
        
        // Determine inventory type from item ID
        const inventoryType = getInventoryType(itemIdNum);
        
        // Add to inventory items array
        inventoryItems.push([
            characterId,
            itemIdNum,
            inventoryType,
            position,
            quantityNum,
            '', // owner
            -1  // no expiration
        ]);
        
        position++;
    }
    
    // GUARD: Check if we have items to insert
    if (inventoryItems.length === 0) {
        return;
    }
    
    // Insert inventory items
    const [inventoryResult] = await connection.query(
        `INSERT INTO inventoryitems 
         (characterid, itemid, inventorytype, position, quantity, owner, expiration) 
         VALUES ?`,
        [inventoryItems]
    );
    
    // For equipment items (type 1), insert basic stats
    if (inventoryResult.insertId) {
        const startId = inventoryResult.insertId;
        const equipItems = inventoryItems.filter(item => item[2] === 1); // Only equipment
        
        if (equipItems.length > 0) {
            const equipStats = equipItems.map((item, index) => [
                startId + index,  // inventoryitemid
                0,  // upgradeslots
                0, 0, 0, 0, 0, 0, 0,  // level, str, dex, int, luk, hp, mp
                0, 0, 0, 0,  // watk, matk, wdef, mdef
                0, 0, 0, 0, 0  // acc, avoid, hands, speed, jump
            ]);
            
            await connection.query(
                `INSERT INTO inventoryequipment 
                 (inventoryitemid, upgradeslots, level, str, dex, \`int\`, luk, hp, mp, 
                  watk, matk, wdef, mdef, acc, avoid, hands, speed, jump) 
                 VALUES ?`,
                [equipStats]
            );
        }
    }
    
    console.log(`  - Inserted ${inventoryItems.length} items into inventory`);
}

/**
 * Set NX Cash for account
 * @param {Connection} connection - MySQL connection
 * @param {number} accountId - Account ID
 * @param {number} nxAmount - NX amount
 */
async function setNXCash(connection, accountId, nxAmount) {
    const amount = parseInt(nxAmount) || 0;
    
    // GUARD: Validate NX amount
    if (amount < 0 || amount > 999999999) {
        console.warn(`Invalid NX amount: ${nxAmount}`);
        return;
    }
    
    if (amount === 0) {
        return; // No need to update if 0
    }
    
    // Update account with NX (split between credit and prepaid)
    await connection.execute(
        `UPDATE accounts 
         SET nxCredit = ?, nxPrepaid = ?, maplePoints = 0 
         WHERE id = ?`,
        [
            Math.floor(amount / 2),  // Half to credit
            Math.ceil(amount / 2),   // Half to prepaid
            accountId
        ]
    );
    
    console.log(`  - Set NX Cash: ${amount.toLocaleString()}`);
}

function calculateStats(jobClass, level, autoStats) {
    // Base stats
    let str = 4, dex = 4, luk = 4, int = 4;
    let hp = 50, mp = 5;
    let maxhp = 50, maxmp = 5;
    
    // AP available (5 per level minus starting stats)
    const apAvailable = (level - 1) * 5;
    
    if (autoStats) {
        // Auto-distribute based on job class
        switch (jobClass) {
            case 100: // Warrior
                str += Math.floor(apAvailable * 0.7);
                dex += Math.floor(apAvailable * 0.3);
                hp += level * 20;
                maxhp = hp;
                break;
                
            case 200: // Magician
                int += Math.floor(apAvailable * 0.7);
                luk += Math.floor(apAvailable * 0.3);
                mp += level * 15;
                maxmp = mp;
                break;
                
            case 300: // Bowman
                dex += Math.floor(apAvailable * 0.7);
                str += Math.floor(apAvailable * 0.3);
                hp += level * 10;
                maxhp = hp;
                break;
                
            case 400: // Thief
                luk += Math.floor(apAvailable * 0.7);
                dex += Math.floor(apAvailable * 0.3);
                hp += level * 10;
                maxhp = hp;
                break;
                
            case 500: // Pirate
                str += Math.floor(apAvailable * 0.5);
                dex += Math.floor(apAvailable * 0.5);
                hp += level * 15;
                maxhp = hp;
                break;
                
            default: // Beginner
                // Distribute evenly
                const perStat = Math.floor(apAvailable / 4);
                str += perStat;
                dex += perStat;
                luk += perStat;
                int += perStat;
                hp += level * 5;
                mp += level * 5;
                maxhp = hp;
                maxmp = mp;
        }
    } else {
        // No auto-stats, just give base values for the level
        hp += level * 5;
        mp += level * 5;
        maxhp = hp;
        maxmp = mp;
    }
    
    return { str, dex, luk, int, hp, mp, maxhp, maxmp };
}

// Serve index.html for root
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

// Start server
async function startServer() {
    const dbConnected = await initializeDatabase();
    
    if (!dbConnected) {
        console.error('Cannot start server without database connection');
        console.error('Please ensure MySQL is running on localhost:3306');
        console.error('Database: cosmicms, User: cosmic, Password: cosmicDev!57');
        process.exit(1);
    }
    
    app.listen(PORT, () => {
        console.log('');
        console.log('='.repeat(60));
        console.log('MapleStory Web Registration Server');
        console.log('='.repeat(60));
        console.log('');
        console.log(`✓ Server running on: http://localhost:${PORT}`);
        console.log(`✓ Database connected: cosmicms`);
        console.log('');
        console.log('Open your browser and navigate to:');
        console.log(`  → http://localhost:${PORT}`);
        console.log('');
        console.log('Press Ctrl+C to stop the server');
        console.log('='.repeat(60));
        console.log('');
    });
}

startServer();
