// MapleStory Registration System - Frontend Logic

let currentStep = 1;
let skillAllocations = {};
let availableSP = 0;
let usedSP = 0;

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    updateStepDisplay();
    setupFormValidation();
});

// Navigation functions
function nextStep() {
    if (validateCurrentStep()) {
        if (currentStep < 4) {
            currentStep++;
            updateStepDisplay();
            
            // Update skill editor when moving to step 3
            if (currentStep === 3) {
                initializeSkillEditor();
            }
            
            // Update summary when moving to step 4
            if (currentStep === 4) {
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

// Form validation
function validateCurrentStep() {
    const currentFormStep = document.querySelector(`.form-step[data-step="${currentStep}"]`);
    
    if (currentStep === 1) {
        // Validate account information
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const birthday = document.getElementById('birthday').value;
        
        if (!username || username.length < 4) {
            showMessage('Username must be at least 4 characters', 'error');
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
        const charName = document.getElementById('charName').value;
        const jobClass = document.getElementById('jobClass').value;
        const startLevel = document.getElementById('startLevel').value;
        
        if (!charName || charName.length < 4) {
            showMessage('Character name must be at least 4 characters', 'error');
            return false;
        }
        
        if (!jobClass) {
            showMessage('Please select a class', 'error');
            return false;
        }
        
        if (!startLevel) {
            showMessage('Please select a starting level', 'error');
            return false;
        }
    }
    
    if (currentStep === 4) {
        // Validate terms agreement
        const agreeTerms = document.getElementById('agreeTerms').checked;
        if (!agreeTerms) {
            showMessage('You must agree to the Terms of Service', 'error');
            return false;
        }
    }
    
    return true;
}

function setupFormValidation() {
    const form = document.getElementById('registrationForm');
    form.addEventListener('submit', handleSubmit);
}

// Job class information
function updateJobInfo() {
    const jobClass = parseInt(document.getElementById('jobClass').value);
    const jobInfoDiv = document.getElementById('jobInfo');
    const jobDescription = document.getElementById('jobDescription');
    
    if (jobClass && JOB_INFO[jobClass]) {
        jobInfoDiv.style.display = 'block';
        jobDescription.textContent = JOB_INFO[jobClass].description;
    } else {
        jobInfoDiv.style.display = 'none';
    }
    
    updateSkillPoints();
}

// Skill points calculation
function updateSkillPoints() {
    const level = parseInt(document.getElementById('startLevel').value);
    const jobClass = parseInt(document.getElementById('jobClass').value);
    
    if (level && jobClass !== undefined) {
        availableSP = calculateAvailableSP(level, jobClass);
        updateSkillPointsDisplay();
    }
}

function updateSkillPointsDisplay() {
    document.getElementById('availableSP').textContent = availableSP - usedSP;
    document.getElementById('usedSP').textContent = usedSP;
}

// Skill Editor
function initializeSkillEditor() {
    const jobClass = parseInt(document.getElementById('jobClass').value);
    const level = parseInt(document.getElementById('startLevel').value);
    const skillEditorDiv = document.getElementById('skillEditor');
    
    // Reset skill allocations
    skillAllocations = {};
    usedSP = 0;
    availableSP = calculateAvailableSP(level, jobClass);
    updateSkillPointsDisplay();
    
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
        showMessage('No SP available! Increase your starting level or remove points from other skills.', 'error');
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

// Skill Presets
function applyPreset(presetType) {
    const jobClass = parseInt(document.getElementById('jobClass').value);
    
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

function resetSkills() {
    Object.keys(skillAllocations).forEach(skillId => {
        skillAllocations[skillId] = 0;
        updateSkillDisplay(skillId);
    });
    
    usedSP = 0;
    updateSkillPointsDisplay();
    updateSkillButtons();
}

// Summary
function updateSummary() {
    // Account details
    document.getElementById('summaryUsername').textContent = document.getElementById('username').value;
    document.getElementById('summaryEmail').textContent = document.getElementById('email').value || 'Not provided';
    
    // Character details
    document.getElementById('summaryCharName').textContent = document.getElementById('charName').value;
    
    const jobClass = parseInt(document.getElementById('jobClass').value);
    document.getElementById('summaryClass').textContent = JOB_INFO[jobClass].name;
    document.getElementById('summaryLevel').textContent = document.getElementById('startLevel').value;
    
    // Skills
    const summarySkillsDiv = document.getElementById('summarySkills');
    let skillsHtml = '';
    
    const jobSkills = SKILLS_DATA[jobClass].skills;
    let hasSkills = false;
    
    jobSkills.forEach(skill => {
        const level = skillAllocations[skill.id];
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

// Form submission
async function handleSubmit(e) {
    e.preventDefault();
    
    if (!validateCurrentStep()) {
        return;
    }
    
    const formData = {
        account: {
            username: document.getElementById('username').value,
            password: document.getElementById('password').value,
            birthday: document.getElementById('birthday').value,
            email: document.getElementById('email').value || null
        },
        character: {
            name: document.getElementById('charName').value,
            jobClass: parseInt(document.getElementById('jobClass').value),
            level: parseInt(document.getElementById('startLevel').value),
            autoStats: document.getElementById('autoStats').checked
        },
        skills: skillAllocations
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
        showMessage(`Error connecting to server: ${error.message}`, 'error');
    }
}

// Message display
function showMessage(text, type) {
    const messageDiv = document.getElementById('message');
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
