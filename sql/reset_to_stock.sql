-- ==========================================
-- RESET TO STOCK DATABASE
-- ==========================================
-- Deletes all test accounts and characters
-- Keeps only the original Admin account
-- ==========================================

USE cosmicms;

-- Delete all test accounts
DELETE FROM accounts WHERE id IN (3, 4, 5);

-- This will cascade delete all characters, skills, keymap, etc.

SELECT '==========================================';
SELECT '✓ DATABASE RESET TO STOCK!';
SELECT '==========================================';
SELECT 'Deleted accounts: Ghenghis, fnice, NeoGodSpeed';
SELECT 'Kept: Admin account (ID 1)';
SELECT '==========================================';

-- Show remaining accounts
SELECT id, name, gm, loggedin FROM accounts;
