// MapleStory v83 Skills Data
// Organized by job class with skill IDs matching server

const SKILLS_DATA = {
    // Beginner (Job 0)
    0: {
        name: "Beginner",
        skills: [
            { id: 1000, name: "Three Snails", maxLevel: 3, description: "Throw snail shells at enemies" },
            { id: 1001, name: "Recovery", maxLevel: 3, description: "Increase HP/MP recovery rate" },
            { id: 1002, name: "Nimble Feet", maxLevel: 3, description: "Increase movement speed and jump" }
        ]
    },

    // Warrior 1st Job (Job 100)
    100: {
        name: "Warrior (1st Job)",
        skills: [
            { id: 1000000, name: "Improving HP Recovery", maxLevel: 16, description: "Improves HP recovery rate" },
            { id: 1000001, name: "Improving MaxHP Increase", maxLevel: 10, description: "Permanently increases MaxHP" },
            { id: 1001003, name: "Iron Body", maxLevel: 20, description: "Increase weapon defense" },
            { id: 1001004, name: "Power Strike", maxLevel: 20, description: "Attacks a single enemy with powerful strike" },
            { id: 1001005, name: "Slash Blast", maxLevel: 20, description: "Attacks multiple enemies in range" }
        ]
    },

    // Magician 1st Job (Job 200)
    200: {
        name: "Magician (1st Job)",
        skills: [
            { id: 2000000, name: "Improving MP Recovery", maxLevel: 16, description: "Improves MP recovery rate" },
            { id: 2000001, name: "Improving MaxMP Increase", maxLevel: 10, description: "Permanently increases MaxMP" },
            { id: 2001002, name: "Magic Guard", maxLevel: 20, description: "Temporarily protects HP using MP" },
            { id: 2001003, name: "Magic Armor", maxLevel: 20, description: "Increase magic defense" },
            { id: 2001004, name: "Energy Bolt", maxLevel: 20, description: "Fire an energy bolt at enemy" },
            { id: 2001005, name: "Magic Claw", maxLevel: 20, description: "Attack with magic claw" }
        ]
    },

    // Bowman 1st Job (Job 300)
    300: {
        name: "Bowman (1st Job)",
        skills: [
            { id: 3000000, name: "Critical Shot", maxLevel: 20, description: "Increase critical hit rate" },
            { id: 3000001, name: "The Eye of Amazon", maxLevel: 8, description: "Increase accuracy" },
            { id: 3001003, name: "Focus", maxLevel: 20, description: "Increase accuracy and avoid" },
            { id: 3001004, name: "Arrow Blow", maxLevel: 20, description: "Fire a powerful arrow" },
            { id: 3001005, name: "Double Shot", maxLevel: 20, description: "Fire 2 arrows at once" }
        ]
    },

    // Thief 1st Job (Job 400)
    400: {
        name: "Thief (1st Job)",
        skills: [
            { id: 4000000, name: "Nimble Body", maxLevel: 20, description: "Improve avoid and speed" },
            { id: 4000001, name: "Keen Eyes", maxLevel: 20, description: "Improve accuracy" },
            { id: 4001002, name: "Disorder", maxLevel: 20, description: "Attack with disorder" },
            { id: 4001003, name: "Dark Sight", maxLevel: 20, description: "Become invisible temporarily" },
            { id: 4001334, name: "Double Stab", maxLevel: 20, description: "Stab twice quickly" },
            { id: 4001344, name: "Lucky Seven", maxLevel: 20, description: "Throw 7 throwing stars" }
        ]
    },

    // Pirate 1st Job (Job 500)
    500: {
        name: "Pirate (1st Job)",
        skills: [
            { id: 5000000, name: "Bullet Time", maxLevel: 20, description: "Increase avoid temporarily" },
            { id: 5001001, name: "Flash Fist", maxLevel: 20, description: "Fast punching attack" },
            { id: 5001002, name: "Sommersault Kick", maxLevel: 20, description: "Powerful kick attack" },
            { id: 5001003, name: "Double Shot", maxLevel: 20, description: "Fire 2 bullets" },
            { id: 5001005, name: "Dash", maxLevel: 10, description: "Dash forward quickly" }
        ]
    }
};

// Job information and descriptions
const JOB_INFO = {
    0: {
        name: "Beginner",
        description: "Start your journey as a beginner. At level 10, you can advance to your chosen job class."
    },
    100: {
        name: "Warrior",
        description: "Warriors are powerful melee fighters with high HP and defense. They excel in close combat and can withstand heavy damage."
    },
    200: {
        name: "Magician",
        description: "Magicians harness the power of magic to deal devastating damage from afar. They have high MP and powerful magical attacks."
    },
    300: {
        name: "Bowman",
        description: "Bowmen are skilled archers who attack from range with precision. They have high accuracy and critical hit rate."
    },
    400: {
        name: "Thief",
        description: "Thieves are agile and quick, specializing in fast attacks and evasion. They can become invisible and strike from the shadows."
    },
    500: {
        name: "Pirate",
        description: "Pirates are versatile fighters who can use both melee and ranged attacks. They combine strength with guns and fists."
    }
};

// Calculate SP based on level
function calculateAvailableSP(level, jobId) {
    if (jobId === 0) {
        // Beginner gets 1 SP per 3 levels
        return Math.floor(level / 3);
    } else {
        // Other jobs: SP from level 10+ (when they job advance)
        if (level < 10) return 0;
        
        // Level 10-30: 3 SP per level (for 1st job skills)
        // Level 30-70: 3 SP per level (for 2nd job skills) 
        // Level 70-120: 3 SP per level (for 3rd job skills)
        // Level 120+: 3 SP per level (for 4th job skills)
        
        // For simplicity in this UI, we'll give 3 SP per level after job advance
        return (level - 10) * 3;
    }
}

// Skill build presets
const SKILL_PRESETS = {
    balanced: {
        100: [  // Warrior balanced
            { id: 1001004, level: 20 },  // Power Strike
            { id: 1001005, level: 20 },  // Slash Blast
            { id: 1001003, level: 10 },  // Iron Body
            { id: 1000001, level: 5 }    // HP Increase
        ],
        200: [  // Magician balanced
            { id: 2001004, level: 20 },  // Energy Bolt
            { id: 2001002, level: 15 },  // Magic Guard
            { id: 2001003, level: 10 },  // Magic Armor
            { id: 2000001, level: 5 }    // MP Increase
        ],
        300: [  // Bowman balanced
            { id: 3001005, level: 20 },  // Double Shot
            { id: 3001004, level: 15 },  // Arrow Blow
            { id: 3001003, level: 15 },  // Focus
            { id: 3000000, level: 10 }   // Critical Shot
        ],
        400: [  // Thief balanced
            { id: 4001334, level: 20 },  // Double Stab
            { id: 4001003, level: 15 },  // Dark Sight
            { id: 4000000, level: 15 },  // Nimble Body
            { id: 4000001, level: 10 }   // Keen Eyes
        ],
        500: [  // Pirate balanced
            { id: 5001001, level: 20 },  // Flash Fist
            { id: 5001002, level: 15 },  // Sommersault Kick
            { id: 5001005, level: 10 },  // Dash
            { id: 5000000, level: 10 }   // Bullet Time
        ]
    },
    offensive: {
        100: [  // Warrior offensive
            { id: 1001004, level: 20 },  // Power Strike MAX
            { id: 1001005, level: 20 },  // Slash Blast MAX
            { id: 1001003, level: 5 }    // Iron Body minimal
        ],
        200: [  // Magician offensive
            { id: 2001004, level: 20 },  // Energy Bolt MAX
            { id: 2001005, level: 20 },  // Magic Claw MAX
            { id: 2001002, level: 10 }   // Magic Guard minimal
        ],
        300: [  // Bowman offensive
            { id: 3001005, level: 20 },  // Double Shot MAX
            { id: 3001004, level: 20 },  // Arrow Blow MAX
            { id: 3000000, level: 20 }   // Critical Shot MAX
        ],
        400: [  // Thief offensive
            { id: 4001334, level: 20 },  // Double Stab MAX
            { id: 4001002, level: 20 },  // Disorder MAX
            { id: 4000001, level: 20 }   // Keen Eyes MAX
        ],
        500: [  // Pirate offensive
            { id: 5001001, level: 20 },  // Flash Fist MAX
            { id: 5001002, level: 20 },  // Sommersault Kick MAX
            { id: 5001003, level: 20 }   // Double Shot MAX
        ]
    },
    defensive: {
        100: [  // Warrior defensive
            { id: 1001003, level: 20 },  // Iron Body MAX
            { id: 1000001, level: 10 },  // HP Increase MAX
            { id: 1000000, level: 16 },  // HP Recovery MAX
            { id: 1001004, level: 10 }   // Power Strike
        ],
        200: [  // Magician defensive
            { id: 2001002, level: 20 },  // Magic Guard MAX
            { id: 2001003, level: 20 },  // Magic Armor MAX
            { id: 2000001, level: 10 },  // MP Increase MAX
            { id: 2000000, level: 10 }   // MP Recovery
        ],
        300: [  // Bowman defensive
            { id: 3001003, level: 20 },  // Focus MAX
            { id: 3000001, level: 8 },   // Eye of Amazon MAX
            { id: 3000000, level: 15 },  // Critical Shot
            { id: 3001005, level: 15 }   // Double Shot
        ],
        400: [  // Thief defensive
            { id: 4000000, level: 20 },  // Nimble Body MAX
            { id: 4001003, level: 20 },  // Dark Sight MAX
            { id: 4000001, level: 15 },  // Keen Eyes
            { id: 4001334, level: 10 }   // Double Stab
        ],
        500: [  // Pirate defensive
            { id: 5000000, level: 20 },  // Bullet Time MAX
            { id: 5001005, level: 10 },  // Dash MAX
            { id: 5001001, level: 15 },  // Flash Fist
            { id: 5001002, level: 10 }   // Sommersault Kick
        ]
    }
};
