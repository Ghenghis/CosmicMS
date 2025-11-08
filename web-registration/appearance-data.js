/**
 * MapleStory v83 Character Appearance Data
 * Valid hair, face, and skin color options for character creation
 */

const appearanceData = {
  male: {
    hair: [
      { id: 30000, name: "Black Toben", color: "Black" },
      { id: 30010, name: "Brown Toben", color: "Brown" },
      { id: 30020, name: "Black Buzz Cut", color: "Black" },
      { id: 30030, name: "Brown Buzz Cut", color: "Brown" },
      { id: 30040, name: "Black Rebel", color: "Black" },
      { id: 30050, name: "Brown Rebel", color: "Brown" },
      { id: 30060, name: "Black Jett", color: "Black" },
      { id: 30070, name: "Brown Jett", color: "Brown" },
      { id: 30080, name: "Black Spiky", color: "Black" },
      { id: 30090, name: "Brown Spiky", color: "Brown" },
      { id: 30100, name: "Black Clean Cut", color: "Black" },
      { id: 30110, name: "Brown Clean Cut", color: "Brown" },
      { id: 30120, name: "Black Wild Boar", color: "Black" },
      { id: 30130, name: "Brown Wild Boar", color: "Brown" },
      { id: 30140, name: "Black Mohawk", color: "Black" },
      { id: 30150, name: "Brown Mohawk", color: "Brown" },
      { id: 30160, name: "Black Slicked Back", color: "Black" },
      { id: 30170, name: "Brown Slicked Back", color: "Brown" },
      { id: 30180, name: "Black Rock Star", color: "Black" },
      { id: 30190, name: "Brown Rock Star", color: "Brown" }
    ],
    face: [
      { id: 20000, name: "Motivated Look", description: "Determined expression" },
      { id: 20001, name: "Perplexed Stare", description: "Confused expression" },
      { id: 20002, name: "Fearless Face", description: "Brave expression" },
      { id: 20003, name: "Kind Visage", description: "Gentle expression" },
      { id: 20004, name: "Warm Eyes", description: "Friendly expression" },
      { id: 20005, name: "Relaxed Look", description: "Calm expression" },
      { id: 20006, name: "Arrogant Smirk", description: "Confident expression" },
      { id: 20007, name: "Cheerful Face", description: "Happy expression" },
      { id: 20008, name: "Cool Eyes", description: "Serious expression" },
      { id: 20009, name: "Gentle Face", description: "Soft expression" },
      { id: 20010, name: "Big Smile", description: "Bright expression" },
      { id: 20011, name: "Wise Look", description: "Knowing expression" },
      { id: 20012, name: "Dazed Face", description: "Sleepy expression" }
    ]
  },
  female: {
    hair: [
      { id: 31000, name: "Black Toben", color: "Black" },
      { id: 31010, name: "Brown Toben", color: "Brown" },
      { id: 31020, name: "Black Pixie", color: "Black" },
      { id: 31030, name: "Brown Pixie", color: "Brown" },
      { id: 31040, name: "Black Rebel", color: "Black" },
      { id: 31050, name: "Brown Rebel", color: "Brown" },
      { id: 31060, name: "Black Jett", color: "Black" },
      { id: 31070, name: "Brown Jett", color: "Brown" },
      { id: 31080, name: "Black Ponytail", color: "Black" },
      { id: 31090, name: "Brown Ponytail", color: "Brown" },
      { id: 31100, name: "Black Side Ponytail", color: "Black" },
      { id: 31110, name: "Brown Side Ponytail", color: "Brown" },
      { id: 31120, name: "Black Layered", color: "Black" },
      { id: 31130, name: "Brown Layered", color: "Brown" },
      { id: 31140, name: "Black Twin Tails", color: "Black" },
      { id: 31150, name: "Brown Twin Tails", color: "Brown" },
      { id: 31160, name: "Black Long Straight", color: "Black" },
      { id: 31170, name: "Brown Long Straight", color: "Brown" },
      { id: 31180, name: "Black Wavy", color: "Black" },
      { id: 31190, name: "Brown Wavy", color: "Brown" }
    ],
    face: [
      { id: 21000, name: "Motivated Look", description: "Determined expression" },
      { id: 21001, name: "Perplexed Stare", description: "Confused expression" },
      { id: 21002, name: "Fearless Face", description: "Brave expression" },
      { id: 21003, name: "Kind Visage", description: "Gentle expression" },
      { id: 21004, name: "Warm Eyes", description: "Friendly expression" },
      { id: 21005, name: "Relaxed Look", description: "Calm expression" },
      { id: 21006, name: "Arrogant Smirk", description: "Confident expression" },
      { id: 21007, name: "Cheerful Face", description: "Happy expression" },
      { id: 21008, name: "Cool Eyes", description: "Serious expression" },
      { id: 21009, name: "Gentle Face", description: "Soft expression" },
      { id: 21010, name: "Big Smile", description: "Bright expression" },
      { id: 21011, name: "Wise Look", description: "Knowing expression" },
      { id: 21012, name: "Dazed Face", description: "Sleepy expression" }
    ]
  },
  skinColors: [
    { id: 0, name: "Light", hex: "#F5D7B8", description: "Light skin tone" },
    { id: 1, name: "Tanned", hex: "#DEAD91", description: "Tanned skin tone" },
    { id: 2, name: "Dark", hex: "#C78C5F", description: "Dark skin tone" },
    { id: 3, name: "Pale", hex: "#FFE4D6", description: "Pale skin tone" },
    { id: 4, name: "Ashen", hex: "#E8E1CF", description: "Ashen skin tone" }
  ]
};

/**
 * Get appearance options based on gender
 * @param {number} gender - 0 for male, 1 for female
 * @returns {Object} Hair and face options for the gender
 */
function getAppearanceByGender(gender) {
  const genderKey = gender === 0 ? 'male' : 'female';
  return {
    hair: appearanceData[genderKey].hair,
    face: appearanceData[genderKey].face,
    skinColors: appearanceData.skinColors
  };
}

/**
 * Get default appearance for a gender
 * @param {number} gender - 0 for male, 1 for female
 * @returns {Object} Default hair, face, and skin color IDs
 */
function getDefaultAppearance(gender) {
  const genderKey = gender === 0 ? 'male' : 'female';
  return {
    hair: appearanceData[genderKey].hair[0].id,
    face: appearanceData[genderKey].face[0].id,
    skincolor: appearanceData.skinColors[0].id
  };
}

/**
 * Validate appearance IDs
 * @param {number} hair - Hair ID
 * @param {number} face - Face ID
 * @param {number} skincolor - Skin color ID
 * @param {number} gender - Gender (0=male, 1=female)
 * @returns {Object} Validation result with isValid and errors
 */
function validateAppearance(hair, face, skincolor, gender) {
  const errors = [];
  const genderKey = gender === 0 ? 'male' : 'female';
  
  // Validate hair
  const validHair = appearanceData[genderKey].hair.find(h => h.id === hair);
  if (!validHair) {
    errors.push(`Invalid hair ID: ${hair} for ${genderKey}`);
  }
  
  // Validate face
  const validFace = appearanceData[genderKey].face.find(f => f.id === face);
  if (!validFace) {
    errors.push(`Invalid face ID: ${face} for ${genderKey}`);
  }
  
  // Validate skin color
  const validSkin = appearanceData.skinColors.find(s => s.id === skincolor);
  if (!validSkin) {
    errors.push(`Invalid skin color ID: ${skincolor}`);
  }
  
  return {
    isValid: errors.length === 0,
    errors: errors
  };
}

// Export for use in both frontend and backend
if (typeof module !== 'undefined' && module.exports) {
  module.exports = {
    appearanceData,
    getAppearanceByGender,
    getDefaultAppearance,
    validateAppearance
  };
}
