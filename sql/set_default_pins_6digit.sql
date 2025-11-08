-- ==========================================
-- SET DEFAULT PIN FOR ALL ACCOUNTS (6-DIGIT)
-- ==========================================
-- Sets PIN to '010701' for all accounts
-- ==========================================

USE cosmicms;

-- Set PIN to '010701' for all accounts (6 digits)
UPDATE accounts 
SET pin = '010701'
WHERE pin IS NULL OR pin = '';

-- Verify
SELECT 
    id,
    name,
    pin,
    CASE 
        WHEN pin = '010701' THEN 'PIN SET (6-digit)'
        WHEN pin = '' THEN 'NO PIN'
        ELSE 'CUSTOM PIN'
    END as pin_status
FROM accounts
LIMIT 10;

SELECT '==========================================';
SELECT '✓ DEFAULT PIN SET FOR ALL ACCOUNTS!';
SELECT '==========================================';
SELECT 'Default PIN: 010701 (6 digits)';
SELECT 'All accounts now have PIN pre-set';
SELECT '==========================================';
