# Manual Testing Checklist - ModMenu Registration

**Date**: _________  
**Tester**: _________  
**Environment**: Development  
**URL**: http://localhost:3000/index-enhanced.html

---

## Pre-Test Setup

- [ ] MySQL server running (port 3306)
- [ ] Database `cosmicms` exists
- [ ] Web server running on port 3000
- [ ] Browser developer console open
- [ ] Test database backup created

**Backup Command**:
```powershell
mysqldump -u cosmic -p cosmicms > backup_before_test.sql
```

---

## Test Suite 1: Basic Registration Flow

### Test 1.1: Account Creation - Valid Data
**Steps**:
1. Navigate to http://localhost:3000/index-enhanced.html
2. Enter valid account info:
   - Username: `testuser001`
   - Password: `password123`
   - Confirm Password: `password123`
   - Birthday: `1990-01-01`
   - Email: `test@example.com` (optional)
3. Click "Next"

**Expected Result**:
- [ ] No validation errors
- [ ] Advances to Step 2

**Actual Result**: ___________

---

### Test 1.2: Account Creation - Invalid Username
**Steps**:
1. Username: `ab` (too short)
2. Try to proceed

**Expected Result**:
- [ ] Error: "Username must be at least 4 characters"
- [ ] Cannot proceed to next step

**Actual Result**: ___________

---

### Test 1.3: Account Creation - Password Mismatch
**Steps**:
1. Password: `password123`
2. Confirm Password: `different123`
3. Try to proceed

**Expected Result**:
- [ ] Error: "Passwords do not match"
- [ ] Cannot proceed

**Actual Result**: ___________

---

## Test Suite 2: Character Setup

### Test 2.1: Character with Preset Level
**Steps**:
1. Complete Step 1 with valid data
2. Step 2:
   - Character Name: `TestChar001`
   - Job Class: `100` (Warrior)
   - Level Mode: `Preset`
   - Start Level: `70`
   - SP Mode: `Normal`
   - Auto Stats: ✓ Checked
3. Click "Next"

**Expected Result**:
- [ ] Job description displays
- [ ] SP calculated correctly (should be ~(70-10)*3 = 180 SP)
- [ ] Advances to Step 3

**Actual Result**: ___________

---

### Test 2.2: Character with Max Level
**Steps**:
1. Level Mode: `Max (200)`

**Expected Result**:
- [ ] Level auto-sets to 200
- [ ] SP displays correctly

**Actual Result**: ___________

---

### Test 2.3: Character with Custom SP
**Steps**:
1. SP Mode: `Custom`
2. Custom SP: `9999`

**Expected Result**:
- [ ] Custom SP field appears
- [ ] Value accepted

**Actual Result**: ___________

---

## Test Suite 3: Skills Allocation

### Test 3.1: Normal Skill Allocation
**Steps**:
1. In Skills step (Step 3)
2. Click + on a skill multiple times
3. Observe SP counter

**Expected Result**:
- [ ] Skill level increases
- [ ] Available SP decreases
- [ ] Used SP increases
- [ ] Cannot exceed available SP

**Actual Result**: ___________

---

### Test 3.2: Skill Preset
**Steps**:
1. Click "Balanced Preset" button

**Expected Result**:
- [ ] Skills auto-allocated
- [ ] SP distributed evenly
- [ ] Message: "Balanced preset applied!"

**Actual Result**: ___________

---

### Test 3.3: MAX All Skills
**Steps**:
1. Click "MAX All" button

**Expected Result**:
- [ ] All skills maxed up to available SP
- [ ] SP fully utilized
- [ ] Message: "All skills maximized!"

**Actual Result**: ___________

---

### Test 3.4: Reset Skills
**Steps**:
1. Allocate some skills
2. Click "Reset" button

**Expected Result**:
- [ ] All skills set to 0
- [ ] SP returns to full amount

**Actual Result**: ___________

---

## Test Suite 4: Equipment Selection

### Test 4.1: Equipment Search
**Steps**:
1. In Equipment step (Step 4)
2. Type "sword" in search box

**Expected Result**:
- [ ] Search icon visible
- [ ] Items filtered to show only swords
- [ ] List updates in real-time

**Actual Result**: ___________

---

### Test 4.2: Category Filter
**Steps**:
1. Click "Weapons" category button

**Expected Result**:
- [ ] Button shows active state (purple gradient)
- [ ] Only weapon items displayed

**Actual Result**: ___________

---

### Test 4.3: Add Equipment Item
**Steps**:
1. Find an item (e.g., "Dragon Claymore")
2. Click the + button

**Expected Result**:
- [ ] Item added to selected list
- [ ] Card shows selected state
- [ ] Quantity shows "x1"
- [ ] Message: "Added [item name]"

**Actual Result**: ___________

---

### Test 4.4: Add Multiple Quantities
**Steps**:
1. Add a consumable item (e.g., White Potion)
2. Click + multiple times (up to 100)

**Expected Result**:
- [ ] Quantity increases each click
- [ ] Quantity displayed correctly (e.g., "x100")

**Actual Result**: ___________

---

### Test 4.5: Remove Equipment
**Steps**:
1. Add an item
2. Click the - (remove) button

**Expected Result**:
- [ ] Item removed from selection
- [ ] Card returns to normal state
- [ ] Message: "Removed [item name]"

**Actual Result**: ___________

---

### Test 4.6: Equipment Preset
**Steps**:
1. Click "Starter Set" button

**Expected Result**:
- [ ] Multiple items added automatically
- [ ] Equipped items list populated
- [ ] Message: "Applied Starter Set"

**Actual Result**: ___________

---

## Test Suite 5: Mesos & Currency

### Test 5.1: Mesos Preset Button
**Steps**:
1. In Mesos step (Step 5)
2. Click "1,000,000" preset button

**Expected Result**:
- [ ] Display shows "1,000,000"
- [ ] Counter animates (numbers count up)
- [ ] Input field shows value

**Actual Result**: ___________

---

### Test 5.2: Custom Mesos Input
**Steps**:
1. Type "50000000" in custom mesos input

**Expected Result**:
- [ ] Display updates with animation
- [ ] Value formatted with commas: "50,000,000"

**Actual Result**: ___________

---

### Test 5.3: Mesos Validation - Max
**Steps**:
1. Try to enter `9999999999` (over 999M limit)

**Expected Result**:
- [ ] Value capped at 999,999,999
- [ ] Error message displayed

**Actual Result**: ___________

---

### Test 5.4: NX Cash Input
**Steps**:
1. Enter `10000` in NX Cash field

**Expected Result**:
- [ ] Value accepted
- [ ] No errors

**Actual Result**: ___________

---

## Test Suite 6: Summary & Submission

### Test 6.1: Summary Display
**Steps**:
1. Complete all previous steps
2. Proceed to Step 6 (Confirmation)
3. Review summary

**Expected Result**:
- [ ] Account username displayed
- [ ] Character name displayed
- [ ] Job class displayed correctly
- [ ] Level shown
- [ ] Skills allocated listed
- [ ] Equipment items listed
- [ ] Mesos amount shown
- [ ] NX Cash amount shown

**Actual Result**: ___________

---

### Test 6.2: Terms Agreement Required
**Steps**:
1. Try to submit WITHOUT checking terms checkbox

**Expected Result**:
- [ ] Error: "You must agree to the Terms of Service"
- [ ] Form not submitted

**Actual Result**: ___________

---

### Test 6.3: Successful Registration
**Steps**:
1. Check "I agree to the Terms of Service"
2. Click "Create Account"
3. Wait for response

**Expected Result**:
- [ ] Loading/progress indicator appears
- [ ] Success message: "Account created successfully"
- [ ] Message shows account name
- [ ] Page reloads after 3 seconds

**Actual Result**: ___________

**Response Time**: ________ seconds (target: <2s)

---

## Test Suite 7: Database Verification

### Test 7.1: Account in Database
**Query**:
```sql
SELECT id, name, createdat, nxCredit, nxPrepaid, 
       LENGTH(password) as pwd_length 
FROM accounts 
WHERE name = 'testuser001';
```

**Expected Result**:
- [ ] 1 row returned
- [ ] `pwd_length` = 60 (bcrypt hash)
- [ ] `createdat` is current timestamp
- [ ] `nxCredit` and `nxPrepaid` match input (split)

**Actual Result**: ___________

---

### Test 7.2: Character in Database
**Query**:
```sql
SELECT id, name, level, job, str, dex, luk, `int`, 
       hp, mp, meso 
FROM characters 
WHERE name = 'TestChar001';
```

**Expected Result**:
- [ ] 1 row returned
- [ ] Level matches input
- [ ] Job matches input
- [ ] Stats calculated correctly
- [ ] Mesos matches input

**Actual Result**: ___________

---

### Test 7.3: Skills in Database
**Query**:
```sql
SELECT skillid, skilllevel 
FROM skills 
WHERE characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
)
ORDER BY skillid;
```

**Expected Result**:
- [ ] Rows match allocated skills
- [ ] Skill levels match UI allocation
- [ ] No extra skills present

**Actual Result**: ___________

---

### Test 7.4: Equipment in Inventory
**Query**:
```sql
SELECT ii.itemid, ii.quantity, ii.inventorytype, ii.position
FROM inventoryitems ii
WHERE ii.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
)
ORDER BY ii.position;
```

**Expected Result**:
- [ ] All selected items present
- [ ] Quantities correct
- [ ] Inventory types correct (1=equip, 2=use, etc)
- [ ] Sequential positions

**Actual Result**: ___________

---

### Test 7.5: Equipment Stats
**Query**:
```sql
SELECT e.*, ii.itemid
FROM inventoryequipment e
JOIN inventoryitems ii ON e.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = (
    SELECT id FROM characters WHERE name = 'TestChar001'
);
```

**Expected Result**:
- [ ] Stats rows for equipment items only
- [ ] Default stats (0s) present
- [ ] No orphaned records

**Actual Result**: ___________

---

## Test Suite 8: Error Handling

### Test 8.1: Duplicate Username
**Steps**:
1. Try to register with username `testuser001` again

**Expected Result**:
- [ ] Error message: "Username already exists"
- [ ] HTTP Status: 409 (Conflict)
- [ ] Transaction rolled back
- [ ] No partial data in database

**Actual Result**: ___________

---

### Test 8.2: Database Connection Lost
**Steps**:
1. Stop MySQL server
2. Try to register

**Expected Result**:
- [ ] Error message about database connection
- [ ] HTTP Status: 500
- [ ] User-friendly error displayed

**Actual Result**: ___________

---

### Test 8.3: Invalid Character Name
**Steps**:
1. Character name with numbers: `Test123`

**Expected Result**:
- [ ] Error: "Character name must be letters only"
- [ ] Cannot proceed

**Actual Result**: ___________

---

## Test Suite 9: Browser Compatibility

### Test 9.1: Chrome
**Version**: ___________

**Results**:
- [ ] All features working
- [ ] Animations smooth
- [ ] No console errors
- [ ] Mobile responsive

---

### Test 9.2: Firefox
**Version**: ___________

**Results**:
- [ ] All features working
- [ ] Animations smooth
- [ ] No console errors
- [ ] Mobile responsive

---

### Test 9.3: Edge
**Version**: ___________

**Results**:
- [ ] All features working
- [ ] Animations smooth
- [ ] No console errors
- [ ] Mobile responsive

---

## Test Suite 10: Mobile Testing

### Test 10.1: Mobile Chrome (375x667)
**Device**: iPhone SE

**Results**:
- [ ] Layout responsive
- [ ] All buttons reachable
- [ ] Text readable
- [ ] No horizontal scroll
- [ ] Forms usable

---

### Test 10.2: Tablet (768x1024)
**Device**: iPad

**Results**:
- [ ] Layout optimized
- [ ] Grid adjusts correctly
- [ ] Touch interactions work

---

## Performance Testing

### Test 11.1: Registration Time
**Measure**: Time from submit to success message

**Runs**:
1. _____ seconds
2. _____ seconds
3. _____ seconds

**Average**: _____ seconds

**Target**: <2 seconds
**Result**: [ ] PASS / [ ] FAIL

---

### Test 11.2: Concurrent Registrations
**Steps**:
1. Open 3 browser tabs
2. Start registration in all 3 simultaneously
3. Submit all 3 within 5 seconds

**Expected Result**:
- [ ] All 3 succeed
- [ ] No database errors
- [ ] Connection pool handles load

**Actual Result**: ___________

---

## Security Testing

### Test 12.1: Password Hashing
**Query**:
```sql
SELECT password FROM accounts WHERE name = 'testuser001';
```

**Expected Result**:
- [ ] Password is hashed (60 character bcrypt)
- [ ] NOT plain text
- [ ] Starts with `$2b$12$`

**Actual Result**: ___________

---

### Test 12.2: SQL Injection Attempt
**Steps**:
1. Username: `admin' OR '1'='1`
2. Try to proceed

**Expected Result**:
- [ ] Input rejected or sanitized
- [ ] No SQL error
- [ ] No unauthorized access

**Actual Result**: ___________

---

## Final Checklist

### Critical Issues Found
- [ ] None
- [ ] List below:

___________________________
___________________________
___________________________

### Known Issues (Non-Critical)
___________________________
___________________________

### Performance Summary
- Average registration time: _____ seconds
- Database operations: [ ] PASS / [ ] FAIL
- Browser compatibility: [ ] PASS / [ ] FAIL

### Overall Status
- [ ] ✅ All tests PASSED - Ready for production
- [ ] ⚠️ Minor issues - Can proceed with notes
- [ ] ❌ Critical issues - Needs fixes

---

## Test Summary Report

**Total Tests**: 50+  
**Passed**: _____  
**Failed**: _____  
**Blocked**: _____  

**Tester Signature**: ___________  
**Date Completed**: ___________  

---

**Next Steps**:
- [ ] Fix any critical issues
- [ ] Document workarounds for known issues
- [ ] Update README with testing results
- [ ] Create user guide
- [ ] Deploy to staging
