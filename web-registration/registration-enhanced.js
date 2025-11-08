// MapleStory Registration System - Enhanced Frontend Logic
// Phase 1 - Task 1: Complete Implementation

// ============================================================================
// GLOBAL STATE
// ============================================================================

let currentStep = 1;
let skillAllocations = {};
let selectedEquipment = {};  // { itemId: quantity }
let equippedItems = {};      // { slot: itemId }
let availableSP = 0;
let usedSP = 0;

// Appearance System (Phase 2)
let selectedAppearance = {
    hair: null,
    face: null,
    skincolor: 0,
    gender: 0  // 0=male, 1=female
};

// ============================================================================
// INITIALIZATION
// ============================================================================

document.addEventListener('DOMContentLoaded', function() {
    console.log('✓ ModMenu Enhanced Registration Loaded');
    updateStepDisplay();
    setupFormValidation();
    initializeEventListeners();
});

/**
 * Initialize all event listeners
 */
function initializeEventListeners() {
    // Level mode change
    const levelMode = document.getElementById('levelMode');
    if (levelMode) {
        levelMode.addEventListener('change', updateLevelOptions);
    }
    
    // Custom level input
    const customLevel = document.getElementById('customLevel');
    if (customLevel) {
        customLevel.addEventListener('change', updateSkillPoints);
    }
    
    // SP mode change
    const spMode = document.getElementById('skillPointMode');
    if (spMode) {
        spMode.addEventListener('change', updateSkillPoints);
    }
    
    // Custom SP input
    const customSP = document.getElementById('customSP');
    if (customSP) {
        customSP.addEventListener('change', updateSkillPoints);
    }
    
    // Mesos input
    const mesosInput = document.getElementById('customMesos');
    if (mesosInput) {
        mesosInput.addEventListener('input', updateMesosDisplay);
    }
}

// ============================================================================
// PHASE 2 - TASK 1: CHARACTER APPEARANCE SYSTEM
// ============================================================================

/**
 * Load appearance options based on gender
 * Called when navigating to appearance step
 */
function loadAppearanceOptions() {
    // Get gender from character setup (Step 2)
    const jobClass = parseInt(document.getElementById('jobClass').value);
    
    // Determine gender based on job (for now, default to male)
    // TODO: Add gender selection in character setup if needed
    const gender = 0; // 0 = male, 1 = female
    selectedAppearance.gender = gender;
    
    // Get appearance data for this gender
    const appearanceOptions = getAppearanceByGender(gender);
    
    // Update gender display
    const genderDisplay = document.getElementById('genderDisplay');
    if (genderDisplay) {
        genderDisplay.textContent = gender === 0 ? 'Male' : 'Female';
    }
    
    // Render hair options
    renderHairOptions(appearanceOptions.hair);
    
    // Render face options
    renderFaceOptions(appearanceOptions.face);
    
    // Render skin color options
    renderSkinColorOptions(appearanceOptions.skinColors);
    
    // Set defaults if nothing selected
    if (!selectedAppearance.hair) {
        selectedAppearance.hair = appearanceOptions.hair[0].id;
        selectedAppearance.face = appearanceOptions.face[0].id;
    }
    
    updateAppearanceSummary();
}

/**
 * Render hair style options
 * @param {Array} hairOptions - Array of hair objects
 */
function renderHairOptions(hairOptions) {
    const hairGrid = document.getElementById('hairGrid');
    if (!hairGrid) return;
    
    hairGrid.innerHTML = hairOptions.map(hair => `
        <div class="appearance-option ${selectedAppearance.hair === hair.id ? 'selected' : ''}" 
             onclick="selectHair(${hair.id})">
            <div class="option-id">ID: ${hair.id}</div>
            <div class="option-name">${hair.name}</div>
            <div class="option-detail">${hair.color}</div>
        </div>
    `).join('');
}

/**
 * Render face style options
 * @param {Array} faceOptions - Array of face objects
 */
function renderFaceOptions(faceOptions) {
    const faceGrid = document.getElementById('faceGrid');
    if (!faceGrid) return;
    
    faceGrid.innerHTML = faceOptions.map(face => `
        <div class="appearance-option ${selectedAppearance.face === face.id ? 'selected' : ''}"
             onclick="selectFace(${face.id})">
            <div class="option-id">ID: ${face.id}</div>
            <div class="option-name">${face.name}</div>
            <div class="option-detail">${face.description}</div>
        </div>
    `).join('');
}

/**
 * Render skin color options
 * @param {Array} skinColors - Array of skin color objects
 */
function renderSkinColorOptions(skinColors) {
    const skinSelector = document.getElementById('skinSelector');
    if (!skinSelector) return;
    
    skinSelector.innerHTML = skinColors.map(skin => `
        <div class="skin-option ${selectedAppearance.skincolor === skin.id ? 'selected' : ''}"
             onclick="selectSkinColor(${skin.id})"
             style="background-color: ${skin.hex}">
            <div class="skin-name">${skin.name}</div>
        </div>
    `).join('');
}

/**
 * Select hair style
 * @param {number} hairId - Hair style ID
 */
function selectHair(hairId) {
    selectedAppearance.hair = hairId;
    
    // Update UI - remove all selected classes
    document.querySelectorAll('#hairGrid .appearance-option').forEach(el => {
        el.classList.remove('selected');
    });
    
    // Add selected class to clicked element
    event.currentTarget.classList.add('selected');
    
    updateAppearanceSummary();
}

/**
 * Select face style
 * @param {number} faceId - Face style ID
 */
function selectFace(faceId) {
    selectedAppearance.face = faceId;
    
    // Update UI
    document.querySelectorAll('#faceGrid .appearance-option').forEach(el => {
        el.classList.remove('selected');
    });
    
    event.currentTarget.classList.add('selected');
    
    updateAppearanceSummary();
}

/**
 * Select skin color
 * @param {number} colorId - Skin color ID (0-4)
 */
function selectSkinColor(colorId) {
    selectedAppearance.skincolor = colorId;
    
    // Update UI
    document.querySelectorAll('#skinSelector .skin-option').forEach(el => {
        el.classList.remove('selected');
    });
    
    event.currentTarget.classList.add('selected');
    
    updateAppearanceSummary();
}

/**
 * Update appearance summary display
 */
function updateAppearanceSummary() {
    const appearanceOptions = getAppearanceByGender(selectedAppearance.gender);
    
    // Find selected options
    const selectedHair = appearanceOptions.hair.find(h => h.id === selectedAppearance.hair);
    const selectedFace = appearanceOptions.face.find(f => f.id === selectedAppearance.face);
    const selectedSkin = appearanceOptions.skinColors.find(s => s.id === selectedAppearance.skincolor);
    
    // Update summary
    document.getElementById('selectedHairName').textContent = 
        selectedHair ? `${selectedHair.name} (ID: ${selectedHair.id})` : 'Not selected';
    
    document.getElementById('selectedFaceName').textContent = 
        selectedFace ? `${selectedFace.name} (ID: ${selectedFace.id})` : 'Not selected';
    
    document.getElementById('selectedSkinName').textContent = 
        selectedSkin ? selectedSkin.name : 'Not selected';
}

/**
 * Validate appearance selections
 * @returns {Object} Validation result {isValid: boolean, message: string}
 */
function validateAppearance() {
    if (!selectedAppearance.hair) {
        return { isValid: false, message: 'Please select a hair style' };
    }
    
    if (!selectedAppearance.face) {
        return { isValid: false, message: 'Please select a face style' };
    }
    
    // Validate IDs are correct for gender
    const validation = validateAppearance(
        selectedAppearance.hair,
        selectedAppearance.face,
        selectedAppearance.skincolor,
        selectedAppearance.gender
    );
    
    if (!validation.isValid) {
        return { isValid: false, message: validation.errors.join(', ') };
    }
    
    return { isValid: true, message: 'Appearance validated' };
}

// ============================================================================
// TASK 1.1: EQUIPMENT MANAGEMENT FUNCTIONS
// ============================================================================

/**
 * Add an item to the selected equipment list
 * @param {number} itemId - Item ID from equipment-data.js
 * @param {number} quantity - Item quantity (default 1 for equipment, up to 9999 for consumables)
 * @returns {boolean} Success status
 */
function addEquipment(itemId, quantity = 1) {
    // GUARD: Validate itemId exists
    const allItems = getItemsByCategory('all');
    if (!allItems[itemId]) {
        showMessage(`Item ${itemId} not found in database`, 'error');
        return false;
    }
    
    // GUARD: Validate quantity
    if (quantity < 1 || quantity > 9999) {
        showMessage('Quantity must be between 1 and 9999', 'error');
        return false;
    }
    
    // Add to selection
    selectedEquipment[itemId] = quantity;
    
    // Update UI
    updateEquipmentDisplay();
    updateEquippedList();
    
    showMessage(`Added ${allItems[itemId].name}`, 'success');
    return true;
}

/**
 * Remove an item from selected equipment
 * @param {number} itemId - Item to remove
 * @returns {boolean} Success status
 */
function removeEquipment(itemId) {
    // GUARD: Check if item exists in selection
    if (!selectedEquipment[itemId]) {
        showMessage('Item not in selection', 'error');
        return false;
    }
    
    const allItems = getItemsByCategory('all');
    const itemName = allItems[itemId] ? allItems[itemId].name : `Item ${itemId}`;
    
    // Remove from both selected and equipped
    delete selectedEquipment[itemId];
    
    // Remove from equipped if present
    for (const [slot, id] of Object.entries(equippedItems)) {
        if (parseInt(id) === parseInt(itemId)) {
            delete equippedItems[slot];
        }
    }
    
    // Update UI
    updateEquipmentDisplay();
    updateEquippedList();
    
    showMessage(`Removed ${itemName}`, 'success');
    return true;
}

/**
 * Apply a pre-configured equipment set
 * @param {string} setName - Name of preset ('starter', 'godly', 'zakum')
 */
function applyEquipmentSet(setName) {
    // GUARD: Validate preset exists
    if (!EQUIPMENT_SETS[setName]) {
        showMessage(`Equipment set '${setName}' not found`, 'error');
        return;
    }
    
    // Clear current selection
    selectedEquipment = {};
    equippedItems = {};
    
    // Apply preset
    const preset = EQUIPMENT_SETS[setName];
    for (const [itemId, quantity] of Object.entries(preset.items)) {
        selectedEquipment[parseInt(itemId)] = quantity;
    }
    
    // Update UI
    updateEquipmentDisplay();
    updateEquippedList();
    
    showMessage(`Applied ${preset.name}`, 'success');
}

/**
 * Clear all selected equipment
 */
function clearEquipment() {
    if (Object.keys(selectedEquipment).length === 0) {
        showMessage('No equipment to clear', 'info');
        return;
    }
    
    // Confirm with user
    if (!confirm('Clear all selected equipment?')) {
        return;
    }
    
    selectedEquipment = {};
    equippedItems = {};
    
    updateEquipmentDisplay();
    updateEquippedList();
    
    showMessage('Equipment cleared', 'success');
}

/**
 * Update equipment display in UI
 */
function updateEquipmentDisplay() {
    const availableDiv = document.getElementById('availableItems');
    if (!availableDiv) return;
    
    const allItems = getItemsByCategory('all');
    let html = '';
    
    for (const [itemId, item] of Object.entries(allItems)) {
        const isSelected = selectedEquipment[itemId] !== undefined;
        const quantity = selectedEquipment[itemId] || 0;
        
        html += `
            <div class="item-card ${isSelected ? 'selected' : ''}" data-item-id="${itemId}">
                <div class="item-info">
                    <div class="item-name">${item.name}</div>
                    <div class="item-details">
                        <span class="item-level">Lv.${item.level || 0}</span>
                        <span class="item-job">${item.job || 'All'}</span>
                    </div>
                </div>
                <div class="item-actions">
                    ${isSelected ? `<span class="item-quantity">x${quantity}</span>` : ''}
                    <button type="button" class="btn-add-item" onclick="addEquipment(${itemId}, ${quantity + 1})" title="Add item">+</button>
                    ${isSelected ? `<button type="button" class="btn-remove-item" onclick="removeEquipment(${itemId})" title="Remove item">-</button>` : ''}
                </div>
            </div>
        `;
    }
    
    availableDiv.innerHTML = html || '<p class="info-text">No items available</p>';
}

/**
 * Update equipped items list
 */
function updateEquippedList() {
    const equippedDiv = document.getElementById('equippedList');
    if (!equippedDiv) return;
    
    if (Object.keys(selectedEquipment).length === 0) {
        equippedDiv.innerHTML = '<p class="info-text">No items equipped</p>';
        return;
    }
    
    const allItems = getItemsByCategory('all');
    let html = '';
    
    for (const [itemId, quantity] of Object.entries(selectedEquipment)) {
        const item = allItems[itemId];
        if (item) {
            html += `
                <div class="item-card">
                    <div class="item-info">
                        <div class="item-name">${item.name}</div>
                        <div class="item-details">
                            <span class="item-quantity">x${quantity}</span>
                        </div>
                    </div>
                    <div class="item-actions">
                        <button type="button" class="btn-remove-item" onclick="removeEquipment(${itemId})">×</button>
                    </div>
                </div>
            `;
        }
    }
    
    equippedDiv.innerHTML = html;
}

// ============================================================================
// TASK 1.2: SEARCH AND FILTER FUNCTIONS
// ============================================================================

/**
 * Search items by name or ID
 */
function searchItems() {
    const searchInput = document.getElementById('itemSearch');
    if (!searchInput) return;
    
    const query = searchInput.value.trim();
    
    // GUARD: Minimum search length
    if (query.length > 0 && query.length < 2) {
        return; // Don't search until 2+ characters
    }
    
    let items;
    if (query.length === 0) {
        // Show all items
        items = getItemsByCategory('all');
    } else {
        // Search
        items = searchItemsData(query);
    }
    
    displayAvailableItems(items);
}

/**
 * Filter items by category
 * @param {string} category - Category name
 */
function filterCategory(category) {
    // Update active button
    document.querySelectorAll('.category-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    event.target.classList.add('active');
    
    // Get and display items
    const items = getItemsByCategory(category);
    displayAvailableItems(items);
}

/**
 * Display available items in the UI
 * @param {Object} items - Items to display
 */
function displayAvailableItems(items) {
    const availableDiv = document.getElementById('availableItems');
    if (!availableDiv) return;
    
    let html = '';
    
    for (const [itemId, item] of Object.entries(items)) {
        const isSelected = selectedEquipment[itemId] !== undefined;
        const quantity = selectedEquipment[itemId] || 0;
        
        html += `
            <div class="item-card ${isSelected ? 'selected' : ''}" data-item-id="${itemId}">
                <div class="item-info">
                    <div class="item-name">${item.name}</div>
                    <div class="item-details">
                        <span class="item-level">Lv.${item.level || 0}</span>
                        <span class="item-job">${item.job || 'All'}</span>
                    </div>
                </div>
                <div class="item-actions">
                    ${isSelected ? `<span class="item-quantity">x${quantity}</span>` : ''}
                    <button type="button" class="btn-add-item" onclick="addEquipment(${itemId}, ${quantity + 1})">+</button>
                    ${isSelected ? `<button type="button" class="btn-remove-item" onclick="removeEquipment(${itemId})">-</button>` : ''}
                </div>
            </div>
        `;
    }
    
    availableDiv.innerHTML = html || '<p class="info-text">No items found</p>';
}

// ============================================================================
// TASK 1.3: MESOS DISPLAY FUNCTIONS
// ============================================================================

/**
 * Set mesos amount
 * @param {number} amount - Mesos amount (0-999999999)
 */
function setMesos(amount) {
    // GUARD: Validate range
    if (amount < 0 || amount > 999999999) {
        showMessage('Mesos must be between 0 and 999,999,999', 'error');
        return;
    }
    
    // Update input
    const mesosInput = document.getElementById('customMesos');
    if (mesosInput) {
        mesosInput.value = amount;
    }
    
    // Update display
    updateMesosDisplay();
}

/**
 * Update mesos display with animation
 */
function updateMesosDisplay() {
    const mesosInput = document.getElementById('customMesos');
    const displayElement = document.getElementById('displayMesos');
    
    if (!mesosInput || !displayElement) return;
    
    const amount = parseInt(mesosInput.value) || 0;
    
    // GUARD: Validate range
    if (amount < 0 || amount > 999999999) {
        mesosInput.value = Math.max(0, Math.min(999999999, amount));
        return;
    }
    
    // Animate counter
    const currentValue = parseInt(displayElement.textContent.replace(/,/g, '')) || 0;
    animateCounter(displayElement, currentValue, amount, 500);
}

/**
 * Animate number counting
 * @param {HTMLElement} element - Element to animate
 * @param {number} start - Starting value
 * @param {number} end - Ending value
 * @param {number} duration - Animation duration in ms
 */
function animateCounter(element, start, end, duration) {
    const range = end - start;
    const increment = range / (duration / 16); // 60fps
    let current = start;
    
    // Add updating class for pulse animation
    element.classList.add('updating');
    
    const timer = setInterval(() => {
        current += increment;
        if ((increment > 0 && current >= end) || (increment < 0 && current <= end)) {
            current = end;
            clearInterval(timer);
            element.classList.remove('updating');
        }
        element.textContent = Math.floor(current).toLocaleString();
    }, 16);
}

// ============================================================================
// TASK 1.4: LEVEL MODE HANDLING
// ============================================================================

/**
 * Update level selection options based on mode
 */
function updateLevelOptions() {
    const levelMode = document.getElementById('levelMode');
    const presetGroup = document.getElementById('presetLevelGroup');
    const customGroup = document.getElementById('customLevelGroup');
    const startLevel = document.getElementById('startLevel');
    const customLevel = document.getElementById('customLevel');
    
    if (!levelMode) return;
    
    const mode = levelMode.value;
    
    if (mode === 'preset') {
        if (presetGroup) presetGroup.style.display = 'block';
        if (customGroup) customGroup.style.display = 'none';
    } else if (mode === 'custom') {
        if (presetGroup) presetGroup.style.display = 'none';
        if (customGroup) customGroup.style.display = 'block';
    } else if (mode === 'max') {
        if (presetGroup) presetGroup.style.display = 'none';
        if (customGroup) customGroup.style.display = 'none';
        // Auto-set to 200
        if (startLevel) startLevel.value = '200';
        if (customLevel) customLevel.value = '200';
    }
    
    updateSkillPoints();
}

/**
 * Get current level based on mode
 * @returns {number} Current level
 */
function getCurrentLevel() {
    const levelMode = document.getElementById('levelMode');
    const startLevel = document.getElementById('startLevel');
    const customLevel = document.getElementById('customLevel');
    
    if (!levelMode) return 1;
    
    const mode = levelMode.value;
    
    if (mode === 'preset') {
        return parseInt(startLevel?.value) || 1;
    } else if (mode === 'custom') {
        return parseInt(customLevel?.value) || 1;
    } else if (mode === 'max') {
        return 200;
    }
    
    return 1;
}

/**
 * Update skill points mode display
 */
function updateSkillPointsMode() {
    const spMode = document.getElementById('skillPointMode');
    const customSPGroup = document.getElementById('customSPGroup');
    
    if (!spMode) return;
    
    if (spMode.value === 'custom') {
        if (customSPGroup) customSPGroup.style.display = 'block';
    } else {
        if (customSPGroup) customSPGroup.style.display = 'none';
    }
}

// ============================================================================
// NAVIGATION FUNCTIONS (from original)
// ============================================================================

function nextStep() {
    if (validateCurrentStep()) {
        if (currentStep < 7) {
            currentStep++;
            updateStepDisplay();
            
            // Initialize appearance options when moving to step 3
            if (currentStep === 3) {
                loadAppearanceOptions();
            }
            
            // Initialize skill editor when moving to step 4
            if (currentStep === 4) {
                initializeSkillEditor();
            }
            
            // Initialize equipment display when moving to step 5
            if (currentStep === 5) {
                updateEquipmentDisplay();
                updateEquippedList();
            }
            
            // Initialize mesos display when moving to step 6
            if (currentStep === 6) {
                updateMesosDisplay();
            }
            
            // Update summary when moving to step 7
            if (currentStep === 7) {
                updateSummary();
            }
        }
    }
}

function prevStep() {
    if (currentStep > 1) {
        currentStep--;
        updateStepDisplay();
    }
}

function updateStepDisplay() {
    // Update progress bar
    document.querySelectorAll('.step').forEach(step => {
        const stepNum = parseInt(step.getAttribute('data-step'));
        if (stepNum === currentStep) {
            step.classList.add('active');
        } else {
            step.classList.remove('active');
        }
    });
    
    // Update form steps
    document.querySelectorAll('.form-step').forEach(step => {
        const stepNum = parseInt(step.getAttribute('data-step'));
        if (stepNum === currentStep) {
            step.classList.add('active');
        } else {
            step.classList.remove('active');
        }
    });
    
    // Scroll to top
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// ============================================================================
// TASK 1.5: ENHANCED VALIDATION
// ============================================================================

function validateCurrentStep() {
    const currentFormStep = document.querySelector(`.form-step[data-step="${currentStep}"]`);
    
    if (currentStep === 1) {
        // Validate account information
        const username = document.getElementById('username')?.value || '';
        const password = document.getElementById('password')?.value || '';
        const confirmPassword = document.getElementById('confirmPassword')?.value || '';
        const birthday = document.getElementById('birthday')?.value || '';
        
        if (!username || username.length < 4) {
            showMessage('Username must be at least 4 characters', 'error');
            return false;
        }
        
        if (username.length > 13) {
            showMessage('Username must be 13 characters or less', 'error');
            return false;
        }
        
        if (!/^[A-Za-z0-9]+$/.test(username)) {
            showMessage('Username must be alphanumeric only', 'error');
            return false;
        }
        
        if (!password || password.length < 6) {
            showMessage('Password must be at least 6 characters', 'error');
            return false;
        }
        
        if (password !== confirmPassword) {
            showMessage('Passwords do not match', 'error');
            return false;
        }
        
        if (!birthday) {
            showMessage('Please select your birthday', 'error');
            return false;
        }
    }
    
    if (currentStep === 2) {
        // Validate character setup
        const charName = document.getElementById('charName')?.value || '';
        const jobClass = document.getElementById('jobClass')?.value;
        const levelMode = document.getElementById('levelMode')?.value;
        
        if (!charName || charName.length < 4) {
            showMessage('Character name must be at least 4 characters', 'error');
            return false;
        }
        
        if (charName.length > 13) {
            showMessage('Character name must be 13 characters or less', 'error');
            return false;
        }
        
        if (!/^[A-Za-z]+$/.test(charName)) {
            showMessage('Character name must be letters only', 'error');
            return false;
        }
        
        if (!jobClass) {
            showMessage('Please select a class', 'error');
            return false;
        }
        
        if (!levelMode) {
            showMessage('Please select a level mode', 'error');
            return false;
        }
        
        // Validate level based on mode
        const level = getCurrentLevel();
        if (level < 1 || level > 200) {
            showMessage('Level must be between 1 and 200', 'error');
            return false;
        }
        
        // Validate custom SP if selected
        const spMode = document.getElementById('skillPointMode')?.value;
        if (spMode === 'custom') {
            const customSP = parseInt(document.getElementById('customSP')?.value) || 0;
            if (customSP < 0 || customSP > 99999) {
                showMessage('Custom SP must be between 0 and 99,999', 'error');
                return false;
            }
        }
    }
    
    if (currentStep === 3) {
        // Validate appearance selections
        const appearanceValidation = validateAppearance();
        if (!appearanceValidation.isValid) {
            showMessage(appearanceValidation.message, 'error');
            return false;
        }
    }
    
    if (currentStep === 6) {
        // Validate mesos
        const mesos = parseInt(document.getElementById('customMesos')?.value) || 0;
        if (mesos < 0 || mesos > 999999999) {
            showMessage('Mesos must be between 0 and 999,999,999', 'error');
            return false;
        }
        
        const nxCash = parseInt(document.getElementById('nxCash')?.value) || 0;
        if (nxCash < 0 || nxCash > 999999999) {
            showMessage('NX Cash must be between 0 and 999,999,999', 'error');
            return false;
        }
    }
    
    if (currentStep === 7) {
        // Validate terms agreement
        const agreeTerms = document.getElementById('agreeTerms')?.checked;
        if (!agreeTerms) {
            showMessage('You must agree to the Terms of Service', 'error');
            return false;
        }
    }
    
    return true;
}

function setupFormValidation() {
    const form = document.getElementById('registrationForm');
    if (form) {
        form.addEventListener('submit', handleSubmit);
    }
    
    // Setup skill point mode listener
    const spMode = document.getElementById('skillPointMode');
    if (spMode) {
        spMode.addEventListener('change', updateSkillPointsMode);
    }
}

// ============================================================================
// TASK 1.6: SUMMARY GENERATION
// ============================================================================

function updateSummary() {
    // Account details
    const username = document.getElementById('username')?.value || '';
    const email = document.getElementById('email')?.value || 'Not provided';
    
    const summaryUsername = document.getElementById('summaryUsername');
    const summaryEmail = document.getElementById('summaryEmail');
    
    if (summaryUsername) summaryUsername.textContent = username;
    if (summaryEmail) summaryEmail.textContent = email;
    
    // Character details
    const charName = document.getElementById('charName')?.value || '';
    const jobClass = parseInt(document.getElementById('jobClass')?.value) || 0;
    const level = getCurrentLevel();
    
    const summaryCharName = document.getElementById('summaryCharName');
    const summaryClass = document.getElementById('summaryClass');
    const summaryLevel = document.getElementById('summaryLevel');
    const summarySP = document.getElementById('summarySP');
    
    if (summaryCharName) summaryCharName.textContent = charName;
    if (summaryClass && JOB_INFO[jobClass]) {
        summaryClass.textContent = JOB_INFO[jobClass].name;
    }
    if (summaryLevel) summaryLevel.textContent = level;
    
    // SP summary
    const spMode = document.getElementById('skillPointMode')?.value;
    let spText = '';
    if (spMode === 'normal') {
        spText = `${availableSP} SP (Normal)`;
    } else if (spMode === '999') {
        spText = '999 SP';
    } else if (spMode === '9999') {
        spText = '9999 SP (Unlimited)';
    } else if (spMode === 'custom') {
        const customSP = document.getElementById('customSP')?.value || 0;
        spText = `${customSP} SP (Custom)`;
    }
    if (summarySP) summarySP.textContent = spText;
    
    // Appearance summary
    const appearanceOptions = getAppearanceByGender(selectedAppearance.gender);
    const selectedHair = appearanceOptions.hair.find(h => h.id === selectedAppearance.hair);
    const selectedFace = appearanceOptions.face.find(f => f.id === selectedAppearance.face);
    const selectedSkin = appearanceOptions.skinColors.find(s => s.id === selectedAppearance.skincolor);
    
    const summaryHair = document.getElementById('summaryHair');
    const summaryFace = document.getElementById('summaryFace');
    const summarySkin = document.getElementById('summarySkin');
    
    if (summaryHair && selectedHair) {
        summaryHair.textContent = `${selectedHair.name} (ID: ${selectedHair.id})`;
    }
    if (summaryFace && selectedFace) {
        summaryFace.textContent = `${selectedFace.name} (ID: ${selectedFace.id})`;
    }
    if (summarySkin && selectedSkin) {
        summarySkin.textContent = selectedSkin.name;
    }
    
    // Skills allocated
    const summarySkillsDiv = document.getElementById('summarySkills');
    if (summarySkillsDiv && SKILLS_DATA[jobClass]) {
        let skillsHtml = '';
        const jobSkills = SKILLS_DATA[jobClass].skills;
        let hasSkills = false;
        
        jobSkills.forEach(skill => {
            const level = skillAllocations[skill.id] || 0;
            if (level > 0) {
                hasSkills = true;
                skillsHtml += `
                    <div class="summary-item">
                        <span class="label">${skill.name}:</span>
                        <span class="value">Level ${level}</span>
                    </div>
                `;
            }
        });
        
        if (!hasSkills) {
            skillsHtml = '<p class="info-text">No skills allocated</p>';
        }
        
        summarySkillsDiv.innerHTML = skillsHtml;
    }
    
    // Equipment summary
    const summaryEquipDiv = document.getElementById('summaryEquipment');
    if (summaryEquipDiv) {
        let equipHTML = '';
        
        if (Object.keys(selectedEquipment).length === 0) {
            equipHTML = '<p class="info-text">No equipment selected</p>';
        } else {
            const allItems = getItemsByCategory('all');
            for (const [itemId, quantity] of Object.entries(selectedEquipment)) {
                const item = allItems[itemId];
                if (item) {
                    equipHTML += `
                        <div class="summary-item">
                            <span class="label">${item.name}:</span>
                            <span class="value">x${quantity}</span>
                        </div>
                    `;
                }
            }
        }
        summaryEquipDiv.innerHTML = equipHTML;
    }
    
    // Mesos summary
    const mesos = parseInt(document.getElementById('customMesos')?.value) || 0;
    const summaryMesos = document.getElementById('summaryMesos');
    if (summaryMesos) {
        summaryMesos.textContent = mesos.toLocaleString();
    }
    
    // NX summary
    const nx = parseInt(document.getElementById('nxCash')?.value) || 0;
    const summaryNX = document.getElementById('summaryNX');
    if (summaryNX) {
        summaryNX.textContent = nx.toLocaleString();
    }
}

// ============================================================================
// SKILL FUNCTIONS (from original registration.js)
// ============================================================================

function updateJobInfo() {
    const jobClass = parseInt(document.getElementById('jobClass')?.value);
    const jobInfoDiv = document.getElementById('jobInfo');
    const jobDescription = document.getElementById('jobDescription');
    
    if (jobClass && JOB_INFO[jobClass] && jobInfoDiv && jobDescription) {
        jobInfoDiv.style.display = 'block';
        jobDescription.textContent = JOB_INFO[jobClass].description;
    } else if (jobInfoDiv) {
        jobInfoDiv.style.display = 'none';
    }
    
    updateSkillPoints();
}

function updateSkillPoints() {
    const level = getCurrentLevel();
    const jobClass = parseInt(document.getElementById('jobClass')?.value) || 0;
    const spMode = document.getElementById('skillPointMode')?.value || 'normal';
    
    if (spMode === 'normal') {
        availableSP = calculateAvailableSP(level, jobClass);
    } else if (spMode === '999') {
        availableSP = 999;
    } else if (spMode === '9999') {
        availableSP = 9999;
    } else if (spMode === 'custom') {
        availableSP = parseInt(document.getElementById('customSP')?.value) || 0;
    }
    
    updateSkillPointsDisplay();
}

function updateSkillPointsDisplay() {
    const availSP = document.getElementById('availableSP');
    const usedSPElement = document.getElementById('usedSP');
    
    if (availSP) availSP.textContent = availableSP - usedSP;
    if (usedSPElement) usedSPElement.textContent = usedSP;
}

function initializeSkillEditor() {
    const jobClass = parseInt(document.getElementById('jobClass')?.value) || 0;
    const level = getCurrentLevel();
    const skillEditorDiv = document.getElementById('skillEditor');
    
    if (!skillEditorDiv) return;
    
    // Reset skill allocations
    skillAllocations = {};
    usedSP = 0;
    updateSkillPoints();
    
    if (!jobClass || !SKILLS_DATA[jobClass]) {
        skillEditorDiv.innerHTML = '<p class="info-text">Please select a class and level first</p>';
        return;
    }
    
    const skills = SKILLS_DATA[jobClass].skills;
    
    let html = `<div class="skill-category">
        <h3>${SKILLS_DATA[jobClass].name} Skills</h3>`;
    
    skills.forEach(skill => {
        skillAllocations[skill.id] = 0;
        html += `
            <div class="skill-item" data-skill-id="${skill.id}">
                <div class="skill-info">
                    <div class="skill-name">${skill.name}</div>
                    <div class="skill-description">${skill.description}</div>
                </div>
                <div class="skill-controls">
                    <button type="button" class="btn-skill" onclick="decreaseSkill(${skill.id})" id="btn-dec-${skill.id}">-</button>
                    <div class="skill-level">
                        <span id="skill-${skill.id}">0</span> / ${skill.maxLevel}
                    </div>
                    <button type="button" class="btn-skill" onclick="increaseSkill(${skill.id}, ${skill.maxLevel})" id="btn-inc-${skill.id}">+</button>
                </div>
            </div>
        `;
    });
    
    html += '</div>';
    skillEditorDiv.innerHTML = html;
    updateSkillButtons();
}

function increaseSkill(skillId, maxLevel) {
    if (usedSP >= availableSP) {
        showMessage('No SP available! Increase your starting level or change SP mode.', 'error');
        return;
    }
    
    if (skillAllocations[skillId] >= maxLevel) {
        showMessage('Skill is already at max level!', 'info');
        return;
    }
    
    skillAllocations[skillId]++;
    usedSP++;
    updateSkillDisplay(skillId);
    updateSkillPointsDisplay();
    updateSkillButtons();
}

function decreaseSkill(skillId) {
    if (skillAllocations[skillId] <= 0) {
        return;
    }
    
    skillAllocations[skillId]--;
    usedSP--;
    updateSkillDisplay(skillId);
    updateSkillPointsDisplay();
    updateSkillButtons();
}

function updateSkillDisplay(skillId) {
    const skillLevelSpan = document.getElementById(`skill-${skillId}`);
    if (skillLevelSpan) {
        skillLevelSpan.textContent = skillAllocations[skillId];
    }
}

function updateSkillButtons() {
    const hasAvailableSP = usedSP < availableSP;
    
    Object.keys(skillAllocations).forEach(skillId => {
        const incBtn = document.getElementById(`btn-inc-${skillId}`);
        const decBtn = document.getElementById(`btn-dec-${skillId}`);
        
        if (incBtn) {
            incBtn.disabled = !hasAvailableSP;
        }
        
        if (decBtn) {
            decBtn.disabled = skillAllocations[skillId] === 0;
        }
    });
}

function applyPreset(presetType) {
    const jobClass = parseInt(document.getElementById('jobClass')?.value) || 0;
    
    if (!SKILL_PRESETS[presetType] || !SKILL_PRESETS[presetType][jobClass]) {
        showMessage('No preset available for this class', 'info');
        return;
    }
    
    // Reset first
    resetSkills();
    
    const preset = SKILL_PRESETS[presetType][jobClass];
    
    preset.forEach(allocation => {
        const pointsToAllocate = Math.min(allocation.level, availableSP - usedSP);
        
        if (pointsToAllocate > 0 && skillAllocations[allocation.id] !== undefined) {
            skillAllocations[allocation.id] = pointsToAllocate;
            usedSP += pointsToAllocate;
            updateSkillDisplay(allocation.id);
        }
    });
    
    updateSkillPointsDisplay();
    updateSkillButtons();
    showMessage(`${presetType.charAt(0).toUpperCase() + presetType.slice(1)} preset applied!`, 'success');
}

function maxAllSkills() {
    const jobClass = parseInt(document.getElementById('jobClass')?.value) || 0;
    
    if (!SKILLS_DATA[jobClass]) {
        showMessage('Please select a class first', 'error');
        return;
    }
    
    resetSkills();
    
    const skills = SKILLS_DATA[jobClass].skills;
    
    skills.forEach(skill => {
        const maxLevel = Math.min(skill.maxLevel, availableSP - usedSP);
        if (maxLevel > 0) {
            skillAllocations[skill.id] = maxLevel;
            usedSP += maxLevel;
            updateSkillDisplay(skill.id);
        }
    });
    
    updateSkillPointsDisplay();
    updateSkillButtons();
    showMessage('All skills maximized!', 'success');
}

function resetSkills() {
    Object.keys(skillAllocations).forEach(skillId => {
        skillAllocations[skillId] = 0;
        updateSkillDisplay(skillId);
    });
    
    usedSP = 0;
    updateSkillPointsDisplay();
    updateSkillButtons();
}

// ============================================================================
// TASK 1.7: ERROR HANDLING & SUBMISSION
// ============================================================================

// Global error handler
window.addEventListener('error', function(e) {
    console.error('JavaScript Error:', e.error);
    showMessage('An unexpected error occurred. Please refresh and try again.', 'error');
});

async function handleSubmit(e) {
    e.preventDefault();
    
    if (!validateCurrentStep()) {
        return;
    }
    
    const level = getCurrentLevel();
    const spMode = document.getElementById('skillPointMode')?.value || 'normal';
    let finalSP = availableSP;
    
    if (spMode === 'custom') {
        finalSP = parseInt(document.getElementById('customSP')?.value) || 0;
    }
    
    const formData = {
        account: {
            username: document.getElementById('username')?.value,
            password: document.getElementById('password')?.value,
            birthday: document.getElementById('birthday')?.value,
            email: document.getElementById('email')?.value || null
        },
        character: {
            name: document.getElementById('charName')?.value,
            jobClass: parseInt(document.getElementById('jobClass')?.value),
            level: level,
            autoStats: document.getElementById('autoStats')?.checked || false,
            hair: selectedAppearance.hair,
            face: selectedAppearance.face,
            skincolor: selectedAppearance.skincolor,
            gender: selectedAppearance.gender
        },
        skills: skillAllocations,
        equipment: selectedEquipment,
        mesos: parseInt(document.getElementById('customMesos')?.value) || 0,
        nxCash: parseInt(document.getElementById('nxCash')?.value) || 0
    };
    
    showMessage('Creating your account...', 'info');
    
    try {
        const response = await fetch('/api/register', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        
        if (response.ok) {
            showMessage(`Success! Account "${formData.account.username}" created. You can now login to MapleStory!`, 'success');
            setTimeout(() => {
                window.location.reload();
            }, 3000);
        } else {
            showMessage(`Error: ${result.error || 'Failed to create account'}`, 'error');
        }
    } catch (error) {
        console.error('Submission error:', error);
        showMessage(`Error connecting to server: ${error.message}`, 'error');
    }
}

function showMessage(text, type) {
    const messageDiv = document.getElementById('message');
    if (!messageDiv) {
        console.log(`[${type.toUpperCase()}] ${text}`);
        return;
    }
    
    messageDiv.textContent = text;
    messageDiv.className = `message ${type}`;
    messageDiv.style.display = 'block';
    
    // Auto-hide after 5 seconds for non-error messages
    if (type !== 'error') {
        setTimeout(() => {
            messageDiv.style.display = 'none';
        }, 5000);
    }
}

console.log('✅ Registration Enhanced JS loaded successfully');
