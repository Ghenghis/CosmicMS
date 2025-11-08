// MapleStory v83 Equipment & Items Database

const EQUIPMENT_DATA = {
    // Weapons
    weapons: {
        // Swords (Warrior)
        1302000: { name: "Sword", level: 1, job: "Warrior", slot: "weapon" },
        1302020: { name: "Iron Sword", level: 15, job: "Warrior", slot: "weapon" },
        1302064: { name: "Dragon Claymore", level: 110, job: "Warrior", slot: "weapon" },
        
        // Wands (Magician)
        1372005: { name: "Wooden Wand", level: 8, job: "Magician", slot: "weapon" },
        1372034: { name: "Wizard Wand", level: 43, job: "Magician", slot: "weapon" },
        
        // Bows (Bowman)
        1452002: { name: "Composite Bow", level: 10, job: "Bowman", slot: "weapon" },
        1452045: { name: "Bow of Magical Destruction", level: 100, job: "Bowman", slot: "weapon" },
        
        // Daggers (Thief)
        1332007: { name: "Iron Dagger", level: 10, job: "Thief", slot: "weapon" },
        1332055: { name: "Dragon Khanjar", level: 100, job: "Thief", slot: "weapon" },
        
        // Knuckles (Pirate)
        1482004: { name: "Knuckle Mace", level: 20, job: "Pirate", slot: "weapon" },
        1482023: { name: "Dark Ritual", level: 100, job: "Pirate", slot: "weapon" }
    },
    
    // Armor - Hats
    hats: {
        1002140: { name: "Brown Bamboo Hat", level: 20, job: "All", slot: "hat" },
        1002357: { name: "Purple Adventurer Cap", level: 50, job: "All", slot: "hat" },
        1002419: { name: "Zakum Helmet", level: 50, job: "All", slot: "hat" },
        1002776: { name: "Pink Bandana", level: 1, job: "All", slot: "hat" }
    },
    
    // Armor - Tops
    tops: {
        1040002: { name: "White Undershirt", level: 1, job: "All", slot: "top" },
        1040103: { name: "Blue Jean Shirt", level: 25, job: "All", slot: "top" },
        1041146: { name: "Dark Identity", level: 80, job: "All", slot: "top" }
    },
    
    // Armor - Bottoms
    bottoms: {
        1060002: { name: "Blue Jean Shorts", level: 1, job: "All", slot: "bottom" },
        1060100: { name: "Brown Cotton Pants", level: 20, job: "All", slot: "bottom" },
        1061159: { name: "Dark Ritual Pants", level: 80, job: "All", slot: "bottom" }
    },
    
    // Shoes
    shoes: {
        1072001: { name: "Red Rubber Boots", level: 1, job: "All", slot: "shoes" },
        1072153: { name: "Purple Snowshoes", level: 50, job: "All", slot: "shoes" },
        1072290: { name: "Dark Enigma Boots", level: 80, job: "All", slot: "shoes" }
    },
    
    // Gloves
    gloves: {
        1082002: { name: "Blue Mittens", level: 1, job: "All", slot: "gloves" },
        1082149: { name: "Work Gloves", level: 60, job: "Warrior", slot: "gloves" },
        1082223: { name: "Dark Enigma Gloves", level: 80, job: "All", slot: "gloves" }
    },
    
    // Capes
    capes: {
        1102041: { name: "Pink Cape", level: 50, job: "All", slot: "cape" },
        1102084: { name: "Glittering Altaire Cape", level: 110, job: "All", slot: "cape" }
    },
    
    // Accessories - Earrings
    earrings: {
        1032013: { name: "Silver Earrings", level: 1, job: "All", slot: "earrings" },
        1032062: { name: "Half Earrings", level: 70, job: "All", slot: "earrings" }
    },
    
    // Accessories - Face
    face: {
        1012057: { name: "Broken Glasses", level: 1, job: "All", slot: "face" },
        1012109: { name: "Spectrum Goggles", level: 60, job: "All", slot: "face" }
    },
    
    // Accessories - Eye
    eye: {
        1022047: { name: "Red Starry Bandana", level: 1, job: "All", slot: "eye" },
        1022082: { name: "Altaire Goggles", level: 110, job: "All", slot: "eye" }
    },
    
    // Shields
    shields: {
        1092008: { name: "Wooden Shield", level: 10, job: "Warrior", slot: "shield" },
        1092030: { name: "Palette Shield", level: 60, job: "Warrior", slot: "shield" }
    }
};

// Use Items
const USE_ITEMS = {
    2000002: { name: "White Potion", quantity: 100 },
    2000003: { name: "Blue Potion", quantity: 100 },
    2000004: { name: "Orange Potion", quantity: 100 },
    2000005: { name: "Mana Elixir", quantity: 50 },
    2022003: { name: "Unagi", quantity: 50 },
    2001000: { name: "Red Potion", quantity: 200 },
    2001001: { name: "Orange Potion", quantity: 200 },
    2001002: { name: "White Potion", quantity: 200 },
    2000006: { name: "Mana Potion", quantity: 200 },
    2050004: { name: "All Cure Potion", quantity: 30 }
};

// ETC Items
const ETC_ITEMS = {
    4001126: { name: "Maple Leaf", quantity: 100 },
    4000000: { name: "Orange Mushroom Cap", quantity: 50 },
    4000001: { name: "Slime Bubble", quantity: 50 },
    4000002: { name: "Octopus Leg", quantity: 50 }
};

// Equipment Sets (Presets)
const EQUIPMENT_SETS = {
    starter: {
        name: "Starter Set",
        items: {
            1002776: 1, // Pink Bandana
            1040002: 1, // White Undershirt
            1060002: 1, // Blue Shorts
            1072001: 1, // Red Boots
            1082002: 1, // Blue Mittens
            2000002: 100, // White Potions
            2000003: 100  // Blue Potions
        }
    },
    godly: {
        name: "Godly Set (Best in Slot)",
        items: {
            1002419: 1, // Zakum Helmet
            1041146: 1, // Dark Identity Top
            1061159: 1, // Dark Ritual Pants
            1072290: 1, // Dark Enigma Boots
            1082223: 1, // Dark Enigma Gloves
            1102084: 1, // Glittering Altaire Cape
            1022082: 1, // Altaire Goggles
            1032062: 1, // Half Earrings
            2000005: 100, // Mana Elixirs
            2000004: 100  // Orange Potions
        }
    },
    zakum: {
        name: "Zakum Set",
        items: {
            1002419: 1, // Zakum Helmet
            1040103: 1, // Blue Jean Shirt
            1060100: 1, // Cotton Pants
            1072153: 1, // Purple Snowshoes
            1082002: 1, // Blue Mittens
            1102041: 1, // Pink Cape
            2000004: 200, // Orange Potions
            2000005: 100  // Mana Elixirs
        }
    }
};

// Get all equipment as flat list
function getAllEquipment() {
    const allItems = {};
    
    // Combine all equipment categories
    Object.assign(allItems, EQUIPMENT_DATA.weapons);
    Object.assign(allItems, EQUIPMENT_DATA.hats);
    Object.assign(allItems, EQUIPMENT_DATA.tops);
    Object.assign(allItems, EQUIPMENT_DATA.bottoms);
    Object.assign(allItems, EQUIPMENT_DATA.shoes);
    Object.assign(allItems, EQUIPMENT_DATA.gloves);
    Object.assign(allItems, EQUIPMENT_DATA.capes);
    Object.assign(allItems, EQUIPMENT_DATA.earrings);
    Object.assign(allItems, EQUIPMENT_DATA.face);
    Object.assign(allItems, EQUIPMENT_DATA.eye);
    Object.assign(allItems, EQUIPMENT_DATA.shields);
    
    return allItems;
}

// Get items by category
function getItemsByCategory(category) {
    switch(category) {
        case 'weapon':
            return EQUIPMENT_DATA.weapons;
        case 'armor':
            return {...EQUIPMENT_DATA.hats, ...EQUIPMENT_DATA.tops, ...EQUIPMENT_DATA.bottoms, ...EQUIPMENT_DATA.shoes, ...EQUIPMENT_DATA.gloves};
        case 'accessory':
            return {...EQUIPMENT_DATA.capes, ...EQUIPMENT_DATA.earrings, ...EQUIPMENT_DATA.face, ...EQUIPMENT_DATA.eye};
        case 'use':
            return USE_ITEMS;
        case 'etc':
            return ETC_ITEMS;
        case 'all':
        default:
            const all = getAllEquipment();
            Object.assign(all, USE_ITEMS);
            Object.assign(all, ETC_ITEMS);
            return all;
    }
}

// Search items by name or ID
function searchItemsData(query) {
    const allItems = getItemsByCategory('all');
    const results = {};
    
    const lowerQuery = query.toLowerCase();
    
    for (const [id, item] of Object.entries(allItems)) {
        if (item.name.toLowerCase().includes(lowerQuery) || id.includes(query)) {
            results[id] = item;
        }
    }
    
    return results;
}

// Get equipment for specific job
function getJobEquipment(jobId) {
    const jobName = getJobName(jobId);
    const allEquip = getAllEquipment();
    const result = {};
    
    for (const [id, item] of Object.entries(allEquip)) {
        if (item.job === 'All' || item.job === jobName) {
            result[id] = item;
        }
    }
    
    return result;
}

function getJobName(jobId) {
    const jobs = {
        0: 'Beginner',
        100: 'Warrior',
        200: 'Magician',
        300: 'Bowman',
        400: 'Thief',
        500: 'Pirate'
    };
    return jobs[jobId] || 'All';
}
