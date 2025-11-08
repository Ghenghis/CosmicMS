-- ==========================================
-- SET DEFAULT PIN FOR ALL ACCOUNTS
-- ==========================================
-- Sets PIN to '0107' or '010701' for all accounts
-- ==========================================

USE cosmicms;

-- Set PIN to '0107' for all accounts
UPDATE accounts 
SET pin = '0107'
WHERE pin IS NULL OR pin = '';

-- Verify
SELECT 
    id,
    name,
    pin,
    CASE 
        WHEN pin = '0107' THEN 'PIN SET'
        WHEN pin = '' THEN 'NO PIN'
        ELSE 'CUSTOM PIN'
    END as pin_status
FROM accounts
LIMIT 10;

SELECT '==========================================';
SELECT '✓ DEFAULT PIN SET FOR ALL ACCOUNTS!';
SELECT '==========================================';
SELECT 'Default PIN: 0107';
SELECT 'All accounts now have PIN pre-set';
SELECT '==========================================';
