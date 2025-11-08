-- ==========================================
-- DELETE BROKEN CHARACTERS
-- ==========================================
-- Removes all broken characters from fnice account
-- This will clear the character selection screen
-- ==========================================

USE cosmicms;

-- Get account ID
SET @fnice_id = (SELECT id FROM accounts WHERE name = 'fnice');

-- Show what we're deleting
SELECT '=== CHARACTERS TO DELETE ===';
SELECT id, name, level, job 
FROM characters 
WHERE accountid = @fnice_id;

-- Delete characters (this cascades to keymap, skills, inventory, etc.)
DELETE FROM characters WHERE accountid = @fnice_id;

SELECT '';
SELECT '==========================================';
SELECT '✓ BROKEN CHARACTERS DELETED!';
SELECT '==========================================';
SELECT 'Character selection screen should now be clear.';
SELECT 'fnice account still exists but has no characters.';
SELECT '==========================================';

-- Verify
SELECT '';
SELECT '=== REMAINING CHARACTERS ===';
SELECT COUNT(*) as remaining_chars FROM characters WHERE accountid = @fnice_id;
