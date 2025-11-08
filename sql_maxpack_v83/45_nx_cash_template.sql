-- 45_nx_cash_template.sql
-- Template to set high Cash / NX balance if your schema has a 'cashshop' or similar table.
-- Adjust to your actual schema; this is a common HeavenMS pattern.

USE cosmicms;

-- Example for accounts table containing 'nxCredit' or 'nxPrepaid'.
-- Uncomment and adapt ONLY if these columns exist in DESCRIBE accounts.

-- UPDATE accounts
-- SET nxCredit = 999999999,
--     nxPrepaid = 0
-- WHERE name = 'TARGET_ACCOUNT_NAME';
